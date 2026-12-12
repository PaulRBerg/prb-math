// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { PRBMath_MulDiv18_Overflow } from "src/Common.sol";
import { sd } from "src/sd59x18/Casting.sol";
import { E, MAX_SD59x18, MAX_WHOLE_SD59x18, MIN_SD59x18, MIN_WHOLE_SD59x18, PI } from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Mul_InputTooSmall, PRBMath_SD59x18_Mul_Overflow } from "src/sd59x18/Errors.sol";
import { mul } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Mul_Unit_Test is SD59x18_Unit_Test {
    function test_Mul_ResultMinSD59x18() external pure {
        SD59x18 x = sd(MIN_INT256 / 2);
        SD59x18 y = sd(2e18);
        assertMul(x, y, MIN_SD59x18);
        assertMul(-x, -y, MIN_SD59x18);
    }

    function test_RevertWhen_Mul_ResultMaxPlusOne_Function() external {
        SD59x18 x = sd(-(MIN_INT256 / 2));
        SD59x18 y = sd(2e18);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Mul_Overflow.selector, x, y));
        mul(x, y);
    }

    function test_RevertWhen_Mul_ResultMaxPlusOne_Operator() external {
        SD59x18 x = sd(MIN_INT256 / 2);
        SD59x18 y = sd(-2e18);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Mul_Overflow.selector, x, y));
        x * y;
    }

    function test_RevertWhen_Mul_ResultBelowMin_Function() external {
        SD59x18 x = sd(MIN_INT256 / 2 - 1);
        SD59x18 y = sd(2e18);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Mul_Overflow.selector, x, y));
        mul(x, y);
    }

    function test_RevertWhen_Mul_ResultBelowMin_Operator() external {
        SD59x18 x = sd(-(MIN_INT256 / 2 - 1));
        SD59x18 y = sd(-2e18);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Mul_Overflow.selector, x, y));
        x * y;
    }

    function test_Mul_OneOperandZero() external pure {
        assertMul(MIN_SD59x18 + sd(1), sd(0), sd(0));
        assertMul(sd(0), MIN_SD59x18 + sd(1), sd(0));
        assertMul(sd(0), MAX_SD59x18, sd(0));
        assertMul(MAX_SD59x18, sd(0), sd(0));
    }

    function test_RevertWhen_OneOperandMinSD59x18_Function() external {
        SD59x18 x = MIN_SD59x18;
        SD59x18 y = sd(1);
        vm.expectRevert(PRBMath_SD59x18_Mul_InputTooSmall.selector);
        mul(x, y);
    }

    function test_RevertWhen_OneOperandMinSD59x18_Operator() external {
        SD59x18 x = sd(1);
        SD59x18 y = MIN_SD59x18;
        vm.expectRevert(PRBMath_SD59x18_Mul_InputTooSmall.selector);
        x * y;
    }

    function test_RevertWhen_ResultOverflowSD59x18_NegativeOperands() external {
        SD59x18 x = NEGATIVE_SQRT_MAX_SD59x18;
        SD59x18 y = NEGATIVE_SQRT_MAX_SD59x18 - sd(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Mul_Overflow.selector, x, y));
        mul(x, y);
    }

    function test_RevertWhen_ResultOverflowSD59x18_PositiveOperands() external {
        SD59x18 x = SQRT_MAX_SD59x18;
        SD59x18 y = SQRT_MAX_SD59x18 + sd(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Mul_Overflow.selector, x, y));
        mul(x, y);
    }

    function test_RevertWhen_ResultOverflowUint256_NegativeMax() external {
        expectOverflowWhenSquaring(MIN_SD59x18 + sd(1));
    }

    function test_RevertWhen_ResultOverflowUint256_MinWhole() external {
        expectOverflowWhenSquaring(MIN_WHOLE_SD59x18);
    }

    function test_RevertWhen_ResultOverflowUint256_NegativeSquareRootMinusOne() external {
        expectOverflowWhenSquaring(NEGATIVE_SQRT_MAX_UD60x18 - sd(1));
    }

    function test_RevertWhen_ResultOverflowUint256_SquareRootPlusOne() external {
        expectOverflowWhenSquaring(SQRT_MAX_UD60x18 + sd(1));
    }

    function test_RevertWhen_ResultOverflowUint256_MaxWhole() external {
        expectOverflowWhenSquaring(MAX_WHOLE_SD59x18);
    }

    function test_RevertWhen_ResultOverflowUint256_Max() external {
        expectOverflowWhenSquaring(MAX_SD59x18);
    }

    function test_Mul_OperandsSameSign() external pure {
        assertMul(MIN_SD59x18 + sd(0.5e18 + 1), sd(-1), MAX_SCALED_SD59x18);
        assertMul(MIN_WHOLE_SD59x18 + sd(0.5e18), sd(-1), MAX_SCALED_SD59x18 - sd(1));
        assertMul(sd(-1e24), sd(-1e20), sd(1e26));
        assertMul(sd(-12_983.989e18), sd(-782.99e18), sd(1_016_6333.54711e18));
        assertMul(sd(-9_817e18), sd(-2_348e18), sd(23_050_316e18));
        assertMul(sd(-314.271e18), sd(-188.19e18), sd(59_142.65949e18));
        assertMul(sd(-18.3e18), sd(-12.04e18), sd(220.332e18));
        assertMul(NEGATIVE_PI, NEGATIVE_E, sd(8_539734222673567063));
        assertMul(sd(-2.098e18), sd(-1.119e18), sd(2.347662e18));
        assertMul(sd(-1e18), sd(-1e18), sd(1e18));
        assertMul(sd(-0.01e18), sd(-0.05e18), sd(0.0005e18));
        assertMul(sd(-0.001e18), sd(-0.01e18), sd(0.00001e18));
        assertMul(sd(-0.00001e18), sd(-0.00001e18), sd(0.0000000001e18));
        assertMul(sd(-0.000000001e18), sd(-0.000000001e18), sd(1));
        assertMul(sd(-1), sd(-1), sd(0));
        assertMul(sd(-6), sd(-0.1e18), sd(0));
        assertMul(sd(1), sd(1), sd(0));
        assertMul(sd(6), sd(0.1e18), sd(0));
        assertMul(sd(0.000000001e18), sd(0.000000001e18), sd(1));
        assertMul(sd(0.00001e18), sd(0.00001e18), sd(0.0000000001e18));
        assertMul(sd(0.001e18), sd(0.01e18), sd(0.00001e18));
        assertMul(sd(0.01e18), sd(0.05e18), sd(0.0005e18));
        assertMul(sd(1e18), sd(1e18), sd(1e18));
        assertMul(sd(2.098e18), sd(1.119e18), sd(2.347662e18));
        assertMul(PI, E, sd(8_539734222673567063));
        assertMul(sd(18.3e18), sd(12.04e18), sd(220.332e18));
        assertMul(sd(314.271e18), sd(188.19e18), sd(59_142.65949e18));
        assertMul(sd(9_817e18), sd(2_348e18), sd(23_050_316e18));
        assertMul(sd(12_983.989e18), sd(782.99e18), sd(1_016_6333.54711e18));
        assertMul(sd(1e24), sd(1e20), sd(1e26));
        assertMul(MAX_WHOLE_SD59x18 - sd(0.5e18), sd(1), MAX_SCALED_SD59x18 - sd(1));
        assertMul(MAX_SD59x18 - sd(0.5e18), sd(1), MAX_SCALED_SD59x18);
    }

    function test_Mul_OperandsDifferentSign() external pure {
        assertMul(MIN_SD59x18 + sd(0.5e18 + 1), sd(1), MIN_SCALED_SD59x18);
        assertMul(MIN_WHOLE_SD59x18 + sd(0.5e18), sd(1), MIN_SCALED_SD59x18 + sd(1));
        assertMul(sd(-1e24), sd(1e20), sd(-1e26));
        assertMul(sd(-12_983.989e18), sd(782.99e18), sd(-1_016_6333.54711e18));
        assertMul(sd(-9_817e18), sd(2_348e18), sd(-23_050_316e18));
        assertMul(sd(-314.271e18), sd(188.19e18), sd(-59_142.65949e18));
        assertMul(sd(-18.3e18), sd(12.04e18), sd(-220.332e18));
        assertMul(NEGATIVE_PI, E, sd(-8_539734222673567063));
        assertMul(sd(-2.098e18), sd(1.119e18), sd(-2.347662e18));
        assertMul(sd(-1e18), sd(1e18), sd(-1e18));
        assertMul(sd(-0.01e18), sd(0.05e18), sd(-0.0005e18));
        assertMul(sd(-0.001e18), sd(0.01e18), sd(-0.00001e18));
        assertMul(sd(-0.00001e18), sd(0.00001e18), sd(-0.0000000001e18));
        assertMul(sd(-0.000000001e18), sd(0.000000001e18), sd(-1));
        assertMul(sd(-1), sd(1), sd(0));
        assertMul(sd(-6), sd(0.1e18), sd(0));
        assertMul(sd(1), sd(-1), sd(0));
        assertMul(sd(6), sd(-0.1e18), sd(0));
        assertMul(sd(0.000000001e18), sd(-0.000000001e18), sd(-1));
        assertMul(sd(0.00001e18), sd(-0.00001e18), sd(-0.0000000001e18));
        assertMul(sd(0.001e18), sd(-0.01e18), sd(-0.00001e18));
        assertMul(sd(0.01e18), sd(-0.05e18), sd(-0.0005e18));
        assertMul(sd(1e18), sd(-1e18), sd(-1e18));
        assertMul(sd(2.098e18), sd(-1.119e18), sd(-2.347662e18));
        assertMul(PI, NEGATIVE_E, sd(-8_539734222673567063));
        assertMul(sd(18.3e18), sd(-12.04e18), sd(-220.332e18));
        assertMul(sd(314.271e18), sd(-188.19e18), sd(-59_142.65949e18));
        assertMul(sd(9_817e18), sd(-2_348e18), sd(-23_050_316e18));
        assertMul(sd(12_983.989e18), sd(-782.99e18), sd(-1_016_6333.54711e18));
        assertMul(sd(1e24), sd(-1e20), sd(-1e26));
        assertMul(MAX_WHOLE_SD59x18 - sd(0.5e18), sd(-1), MIN_SCALED_SD59x18 + sd(1));
        assertMul(MAX_SD59x18 - sd(0.5e18), sd(-1), MIN_SCALED_SD59x18);
    }

    function assertMul(SD59x18 x, SD59x18 y, SD59x18 expected) internal pure {
        assertEq(mul(x, y), expected, "mul function");
        assertEq(x * y, expected, "* operator");
    }

    function expectOverflowWhenSquaring(SD59x18 x) internal {
        uint256 magnitude = uint256(x.unwrap() < 0 ? -x.unwrap() : x.unwrap());
        vm.expectRevert(abi.encodeWithSelector(PRBMath_MulDiv18_Overflow.selector, magnitude, magnitude));
        mul(x, x);
    }
}
