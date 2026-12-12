// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { SD59x18 } from "src/sd59x18/ValueType.sol";
import { ud2x18, wrap } from "src/ud2x18/Casting.sol";
import { uMAX_UD2x18 } from "src/ud2x18/Constants.sol";
import { PRBMath_UD2x18_IntoUint40_Overflow } from "src/ud2x18/Errors.sol";
import { UD2x18 } from "src/ud2x18/ValueType.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { Base_Test } from "../../../Base.t.sol";

contract UD2x18_Casting_Fuzz_Test is Base_Test {
    function testFuzz_IntoSD59x18(UD2x18 x) external pure {
        assertEq(x.intoSD59x18(), SD59x18.wrap(int256(uint256(UD2x18.unwrap(x)))), "UD2x18 intoSD59x18");
    }

    function testFuzz_IntoUD60x18(UD2x18 x) external pure {
        assertEq(x.intoUD60x18(), UD60x18.wrap(uint256(UD2x18.unwrap(x))), "UD2x18 intoUD60x18");
    }

    function testFuzz_IntoUint128(UD2x18 x) external pure {
        assertEq(x.intoUint128(), uint128(UD2x18.unwrap(x)), "UD2x18 intoUint128");
    }

    function testFuzz_IntoUint256(UD2x18 x) external pure {
        assertEq(x.intoUint256(), uint256(UD2x18.unwrap(x)), "UD2x18 intoUint256");
    }

    function testFuzz_RevertWhen_OverflowUint40(UD2x18 x) external {
        x = _bound(x, uint64(MAX_UINT40) + 1, uMAX_UD2x18);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD2x18_IntoUint40_Overflow.selector, x));
        x.intoUint40();
    }

    function testFuzz_IntoUint40(UD2x18 x) external pure {
        x = _bound(x, 0, uint64(MAX_UINT40));
        assertEq(x.intoUint40(), uint40(UD2x18.unwrap(x)), "UD2x18 intoUint40");
    }

    function testFuzz_ud2x18(uint64 x) external pure {
        assertEq(ud2x18(x), UD2x18.wrap(x), "ud2x18");
    }

    function testFuzz_Unwrap(UD2x18 x) external pure {
        assertEq(x.unwrap(), UD2x18.unwrap(x), "UD2x18 unwrap");
    }

    function testFuzz_Wrap(uint64 x) external pure {
        assertEq(wrap(x), UD2x18.wrap(x), "UD2x18 wrap");
    }
}
