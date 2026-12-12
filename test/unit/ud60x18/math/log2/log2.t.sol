// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { ud } from "src/ud60x18/Casting.sol";
import { E, PI, MAX_UD60x18, MAX_WHOLE_UD60x18, UNIT } from "src/ud60x18/Constants.sol";
import { PRBMath_UD60x18_Log_InputTooSmall } from "src/ud60x18/Errors.sol";
import { log2 } from "src/ud60x18/Math.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Log2_Unit_Test is UD60x18_Unit_Test {
    function test_RevertWhen_LtUnit() external {
        UD60x18 x = UNIT - ud(1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Log_InputTooSmall.selector, x));
        log2(x);
    }

    function test_Log2_PowerOfTwo() external pure {
        assertEq(log2(ud(1e18)), 0);
        assertEq(log2(ud(2e18)), 1e18);
        assertEq(log2(ud(4e18)), 2e18);
        assertEq(log2(ud(8e18)), 3e18);
        assertEq(log2(ud(16e18)), 4e18);
        assertEq(log2(ud(2 ** 195 * 1e18)), 195e18);
    }

    function test_Log2_NotPowerOfTwo() external pure {
        assertEq(log2(ud(1.125e18)), 0.169925001442312346e18);
        assertEq(log2(E), 1_442695040888963394);
        assertEq(log2(PI), 1_651496129472318782);
        assertEq(log2(ud(1e24)), 19_931568569324174075);
        assertEq(log2(MAX_WHOLE_UD60x18), 196_205294292027477728);
        assertEq(log2(MAX_UD60x18), 196_205294292027477728);
    }
}
