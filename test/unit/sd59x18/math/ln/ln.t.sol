// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { E, MAX_SD59x18, MAX_WHOLE_SD59x18, PI, ZERO } from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Log_InputTooSmall } from "src/sd59x18/Errors.sol";
import { ln } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Ln_Unit_Test is SD59x18_Unit_Test {
    function test_RevertWhen_Zero() external {
        SD59x18 x = ZERO;
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Log_InputTooSmall.selector, x));
        ln(x);
    }

    function test_RevertWhen_Negative() external {
        SD59x18 x = sd(-1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Log_InputTooSmall.selector, x));
        ln(x);
    }

    function test_Ln() external pure {
        assertEq(ln(sd(0.1e18)), -2_302585092994045674);
        assertEq(ln(sd(0.2e18)), -1_609437912434100365);
        assertEq(ln(sd(0.3e18)), -1_203972804325935984);
        assertEq(ln(sd(0.4e18)), -0.916290731874155055e18);
        assertEq(ln(sd(0.5e18)), -0.693147180559945309e18);
        assertEq(ln(sd(0.6e18)), -0.510825623765990674e18);
        assertEq(ln(sd(0.7e18)), -0.356674943938732371e18);
        assertEq(ln(sd(0.8e18)), -0.223143551314209746e18);
        assertEq(ln(sd(0.9e18)), -0.105360515657826292e18);
        assertEq(ln(sd(1e18)), 0);
        assertEq(ln(sd(1.125e18)), 0.117783035656383442e18);
        assertEq(ln(sd(2e18)), 0.693147180559945309e18);
        assertEq(ln(E), 0.99999999999999999e18);
        assertEq(ln(PI), 1_144729885849400163);
        assertEq(ln(sd(4e18)), 1_386294361119890619);
        assertEq(ln(sd(8e18)), 2_079441541679835928);
        assertEq(ln(sd(1e24)), 13_815510557964274099);
        assertEq(ln(MAX_WHOLE_SD59x18), 135_305999368893231615);
        assertEq(ln(MAX_SD59x18), 135_305999368893231615);
    }
}
