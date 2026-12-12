// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { stdError } from "forge-std/src/StdError.sol";

import { sd } from "src/sd59x18/Casting.sol";
import { MAX_SD59x18, MAX_WHOLE_SD59x18, MIN_SD59x18, MIN_WHOLE_SD59x18, PI, ZERO } from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Div_InputTooSmall, PRBMath_SD59x18_Div_Overflow } from "src/sd59x18/Errors.sol";
import { div } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Div_Unit_Test is SD59x18_Unit_Test {
    function test_Div_ResultMinSD59x18() external pure {
        SD59x18 x = sd(MIN_INT256 / 2);
        SD59x18 y = sd(0.5e18);
        assertDiv(x, y, MIN_SD59x18);
        assertDiv(-x, -y, MIN_SD59x18);
    }

    function test_RevertWhen_Div_ResultMaxPlusOne_Function() external {
        SD59x18 x = sd(-(MIN_INT256 / 2));
        SD59x18 y = sd(0.5e18);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Div_Overflow.selector, x, y));
        div(x, y);
    }

    function test_RevertWhen_Div_ResultMaxPlusOne_Operator() external {
        SD59x18 x = sd(MIN_INT256 / 2);
        SD59x18 y = sd(-0.5e18);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Div_Overflow.selector, x, y));
        x / y;
    }

    function test_RevertWhen_Div_ResultBelowMin_Function() external {
        SD59x18 x = sd(MIN_INT256 / 2 - 1);
        SD59x18 y = sd(0.5e18);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Div_Overflow.selector, x, y));
        div(x, y);
    }

    function test_RevertWhen_Div_ResultBelowMin_Operator() external {
        SD59x18 x = sd(-(MIN_INT256 / 2 - 1));
        SD59x18 y = sd(-0.5e18);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Div_Overflow.selector, x, y));
        x / y;
    }

    function test_RevertWhen_DenominatorZero_Function() external {
        SD59x18 x = sd(1e18);
        SD59x18 y = ZERO;
        vm.expectRevert(stdError.divisionError);
        div(x, y);
    }

    function test_RevertWhen_DenominatorZero_MaxNumerator_Function() external {
        vm.expectRevert(stdError.divisionError);
        div(MAX_SD59x18, ZERO);
    }

    function test_RevertWhen_DenominatorZero_NegativeMaxNumerator_Function() external {
        vm.expectRevert(stdError.divisionError);
        div(-MAX_SD59x18, ZERO);
    }

    function test_RevertWhen_DenominatorZero_Operator() external {
        SD59x18 x = sd(1e18);
        SD59x18 y = ZERO;
        vm.expectRevert(stdError.divisionError);
        x / y;
    }

    function test_RevertWhen_DenominatorZero_MaxNumerator_Operator() external {
        vm.expectRevert(stdError.divisionError);
        MAX_SD59x18 / ZERO;
    }

    function test_RevertWhen_DenominatorZero_NegativeMaxNumerator_Operator() external {
        vm.expectRevert(stdError.divisionError);
        -MAX_SD59x18 / ZERO;
    }

    function test_RevertWhen_Div_MinNumeratorAndDenominatorZero_Function() external {
        vm.expectRevert(PRBMath_SD59x18_Div_InputTooSmall.selector);
        div(MIN_SD59x18, ZERO);
    }

    function test_RevertWhen_Div_MinNumeratorAndDenominatorZero_Operator() external {
        vm.expectRevert(PRBMath_SD59x18_Div_InputTooSmall.selector);
        MIN_SD59x18 / ZERO;
    }

    function test_RevertWhen_DenominatorMinSD59x18_Function() external {
        SD59x18 x = sd(1e18);
        SD59x18 y = MIN_SD59x18;
        vm.expectRevert(PRBMath_SD59x18_Div_InputTooSmall.selector);
        div(x, y);
    }

    function test_RevertWhen_DenominatorMinSD59x18_Operator() external {
        SD59x18 x = sd(1e18);
        SD59x18 y = MIN_SD59x18;
        vm.expectRevert(PRBMath_SD59x18_Div_InputTooSmall.selector);
        x / y;
    }

    function test_Div_NumeratorZero() external pure {
        assertDiv(sd(0), NEGATIVE_PI, sd(0));
        assertDiv(sd(0), sd(-1e24), sd(0));
        assertDiv(sd(0), sd(-1e18), sd(0));
        assertDiv(sd(0), sd(-1), sd(0));
        assertDiv(sd(0), sd(1), sd(0));
        assertDiv(sd(0), sd(1e18), sd(0));
        assertDiv(sd(0), PI, sd(0));
        assertDiv(sd(0), sd(1e24), sd(0));
    }

    function test_RevertWhen_NumeratorMinSD59x18_Function() external {
        SD59x18 x = MIN_SD59x18;
        SD59x18 y = sd(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Div_InputTooSmall.selector));
        div(x, y);
    }

    function test_RevertWhen_NumeratorMinSD59x18_Operator() external {
        SD59x18 x = MIN_SD59x18;
        SD59x18 y = sd(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Div_InputTooSmall.selector));
        x / y;
    }

    function test_RevertWhen_ResultOverflowSD59x18_Function() external {
        SD59x18 x = MIN_SCALED_SD59x18 - sd(1);
        SD59x18 y = sd(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Div_Overflow.selector, x, y));
        div(x, y);
    }

    function test_RevertWhen_ResultOverflowSD59x18_Operator() external {
        SD59x18 x = MIN_SCALED_SD59x18 - sd(1);
        SD59x18 y = sd(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Div_Overflow.selector, x, y));
        x / y;
    }

    function test_Div_NumeratorDenominatorSameSign() external pure {
        assertDiv(MIN_SCALED_SD59x18, sd(-1), MAX_WHOLE_SD59x18);
        assertDiv(sd(-1e24), sd(-1e18), sd(1e24));
        assertDiv(sd(-2503e18), sd(-918882.11e18), sd(0.002723962054283546e18));
        assertDiv(sd(-772.05e18), sd(-199.98e18), sd(3_860636063606360636));
        assertDiv(sd(-100.135e18), sd(-100.134e18), sd(1_000009986617931971));
        assertDiv(sd(-22e18), sd(-7e18), sd(3_142857142857142857));
        assertDiv(sd(-4e18), sd(-2e18), sd(2e18));
        assertDiv(sd(-2e18), sd(-5e18), sd(0.4e18));
        assertDiv(sd(-2e18), sd(-2e18), sd(1e18));
        assertDiv(sd(-0.1e18), sd(-0.01e18), sd(1e19));
        assertDiv(sd(-0.05e18), sd(-0.02e18), sd(2.5e18));
        assertDiv(sd(-1e13), sd(-0.00002e18), sd(0.5e18));
        assertDiv(sd(-1e13), sd(-1e13), sd(1e18));
        assertDiv(sd(-1), sd(-1e18), sd(1));
        assertDiv(sd(-1), sd(-1e18 - 1), sd(0));
        assertDiv(sd(-1), MIN_SD59x18 + sd(1), sd(0));
        assertDiv(sd(1), MAX_SD59x18, sd(0));
        assertDiv(sd(1), sd(1e18 + 1), sd(0));
        assertDiv(sd(1), sd(1e18), sd(1));
        assertDiv(sd(1e13), sd(1e13), sd(1e18));
        assertDiv(sd(1e13), sd(0.00002e18), sd(0.5e18));
        assertDiv(sd(0.05e18), sd(0.02e18), sd(2.5e18));
        assertDiv(sd(0.1e18), sd(0.01e18), sd(10e18));
        assertDiv(sd(2e18), sd(2e18), sd(1e18));
        assertDiv(sd(2e18), sd(5e18), sd(0.4e18));
        assertDiv(sd(4e18), sd(2e18), sd(2e18));
        assertDiv(sd(22e18), sd(7e18), sd(3_142857142857142857));
        assertDiv(sd(100.135e18), sd(100.134e18), sd(1_000009986617931971));
        assertDiv(sd(772.05e18), sd(199.98e18), sd(3_860636063606360636));
        assertDiv(sd(2503e18), sd(918882.11e18), sd(0.002723962054283546e18));
        assertDiv(sd(1e24), sd(1e18), sd(1e24));
        assertDiv(MAX_SCALED_SD59x18, sd(1), MAX_WHOLE_SD59x18);
    }

    function test_Div_NumeratorDenominatorDifferentSign() external pure {
        assertDiv(MIN_SCALED_SD59x18, sd(1), MIN_WHOLE_SD59x18);
        assertDiv(sd(-1e24), sd(1e18), sd(-1e24));
        assertDiv(sd(-2503e18), sd(918882.11e18), sd(-0.002723962054283546e18));
        assertDiv(sd(-772.05e18), sd(199.98e18), sd(-3_860636063606360636));
        assertDiv(sd(-100.135e18), sd(100.134e18), sd(-1_000009986617931971));
        assertDiv(sd(-22e18), sd(7e18), sd(-3_142857142857142857));
        assertDiv(sd(-4e18), sd(2e18), sd(-2e18));
        assertDiv(sd(-2e18), sd(5e18), sd(-0.4e18));
        assertDiv(sd(-2e18), sd(2e18), sd(-1e18));
        assertDiv(sd(-0.1e18), sd(0.01e18), sd(-1e19));
        assertDiv(sd(-0.05e18), sd(0.02e18), sd(-2.5e18));
        assertDiv(sd(-1e13), sd(2e13), sd(-0.5e18));
        assertDiv(sd(-1e13), sd(1e13), sd(-1e18));
        assertDiv(sd(-1), sd(1e18), sd(-1));
        assertDiv(sd(-1), sd(1e18 + 1), sd(0));
        assertDiv(sd(-1), MAX_SD59x18, sd(0));
        assertDiv(sd(1), MIN_SD59x18 + sd(1), sd(0));
        assertDiv(sd(1), sd(-1e18 - 1), sd(0));
        assertDiv(sd(1), sd(-1e18), sd(-1));
        assertDiv(sd(1e13), sd(-1e13), sd(-1e18));
        assertDiv(sd(1e13), sd(-2e13), sd(-0.5e18));
        assertDiv(sd(0.05e18), sd(-0.02e18), sd(-2.5e18));
        assertDiv(sd(0.1e18), sd(-0.01e18), sd(-10e18));
        assertDiv(sd(2e18), sd(-2e18), sd(-1e18));
        assertDiv(sd(2e18), sd(-5e18), sd(-0.4e18));
        assertDiv(sd(4e18), sd(-2e18), sd(-2e18));
        assertDiv(sd(22e18), sd(-7e18), sd(-3_142857142857142857));
        assertDiv(sd(100.135e18), sd(-100.134e18), sd(-1_000009986617931971));
        assertDiv(sd(772.05e18), sd(-199.98e18), sd(-3_860636063606360636));
        assertDiv(sd(2503e18), sd(-918882.11e18), sd(-0.002723962054283546e18));
        assertDiv(sd(1e24), sd(-1e18), sd(-1e24));
    }

    function assertDiv(SD59x18 x, SD59x18 y, SD59x18 expected) internal pure {
        assertEq(div(x, y), expected, "div function");
        assertEq(x / y, expected, "/ operator");
    }
}
