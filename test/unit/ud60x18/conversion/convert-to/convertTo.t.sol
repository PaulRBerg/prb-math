// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { MAX_UD60x18, MAX_WHOLE_UD60x18 } from "src/ud60x18/Constants.sol";
import { convert } from "src/ud60x18/Conversions.sol";
import { PRBMath_UD60x18_Convert_Overflow } from "src/ud60x18/Errors.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract ConvertTo_Unit_Test is UD60x18_Unit_Test {
    function test_RevertWhen_GtMaxPermitted() external {
        uint256 x = MAX_SCALED_UD60x18.unwrap() + 1;
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Convert_Overflow.selector, x));
        convert(x);
    }

    function test_ConvertTo() external pure {
        assertEq(convert(1), 1e18);
        assertEq(convert(2), 2e18);
        assertEq(convert(1729), 1729e18);
        assertEq(convert(1e18), 1e36);
        assertEq(convert(5e18), 5e36);
        assertEq(convert(2.7182e38), 2.7182e56);
        assertEq(convert(3.1415e42), 3.1415e60);
        assertEq(convert(MAX_SCALED_UD60x18.unwrap()), MAX_WHOLE_UD60x18);
    }

    function test_ConvertTo_Decimals() external pure {
        assertEq(convert(42, 0), convert(42));
        assertEq(convert(10_000_000, 6), 10e18);
        assertEq(convert(1, 10), 1e8);
        assertEq(convert(type(uint256).max, 18), MAX_UD60x18);
        assertEq(convert(12_345, 20), 123);
        assertEq(convert(type(uint256).max, 95), 1);
        assertEq(convert(type(uint256).max, 96), 0);
        assertEq(convert(type(uint256).max, 255), 0);
    }

    function test_RevertWhen_ConvertTo_ScaledValueOverflows() external {
        uint256 x = type(uint256).max / 1e12 + 1;
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Convert_Overflow.selector, x));
        convert(x, 6);
    }
}
