// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { stdError } from "forge-std/src/StdError.sol";

import { mulDiv } from "src/Common.sol";

import { Base_Test } from "../../Base.t.sol";

contract Common_MulDiv_Fuzz_Test is Base_Test {
    function testFuzz_RevertWhen_MulDiv_DenominatorZero(uint256 x, uint256 y) external {
        vm.expectRevert(stdError.divisionError);
        mulDiv(x, y, 0);
    }

    function testFuzz_MulDiv_RoundsDownWithWideProduct(uint256 denominator, uint256 y) external pure {
        // Even the smallest product is 2^128 * 2^128, so all three calls need the 512-bit path.
        denominator = bound(denominator, 2 ** 128 + 1, type(uint256).max - 1);
        y = bound(y, 2 ** 128, denominator - 1);

        // Since 0 < y / denominator < 1 mathematically, the quotients straddle the integer y.
        assertEq(mulDiv(denominator - 1, y, denominator), y - 1, "just below y");
        assertEq(mulDiv(denominator, y, denominator), y, "exactly y");
        assertEq(mulDiv(denominator + 1, y, denominator), y, "just above y");
    }
}
