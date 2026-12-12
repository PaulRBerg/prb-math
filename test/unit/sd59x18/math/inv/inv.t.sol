// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { stdError } from "forge-std/src/StdError.sol";

import { sd } from "src/sd59x18/Casting.sol";
import { MAX_SD59x18, MAX_WHOLE_SD59x18, MIN_SD59x18, MIN_WHOLE_SD59x18, PI, ZERO } from "src/sd59x18/Constants.sol";
import { inv } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Inv_Unit_Test is SD59x18_Unit_Test {
    function test_RevertWhen_Zero() external {
        SD59x18 x = ZERO;
        vm.expectRevert(stdError.divisionError);
        inv(x);
    }

    function test_Inv_Negative() external pure {
        assertEq(inv(MIN_SD59x18), 0);
        assertEq(inv(MIN_WHOLE_SD59x18), 0);
        assertEq(inv(sd(-1e36 - 1)), 0);
        assertEq(inv(sd(-1e36)), -1);
        assertEq(inv(sd(-2503e18)), -0.000399520575309628e18);
        assertEq(inv(sd(-772.05e18)), -0.001295252898128359e18);
        assertEq(inv(sd(-100.135e18)), -0.00998651820042942e18);
        assertEq(inv(sd(-22e18)), -0.045454545454545454e18);
        assertEq(inv(sd(-4e18)), -0.25e18);
        assertEq(inv(NEGATIVE_PI), -0.318309886183790671e18);
        assertEq(inv(sd(-2e18)), -0.5e18);
        assertEq(inv(sd(-1e18)), -1e18);
        assertEq(inv(sd(-0.1e18)), -10e18);
        assertEq(inv(sd(-0.05e18)), -20e18);
        assertEq(inv(sd(-0.00001e18)), -100_000e18);
        assertEq(inv(sd(-1)), -1e36);
    }

    function test_Inv_Positive() external pure {
        assertEq(inv(sd(1)), 1e36);
        assertEq(inv(sd(0.00001e18)), 100_000e18);
        assertEq(inv(sd(0.05e18)), 20e18);
        assertEq(inv(sd(0.1e18)), 10e18);
        assertEq(inv(sd(1e18)), 1e18);
        assertEq(inv(sd(2e18)), 0.5e18);
        assertEq(inv(PI), 0.318309886183790671e18);
        assertEq(inv(sd(4e18)), 0.25e18);
        assertEq(inv(sd(22e18)), 0.045454545454545454e18);
        assertEq(inv(sd(100.135e18)), 0.00998651820042942e18);
        assertEq(inv(sd(772.05e18)), 0.001295252898128359e18);
        assertEq(inv(sd(2503e18)), 0.000399520575309628e18);
        assertEq(inv(sd(1e36)), 1);
        assertEq(inv(sd(1e36 + 1)), 0);
        assertEq(inv(MAX_WHOLE_SD59x18), 0);
        assertEq(inv(MAX_SD59x18), 0);
    }
}
