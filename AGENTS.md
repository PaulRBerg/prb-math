# PRBMath

## Development

- Install dependencies with `bun install`.
- Use `bun install -d <pkg>` to add a development dependency.
- Build with `just build` using the compiler pinned in `foundry.toml`.
- Keep `src` and `test/utils` compatible with Solidity 0.8.19. Both ship with `@prb/math`.
- Run `just full-check` after changing code. It runs Prettier, Solhint, and the Forge format check.
- Use scoped formatting and lint fixes for changed files, or `just full-write` when you own every affected path. Fix remaining issues manually.

## Code Style

- Use fixed-point value types such as `SD59x18` and `UD60x18` for scaled values.
- Prefer free functions to Solidity libraries.
- Use custom errors for reverts.
- Document public functions with NatSpec.
- Format Solidity with a 132-character line width, four-space indentation, and bracket spacing.

## Testing

- Run `just test` locally and `FOUNDRY_PROFILE=ci just test` for the CI fuzz count.
- Filter by function with `just test --match-test test_Msb_Zero` or by contract with `just test --match-contract Exp2`.
- Use a separate test function for each expected internal revert. With `allow_internal_expect_revert = true`, the first internal revert ends the test.
- Keep each adjacent `.tree` specification in sync with its test.
- Preserve the `test/utils` APIs and check their imports from a consumer project with `forge-std`.

## Releases

- Publish to npm only through `.github/workflows/release.yml` using npm trusted publishing in staged mode.
- Never run `npm publish`, `npm stage approve`, or `npm stage reject` locally.
- Update `package.json` and `CHANGELOG.md`, then commit. Create an annotated tag that matches the package version (`vX.Y.Z` or `vX.Y.Z-beta.N`).
- Push the commit before running `git push origin <tag>`. A version mismatch blocks both the GitHub release and npm staging.
- CI stages the version. The package stays unpublished until the maintainer approves it with 2FA on npmjs.com (Staged Packages) or
  `npm stage approve <stage-id>`.
- Prereleases use their identifier as the dist-tag.
- Configure trusted publishing once with `npm trust github @prb/math --repo PaulRBerg/prb-math --file release.yml --allow-stage-publish -y`.
