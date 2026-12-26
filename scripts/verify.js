import { $ } from "bun";
import { filterFunctions } from "../echidna.yaml";

const filter = Bun.argv[2] ?? "";
const timeout = Bun.env.ECHIDNA_TIMEOUT ?? 30;
const rts = Bun.env.GHCRTS ?? "-N1 -M2G";
const skipped = new Set(filterFunctions.map((signature) => signature.split("(")[0]));

// A normal Forge build can leave partial build info that crytic-compile cannot read.
const output = ["--out", "out/echidna", "--cache-path", "cache/echidna", "--force"];
const build = ["--build-info", "--ast", "--extra-output", "storageLayout"];
const tests = ["--match-path", "test/fuzz/**", "--match-test", "^(testFuzz_|test_.*_AllInputs)"];
const suites = await $`forge test --list --json ${tests} ${output} ${build}`.json();
const crytic = "--foundry-ignore-compile --foundry-out-directory out/echidna";

let total = 0;
let verified = 0;
for (const [file, contracts] of Object.entries(suites)) {
  for (const [contract, methods] of Object.entries(contracts)) {
    const target = `${file}:${contract}`;
    for (const test of methods) {
      if (!`${target}.${test}`.includes(filter) || skipped.has(`${contract}.${test}`)) continue;

      // Isolate each property so a timeout cannot skip the rest of the contract.
      console.log(`${target}.${test}`);
      total++;
      const args = ["--contract", target, "--sym-exec-target", test, "--timeout", timeout];
      const result =
        await $`GHCRTS=${rts} echidna .. --config ../echidna.yaml --format text --crytic-args ${crytic} ${args}`
          .cwd("out")
          .quiet()
          .nothrow();
      // Development builds can report the same version as the previous release.
      const stderr = result.stderr.toString();
      if (stderr.includes("unused option: allowInternalExpectRevert")) {
        console.error(
          "This build ignores allowInternalExpectRevert. Use Echidna 2.4.1 or later, or a master executable with support for internal expectRevert.",
        );
        process.exit(1);
      }
      // Echidna can exit successfully with a timed-out property still marked "passing".
      const proof = result
        .text()
        .split("\n")
        .find((line) => line.startsWith(`${test}(`) && line.includes(": verified up to "));
      if (result.exitCode === 0 && proof) {
        console.log(proof);
        verified++;
      } else {
        console.error(result.text(), stderr);
        console.error(`Could not verify ${target}.${test}`);
      }
    }
  }
}

if (!total) {
  console.error(`No verification targets matched "${filter}"`);
  process.exit(1);
}
console.log(`${verified}/${total} properties verified`);
if (verified !== total) process.exit(1);
