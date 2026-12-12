// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { E, MAX_SD59x18, MAX_WHOLE_SD59x18, PI, ZERO } from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Log_InputTooSmall } from "src/sd59x18/Errors.sol";
import { log2 } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Log2_Unit_Test is SD59x18_Unit_Test {
    function test_RevertWhen_Zero() external {
        SD59x18 x = ZERO;
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Log_InputTooSmall.selector, x));
        log2(x);
    }

    function test_RevertWhen_Negative() external {
        SD59x18 x = sd(-1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Log_InputTooSmall.selector, x));
        log2(x);
    }

    function test_Log2_PowerOfTwo() external pure {
        assertEq(log2(sd(0.0625e18)), -4e18);
        assertEq(log2(sd(0.125e18)), -3e18);
        assertEq(log2(sd(0.25e18)), -2e18);
        assertEq(log2(sd(0.5e18)), -1e18);
        assertEq(log2(sd(1e18)), 0);
        assertEq(log2(sd(2e18)), 1e18);
        assertEq(log2(sd(4e18)), 2e18);
        assertEq(log2(sd(8e18)), 3e18);
        assertEq(log2(sd(16e18)), 4e18);
        assertEq(log2(sd(2 ** 195 * 1e18)), 195e18);
    }

    function test_Log2_NotPowerOfTwo() external pure {
        assertEq(log2(sd(0.0091e18)), -6_779917739350753112);
        assertEq(log2(sd(0.083e18)), -3_590744853315162277);
        assertEq(log2(sd(0.1e18)), -3_321928094887362334);
        assertEq(log2(sd(0.2e18)), -2_321928094887362334);
        assertEq(log2(sd(0.3e18)), -1_736965594166206154);
        assertEq(log2(sd(0.4e18)), -1_321928094887362334);
        assertEq(log2(sd(0.6e18)), -0.736965594166206154e18);
        assertEq(log2(sd(0.7e18)), -0.514573172829758229e18);
        assertEq(log2(sd(0.8e18)), -0.321928094887362334e18);
        assertEq(log2(sd(0.9e18)), -0.152003093445049973e18);
        assertEq(log2(sd(1.125e18)), 0.169925001442312346e18);
        assertEq(log2(E), 1_442695040888963394);
        assertEq(log2(PI), 1_651496129472318782);
        assertEq(log2(sd(1e24)), 19_931568569324174075);
        assertEq(log2(MAX_WHOLE_SD59x18), 195_205294292027477728);
        assertEq(log2(MAX_SD59x18), 195_205294292027477728);
    }
}
