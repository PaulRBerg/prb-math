// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { ud } from "src/ud60x18/Casting.sol";
import { E, MAX_UD60x18, MAX_WHOLE_UD60x18, PI, UNIT } from "src/ud60x18/Constants.sol";
import { PRBMath_UD60x18_Log_InputTooSmall } from "src/ud60x18/Errors.sol";
import { log10 } from "src/ud60x18/Math.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Log10_Unit_Test is UD60x18_Unit_Test {
    function test_RevertWhen_LtUnit() external {
        UD60x18 x = UNIT - ud(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Log_InputTooSmall.selector, x));
        log10(x);
    }

    function test_Log10_NotPowerOfTen() external pure {
        assertEq(log10(ud(1.00000000000001e18)), 0.000000000000004341e18);
        assertEq(log10(E), 0.434294481903251823e18);
        assertEq(log10(PI), 0.497149872694133849e18);
        assertEq(log10(ud(4e18)), 0.60205999132796239e18);
        assertEq(log10(ud(16e18)), 1_204119982655924781);
        assertEq(log10(ud(32e18)), 1_505149978319905976);
        assertEq(log10(ud(42.12e18)), 1_624488362513448905);
        assertEq(log10(ud(1010.892143e18)), 3_004704821071980110);
        assertEq(log10(ud(440934.1881e18)), 5_644373773418177966);
        assertEq(log10(ud(1000000000000000000.000000000001e18)), 18e18);
        assertEq(log10(MAX_WHOLE_UD60x18), 59_063678889979185987);
        assertEq(log10(MAX_UD60x18), 59_063678889979185987);
    }

    function test_Log10_AllPowersOfTenAndNeighbors() external pure {
        uint256 power = 1e18;
        for (uint256 exponent = 0; exponent <= 59; ++exponent) {
            uint256 expected = exponent * 1e18;
            assertEq(log10(ud(power)), ud(expected), "exact power");
            uint256 above = log10(ud(power + 1)).unwrap();
            assertGe(above, expected, "above power lower bound");
            assertLe(above, expected + 1e18, "above power upper bound");
            if (power > 1e18) {
                uint256 below = log10(ud(power - 1)).unwrap();
                assertLe(below, expected, "below power upper bound");
                assertGe(below, expected - 1e18, "below power lower bound");
            }
            if (exponent < 59) {
                power *= 10;
            }
        }
    }

    function test_Log10_AboveTen() external pure {
        assertEq(log10(ud(10e18 + 1)), ud(1e18));
    }

    function test_Log10_MaxValueDecade() external pure {
        uint256 actual = log10(MAX_UD60x18).unwrap();
        assertGe(actual, 59e18);
        assertLe(actual, 60e18);
    }
}
