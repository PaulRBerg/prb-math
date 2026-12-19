// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { MIN_SD59x18 } from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Mul_Overflow } from "src/sd59x18/Errors.sol";
import { mul } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { Base_Test } from "../../../../Base.t.sol";

contract Mul_Fuzz_Test is Base_Test {
    function boundaryOperands(uint8 exponent) internal pure returns (SD59x18 x, SD59x18 y) {
        // x*y / UNIT is 2^255. Both operands fit because 2^59 < UNIT < 2^60 and the split is in [60, 254].
        exponent = uint8(bound(exponent, 60, 254));
        x = sd(int256(2 ** uint256(exponent)));
        y = sd(int256(2 ** uint256(255 - exponent)) * 1e18);
    }

    function testFuzz_Mul_ResultMin(uint8 exponent) external pure {
        (SD59x18 x, SD59x18 y) = boundaryOperands(exponent);
        assertEq(mul(-x, y), MIN_SD59x18, "SD59x18 mul with negative x");
        assertEq(mul(x, -y), MIN_SD59x18, "SD59x18 mul with negative y");
    }

    function testFuzz_RevertWhen_Mul_ResultMaxPlusOne(uint8 exponent) external {
        (SD59x18 x, SD59x18 y) = boundaryOperands(exponent);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Mul_Overflow.selector, x, y));
        mul(x, y);
    }

    function testFuzz_RevertWhen_Mul_ResultMaxPlusOne_NegativeOperands(uint8 exponent) external {
        (SD59x18 x, SD59x18 y) = boundaryOperands(exponent);
        x = -x;
        y = -y;
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Mul_Overflow.selector, x, y));
        mul(x, y);
    }

    function test_Mul_ResultMin_AllInputs() external {
        checkAllUint8(this.testFuzz_Mul_ResultMin);
    }

    function test_RevertWhen_Mul_ResultMaxPlusOne_AllInputs() external {
        checkAllUint8(this.testFuzz_RevertWhen_Mul_ResultMaxPlusOne);
    }

    function test_RevertWhen_Mul_ResultMaxPlusOne_NegativeOperands_AllInputs() external {
        checkAllUint8(this.testFuzz_RevertWhen_Mul_ResultMaxPlusOne_NegativeOperands);
    }
}
