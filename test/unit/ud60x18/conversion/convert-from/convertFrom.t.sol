// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { ud } from "src/ud60x18/Casting.sol";
import { E, MAX_WHOLE_UD60x18, MAX_UD60x18, PI } from "src/ud60x18/Constants.sol";
import { convert } from "src/ud60x18/Conversions.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract ConvertFrom_Unit_Test is UD60x18_Unit_Test {
    function test_ConvertFrom_LtUnit() external pure {
        assertEq(convert(ud(0)), 0);
        assertEq(convert(ud(1)), 0);
        assertEq(convert(ud(1e18 - 1)), 0);
    }

    function test_ConvertFrom() external pure {
        assertEq(convert(ud(1e18)), 1);
        assertEq(convert(ud(1e18 + 1)), 1);
        assertEq(convert(ud(2e18 - 1)), 1);
        assertEq(convert(ud(2e18)), 2);
        assertEq(convert(ud(2e18 + 1)), 2);
        assertEq(convert(E), 2);
        assertEq(convert(PI), 3);
        assertEq(convert(ud(1729e18)), 1729);
        assertEq(convert(ud(4.2e45)), 4.2e27);
        assertEq(convert(MAX_WHOLE_UD60x18), MAX_SCALED_UD60x18.unwrap());
        assertEq(convert(MAX_UD60x18), MAX_SCALED_UD60x18.unwrap());
    }
}
