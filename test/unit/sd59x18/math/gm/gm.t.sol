// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { E, MAX_SD59x18, MAX_WHOLE_SD59x18, MIN_SD59x18, MIN_WHOLE_SD59x18, PI } from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Gm_Overflow, PRBMath_SD59x18_Gm_NegativeProduct } from "src/sd59x18/Errors.sol";
import { gm } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Gm_Unit_Test is SD59x18_Unit_Test {
    /// @dev Greatest raw operand whose square fits in int256.
    SD59x18 internal constant SQRT_MAX_INT256 = SD59x18.wrap(240615969168004511545_033772477625056927);
    /// @dev Smallest raw operand whose square fits in int256.
    SD59x18 internal constant NEGATIVE_SQRT_MAX_INT256 = SD59x18.wrap(-240615969168004511545033772477625056927);

    function test_Gm_OneOperandZero() external pure {
        assertEq(gm(sd(0), PI), 0);
        assertEq(gm(PI, sd(0)), 0);
    }

    function test_RevertWhen_ProductNegative_NegativeX() external {
        SD59x18 x = sd(-1e18);
        SD59x18 y = PI;
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Gm_NegativeProduct.selector, x, y));
        gm(x, y);
    }

    function test_RevertWhen_ProductNegative_NegativeY() external {
        SD59x18 x = PI;
        SD59x18 y = sd(-1e18);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Gm_NegativeProduct.selector, x, y));
        gm(x, y);
    }

    function test_RevertWhen_RawProductUnderflows() external {
        SD59x18 x = MIN_SD59x18;
        SD59x18 y = sd(2);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Gm_Overflow.selector, x, y));
        gm(x, y);
    }

    function test_RevertWhen_RawProductOverflows_NegativeOperands() external {
        SD59x18 x = NEGATIVE_SQRT_MAX_INT256;
        SD59x18 y = NEGATIVE_SQRT_MAX_INT256 - sd(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Gm_Overflow.selector, x, y));
        gm(x, y);
    }

    function test_RevertWhen_RawProductOverflows_SquareRootPlusOne() external {
        SD59x18 x = SQRT_MAX_INT256 + sd(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Gm_Overflow.selector, x, x));
        gm(x, x);
    }

    function test_RevertWhen_RawProductOverflows_MaxOperand() external {
        SD59x18 x = MAX_SD59x18;
        SD59x18 y = sd(2);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Gm_Overflow.selector, x, y));
        gm(x, y);
    }

    function test_Gm() external pure {
        assertEq(gm(MIN_WHOLE_SD59x18, sd(-1)), SQRT_MAX_INT256);
        assertEq(gm(NEGATIVE_SQRT_MAX_INT256, NEGATIVE_SQRT_MAX_INT256), SQRT_MAX_INT256);
        assertEq(gm(sd(-2404.8e18), sd(-7899.210662e18)), 4358_442588812843362311);
        assertEq(gm(sd(-322.47e18), sd(-674.77e18)), 466_468736251423392217);
        assertEq(gm(NEGATIVE_PI, sd(-8.2e18)), 5_075535416036056441);
        assertEq(gm(NEGATIVE_E, sd(-89.01e18)), 15_554879155787087514);
        assertEq(gm(sd(-2e18), sd(-8e18)), 4e18);
        assertEq(gm(sd(-1e18), sd(-4e18)), 2e18);
        assertEq(gm(sd(-1e18), sd(-1e18)), 1e18);
        assertEq(gm(sd(1e18), sd(1e18)), 1e18);
        assertEq(gm(sd(1e18), sd(4e18)), 2e18);
        assertEq(gm(sd(2e18), sd(8e18)), 4e18);
        assertEq(gm(E, sd(89.01e18)), 15_554879155787087514);
        assertEq(gm(PI, sd(8.2e18)), 5_075535416036056441);
        assertEq(gm(sd(322.47e18), sd(674.77e18)), 466_468736251423392217);
        assertEq(gm(sd(2404.8e18), sd(7899.210662e18)), 4358_442588812843362311);
        assertEq(gm(SQRT_MAX_INT256, SQRT_MAX_INT256), SQRT_MAX_INT256);
        assertEq(gm(MAX_WHOLE_SD59x18, sd(1)), SQRT_MAX_INT256);
        assertEq(gm(MAX_SD59x18, sd(1)), SQRT_MAX_INT256);
    }
}
