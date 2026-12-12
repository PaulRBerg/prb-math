// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { ud } from "src/ud60x18/Casting.sol";
import { MAX_UD60x18, MAX_WHOLE_UD60x18, ZERO } from "src/ud60x18/Constants.sol";
import { avg } from "src/ud60x18/Math.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Avg_Unit_Test is UD60x18_Unit_Test {
    function test_Avg_BothOperandsZero() external pure {
        assertEq(avg(ZERO, ZERO), ZERO);
    }

    function test_Avg_OnlyOneOperandZero() external pure {
        assertEq(avg(ud(0), ud(3e18)), 1.5e18);
        assertEq(avg(ud(3e18), ud(0)), 1.5e18);
    }

    function test_Avg_NeitherOperandZero_BothOperandsEven() external pure {
        assertEq(avg(ud(2), ud(4)), 3);
        assertEq(avg(ud(2e18), ud(2e18)), 2e18);
        assertEq(avg(ud(4e18), ud(8e18)), 6e18);
        assertEq(avg(ud(99e18), ud(200e18)), 149.5e18);
        assertEq(avg(ud(100e18), ud(200e18)), 150e18);
        assertEq(avg(ud(1e24), ud(1e25)), 5.5e24);
    }

    function test_Avg_NeitherOperandZero_BothOperandsOdd() external pure {
        assertEq(avg(ud(1), ud(3)), 2);
        assertEq(avg(ud(1e18 + 1), ud(1e18 + 1)), 1e18 + 1);
        assertEq(avg(ud(3e18 + 1), ud(7e18 + 1)), 5e18 + 1);
        assertEq(avg(ud(99e18 + 1), ud(199e18 + 1)), 149e18 + 1);
        assertEq(avg(ud(1e24 + 1), ud(1e25 + 1)), 5.5e24 + 1);
        assertEq(avg(MAX_UD60x18, MAX_UD60x18), MAX_UD60x18);
    }

    function test_Avg_NeitherOperandZero_OneOperandEvenTheOtherOdd() external pure {
        assertEq(avg(ud(1), ud(2)), 1);
        assertEq(avg(ud(1e18 + 1), ud(2e18)), 1.5e18);
        assertEq(avg(ud(3e18 + 1), ud(8e18)), 5.5e18);
        assertEq(avg(ud(99e18 + 1), ud(200e18)), 149.5e18);
        assertEq(avg(ud(1e24 + 1), ud(1e25 + 1e18)), 5.5e24 + 0.5e18);
        assertEq(
            avg(MAX_UD60x18, MAX_WHOLE_UD60x18), 115792089237316195423570985008687907853269984665640564039457_292003956564819967
        );
    }
}
