// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { MAX_SD59x18, MAX_WHOLE_SD59x18, MIN_WHOLE_SD59x18, PI, ZERO } from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Floor_Underflow } from "src/sd59x18/Errors.sol";
import { floor } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Floor_Unit_Test is SD59x18_Unit_Test {
    function test_Floor_Zero() external pure {
        assertEq(floor(ZERO), ZERO);
    }

    function test_RevertWhen_Negative_LtMinPermitted() external {
        SD59x18 x = MIN_WHOLE_SD59x18 - sd(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Floor_Underflow.selector, x));
        floor(x);
    }

    function test_Floor_Negative_GteMinPermitted() external pure {
        assertEq(floor(MIN_WHOLE_SD59x18), MIN_WHOLE_SD59x18);
        assertEq(floor(sd(-1e24)), -1e24);
        assertEq(floor(sd(-4.2e18)), -5e18);
        assertEq(floor(sd(-2e18)), -2e18);
        assertEq(floor(sd(-1.125e18)), -2e18);
        assertEq(floor(sd(-1e18)), -1e18);
        assertEq(floor(sd(-0.5e18)), -1e18);
        assertEq(floor(sd(-0.1e18)), -1e18);
    }

    function test_Floor_Positive() external pure {
        assertEq(floor(sd(0.1e18)), 0);
        assertEq(floor(sd(0.5e18)), 0);
        assertEq(floor(sd(1e18)), 1e18);
        assertEq(floor(sd(1.125e18)), 1e18);
        assertEq(floor(sd(2e18)), 2e18);
        assertEq(floor(PI), 3e18);
        assertEq(floor(sd(4.2e18)), 4e18);
        assertEq(floor(sd(1e24)), 1e24);
        assertEq(floor(MAX_WHOLE_SD59x18), MAX_WHOLE_SD59x18);
        assertEq(floor(MAX_SD59x18), MAX_WHOLE_SD59x18);
    }
}
