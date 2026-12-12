// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { PRBMath_MulDiv18_Overflow } from "src/Common.sol";
import { ud } from "src/ud60x18/Casting.sol";
import { E, MAX_UD60x18, MAX_WHOLE_UD60x18, PI, ZERO } from "src/ud60x18/Constants.sol";
import { powu } from "src/ud60x18/Math.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Powu_Unit_Test is UD60x18_Unit_Test {
    function test_Powu_BaseAndExponentZero() external pure {
        assertEq(powu(ZERO, 0), ud(1e18));
    }

    function test_Powu_BaseZeroExponentNotZero() external pure {
        assertEq(powu(ud(0), 1), 0);
        assertEq(powu(ud(0), 2), 0);
        assertEq(powu(ud(0), 3), 0);
    }

    function test_Powu_ExponentZero() external pure {
        assertEq(powu(ud(1e18), 0), 1e18);
        assertEq(powu(PI, 0), 1e18);
        assertEq(powu(MAX_UD60x18 - ud(1), 0), 1e18);
    }

    function test_Powu_ExponentOne() external pure {
        assertEq(powu(ud(1e18), 1), 1e18);
        assertEq(powu(MAX_WHOLE_UD60x18, 1), MAX_WHOLE_UD60x18);
        assertEq(powu(MAX_UD60x18, 1), MAX_UD60x18);
    }

    function test_RevertWhen_ResultOverflowsUD60x18() external {
        UD60x18 x = MAX_WHOLE_UD60x18;
        uint256 y = 2;
        vm.expectRevert(abi.encodeWithSelector(PRBMath_MulDiv18_Overflow.selector, x.unwrap(), x.unwrap()));
        powu(x, y);
    }

    function test_Powu() external pure {
        assertEq(powu(ud(0.001e18), 3), 1e9);
        assertEq(powu(ud(0.1e18), 2), 1e16);
        assertEq(powu(ud(2e18), 5), 32e18);
        assertEq(powu(ud(2e18), 100), 1267650600228_229401496703205376e18);
        assertEq(powu(E, 2), 7_389056098930650225);
        assertEq(powu(PI, 3), 31_006276680299820158);
        assertEq(powu(ud(5.491e18), 19), 113077820843204_476043049664958463);
        assertEq(powu(ud(100e18), 4), 1e26);
        assertEq(powu(ud(478.77e18), 20), 400441047687151121501368529571950234763284476825512183793320584974037932);
        assertEq(powu(ud(6452.166e18), 7), 4655204093726194074224341678_62736844121311696);
        assertEq(powu(ud(1e24), 3), 1e36);
        assertEq(
            powu(ud(38685626227668133590.597631999999999999e18), 3),
            57896044618658097711785492504343953922145259302939748254975_940481744194640509
        );
        assertEq(powu(SQRT_MAX_UD60x18, 2), 115792089237316195423570985008687907853269984664959999305615_707080986380425072);
    }
}
