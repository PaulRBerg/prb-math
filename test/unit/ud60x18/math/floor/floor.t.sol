// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { ud } from "src/ud60x18/Casting.sol";
import { MAX_UD60x18, MAX_WHOLE_UD60x18, PI, ZERO } from "src/ud60x18/Constants.sol";
import { floor } from "src/ud60x18/Math.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Floor_Unit_Test is UD60x18_Unit_Test {
    function test_Floor_Zero() external pure {
        assertEq(floor(ZERO), ZERO);
    }

    function test_Floor_Positive() external pure {
        assertEq(floor(ud(0.1e18)), 0);
        assertEq(floor(ud(0.5e18)), 0);
        assertEq(floor(ud(1e18)), 1e18);
        assertEq(floor(ud(1.125e18)), 1e18);
        assertEq(floor(ud(2e18)), 2e18);
        assertEq(floor(PI), 3e18);
        assertEq(floor(ud(4.2e18)), 4e18);
        assertEq(floor(ud(1e24)), 1e24);
        assertEq(floor(MAX_WHOLE_UD60x18), MAX_WHOLE_UD60x18);
        assertEq(floor(MAX_UD60x18), MAX_WHOLE_UD60x18);
    }
}
