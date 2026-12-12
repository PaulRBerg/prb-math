// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { MAX_SD59x18, MIN_SD59x18, PI, ZERO } from "src/sd59x18/Constants.sol";
import { sign } from "src/sd59x18/Math.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Sign_Unit_Test is SD59x18_Unit_Test {
    function test_Sign_Zero() external pure {
        assertEq(sign(ZERO), ZERO);
    }

    function test_Sign_Negative() external pure {
        assertEq(sign(MIN_SD59x18), -1e18);
        assertEq(sign(sd(-4.2e18)), -1e18);
        assertEq(sign(NEGATIVE_PI), -1e18);
        assertEq(sign(sd(-1e18)), -1e18);
        assertEq(sign(sd(-0.5e18)), -1e18);
        assertEq(sign(sd(-0.1e18)), -1e18);
    }

    function test_Sign_Positive() external pure {
        assertEq(sign(sd(0.1e18)), 1e18);
        assertEq(sign(sd(0.5e18)), 1e18);
        assertEq(sign(sd(1e18)), 1e18);
        assertEq(sign(PI), 1e18);
        assertEq(sign(sd(4.2e18)), 1e18);
        assertEq(sign(MAX_SD59x18), 1e18);
    }
}
