// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import {
    PRBMathCastingUint256 as CastingUint256,
    PRBMath_IntoSD1x18_Overflow,
    PRBMath_IntoSD21x18_Overflow,
    PRBMath_IntoSD59x18_Overflow,
    PRBMath_IntoUD2x18_Overflow,
    PRBMath_IntoUD21x18_Overflow
} from "src/casting/Uint256.sol";
import { uMAX_SD1x18 } from "src/sd1x18/Constants.sol";
import { SD1x18 } from "src/sd1x18/ValueType.sol";
import { uMAX_SD21x18 } from "src/sd21x18/Constants.sol";
import { SD21x18 } from "src/sd21x18/ValueType.sol";
import { uMAX_SD59x18 } from "src/sd59x18/Constants.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";
import { uMAX_UD2x18 } from "src/ud2x18/Constants.sol";
import { uMAX_UD21x18 } from "src/ud21x18/Constants.sol";
import { UD2x18 } from "src/ud2x18/ValueType.sol";
import { UD21x18 } from "src/ud21x18/ValueType.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { Base_Test } from "../../Base.t.sol";

contract CastingUint256_Test is Base_Test {
    using CastingUint256 for uint256;

    function testFuzz_RevertWhen_OverflowSD1x18(uint256 x) external {
        x = _bound(x, uint64(uMAX_SD1x18) + 1, type(uint256).max);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_IntoSD1x18_Overflow.selector, x));
        x.intoSD1x18();
    }

    function testFuzz_intoSD1x18(uint256 x) external pure {
        x = _bound(x, 0, uint64(uMAX_SD1x18));
        assertEq(x.intoSD1x18(), SD1x18.wrap(int64(uint64(x))), "uint256 intoSD1x18");
    }

    function testFuzz_RevertWhen_OverflowSD21x18(uint256 x) external {
        x = _bound(x, uint256(uint128(uMAX_SD21x18)) + 1, type(uint256).max);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_IntoSD21x18_Overflow.selector, x));
        x.intoSD21x18();
    }

    function testFuzz_intoSD21x18(uint256 x) external pure {
        x = _bound(x, 0, uint128(uMAX_SD21x18));
        assertEq(x.intoSD21x18(), SD21x18.wrap(int128(uint128(x))), "uint256 intoSD21x18");
    }

    function testFuzz_RevertWhen_OverflowSD59x18(uint256 x) external {
        x = _bound(x, uint256(uMAX_SD59x18) + 1, type(uint256).max);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_IntoSD59x18_Overflow.selector, x));
        x.intoSD59x18();
    }

    function testFuzz_intoSD59x18(uint256 x) external pure {
        x = _bound(x, 0, uint256(uMAX_SD59x18));
        assertEq(x.intoSD59x18(), SD59x18.wrap(int256(x)), "uint256 intoSD59x18");
    }

    function testFuzz_RevertWhen_OverflowUD2x18(uint256 x) external {
        x = _bound(x, uint256(uMAX_UD2x18) + 1, type(uint256).max);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_IntoUD2x18_Overflow.selector, x));
        x.intoUD2x18();
    }

    function testFuzz_intoUD2x18(uint256 x) external pure {
        x = _bound(x, 0, uint256(uMAX_UD2x18));
        assertEq(x.intoUD2x18(), UD2x18.wrap(uint64(x)), "uint256 intoUD2x18");
    }

    function testFuzz_RevertWhen_OverflowUD21x18(uint256 x) external {
        x = _bound(x, uint256(uMAX_UD21x18) + 1, type(uint256).max);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_IntoUD21x18_Overflow.selector, x));
        x.intoUD21x18();
    }

    function testFuzz_intoUD21x18(uint256 x) external pure {
        x = _bound(x, 0, uint256(uMAX_UD21x18));
        assertEq(x.intoUD21x18(), UD21x18.wrap(uint128(x)), "uint256 intoUD21x18");
    }

    function testFuzz_intoUD60x18(uint256 x) external pure {
        assertEq(x.intoUD60x18(), UD60x18.wrap(x), "uint256 intoUD60x18");
    }
}
