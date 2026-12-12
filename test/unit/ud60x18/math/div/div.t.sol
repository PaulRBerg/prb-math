// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { stdError } from "forge-std/src/StdError.sol";

import { PRBMath_MulDiv_Overflow } from "src/Common.sol";
import { ud } from "src/ud60x18/Casting.sol";
import { MAX_UD60x18, MAX_WHOLE_UD60x18, PI, uUNIT, ZERO } from "src/ud60x18/Constants.sol";
import { div } from "src/ud60x18/Math.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Div_Unit_Test is UD60x18_Unit_Test {
    function test_RevertWhen_DenominatorZero_Function() external {
        UD60x18 x = ud(1e18);
        UD60x18 y = ZERO;
        vm.expectRevert(stdError.divisionError);
        div(x, y);
    }

    function test_RevertWhen_DenominatorZero_MaxNumerator_Function() external {
        vm.expectRevert(stdError.divisionError);
        div(MAX_UD60x18, ZERO);
    }

    function test_RevertWhen_DenominatorZero_Operator() external {
        UD60x18 x = ud(1e18);
        UD60x18 y = ZERO;
        vm.expectRevert(stdError.divisionError);
        x / y;
    }

    function test_RevertWhen_DenominatorZero_MaxNumerator_Operator() external {
        vm.expectRevert(stdError.divisionError);
        MAX_UD60x18 / ZERO;
    }

    function test_Div_NumeratorZero() external pure {
        assertDiv(ud(0), ud(1), ud(0));
        assertDiv(ud(0), ud(1e18), ud(0));
        assertDiv(ud(0), PI, ud(0));
        assertDiv(ud(0), ud(1e24), ud(0));
    }

    function test_RevertWhen_ResultOverflowUD60x18_Function() external {
        UD60x18 x = MAX_SCALED_UD60x18 + ud(1);
        UD60x18 y = ud(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_MulDiv_Overflow.selector, x.unwrap(), uUNIT, y.unwrap()));
        div(x, y);
    }

    function test_RevertWhen_ResultOverflowUD60x18_Operator() external {
        UD60x18 x = MAX_SCALED_UD60x18 + ud(1);
        UD60x18 y = ud(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_MulDiv_Overflow.selector, x.unwrap(), uUNIT, y.unwrap()));
        x / y;
    }

    function test_Div() external pure {
        assertDiv(ud(1), MAX_UD60x18, ud(0));
        assertDiv(ud(1), ud(1e18 + 1), ud(0));
        assertDiv(ud(1), ud(1e18), ud(1));
        assertDiv(ud(1e13), ud(1e13), ud(1e18));
        assertDiv(ud(1e13), ud(0.00002e18), ud(0.5e18));
        assertDiv(ud(0.05e18), ud(0.02e18), ud(2.5e18));
        assertDiv(ud(0.1e18), ud(0.01e18), ud(10e18));
        assertDiv(ud(2e18), ud(2e18), ud(1e18));
        assertDiv(ud(2e18), ud(5e18), ud(0.4e18));
        assertDiv(ud(4e18), ud(2e18), ud(2e18));
        assertDiv(ud(22e18), ud(7e18), ud(3_142857142857142857));
        assertDiv(ud(100.135e18), ud(100.134e18), ud(1_000009986617931971));
        assertDiv(ud(772.05e18), ud(199.98e18), ud(3_860636063606360636));
        assertDiv(ud(2503e18), ud(918882.11e18), ud(0.002723962054283546e18));
        assertDiv(ud(1e24), ud(1e18), ud(1e24));
        assertDiv(MAX_SCALED_UD60x18, ud(1), MAX_WHOLE_UD60x18);
    }

    function assertDiv(UD60x18 x, UD60x18 y, UD60x18 expected) internal pure {
        assertEq(div(x, y), expected, "div function");
        assertEq(x / y, expected, "/ operator");
    }
}
