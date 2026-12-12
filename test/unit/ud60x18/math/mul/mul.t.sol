// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { PRBMath_MulDiv18_Overflow } from "src/Common.sol";
import { ud } from "src/ud60x18/Casting.sol";
import { E, MAX_UD60x18, MAX_WHOLE_UD60x18, PI } from "src/ud60x18/Constants.sol";
import { mul } from "src/ud60x18/Math.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Mul_Unit_Test is UD60x18_Unit_Test {
    function test_Mul_OneOperandZero() external pure {
        assertMul(ud(0), MAX_UD60x18, ud(0));
        assertMul(MAX_UD60x18, ud(0), ud(0));
    }

    function test_RevertWhen_ResultOverflowUD60x18_Function() external {
        UD60x18 x = SQRT_MAX_UD60x18 + ud(1);
        UD60x18 y = SQRT_MAX_UD60x18 + ud(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_MulDiv18_Overflow.selector, x.unwrap(), y.unwrap()));
        mul(x, y);
    }

    function test_RevertWhen_ResultOverflowUD60x18_Operator() external {
        UD60x18 x = SQRT_MAX_UD60x18 + ud(1);
        UD60x18 y = SQRT_MAX_UD60x18 + ud(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_MulDiv18_Overflow.selector, x.unwrap(), y.unwrap()));
        x * y;
    }

    function test_Mul() external pure {
        assertMul(ud(1), ud(1), ud(0));
        assertMul(ud(6), ud(0.1e18), ud(0));
        assertMul(ud(0.000000001e18), ud(0.000000001e18), ud(1));
        assertMul(ud(0.00001e18), ud(0.00001e18), ud(0.0000000001e18));
        assertMul(ud(0.001e18), ud(0.01e18), ud(0.00001e18));
        assertMul(ud(0.01e18), ud(0.05e18), ud(0.0005e18));
        assertMul(ud(1e18), ud(1e18), ud(1e18));
        assertMul(ud(2.098e18), ud(1.119e18), ud(2.347662e18));
        assertMul(PI, E, ud(8_539734222673567063));
        assertMul(ud(18.3e18), ud(12.04e18), ud(220.332e18));
        assertMul(ud(314.271e18), ud(188.19e18), ud(59_142.65949e18));
        assertMul(ud(9_817e18), ud(2_348e18), ud(23_050_316e18));
        assertMul(ud(12_983.989e18), ud(782.99e18), ud(1_016_6333.54711e18));
        assertMul(ud(1e24), ud(1e20), ud(1e26));
        assertMul(
            SQRT_MAX_UD60x18, SQRT_MAX_UD60x18, ud(115792089237316195423570985008687907853269984664959999305615_707080986380425072)
        );
        assertMul(MAX_WHOLE_UD60x18, ud(1), MAX_SCALED_UD60x18);
        assertMul(MAX_UD60x18 - ud(0.5e18), ud(1), MAX_SCALED_UD60x18);
    }

    function assertMul(UD60x18 x, UD60x18 y, UD60x18 expected) internal pure {
        assertEq(mul(x, y), expected, "mul function");
        assertEq(x * y, expected, "* operator");
    }
}
