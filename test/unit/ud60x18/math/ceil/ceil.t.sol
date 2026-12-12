// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { ud } from "src/ud60x18/Casting.sol";
import { MAX_WHOLE_UD60x18, PI, ZERO } from "src/ud60x18/Constants.sol";
import { PRBMath_UD60x18_Ceil_Overflow } from "src/ud60x18/Errors.sol";
import { ceil } from "src/ud60x18/Math.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract CeilTest is UD60x18_Unit_Test {
    function test_Ceil_Zero() external pure {
        assertEq(ceil(ZERO), ZERO);
    }

    function test_RevertWhen_GtMaxPermitted() external {
        UD60x18 x = MAX_WHOLE_UD60x18 + ud(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Ceil_Overflow.selector, x));
        ceil(x);
    }

    function test_Ceil() external pure {
        assertEq(ceil(ud(0.1e18)), 1e18);
        assertEq(ceil(ud(0.5e18)), 1e18);
        assertEq(ceil(ud(1e18)), 1e18);
        assertEq(ceil(ud(1.125e18)), 2e18);
        assertEq(ceil(ud(2e18)), 2e18);
        assertEq(ceil(PI), 4e18);
        assertEq(ceil(ud(4.2e18)), 5e18);
        assertEq(ceil(ud(1e24)), 1e24);
        assertEq(ceil(MAX_WHOLE_UD60x18), MAX_WHOLE_UD60x18);
    }
}
