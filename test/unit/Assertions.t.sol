// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { Test } from "forge-std/src/Test.sol";

import { SD1x18 } from "src/sd1x18/ValueType.sol";
import { SD21x18 } from "src/sd21x18/ValueType.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";
import { UD2x18 } from "src/ud2x18/ValueType.sol";
import { UD21x18 } from "src/ud21x18/ValueType.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { PRBMathAssertions } from "../utils/Assertions.sol";

contract PRBMathAssertions_Unit_Test is Test, PRBMathAssertions {
    function test_SD21x18Scalar() external pure {
        SD21x18 min = SD21x18.wrap(type(int128).min);
        SD21x18 max = SD21x18.wrap(type(int128).max);
        assertEq(min, type(int128).min);
        assertEq(type(int128).min, min);
        assertEq(max, type(int128).max, "fixed-point value first");
        assertEq(type(int128).max, max, "raw integer first");
    }

    function test_SD21x18Array() external pure {
        SD21x18[] memory fixedPoint = new SD21x18[](2);
        fixedPoint[0] = SD21x18.wrap(type(int128).min);
        fixedPoint[1] = SD21x18.wrap(type(int128).max);
        int128[] memory raw = new int128[](2);
        raw[0] = type(int128).min;
        raw[1] = type(int128).max;

        assertEq(fixedPoint, raw);
        assertEq(raw, fixedPoint);
        assertEq(fixedPoint, raw, "fixed-point array first");
        assertEq(raw, fixedPoint, "raw array first");
    }

    function test_SD21x18Int64Compatibility() external pure {
        SD21x18[] memory fixedPoint = new SD21x18[](2);
        fixedPoint[0] = SD21x18.wrap(type(int64).min);
        fixedPoint[1] = SD21x18.wrap(-1);
        int64[] memory raw = new int64[](2);
        raw[0] = type(int64).min;
        raw[1] = -1;

        assertEq(fixedPoint[0], raw[0]);
        assertEq(raw[0], fixedPoint[0]);
        assertEq(fixedPoint[1], -1, "fixed-point value first");
        assertEq(-1, fixedPoint[1], "integer literal first");
        assertEq(fixedPoint, raw);
        assertEq(raw, fixedPoint);
        assertEq(fixedPoint, raw, "fixed-point array first");
        assertEq(raw, fixedPoint, "int64 array first");
    }

    function test_SD59x18Array() external pure {
        SD59x18[] memory fixedPoint = new SD59x18[](2);
        fixedPoint[0] = SD59x18.wrap(type(int256).min);
        fixedPoint[1] = SD59x18.wrap(type(int256).max);
        int256[] memory raw = new int256[](2);
        raw[0] = type(int256).min;
        raw[1] = type(int256).max;

        assertEq(fixedPoint, raw);
        assertEq(raw, fixedPoint);
        assertEq(fixedPoint, raw, "fixed-point array first");
        assertEq(raw, fixedPoint, "raw array first");
    }

    function test_SD59x18ArrayAsUnsignedWords() external pure {
        SD59x18[] memory fixedPoint = new SD59x18[](2);
        fixedPoint[0] = SD59x18.wrap(-1);
        fixedPoint[1] = SD59x18.wrap(type(int256).min);
        uint256[] memory words = new uint256[](2);
        words[0] = type(uint256).max;
        words[1] = uint256(1) << 255;

        assertEq(words, fixedPoint);
        assertEq(words, fixedPoint, "legacy unsigned words");
    }

    function test_UD60x18Array() external pure {
        UD60x18[] memory fixedPoint = new UD60x18[](2);
        fixedPoint[0] = UD60x18.wrap(1);
        fixedPoint[1] = UD60x18.wrap(type(uint256).max);
        uint256[] memory raw = new uint256[](2);
        raw[0] = 1;
        raw[1] = type(uint256).max;

        assertEq(fixedPoint, raw);
        assertEq(raw, fixedPoint);
        assertEq(fixedPoint, raw, "fixed-point array first");
        assertEq(raw, fixedPoint, "raw array first");
    }

    function test_SD1x18Array() external pure {
        SD1x18[] memory fixedPoint = new SD1x18[](1);
        fixedPoint[0] = SD1x18.wrap(type(int64).min);
        int64[] memory raw = new int64[](1);
        raw[0] = type(int64).min;

        assertEq(fixedPoint, raw);
        assertEq(raw, fixedPoint);
    }

    function test_UD2x18Array() external pure {
        UD2x18[] memory fixedPoint = new UD2x18[](1);
        fixedPoint[0] = UD2x18.wrap(type(uint64).max);
        uint64[] memory raw = new uint64[](1);
        raw[0] = type(uint64).max;

        assertEq(fixedPoint, raw);
        assertEq(raw, fixedPoint);
    }

    function test_UD21x18Array() external pure {
        UD21x18[] memory fixedPoint = new UD21x18[](1);
        fixedPoint[0] = UD21x18.wrap(type(uint128).max);
        uint128[] memory raw = new uint128[](1);
        raw[0] = type(uint128).max;

        assertEq(fixedPoint, raw);
        assertEq(raw, fixedPoint);
    }

    function test_RevertWhen_SD21x18ArrayDiffersAbove64Bits() external {
        SD21x18[] memory fixedPoint = new SD21x18[](1);
        fixedPoint[0] = SD21x18.wrap(1 << 64);
        int128[] memory raw = new int128[](1);

        vm.expectRevert("medium signed mismatch: [0] != [18446744073709551616]");
        assertEq(raw, fixedPoint, "medium signed mismatch");
    }

    function test_RevertWhen_SD59x18ArrayDiffers() external {
        SD59x18[] memory fixedPoint = new SD59x18[](1);
        fixedPoint[0] = SD59x18.wrap(-2);
        int256[] memory raw = new int256[](1);
        raw[0] = -1;

        vm.expectRevert("signed mismatch: [-1] != [-2]");
        assertEq(raw, fixedPoint, "signed mismatch");
    }

    function test_RevertWhen_SD59x18UnsignedWordDiffers() external {
        SD59x18[] memory fixedPoint = new SD59x18[](1);
        fixedPoint[0] = SD59x18.wrap(-1);
        uint256[] memory words = new uint256[](1);

        vm.expectRevert(
            "unsigned word mismatch: [0] != [115792089237316195423570985008687907853269984665640564039457584007913129639935]"
        );
        assertEq(words, fixedPoint, "unsigned word mismatch");
    }

    function test_RevertWhen_UD60x18ArrayLengthDiffers() external {
        UD60x18[] memory fixedPoint = new UD60x18[](0);
        uint256[] memory raw = new uint256[](1);

        vm.expectRevert("unsigned length mismatch: [0] != []");
        assertEq(raw, fixedPoint, "unsigned length mismatch");
    }
}
