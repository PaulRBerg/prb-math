// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { UD60x18, convert, ud } from "src/UD60x18.sol";

import { Base_Test } from "../../../Base.t.sol";

contract UD60x18_Conversions_Fuzz_Test is Base_Test {
    function testFuzz_Convert_FewerDecimals(uint256 x, uint8 decimals) external pure {
        decimals = uint8(bound(decimals, 0, 17));
        uint256 factor = 10 ** (18 - decimals);
        uint256 raw = convert(ud(x), decimals);
        assertEq(raw, x / factor);
        assertEq(convert(raw, decimals), x - x % factor);
    }

    function testFuzz_Convert_MoreDecimals(uint256 x, uint8 decimals) external pure {
        decimals = uint8(bound(decimals, 19, 95));
        uint256 factor = 10 ** (decimals - 18);
        UD60x18 amount = convert(x, decimals);
        assertEq(amount, x / factor);
        assertEq(convert(amount, decimals), x - x % factor);
    }
}
