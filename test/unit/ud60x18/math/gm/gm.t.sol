// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { ud } from "src/ud60x18/Casting.sol";
import { E, MAX_UD60x18, MAX_WHOLE_UD60x18, PI } from "src/ud60x18/Constants.sol";
import { PRBMath_UD60x18_Gm_Overflow } from "src/ud60x18/Errors.sol";
import { gm } from "src/ud60x18/Math.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Gm_Unit_Test is UD60x18_Unit_Test {
    /// @dev Greatest raw operand whose square fits in uint256.
    uint256 internal constant SQRT_MAX_UINT256 = type(uint128).max;

    function test_Gm_OneOperandZero() external pure {
        assertEq(gm(ud(0), PI), 0);
        assertEq(gm(PI, ud(0)), 0);
    }

    function test_RevertWhen_RawProductOverflows_SquareRootPlusOne() external {
        UD60x18 x = ud(SQRT_MAX_UINT256 + 1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Gm_Overflow.selector, x, x));
        gm(x, x);
    }

    function test_RevertWhen_RawProductOverflows_LargeOperands() external {
        UD60x18 x = SQRT_MAX_UD60x18 + ud(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Gm_Overflow.selector, x, x));
        gm(x, x);
    }

    function test_Gm() external pure {
        assertEq(gm(ud(1e18), ud(1e18)), 1e18);
        assertEq(gm(ud(1e18), ud(4e18)), 2e18);
        assertEq(gm(ud(2e18), ud(8e18)), 4e18);
        assertEq(gm(E, ud(89.01e18)), 15_554879155787087514);
        assertEq(gm(PI, ud(8.2e18)), 5_075535416036056441);
        assertEq(gm(ud(322.47e18), ud(674.77e18)), 466_468736251423392217);
        assertEq(gm(ud(2404.8e18), ud(7899.210662e18)), 4358_442588812843362311);
        assertEq(gm(ud(SQRT_MAX_UINT256), ud(SQRT_MAX_UINT256)), SQRT_MAX_UINT256);
        assertEq(gm(MAX_WHOLE_UD60x18, ud(1)), SQRT_MAX_UINT256);
        assertEq(gm(MAX_UD60x18, ud(1)), SQRT_MAX_UINT256);
    }
}
