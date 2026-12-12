// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { ud } from "src/ud60x18/Casting.sol";
import { E, PI, UNIT, ZERO } from "src/ud60x18/Constants.sol";
import { PRBMath_UD60x18_Exp2_InputTooBig } from "src/ud60x18/Errors.sol";
import { exp2 } from "src/ud60x18/Math.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Exp2_Unit_Test is UD60x18_Unit_Test {
    UD60x18 internal constant MAX_PERMITTED = UD60x18.wrap(192e18 - 1);

    function test_Exp2_Zero() external pure {
        assertEq(exp2(ZERO), UNIT);
    }

    function test_RevertWhen_GtMaxPermitted() external {
        UD60x18 x = MAX_PERMITTED + ud(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Exp2_InputTooBig.selector, x));
        exp2(x);
    }

    function test_Exp2() external pure {
        assertEq(exp2(ud(1)), 1e18);
        assertEq(exp2(ud(1e3)), 1_000000000000000693);
        assertEq(exp2(ud(0.3212e18)), 1_249369313012024883);
        assertEq(exp2(ud(1e18)), 2e18);
        assertEq(exp2(ud(2e18)), 4e18);
        assertEq(exp2(E), 6_580885991017920969);
        assertEq(exp2(ud(3e18)), 8e18);
        assertEq(exp2(PI), 8_824977827076287621);
        assertEq(exp2(ud(4e18)), 16e18);
        assertEq(exp2(ud(11.89215e18)), 3800_964933301542754377);
        assertEq(exp2(ud(16e18)), 65536e18);
        assertEq(exp2(ud(20.82e18)), 1851162_354076939434682641);
        assertEq(exp2(ud(33.333333e18)), 10822636909_120553492168423503);
        assertEq(exp2(ud(64e18)), 18_446744073709551616e18);
        assertEq(exp2(ud(71.002e18)), 2364458806372010440881_644926416580874919);
        assertEq(exp2(ud(88.7494e18)), 520273250104929479163928177_984511174562086061);
        assertEq(exp2(ud(95e18)), 39614081257_132168796771975168e18);
        assertEq(exp2(ud(127e18)), 170141183460469231731_687303715884105728e18);
        assertEq(exp2(ud(152.9065e18)), 10701459987152828635116598811554803403437267307_663014047009710338);
        assertEq(exp2(MAX_PERMITTED), 6277101735386680759401282518710514696272033118492751795945e18);
    }
}
