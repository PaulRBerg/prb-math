// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { PRBMathCastingUint40 as CastingUint40 } from "src/casting/Uint40.sol";
import { SD1x18 } from "src/sd1x18/ValueType.sol";
import { SD21x18 } from "src/sd21x18/ValueType.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";
import { UD2x18 } from "src/ud2x18/ValueType.sol";
import { UD21x18 } from "src/ud21x18/ValueType.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { Base_Test } from "../../Base.t.sol";

contract CastingUint40_Test is Base_Test {
    using CastingUint40 for uint40;

    function testFuzz_intoSD1x18(uint40 x) external pure {
        assertEq(x.intoSD1x18(), SD1x18.wrap(int64(uint64(x))), "uint40 intoSD1x18");
    }

    function testFuzz_intoSD21x18(uint40 x) external pure {
        assertEq(x.intoSD21x18(), SD21x18.wrap(int128(uint128(x))), "uint40 intoSD21x18");
    }

    function testFuzz_intoSD59x18(uint40 x) external pure {
        assertEq(x.intoSD59x18(), SD59x18.wrap(int256(uint256(x))), "uint40 intoSD59x18");
    }

    function testFuzz_intoUD2x18(uint40 x) external pure {
        assertEq(x.intoUD2x18(), UD2x18.wrap(uint64(x)), "uint40 intoUD2x18");
    }

    function testFuzz_intoUD21x18(uint40 x) external pure {
        assertEq(x.intoUD21x18(), UD21x18.wrap(uint128(x)), "uint40 intoUD21x18");
    }

    function testFuzz_intoUD60x18(uint40 x) external pure {
        assertEq(x.intoUD60x18(), UD60x18.wrap(uint256(x)), "uint40 intoUD60x18");
    }
}
