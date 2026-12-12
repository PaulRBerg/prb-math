// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { MAX_WHOLE_SD59x18, MIN_SD59x18, MIN_WHOLE_SD59x18, PI, ZERO } from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Ceil_Overflow } from "src/sd59x18/Errors.sol";
import { ceil } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Ceil_Unit_Test is SD59x18_Unit_Test {
    function test_Ceil_Zero() external pure {
        assertEq(ceil(ZERO), ZERO);
    }

    function test_Ceil_Negative() external pure {
        assertEq(ceil(MIN_SD59x18), MIN_WHOLE_SD59x18);
        assertEq(ceil(MIN_WHOLE_SD59x18), MIN_WHOLE_SD59x18);
        assertEq(ceil(sd(-1e24)), -1e24);
        assertEq(ceil(sd(-4.2e18)), -4e18);
        assertEq(ceil(NEGATIVE_PI), -3e18);
        assertEq(ceil(sd(-2e18)), -2e18);
        assertEq(ceil(sd(-1.125e18)), -1e18);
        assertEq(ceil(sd(-1e18)), -1e18);
        assertEq(ceil(sd(-0.5e18)), 0);
        assertEq(ceil(sd(-0.1e18)), 0);
    }

    function test_RevertWhen_GtMaxPermitted() external {
        SD59x18 x = MAX_WHOLE_SD59x18 + sd(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Ceil_Overflow.selector, x));
        ceil(x);
    }

    function test_Ceil_Positive() external pure {
        assertEq(ceil(sd(0.1e18)), 1e18);
        assertEq(ceil(sd(0.5e18)), 1e18);
        assertEq(ceil(sd(1e18)), 1e18);
        assertEq(ceil(sd(1.125e18)), 2e18);
        assertEq(ceil(sd(2e18)), 2e18);
        assertEq(ceil(PI), 4e18);
        assertEq(ceil(sd(4.2e18)), 5e18);
        assertEq(ceil(sd(1e24)), 1e24);
        assertEq(ceil(MAX_WHOLE_SD59x18), MAX_WHOLE_SD59x18);
    }
}
