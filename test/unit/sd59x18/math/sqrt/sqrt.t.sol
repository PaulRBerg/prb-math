// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { E, PI, ZERO } from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Sqrt_NegativeInput, PRBMath_SD59x18_Sqrt_Overflow } from "src/sd59x18/Errors.sol";
import { sqrt } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Sqrt_Unit_Test is SD59x18_Unit_Test {
    function test_Sqrt_Zero() external pure {
        assertEq(sqrt(ZERO), ZERO);
    }

    function test_RevertWhen_Negative() external {
        SD59x18 x = sd(-1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Sqrt_NegativeInput.selector, x));
        sqrt(x);
    }

    function test_RevertWhen_GtMaxPermitted() external {
        SD59x18 x = MAX_SCALED_SD59x18 + sd(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Sqrt_Overflow.selector, x));
        sqrt(x);
    }

    function test_Sqrt() external pure {
        assertEq(sqrt(sd(1)), 0.000000001e18);
        assertEq(sqrt(sd(0.000000000000001e18)), 0.000000031622776601e18);
        assertEq(sqrt(sd(1e18)), 1e18);
        assertEq(sqrt(sd(2e18)), 1_414213562373095048);
        assertEq(sqrt(E), 1_648721270700128146);
        assertEq(sqrt(sd(3e18)), 1_732050807568877293);
        assertEq(sqrt(PI), 1_772453850905516027);
        assertEq(sqrt(sd(4e18)), 2e18);
        assertEq(sqrt(sd(16e18)), 4e18);
        assertEq(sqrt(sd(1e35)), 316227766_016837933199889354);
        assertEq(sqrt(sd(12489131238983290393813_123784889921092801)), 111754781727_598977910452220959);
        assertEq(sqrt(sd(1889920002192904839344128288891377_732371920009212883)), 43473210166640613973238162807779776);
        assertEq(sqrt(sd(1e58)), 1e38);
        assertEq(sqrt(sd(5e58)), 223606797749978969640_917366873127623544);
        assertEq(sqrt(MAX_SCALED_SD59x18), 240615969168004511545_033772477625056927);
    }
}
