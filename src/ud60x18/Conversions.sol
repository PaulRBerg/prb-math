// SPDX-License-Identifier: MIT
pragma solidity >=0.8.19;

import { uMAX_UD60x18, uUNIT, ZERO } from "./Constants.sol";
import { PRBMath_UD60x18_Convert_Overflow } from "./Errors.sol";
import { UD60x18 } from "./ValueType.sol";

/// @notice Converts a UD60x18 number to a simple integer by dividing it by `UNIT`.
/// @dev The result is rounded toward zero.
/// @param x The UD60x18 number to convert.
/// @return result The same number in basic integer form.
function convert(UD60x18 x) pure returns (uint256 result) {
    result = UD60x18.unwrap(x) / uUNIT;
}

/// @notice Converts a simple integer to UD60x18 by multiplying it by `UNIT`.
///
/// @dev Requirements:
/// - x ≤ MAX_UD60x18 / UNIT
///
/// @param x The basic integer to convert.
/// @return result The same number converted to UD60x18.
function convert(uint256 x) pure returns (UD60x18 result) {
    if (x > uMAX_UD60x18 / uUNIT) {
        revert PRBMath_UD60x18_Convert_Overflow(x);
    }
    unchecked {
        result = UD60x18.wrap(x * uUNIT);
    }
}

/// @notice Converts a UD60x18 number to an unsigned integer with the given number of decimals.
/// @dev Rounds toward zero when reducing precision. Reverts if the result exceeds uint256.
/// @param x The UD60x18 number to convert.
/// @param decimals The number of decimals in the output.
/// @return result The scaled integer.
function convert(UD60x18 x, uint8 decimals) pure returns (uint256 result) {
    uint256 xUint = UD60x18.unwrap(x);
    if (decimals == 18 || xUint == 0) {
        return xUint;
    }
    if (decimals < 18) {
        return xUint / 10 ** (18 - decimals);
    }

    // 10^77 is the largest power of ten that fits in uint256.
    if (decimals > 95) {
        revert PRBMath_UD60x18_Convert_Overflow(xUint);
    }
    uint256 factor = 10 ** (decimals - 18);
    if (xUint > uMAX_UD60x18 / factor) {
        revert PRBMath_UD60x18_Convert_Overflow(xUint);
    }
    unchecked {
        result = xUint * factor;
    }
}

/// @notice Converts an unsigned integer with the given number of decimals to UD60x18.
/// @dev Rounds toward zero when reducing precision. Reverts if the result exceeds MAX_UD60x18.
/// @param x The scaled integer to convert.
/// @param decimals The number of decimals in the input.
/// @return result The converted UD60x18 number.
function convert(uint256 x, uint8 decimals) pure returns (UD60x18 result) {
    if (decimals == 18) {
        return UD60x18.wrap(x);
    }
    if (decimals > 18) {
        // Beyond 95 decimals the divisor exceeds every possible input.
        return decimals > 95 ? ZERO : UD60x18.wrap(x / 10 ** (decimals - 18));
    }

    uint256 factor = 10 ** (18 - decimals);
    if (x > uMAX_UD60x18 / factor) {
        revert PRBMath_UD60x18_Convert_Overflow(x);
    }
    unchecked {
        result = UD60x18.wrap(x * factor);
    }
}
