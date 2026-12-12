// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { MAX_SD59x18, MAX_WHOLE_SD59x18, MIN_SD59x18, MIN_WHOLE_SD59x18, PI, ZERO } from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Abs_MinSD59x18 } from "src/sd59x18/Errors.sol";
import { abs } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Abs_Unit_Test is SD59x18_Unit_Test {
    function test_Abs_Zero() external pure {
        assertEq(abs(ZERO), ZERO);
    }

    function test_RevertWhen_MinSD59x18() external {
        SD59x18 x = MIN_SD59x18;
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Abs_MinSD59x18.selector));
        abs(x);
    }

    function test_Abs_Negative() external pure {
        assertEq(abs(MIN_SD59x18 + sd(1)), MAX_SD59x18);
        assertEq(abs(MIN_WHOLE_SD59x18), MAX_WHOLE_SD59x18);
        assertEq(abs(sd(-1e24)), 1e24);
        assertEq(abs(sd(-4.2e18)), 4.2e18);
        assertEq(abs(NEGATIVE_PI), PI);
        assertEq(abs(sd(-2e18)), 2e18);
        assertEq(abs(sd(-1.125e18)), 1.125e18);
        assertEq(abs(sd(-1e18)), 1e18);
        assertEq(abs(sd(-0.5e18)), 0.5e18);
        assertEq(abs(sd(-0.1e18)), 0.1e18);
    }

    function test_Abs_Positive() external pure {
        assertEq(abs(sd(0.1e18)), 0.1e18);
        assertEq(abs(sd(0.5e18)), 0.5e18);
        assertEq(abs(sd(1e18)), 1e18);
        assertEq(abs(sd(1.125e18)), 1.125e18);
        assertEq(abs(sd(2e18)), 2e18);
        assertEq(abs(PI), PI);
        assertEq(abs(sd(4.2e18)), 4.2e18);
        assertEq(abs(sd(1e24)), 1e24);
        assertEq(abs(MAX_WHOLE_SD59x18), MAX_WHOLE_SD59x18);
        assertEq(abs(MAX_SD59x18), MAX_SD59x18);
    }
}
