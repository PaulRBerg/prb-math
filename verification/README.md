# Formal verification of PRBMath fuzz tests

**175 of 193 properties verified (90.7%)**. Echidna proved 167 properties over symbolic inputs and checked eight more by exhaustive enumeration in
Solidity. Nine checks reached the time limit and nine exhausted the heap. No check produced a counterexample. The 18 unresolved properties remain
open.

The [per-property results](./results.csv) list each original signature, the test that ran and its outcome. To select a test with `just verify`, use
the name before the opening parenthesis in the `checked` column.

| Property group                      | Symbolic | Exhaustive | Unresolved |   Total |
| ----------------------------------- | -------: | ---------: | ---------: | ------: |
| Type conversions and casts          |      116 |          0 |          0 |     116 |
| Operators and helpers               |       37 |          0 |          0 |      37 |
| Most significant bit                |        1 |          0 |          0 |       1 |
| Unsigned `mulDiv`                   |        1 |          0 |          1 |       2 |
| Signed `mulDiv`                     |        2 |          1 |          1 |       4 |
| SD59x18 multiplication and division |        0 |          6 |          0 |       6 |
| Square roots                        |        0 |          1 |          4 |       5 |
| Integer `log10`                     |        2 |          0 |          0 |       2 |
| SD59x18 `log10`                     |        0 |          0 |          4 |       4 |
| UD60x18 `log10`                     |        0 |          0 |          3 |       3 |
| SD59x18 `pow`                       |        4 |          0 |          2 |       6 |
| UD60x18 `pow`                       |        4 |          0 |          3 |       7 |
| **Total**                           |  **167** |      **8** |     **18** | **193** |

The initial [experiment](https://github.com/PaulRBerg/prb-math/issues/300) verified 175 of 192 properties. All 192 retained their verified or
unresolved status in this run. The [wide-product rounding test](https://github.com/PaulRBerg/prb-math/pull/302) added since then reached the 30-second
limit.

## Recorded run

This run used the fuzz tests at [PRBMath `e5b368f`](https://github.com/PaulRBerg/prb-math/commit/e5b368fcc252c4020a36e0af744af55deb679aa4) with the
eight exhaustive tests. The `IS_TEST` marker in [Base.t.sol](../test/Base.t.sol) enables Foundry test semantics in Echidna, including failure on
unexpected reverts. The original property bodies and library code are unchanged.

The run took 8 minutes 45 seconds on Apple silicon with a development build of Echidna (`6ba954fe`) and hevm (`c20a5e56`), Bitwuzla 0.8.2,
crytic-compile 0.4.1, Forge 1.7.1 and Solidity 0.8.30. Forge used the [repository settings](../foundry.toml) for Shanghai with 10,000 optimizer runs.

## Running the checks

Use **[Echidna 2.4.1 or later](https://github.com/crytic/echidna/releases)** once released, or download a compatible
[executable built from `master`](https://github.com/crytic/echidna/actions/workflows/release.yml?query=branch%3Amaster). The build must support
`allowInternalExpectRevert` so that Echidna can check expected reverts from internal Solidity calls. Echidna 2.4.0 lacks this option. Some development
builds report the previous release number, so the runner stops if Echidna warns that it ignored the option.

Put `echidna`, `crytic-compile`, `bitwuzla`, `forge`, `bun` and `just` on your `PATH`. From the repository root, install the dependencies and try one
file first.

```sh
bun install
just verify test/fuzz/casting/Uint128.t.sol
```

Run `just verify` (or `bun scripts/verify.js`) for the entire suite. The optional argument matches a substring of the file path, contract or test
name. For example, these commands run one exhaustive check and one symbolic check.

```sh
just verify test_Div_ResultMin_AllInputs
ECHIDNA_TIMEOUT=60 just verify testFuzz_Log10_DivisionOracle
```

[The runner](../scripts/verify.js) compiles the fuzz tests once with Forge and runs Echidna separately for each selected target. It counts a proof
only if Echidna exits successfully and explicitly reports that target as verified. A `passing` line alone is insufficient. The command exits nonzero
if no targets match or if any selected target remains unverified. The full run therefore exits nonzero for this snapshot.

## Scope and limits

- Each symbolic check covers one call to the original fuzz test with symbolic arguments, subject to that test's assumptions and bounds. The
  [Echidna configuration](../echidna.yaml) fixes the caller at `0x10000`. These results apply to the stated assertions and do not establish
  correctness for all uses of the library.
- Eight Solidity tests named `*_AllInputs` call the original `uint8` tests in loops. Seven cover all 256 values. The power-of-two square root test
  covers the 128 even exponents admitted by its `vm.assume`. Each loop replaces one symbolic target in the results. Run
  `forge test --match-test _AllInputs` to execute these loops without Echidna.
- The default time limit is 30 seconds per property. Set `ECHIDNA_TIMEOUT` to change it. The runner defaults to `GHCRTS="-N1 -M2G"`, which limits the
  Echidna heap to 2 GiB. The solver uses additional memory. Resource limits can change which checks finish.
