// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { ud } from "src/ud60x18/Casting.sol";
import { E, EXP_MAX_INPUT, PI, UNIT, ZERO } from "src/ud60x18/Constants.sol";
import { PRBMath_UD60x18_Exp_InputTooBig } from "src/ud60x18/Errors.sol";
import { exp } from "src/ud60x18/Math.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Exp_Unit_Test is UD60x18_Unit_Test {
    function test_Exp_Zero() external pure {
        assertEq(exp(ZERO), UNIT);
    }

    function test_RevertWhen_GtMaxPermitted() external {
        UD60x18 x = EXP_MAX_INPUT + ud(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Exp_InputTooBig.selector, x));
        exp(x);
    }

    function test_Exp() external pure {
        assertEq(exp(ud(1)), 1e18);
        assertEq(exp(ud(0.000000000000001e18)), 1.000000000000000999e18);
        assertEq(exp(ud(1e18)), 2_718281828459045234);
        assertEq(exp(ud(2e18)), 7_389056098930650223);
        assertEq(exp(E), 15_154262241479264171);
        assertEq(exp(ud(3e18)), 20_085536923187667724);
        assertEq(exp(PI), 23_140692632779268962);
        assertEq(exp(ud(4e18)), 54_598150033144239019);
        assertEq(exp(ud(11.89215e18)), 146115_107851442195738190);
        assertEq(exp(ud(16e18)), 8886110_520507872601090007);
        assertEq(exp(ud(20.82e18)), 1101567497_354306722521735975);
        assertEq(exp(ud(33.333333e18)), 299559147061116_199277615819889397);
        assertEq(exp(ud(64e18)), 6235149080811616783682415370_612321304359995711);
        assertEq(exp(ud(71.002e18)), 6851360256686183998595702657852_843771046889809565);
        assertEq(exp(ud(88.722839111672999627e18)), 340282366920938463222979506443879150094_819893272894857679);
        assertEq(exp(EXP_MAX_INPUT), 6277101735386680754977611748738314679353920434623901771623e18);
    }
}
