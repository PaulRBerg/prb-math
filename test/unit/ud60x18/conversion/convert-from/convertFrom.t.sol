// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { ud } from "src/ud60x18/Casting.sol";
import { E, MAX_WHOLE_UD60x18, MAX_UD60x18, PI } from "src/ud60x18/Constants.sol";
import { convert } from "src/ud60x18/Conversions.sol";
import { PRBMath_UD60x18_Convert_Overflow } from "src/ud60x18/Errors.sol";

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

    function test_ConvertFrom_Decimals() external pure {
        assertEq(convert(PI, 0), convert(PI));
        assertEq(convert(ud(10e18), 6), 10_000_000);
        assertEq(convert(PI, 6), 3_141_592);
        assertEq(convert(MAX_UD60x18, 18), type(uint256).max);
        assertEq(convert(ud(123), 20), 12_300);
        assertEq(convert(ud(1), 95), 1e77);
        assertEq(convert(ud(0), 255), 0);
    }

    function test_RevertWhen_ConvertFrom_ScaledValueOverflows() external {
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Convert_Overflow.selector, uint256(2)));
        convert(ud(2), 95);
    }

    function test_RevertWhen_ConvertFrom_FactorOverflows() external {
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Convert_Overflow.selector, uint256(1)));
        convert(ud(1), 96);
    }
}
