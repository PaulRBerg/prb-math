// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { PRBMath_MulDiv18_Overflow } from "src/Common.sol";
import { sd } from "src/sd59x18/Casting.sol";
import {
    E,
    MAX_SD59x18,
    MAX_WHOLE_SD59x18,
    MIN_SD59x18,
    MIN_WHOLE_SD59x18,
    PI,
    uMAX_SD59x18,
    ZERO
} from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Abs_MinSD59x18, PRBMath_SD59x18_Powu_Overflow } from "src/sd59x18/Errors.sol";
import { powu } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Powu_Unit_Test is SD59x18_Unit_Test {
    function test_Powu_ResultMinSD59x18() external pure {
        // Cubing this raw base and dividing by UNIT twice yields exactly -2^255.
        SD59x18 x = sd(-int256(2 ** 85) * 1e12);
        assertEq(powu(x, 3), MIN_SD59x18);
    }

    function test_RevertWhen_Powu_ResultMaxPlusOne() external {
        SD59x18 x = sd(int256(2 ** 85) * 1e12);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Powu_Overflow.selector, x, 3));
        powu(x, 3);
    }

    function test_RevertWhen_Powu_ResultBelowMin() external {
        SD59x18 x = sd(-int256(2 ** 85) * 1e12 - 1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Powu_Overflow.selector, x, 3));
        powu(x, 3);
    }

    function test_Powu_BaseAndExponentZero() external pure {
        assertEq(powu(ZERO, 0), sd(1e18));
    }

    function test_Powu_BaseZeroExponentNotZero() external pure {
        assertEq(powu(sd(0), 1e18), 0);
        assertEq(powu(sd(0), 2), 0);
        assertEq(powu(sd(0), 3), 0);
    }

    function test_Powu_ExponentZero() external pure {
        assertEq(powu(MIN_SD59x18, 0), 1e18);
        assertEq(powu(MIN_SD59x18 + sd(1), 0), 1e18);
        assertEq(powu(NEGATIVE_PI, 0), 1e18);
        assertEq(powu(sd(-1e18), 0), 1e18);
        assertEq(powu(sd(1e18), 0), 1e18);
        assertEq(powu(PI, 0), 1e18);
        assertEq(powu(MAX_SD59x18 - sd(1), 0), 1e18);
    }

    function test_Powu_ExponentOne() external pure {
        assertEq(powu(MIN_SD59x18, 1), MIN_SD59x18);
        assertEq(powu(MIN_SD59x18 + sd(1), 1), MIN_SD59x18 + sd(1));
        assertEq(powu(MIN_WHOLE_SD59x18, 1), MIN_WHOLE_SD59x18);
        assertEq(powu(sd(-1e18), 1), -1e18);
        assertEq(powu(sd(1e18), 1), 1e18);
        assertEq(powu(MAX_WHOLE_SD59x18, 1), MAX_WHOLE_SD59x18);
        assertEq(powu(MAX_SD59x18, 1), MAX_SD59x18);
    }

    function test_RevertWhen_Powu_MinBaseAndExponentGtOne() external {
        vm.expectRevert(PRBMath_SD59x18_Abs_MinSD59x18.selector);
        powu(MIN_SD59x18, 2);
    }

    function test_RevertWhen_ResultOverflowUint256() external {
        SD59x18 x = MIN_SD59x18 + sd(1);
        uint256 y = 2;
        vm.expectRevert(abi.encodeWithSelector(PRBMath_MulDiv18_Overflow.selector, uint256(uMAX_SD59x18), uint256(uMAX_SD59x18)));
        powu(x, y);
    }

    function test_RevertWhen_ResultOverflowSD59x18_NegativeBaseEvenExponent() external {
        SD59x18 x = NEGATIVE_SQRT_MAX_SD59x18 - sd(1);
        uint256 y = 2;
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Powu_Overflow.selector, x, y));
        powu(x, y);
    }

    function test_RevertWhen_ResultOverflowSD59x18_PositiveBase() external {
        SD59x18 x = SQRT_MAX_SD59x18 + sd(1);
        uint256 y = 2;
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Powu_Overflow.selector, x, y));
        powu(x, y);
    }

    function test_Powu_NegativeBase() external pure {
        assertEq(powu(-SQRT_MAX_SD59x18, 2), 57896044618658097711785492504343953926634992332789893003858_354368578996153260);
        assertEq(
            powu(sd(-38685626227668133590.597631999999999999e18), 3),
            -57896044618658097711785492504343953922145259302939748254975_940481744194640509
        );
        assertEq(powu(sd(-1e24), 3), -1e36);
        assertEq(powu(sd(-6452.166e18), 7), -4655204093726194074224341678_62736844121311696);
        assertEq(powu(sd(-478.77e18), 20), 400441047687151121501368529571950234763284476825512183_793320584974037932);
        assertEq(powu(sd(-100e18), 4), 1e26);
        assertEq(powu(sd(-5.491e18), 19), -113077820843204_476043049664958463);
        assertEq(powu(NEGATIVE_E, 2), 7_389056098930650225);
        assertEq(powu(NEGATIVE_PI, 3), -31_006276680299820158);
        assertEq(powu(sd(-2e18), 100), 1267650600228_229401496703205376e18);
        assertEq(powu(sd(-2e18), 5), -32e18);
        assertEq(powu(sd(-0.1e18), 2), 0.01e18);
        assertEq(powu(sd(-0.001e18), 3), -0.000000001e18);
    }

    function test_Powu_PositiveBase() external pure {
        assertEq(powu(sd(0.001e18), 3), 1e9);
        assertEq(powu(sd(0.1e18), 2), 1e16);
        assertEq(powu(sd(2e18), 5), 32e18);
        assertEq(powu(sd(2e18), 100), 1267650600228_229401496703205376e18);
        assertEq(powu(E, 2), 7_389056098930650225);
        assertEq(powu(PI, 3), 31_006276680299820158);
        assertEq(powu(sd(5.491e18), 19), 113077820843204_476043049664958463);
        assertEq(powu(sd(100e18), 4), 1e26);
        assertEq(powu(sd(478.77e18), 20), 400441047687151121501368529571950234763284476825512183793320584974037932);
        assertEq(powu(sd(6452.166e18), 7), 4655204093726194074224341678_62736844121311696);
        assertEq(powu(sd(1e24), 3), 1e36);
        assertEq(
            powu(sd(38685626227668133590.597631999999999999e18), 3),
            57896044618658097711785492504343953922145259302939748254975_940481744194640509
        );
        assertEq(powu(SQRT_MAX_SD59x18, 2), 57896044618658097711785492504343953926634992332789893003858_354368578996153260);
    }
}
