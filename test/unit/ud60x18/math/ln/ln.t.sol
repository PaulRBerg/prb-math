// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { ud } from "src/ud60x18/Casting.sol";
import { E, MAX_UD60x18, MAX_WHOLE_UD60x18, PI, UNIT } from "src/ud60x18/Constants.sol";
import { PRBMath_UD60x18_Log_InputTooSmall } from "src/ud60x18/Errors.sol";
import { ln } from "src/ud60x18/Math.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Ln_Unit_Test is UD60x18_Unit_Test {
    function test_RevertWhen_LtUnit() external {
        UD60x18 x = UNIT - ud(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Log_InputTooSmall.selector, x));
        ln(x);
    }

    function test_Ln() external pure {
        assertEq(ln(ud(1e18)), 0);
        assertEq(ln(ud(1.125e18)), 0.117783035656383442e18);
        assertEq(ln(ud(2e18)), 0.693147180559945309e18);
        assertEq(ln(E), 0.99999999999999999e18);
        assertEq(ln(PI), 1_144729885849400163);
        assertEq(ln(ud(4e18)), 1_386294361119890619);
        assertEq(ln(ud(8e18)), 2_079441541679835928);
        assertEq(ln(ud(1e24)), 13_815510557964274099);
        assertEq(ln(MAX_WHOLE_UD60x18), 135_999146549453176925);
        assertEq(ln(MAX_UD60x18), 135_999146549453176925);
    }
}
