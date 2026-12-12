// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { E, EXP2_MAX_INPUT, EXP2_MIN_THRESHOLD, MIN_SD59x18, MIN_WHOLE_SD59x18, PI, UNIT, ZERO } from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Exp2_InputTooBig } from "src/sd59x18/Errors.sol";
import { exp2 } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Exp2_Unit_Test is SD59x18_Unit_Test {
    function test_Exp2_Zero() external pure {
        assertEq(exp2(ZERO), UNIT);
    }

    function test_Exp2_Negative_LtThreshold() external pure {
        assertEq(exp2(MIN_SD59x18), 0);
        assertEq(exp2(MIN_WHOLE_SD59x18), 0);
        assertEq(exp2(EXP2_MIN_THRESHOLD - sd(1)), 0);
    }

    function test_Exp2_Negative_GteThreshold() external pure {
        assertEq(exp2(EXP2_MIN_THRESHOLD), 1);
        assertEq(exp2(sd(-33.333333e18)), 0.000000000092398923e18);
        assertEq(exp2(sd(-20.82e18)), 0.000000540201132438e18);
        assertEq(exp2(sd(-16e18)), 0.0000152587890625e18);
        assertEq(exp2(sd(-11.89215e18)), 0.000263091088065207e18);
        assertEq(exp2(sd(-4e18)), 0.0625e18);
        assertEq(exp2(NEGATIVE_PI), 0.113314732296760873e18);
        assertEq(exp2(sd(-3e18)), 0.125e18);
        assertEq(exp2(NEGATIVE_E), 0.151955223257912965e18);
        assertEq(exp2(sd(-2e18)), 0.25e18);
        assertEq(exp2(sd(-1e18)), 0.5e18);
        assertEq(exp2(sd(-0.000000000000001e18)), 0.999999999999999307e18);
        assertEq(exp2(sd(-1)), 1e18);
    }

    function test_RevertWhen_Positive_GtMaxPermitted() external {
        SD59x18 x = EXP2_MAX_INPUT + sd(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Exp2_InputTooBig.selector, x));
        exp2(x);
    }

    function test_Exp2_Positive_LteMaxPermitted() external pure {
        assertEq(exp2(sd(1)), 1e18);
        assertEq(exp2(sd(1e3)), 1_000000000000000693);
        assertEq(exp2(sd(0.3212e18)), 1_249369313012024883);
        assertEq(exp2(sd(1e18)), 2e18);
        assertEq(exp2(sd(2e18)), 4e18);
        assertEq(exp2(E), 6_580885991017920969);
        assertEq(exp2(sd(3e18)), 8e18);
        assertEq(exp2(PI), 8_824977827076287621);
        assertEq(exp2(sd(4e18)), 16e18);
        assertEq(exp2(sd(11.89215e18)), 3800_964933301542754377);
        assertEq(exp2(sd(16e18)), 65536e18);
        assertEq(exp2(sd(20.82e18)), 1851162_354076939434682641);
        assertEq(exp2(sd(33.333333e18)), 10822636909_120553492168423503);
        assertEq(exp2(sd(64e18)), 18_446744073709551616e18);
        assertEq(exp2(sd(71.002e18)), 2364458806372010440881_644926416580874919);
        assertEq(exp2(sd(88.7494e18)), 520273250104929479163928177_984511174562086061);
        assertEq(exp2(sd(95e18)), 39614081257_132168796771975168e18);
        assertEq(exp2(sd(127e18)), 170141183460469231731_687303715884105728e18);
        assertEq(exp2(sd(152.9065e18)), 10701459987152828635116598811554803403437267307_663014047009710338);
        assertEq(exp2(EXP2_MAX_INPUT), 6277101735386680759401282518710514696272033118492751795945e18);
    }
}
