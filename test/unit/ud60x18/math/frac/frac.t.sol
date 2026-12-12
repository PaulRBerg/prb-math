// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { ud } from "src/ud60x18/Casting.sol";
import { MAX_UD60x18, MAX_WHOLE_UD60x18, PI, ZERO } from "src/ud60x18/Constants.sol";
import { frac } from "src/ud60x18/Math.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Frac_Unit_Test is UD60x18_Unit_Test {
    function test_Frac_Zero() external pure {
        assertEq(frac(ZERO), ZERO);
    }

    function test_Frac() external pure {
        assertEq(frac(ud(0.1e18)), 0.1e18);
        assertEq(frac(ud(0.5e18)), 0.5e18);
        assertEq(frac(ud(1e18)), 0);
        assertEq(frac(ud(1.125e18)), 0.125e18);
        assertEq(frac(ud(2e18)), 0);
        assertEq(frac(PI), 0.141592653589793238e18);
        assertEq(frac(ud(4.2e18)), 0.2e18);
        assertEq(frac(ud(1e24)), 0);
        assertEq(frac(MAX_WHOLE_UD60x18), 0);
        assertEq(frac(MAX_UD60x18), 0.584007913129639935e18);
    }
}
