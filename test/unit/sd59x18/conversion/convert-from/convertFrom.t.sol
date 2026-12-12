// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { E, MAX_SD59x18, MAX_WHOLE_SD59x18, MIN_SD59x18, MIN_WHOLE_SD59x18, PI } from "src/sd59x18/Constants.sol";
import { convert } from "src/sd59x18/Conversions.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract ConvertFrom_Unit_Test is SD59x18_Unit_Test {
    function test_ConvertFrom_MagnitudeLtUnit() external pure {
        assertEq(convert(sd(-1e18 + 1)), 0);
        assertEq(convert(sd(-1)), 0);
        assertEq(convert(sd(0)), 0);
        assertEq(convert(sd(1)), 0);
        assertEq(convert(sd(1e18 - 1)), 0);
    }

    function test_ConvertFrom() external pure {
        assertEq(convert(MIN_SD59x18), MIN_SCALED_SD59x18.unwrap());
        assertEq(convert(MIN_WHOLE_SD59x18), MIN_SCALED_SD59x18.unwrap());
        assertEq(convert(sd(-4.2e45)), -4.2e27);
        assertEq(convert(sd(-1729e18)), -1729);
        assertEq(convert(NEGATIVE_PI), -3);
        assertEq(convert(NEGATIVE_E), -2);
        assertEq(convert(sd(-2e18 - 1)), -2);
        assertEq(convert(sd(-2e18)), -2);
        assertEq(convert(sd(-2e18 + 1)), -1);
        assertEq(convert(sd(-1e18)), -1);
        assertEq(convert(sd(1e18)), 1);
        assertEq(convert(sd(1e18 + 1)), 1);
        assertEq(convert(sd(2e18 - 1)), 1);
        assertEq(convert(sd(2e18)), 2);
        assertEq(convert(sd(2e18 + 1)), 2);
        assertEq(convert(E), 2);
        assertEq(convert(PI), 3);
        assertEq(convert(sd(1729e18)), 1729);
        assertEq(convert(sd(4.2e45)), 4.2e27);
        assertEq(convert(MAX_WHOLE_SD59x18), MAX_SCALED_SD59x18.unwrap());
        assertEq(convert(MAX_SD59x18), MAX_SCALED_SD59x18.unwrap());
    }
}
