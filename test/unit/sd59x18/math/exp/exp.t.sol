// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { E, EXP_MAX_INPUT, EXP_MIN_THRESHOLD, MIN_SD59x18, MIN_WHOLE_SD59x18, PI, UNIT, ZERO } from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Exp_InputTooBig } from "src/sd59x18/Errors.sol";
import { exp } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Exp_Unit_Test is SD59x18_Unit_Test {
    function test_Exp_Zero() external pure {
        assertEq(exp(ZERO), UNIT);
    }

    function test_Exp_Negative_LtThreshold() external pure {
        assertEq(exp(MIN_SD59x18), 0);
        assertEq(exp(MIN_WHOLE_SD59x18), 0);
        assertEq(exp(EXP_MIN_THRESHOLD - sd(1)), 0);
    }

    function test_Exp_Negative_GteThreshold() external pure {
        assertEq(exp(EXP_MIN_THRESHOLD), 1);
        assertEq(exp(sd(-33.333333e18)), 0.000000000000003338e18);
        assertEq(exp(sd(-20.82e18)), 0.0000000009077973e18);
        assertEq(exp(sd(-16e18)), 0.000000112535174719e18);
        assertEq(exp(sd(-11.89215e18)), 0.000006843919254514e18);
        assertEq(exp(sd(-4e18)), 0.01831563888873418e18);
        assertEq(exp(NEGATIVE_PI), 0.043213918263772249e18);
        assertEq(exp(sd(-3e18)), 0.049787068367863943e18);
        assertEq(exp(NEGATIVE_E), 0.065988035845312537e18);
        assertEq(exp(sd(-2e18)), 0.135335283236612691e18);
        assertEq(exp(sd(-1e18)), 0.367879441171442321e18);
        assertEq(exp(sd(-1e3)), 0.999999999999999001e18);
        assertEq(exp(sd(-1)), 1e18);
    }

    function test_RevertWhen_Positive_GtMaxPermitted() external {
        SD59x18 x = EXP_MAX_INPUT + sd(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Exp_InputTooBig.selector, x));
        exp(x);
    }

    function test_Exp_Positive_LteMaxPermitted() external pure {
        assertEq(exp(sd(1)), 1e18);
        assertEq(exp(sd(0.000000000000001e18)), 1.000000000000000999e18);
        assertEq(exp(sd(1e18)), 2_718281828459045234);
        assertEq(exp(sd(2e18)), 7_389056098930650223);
        assertEq(exp(E), 15_154262241479264171);
        assertEq(exp(sd(3e18)), 20_085536923187667724);
        assertEq(exp(PI), 23_140692632779268962);
        assertEq(exp(sd(4e18)), 54_598150033144239019);
        assertEq(exp(sd(11.89215e18)), 146115_107851442195738190);
        assertEq(exp(sd(16e18)), 8886110_520507872601090007);
        assertEq(exp(sd(20.82e18)), 1101567497_354306722521735975);
        assertEq(exp(sd(33.333333e18)), 299559147061116_199277615819889397);
        assertEq(exp(sd(64e18)), 6235149080811616783682415370_612321304359995711);
        assertEq(exp(sd(71.002e18)), 6851360256686183998595702657852_843771046889809565);
        assertEq(exp(sd(88.722839111672999627e18)), 340282366920938463222979506443879150094_819893272894857679);
        assertEq(exp(EXP_MAX_INPUT), 6277101735386680754977611748738314679353920434623901771623e18);
    }
}
