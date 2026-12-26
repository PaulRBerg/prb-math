# PRBMath [![GitHub Actions][gha-badge]][gha] [![Foundry][foundry-badge]][foundry] [![License: MIT][license-badge]][license]

[gha]: https://github.com/PaulRBerg/prb-math/actions
[gha-badge]: https://github.com/PaulRBerg/prb-math/actions/workflows/ci.yml/badge.svg
[foundry]: https://getfoundry.sh/
[foundry-badge]: https://img.shields.io/badge/Built%20with-Foundry-FFDB1C.svg
[license]: https://opensource.org/licenses/MIT
[license-badge]: https://img.shields.io/badge/License-MIT-blue.svg

<div align="center">
  <img src="./assets/logo.png" alt="PRBMath Logo" width="250">
</div>

PRBMath provides logarithms, exponentials, powers, and square roots for signed `SD59x18` and unsigned `UD60x18` values. Both
[user-defined value types](https://blog.soliditylang.org/2021/09/27/user-defined-value-types/) store 18 decimal places in an `int256` or `uint256`,
respectively. The formats allow up to 59 and 60 integer digits within those underlying bounds. PRBMath also provides free functions such as `mulDiv`
for full-precision multiplication and division.

## 📦 Install

### 🟢 Node.js

Prefer the `@prb/math` package. Install it with Bun.

```shell
bun add @prb/math
```

For Foundry, add the following line to `remappings.txt`.

```text
@prb/math/=node_modules/@prb/math/
```

### 🔗 Git Submodules

Forge can install the `release-v4` branch as a Git submodule.

```shell
forge install PaulRBerg/prb-math@release-v4
```

Add the following line to `remappings.txt`.

```text
@prb/math/=lib/prb-math/
```

## 🚀 Usage

PRBMath requires Solidity 0.8.19 or later. Use named imports for the types and any free functions you call directly, such as `sd` and `ud`. Named
imports avoid duplicate symbols from overlapping dependencies and help static analyzers such as Slither resolve the intended definitions.

`sd` and `ud` wrap integers already scaled by `1e18`. For example, `sd(-400e18)` represents −400 and `ud(0.05e18)` represents 0.05.

```solidity
// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19;

import { SD59x18, sd } from "@prb/math/src/SD59x18.sol";
import { UD60x18, ud } from "@prb/math/src/UD60x18.sol";

contract MathConsumer {
    /// @notice Calculates 5% of a signed value, such as sd(-400e18).
    function signedPercentage(SD59x18 x) external pure returns (SD59x18) {
        return x.mul(sd(0.05e18));
    }

    /// @notice Calculates 5% of an unsigned value, such as ud(400e18).
    function unsignedPercentage(UD60x18 x) external pure returns (UD60x18) {
        return x * ud(0.05e18);
    }

    /// @notice Calculates the binary logarithm of an unsigned value, such as ud(128e18).
    function binaryLogarithm(UD60x18 x) external pure returns (UD60x18) {
        return x.log2();
    }
}
```

### 🦄 Uniswap V2 Reserve Ratio

A [Uniswap V2 pair](https://github.com/Uniswap/v2-core/blob/master/contracts/interfaces/IUniswapV2Pair.sol) reports reserves in each token's smallest
units. Pass the decimals of `token0` and `token1` in that order. This example supports 0 to 18 decimals and scales both reserves to 18 decimals before
dividing.

For example, if `token0` has 18 decimals and `token1` has 6, reserves of `2e18` and `6000e6` give `ud(3000e18)`, or 3,000 token1 per token0.

```solidity
// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19;

import { UD60x18, ud } from "@prb/math/src/UD60x18.sol";

interface IV2Pair {
    function getReserves() external view returns (uint112 reserve0, uint112 reserve1, uint32 blockTimestampLast);
}

error EmptyReserves();
error UnsupportedDecimals();

/// @notice Returns token1 per token0, rounded down to 18 decimal places.
function token1PerToken0(IV2Pair pair, uint8 decimals0, uint8 decimals1) view returns (UD60x18) {
    if (decimals0 > 18 || decimals1 > 18) revert UnsupportedDecimals();

    (uint112 reserve0, uint112 reserve1, ) = pair.getReserves();
    if (reserve0 == 0 || reserve1 == 0) revert EmptyReserves();

    UD60x18 amount0 = ud(uint256(reserve0) * 10 ** (18 - decimals0));
    UD60x18 amount1 = ud(uint256(reserve1) * 10 ** (18 - decimals1));
    return amount1.div(amount0);
}
```

A [swap quote](https://developers.uniswap.org/docs/protocols/v2/concepts/pricing) also depends on fees and price impact. Avoid using the reserve ratio
as a price oracle because it can change within a single transaction.

## ✨ Features

### 🔢 Mathematical Functions

Both core types expose the functions below, except `abs` and `sign`, which are available only on `SD59x18`. The NatSpec in
[`sd59x18/Math.sol`](./src/sd59x18/Math.sol) and [`ud60x18/Math.sol`](./src/ud60x18/Math.sol) documents input bounds and rounding.

| Name    | Operator | Description                                      |
| ------- | -------- | ------------------------------------------------ |
| `abs`   | N/A      | Absolute value                                   |
| `avg`   | N/A      | Arithmetic average                               |
| `ceil`  | N/A      | Smallest whole number greater than or equal to x |
| `div`   | `/`      | Fixed-point division                             |
| `exp`   | N/A      | Natural exponential e^x                          |
| `exp2`  | N/A      | Binary exponential 2^x                           |
| `floor` | N/A      | Greatest whole number less than or equal to x    |
| `frac`  | N/A      | Fractional part                                  |
| `gm`    | N/A      | Geometric mean                                   |
| `inv`   | N/A      | Inverse 1÷x                                      |
| `ln`    | N/A      | Natural logarithm ln(x)                          |
| `log10` | N/A      | Common logarithm log10(x)                        |
| `log2`  | N/A      | Binary logarithm log2(x)                         |
| `mul`   | `*`      | Fixed-point multiplication                       |
| `pow`   | N/A      | Power function x^y                               |
| `powu`  | N/A      | Power function x^y with a `uint256` exponent     |
| `sign`  | N/A      | Sign as −1, 0, or 1 scaled by `1e18`             |
| `sqrt`  | N/A      | Square root                                      |

`log10` and `pow` use approximations and do not guarantee correctly rounded results. `log10` returns exact values at powers of ten and bounds other
results to the surrounding integer logarithms. For positive bases, `pow` bounds its approximation to the mathematically correct side of the base,
preserving ordering with the exact exponent-one result. Adjacent inputs can produce equal outputs.

### 🔗 Adjacent Value Types

Use these smaller 18-decimal types to pack fields in storage.

| Value Type | Underlying Type |
| ---------- | --------------- |
| `SD1x18`   | int64           |
| `SD21x18`  | int128          |
| `UD2x18`   | uint64          |
| `UD21x18`  | uint128         |

Their ranges are the underlying integer bounds divided by `1e18`. For arithmetic, call `x.intoSD59x18()` or `x.intoUD60x18()` directly. Both casts
preserve all 18 decimals. All four smaller types fit in `SD59x18`. Casting a negative signed value to `UD60x18` reverts. When casting back to a
smaller type, the value must fit its underlying range.

### 🔄 Casting Functions

Casts preserve the raw scaled integer. For example, `ud(1.5e18).intoUint256()` returns `1.5e18`. All six types provide `unwrap()` and casts to
`uint40`, `uint128`, and `uint256` via `intoUint40`, `intoUint128`, and `intoUint256`. Casts revert when the raw value is outside the destination
type's range.

| Receiver                                 | Additional Cast Methods                                                               |
| ---------------------------------------- | ------------------------------------------------------------------------------------- |
| `SD1x18`, `SD21x18`, `UD2x18`, `UD21x18` | `intoSD59x18`, `intoUD60x18`                                                          |
| `SD59x18`                                | `intoInt256`, `intoSD1x18`, `intoSD21x18`, `intoUD2x18`, `intoUD21x18`, `intoUD60x18` |
| `UD60x18`                                | `intoSD1x18`, `intoSD21x18`, `intoSD59x18`, `intoUD2x18`, `intoUD21x18`               |

Use `sd1x18`, `sd21x18`, `sd59x18` (or `sd`), `ud2x18`, `ud21x18`, and `ud60x18` (or `ud`) as aliases for the corresponding type's `wrap`. PRBMath
also provides [casts from `uint40`, `uint128`, and `uint256`](./src/casting).

### ⚡ Conversion Functions

`convert` supports `int256` ↔ `SD59x18` and `uint256` ↔ `UD60x18`. Import it from the entry point for the fixed-point type. From integer to
fixed-point, it multiplies by `1e18` and reverts if the scaled value is out of range. From fixed-point to integer, it divides by `1e18` and truncates
toward zero. For example, `convert(sd(-1.5e18))` returns `-1`.

### 🛠️ Helper Functions

The helpers apply to both core types except where the table specifies `SD59x18`. Bitwise operations and shifts act on the underlying scaled integers.

| Name             | Operator | Description                                            |
| ---------------- | -------- | ------------------------------------------------------ |
| `add`            | `+`      | Checked addition                                       |
| `and`            | N/A      | Bitwise AND with a mask of the underlying integer type |
| `and2`           | `&`      | Bitwise AND with another value of the same type        |
| `eq`             | `==`     | Equality                                               |
| `gt`             | `>`      | Greater than operator                                  |
| `gte`            | `>=`     | Greater than or equal to                               |
| `isZero`         | N/A      | Check if a number is zero                              |
| `lshift`         | N/A      | Bitwise left shift                                     |
| `lt`             | `<`      | Less than                                              |
| `lte`            | `<=`     | Less than or equal to                                  |
| `mod`            | `%`      | Modulo                                                 |
| `neq`            | `!=`     | Not equal operator                                     |
| `not`            | `~`      | Bitwise NOT                                            |
| `or`             | `\|`     | Bitwise OR                                             |
| `rshift`         | N/A      | Bitwise right shift                                    |
| `sub`            | `-`      | Checked subtraction                                    |
| `unary`          | `-`      | Checked negation of `SD59x18` via the operator         |
| `uncheckedAdd`   | N/A      | Unchecked addition                                     |
| `uncheckedSub`   | N/A      | Unchecked subtraction                                  |
| `uncheckedUnary` | N/A      | Unchecked negation of `SD59x18`                        |
| `xor`            | `^`      | Exclusive or (XOR)                                     |

`and2` and `unary` are the free functions backing the operators. Use `x.and(mask)` for a raw integer mask, `x & y` for two values of the same
fixed-point type, and `-x` for checked signed negation. The checked operator reverts for the minimum `SD59x18` value, while `x.uncheckedUnary()`
wraps.

```solidity
// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19;

import { UD60x18, ud } from "@prb/math/src/UD60x18.sol";

function addRshiftEq() pure returns (bool result) {
    UD60x18 x = ud(1e18);
    UD60x18 y = ud(3e18);
    y = (y + x).rshift(2);
    result = x == y;
}
```

### ✅ Assertions

The package includes typed Foundry assertions under `test/utils`. Install [forge-std](https://github.com/foundry-rs/forge-std) in the consumer project
and ensure `forge-std/` resolves to its package root.

```solidity
// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19;

import { UD60x18, ud } from "@prb/math/src/UD60x18.sol";
import { PRBMathAssertions } from "@prb/math/test/utils/Assertions.sol";
import { Test } from "forge-std/src/Test.sol";

contract MyTest is Test, PRBMathAssertions {
    function testAdd() external pure {
        assertEq(ud(1e18).add(ud(2e18)), ud(3e18));
    }
}
```

## ⚡ Historical Gas Estimates

These estimates describe the releases listed below. See [discussion #134](https://github.com/PaulRBerg/prb-math/discussions/134) for context on
generating gas reports for PRBMath.

### PRBMath

Estimates based on the [v2.0.1 release](https://github.com/PaulRBerg/prb-math/releases/tag/v2.0.1) (2021) and the
[v3.0.0 release](https://github.com/PaulRBerg/prb-math/releases/tag/v3.0.0) (2022).

| SD59x18 | Min | Max   | Avg  |     | UD60x18 | Min  | Max   | Avg  |
| ------- | --- | ----- | ---- | --- | ------- | ---- | ----- | ---- |
| abs     | 68  | 72    | 70   |     | n/a     | n/a  | n/a   | n/a  |
| avg     | 95  | 105   | 100  |     | avg     | 57   | 57    | 57   |
| ceil    | 82  | 117   | 101  |     | ceil    | 78   | 78    | 78   |
| div     | 431 | 483   | 451  |     | div     | 205  | 205   | 205  |
| exp     | 38  | 2797  | 2263 |     | exp     | 1874 | 2742  | 2244 |
| exp2    | 63  | 2678  | 2104 |     | exp2    | 1784 | 2652  | 2156 |
| floor   | 82  | 117   | 101  |     | floor   | 43   | 43    | 43   |
| frac    | 23  | 23    | 23   |     | frac    | 23   | 23    | 23   |
| gm      | 26  | 892   | 690  |     | gm      | 26   | 893   | 691  |
| inv     | 40  | 40    | 40   |     | inv     | 40   | 40    | 40   |
| ln      | 463 | 7306  | 4724 |     | ln      | 419  | 6902  | 3814 |
| log10   | 104 | 9074  | 4337 |     | log10   | 503  | 8695  | 4571 |
| log2    | 377 | 7241  | 4243 |     | log2    | 330  | 6825  | 3426 |
| mul     | 455 | 463   | 459  |     | mul     | 219  | 275   | 247  |
| pow     | 64  | 11338 | 8518 |     | pow     | 64   | 10637 | 6635 |
| powu    | 293 | 24745 | 5681 |     | powu    | 83   | 24535 | 5471 |
| sqrt    | 140 | 839   | 716  |     | sqrt    | 114  | 846   | 710  |

### ABDKMath64x64

Estimates for the [ABDKMath64x64](https://github.com/abdk-consulting/abdk-libraries-solidity) v3.0 release, from
[`abdk-gas-estimations`](https://github.com/PaulRBerg/abdk-gas-estimations).

| Method | Min  | Max  | Avg  |
| ------ | ---- | ---- | ---- |
| abs    | 88   | 92   | 90   |
| avg    | 41   | 41   | 41   |
| div    | 168  | 168  | 168  |
| exp    | 77   | 3780 | 2687 |
| exp2   | 77   | 3600 | 2746 |
| gavg   | 166  | 875  | 719  |
| inv    | 157  | 157  | 157  |
| ln     | 7074 | 7164 | 7126 |
| log2   | 6972 | 7062 | 7024 |
| mul    | 111  | 111  | 111  |
| pow    | 303  | 4740 | 1792 |
| sqrt   | 129  | 809  | 699  |

## 🤝 Contributing

Open an [issue](https://github.com/PaulRBerg/prb-math/issues/new), start a [discussion](https://github.com/PaulRBerg/prb-math/discussions/new), or
submit a pull request. See [AGENTS.md](./AGENTS.md) for development commands and conventions.

Development requires [Git](https://git-scm.com/downloads), [Foundry][foundry], [Node.js](https://nodejs.org/en/download/), [Bun](https://bun.sh), and
[Just](https://github.com/casey/just). For VS Code, optional extensions include
[Solidity](https://marketplace.visualstudio.com/items?itemName=NomicFoundation.hardhat-solidity) and
[Tree Language](https://marketplace.visualstudio.com/items?itemName=CTC.vscode-tree-extension).

### Echidna verification

With `echidna` on your `PATH`, run `bun install` and then `just verify` or `bun scripts/verify.js`. Forge compiles the fuzz tests once. Echidna checks
each property separately. Pass a substring of the file path or test name to select a subset.

```sh
just verify test/fuzz/casting/Uint128.t.sol
just verify test_Div_ResultMin_AllInputs
ECHIDNA_TIMEOUT=60 just verify testFuzz_Log10_DivisionOracle
```

Each property gets 30 seconds by default. The runner sets `GHCRTS="-N1 -M2G"` unless you supply your own value. This limits Echidna's heap to 2 GiB.
The solver uses additional memory. The command exits unsuccessfully if the filter matches nothing or any selected property lacks a proof.

## 🔒 Security

Report security issues privately via [Telegram](https://t.me/PaulRBerg). See [SECURITY.md](./SECURITY.md) for the Cantina and Certora reviews and
their scope.

### ⚠️ Caveat Emptor

This is experimental software and is provided on an "as is" and "as available" basis. I do not give any warranties and will not be liable for any
loss, direct or indirect through continued use of this codebase.

## 🙏 Acknowledgments

- Mikhail Vladimirov for the insights he shared in the [Math in Solidity](https://medium.com/coinmonks/math-in-solidity-part-1-numbers-384c8377f26d)
  article series.
- Remco Bloemen for his work on [overflow-safe multiplication and division](https://xn--2-umb.com/21/muldiv/), and for responding to the questions I
  asked him while developing the library.
- Everyone who has contributed a PR to this repository.

<h2>
  <img src="./assets/op.png"
       alt="Optimism logo"
       width="23" />
  Retro Funding
</h2>

[Optimism](https://optimism.io) funded development of PRBMath through its
[Retro Funding](https://atlas.optimism.io/project/0x7e917a2d0718401c9fe2a82f43ea558f5128f251b1e658c76dc7ff9a5e9fd993) program.

## 📄 License

This project is licensed under the [MIT License](./LICENSE.md).
