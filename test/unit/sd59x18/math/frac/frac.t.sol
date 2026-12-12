// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { MAX_SD59x18, MAX_WHOLE_SD59x18, MIN_SD59x18, MIN_WHOLE_SD59x18, PI, ZERO } from "src/sd59x18/Constants.sol";
import { frac } from "src/sd59x18/Math.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Frac_Unit_Test is SD59x18_Unit_Test {
    function test_Frac_Zero() external pure {
        assertEq(frac(ZERO), ZERO);
    }

    function test_Frac_Negative() external pure {
        assertEq(frac(MIN_SD59x18), -0.792003956564819968e18);
        assertEq(frac(MIN_WHOLE_SD59x18), 0);
        assertEq(frac(sd(-1e24)), 0);
        assertEq(frac(sd(-4.2e18)), -0.2e18);
        assertEq(frac(NEGATIVE_PI), -0.141592653589793238e18);
        assertEq(frac(sd(-2e18)), 0);
        assertEq(frac(sd(-1.125e18)), -0.125e18);
        assertEq(frac(sd(-1e18)), 0);
        assertEq(frac(sd(-0.5e18)), -0.5e18);
        assertEq(frac(sd(-0.1e18)), -0.1e18);
    }

    function test_Frac() external pure {
        assertEq(frac(sd(0.1e18)), 0.1e18);
        assertEq(frac(sd(0.5e18)), 0.5e18);
        assertEq(frac(sd(1e18)), 0);
        assertEq(frac(sd(1.125e18)), 0.125e18);
        assertEq(frac(sd(2e18)), 0);
        assertEq(frac(PI), 0.141592653589793238e18);
        assertEq(frac(sd(4.2e18)), 0.2e18);
        assertEq(frac(sd(1e24)), 0);
        assertEq(frac(MAX_WHOLE_SD59x18), 0);
        assertEq(frac(MAX_SD59x18), 0.792003956564819967e18);
    }
}
