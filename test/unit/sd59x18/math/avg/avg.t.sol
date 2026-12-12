// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { MAX_SD59x18, MAX_WHOLE_SD59x18, MIN_SD59x18, MIN_WHOLE_SD59x18, ZERO } from "src/sd59x18/Constants.sol";
import { avg } from "src/sd59x18/Math.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Avg_Unit_Test is SD59x18_Unit_Test {
    function test_Avg_BothOperandsZero() external pure {
        assertEq(avg(ZERO, ZERO), ZERO);
    }

    function test_Avg_OnlyOneOperandZero() external pure {
        assertEq(avg(sd(-3e18), sd(0)), -1.5e18);
        assertEq(avg(sd(0), sd(-3e18)), -1.5e18);
        assertEq(avg(sd(0), sd(3e18)), 1.5e18);
        assertEq(avg(sd(3e18), sd(0)), 1.5e18);
    }

    function test_Avg_OneOperandNegativeTheOtherPositive() external pure {
        assertEq(avg(MIN_SD59x18, MAX_SD59x18), 0);
        assertEq(avg(MIN_WHOLE_SD59x18, MAX_WHOLE_SD59x18), 0);
        assertEq(avg(sd(-2), sd(4)), 1);
        assertEq(avg(sd(-1), sd(3)), 1);
        assertEq(avg(sd(-1), sd(2)), 0);
    }

    function test_Avg_BothOperandsNegative() external pure {
        assertEq(
            avg(MIN_WHOLE_SD59x18, MIN_SD59x18), -57896044618658097711785492504343953926634992332820282019728_396001978282409984
        );
        assertEq(avg(sd(-4e18), sd(-2e18)), -3e18);
        assertEq(avg(sd(-2e18), sd(-2e18)), -2e18);
        assertEq(avg(sd(-2), sd(-4)), -3);
        assertEq(avg(sd(-1), sd(-3)), -2);
        assertEq(avg(sd(-1), sd(-2)), -1);
    }

    function test_Avg_BothOperandsEven() external pure {
        assertEq(avg(sd(2), sd(4)), 3);
        assertEq(avg(sd(2e18), sd(2e18)), 2e18);
        assertEq(avg(sd(4e18), sd(8e18)), 6e18);
        assertEq(avg(sd(99e18), sd(200e18)), 149.5e18);
        assertEq(avg(sd(100e18), sd(200e18)), 150e18);
        assertEq(avg(sd(1e24), sd(1e25)), 5.5e24);
    }

    function test_Avg_BothOperandsOdd() external pure {
        assertEq(avg(sd(1), sd(3)), 2);
        assertEq(avg(sd(1e18 + 1), sd(1e18 + 1)), 1e18 + 1);
        assertEq(avg(sd(3e18 + 1), sd(7e18 + 1)), 5e18 + 1);
        assertEq(avg(sd(99e18 + 1), sd(199e18 + 1)), 149e18 + 1);
        assertEq(avg(sd(1e24 + 1), sd(1e25 + 1)), 5.5e24 + 1);
        assertEq(avg(MAX_SD59x18, MAX_SD59x18), MAX_SD59x18);
    }

    function test_Avg_OneOperandEvenTheOtherOdd() external pure {
        assertEq(avg(sd(1), sd(2)), 1);
        assertEq(avg(sd(1e18 + 1), sd(2e18)), 1.5e18);
        assertEq(avg(sd(3e18 + 1), sd(8e18)), 5.5e18);
        assertEq(avg(sd(99e18 + 1), sd(200e18)), 149.5e18);
        assertEq(avg(sd(1e24 + 1), sd(1e25 + 1e18)), 5.5e24 + 0.5e18);
        assertEq(
            avg(MAX_SD59x18, MAX_WHOLE_SD59x18), 57896044618658097711785492504343953926634992332820282019728_396001978282409983
        );
    }
}
