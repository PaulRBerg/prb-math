// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { SD59x18 } from "src/sd59x18/ValueType.sol";
import { ud21x18, wrap } from "src/ud21x18/Casting.sol";
import { uMAX_UD21x18 } from "src/ud21x18/Constants.sol";
import { PRBMath_UD21x18_IntoUint40_Overflow } from "src/ud21x18/Errors.sol";
import { UD21x18 } from "src/ud21x18/ValueType.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";
import { Base_Test } from "../../../Base.t.sol";

contract UD21x18_Casting_Fuzz_Test is Base_Test {
    function testFuzz_IntoSD59x18(UD21x18 x) external pure {
        assertEq(x.intoSD59x18(), SD59x18.wrap(int256(uint256(UD21x18.unwrap(x)))), "UD21x18 intoSD59x18");
    }

    function testFuzz_IntoUD60x18(UD21x18 x) external pure {
        assertEq(x.intoUD60x18(), UD60x18.wrap(uint256(UD21x18.unwrap(x))), "UD21x18 intoUD60x18");
    }

    function testFuzz_intoUint128(UD21x18 x) external pure {
        assertEq(x.intoUint128(), UD21x18.unwrap(x), "UD21x18 intoUint128");
    }

    function testFuzz_IntoUint256(UD21x18 x) external pure {
        assertEq(x.intoUint256(), uint256(UD21x18.unwrap(x)), "UD21x18 intoUint256");
    }

    function testFuzz_RevertWhen_OverflowUint40(UD21x18 x) external {
        x = _bound(x, uint128(MAX_UINT40) + 1, uMAX_UD21x18);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD21x18_IntoUint40_Overflow.selector, x));
        x.intoUint40();
    }

    function testFuzz_IntoUint40(UD21x18 x) external pure {
        x = _bound(x, 0, uint128(MAX_UINT40));
        assertEq(x.intoUint40(), uint40(UD21x18.unwrap(x)), "UD21x18 intoUint40");
    }

    function testFuzz_ud21x18(uint128 x) external pure {
        assertEq(ud21x18(x), UD21x18.wrap(x), "ud21x18");
    }

    function testFuzz_Unwrap(UD21x18 x) external pure {
        assertEq(x.unwrap(), UD21x18.unwrap(x), "UD21x18 unwrap");
    }

    function testFuzz_Wrap(uint128 x) external pure {
        assertEq(wrap(x), UD21x18.wrap(x), "UD21x18 wrap");
    }
}
