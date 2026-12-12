// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd21x18, wrap } from "src/sd21x18/Casting.sol";
import { SD21x18 } from "src/sd21x18/ValueType.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";
import { MAX_SD21x18, MIN_SD21x18 } from "src/sd21x18/Constants.sol";
import {
    PRBMath_SD21x18_ToUD60x18_Underflow,
    PRBMath_SD21x18_ToUint128_Underflow,
    PRBMath_SD21x18_ToUint256_Underflow,
    PRBMath_SD21x18_ToUint40_Overflow,
    PRBMath_SD21x18_ToUint40_Underflow
} from "src/sd21x18/Errors.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { Base_Test } from "../../../Base.t.sol";

contract Casting_Fuzz_Test is Base_Test {
    function testFuzz_IntoSD59x18(SD21x18 x) external pure {
        assertEq(x.intoSD59x18(), SD59x18.wrap(int256(SD21x18.unwrap(x))), "SD21x18 intoSD59x18");
    }

    function testFuzz_RevertWhen_UnderflowUD60x18(SD21x18 x) external {
        x = _bound(x, MIN_SD21x18, -1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD21x18_ToUD60x18_Underflow.selector, x));
        x.intoUD60x18();
    }

    function testFuzz_IntoUD60x18(SD21x18 x) external pure {
        x = _bound(x, 0, MAX_SD21x18);
        assertEq(x.intoUD60x18(), UD60x18.wrap(uint128(SD21x18.unwrap(x))), "SD21x18 intoUD60x18");
    }

    function testFuzz_RevertWhen_UnderflowUint128(SD21x18 x) external {
        x = _bound(x, MIN_SD21x18, -1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD21x18_ToUint128_Underflow.selector, x));
        x.intoUint128();
    }

    function testFuzz_IntoUint128(SD21x18 x) external pure {
        x = _bound(x, 0, MAX_SD21x18);
        assertEq(x.intoUint128(), uint128(SD21x18.unwrap(x)), "SD21x18 intoUint128");
    }

    function testFuzz_RevertWhen_UnderflowUint256(SD21x18 x) external {
        x = _bound(x, MIN_SD21x18, -1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD21x18_ToUint256_Underflow.selector, x));
        x.intoUint256();
    }

    function testFuzz_IntoUint256(SD21x18 x) external pure {
        x = _bound(x, 0, MAX_SD21x18);
        assertEq(x.intoUint256(), uint128(SD21x18.unwrap(x)), "SD21x18 intoUint256");
    }

    function testFuzz_RevertWhen_OverflowUint40(SD21x18 x) external {
        x = _bound(x, int64(uint64(MAX_UINT40)) + 1, MAX_SD21x18);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD21x18_ToUint40_Overflow.selector, x));
        x.intoUint40();
    }

    function testFuzz_RevertWhen_UnderflowUint40(SD21x18 x) external {
        x = _bound(x, MIN_SD21x18, -1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD21x18_ToUint40_Underflow.selector, x));
        x.intoUint40();
    }

    function testFuzz_IntoUint40(SD21x18 x) external pure {
        x = _bound(x, 0, int128(uint128(MAX_UINT40)));
        assertEq(x.intoUint40(), uint40(uint128(SD21x18.unwrap(x))), "SD21x18 intoUint40");
    }

    function testFuzz_sd21x18(int128 x) external pure {
        assertEq(sd21x18(x), SD21x18.wrap(x), "SD21x18");
    }

    function testFuzz_Unwrap(SD21x18 x) external pure {
        assertEq(x.unwrap(), SD21x18.unwrap(x), "SD21x18 unwrap");
    }

    function testFuzz_Wrap(int128 x) external pure {
        assertEq(wrap(x), SD21x18.wrap(x), "SD21x18 wrap");
    }
}
