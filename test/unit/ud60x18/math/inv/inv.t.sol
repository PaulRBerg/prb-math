// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { stdError } from "forge-std/src/StdError.sol";

import { ud } from "src/ud60x18/Casting.sol";
import { MAX_UD60x18, MAX_WHOLE_UD60x18, PI, ZERO } from "src/ud60x18/Constants.sol";
import { inv } from "src/ud60x18/Math.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Inv_Unit_Test is UD60x18_Unit_Test {
    function test_RevertWhen_Zero() external {
        UD60x18 x = ZERO;
        vm.expectRevert(stdError.divisionError);
        inv(x);
    }

    function test_Inv() external pure {
        assertEq(inv(ud(1)), 1e36);
        assertEq(inv(ud(0.00001e18)), 100_000e18);
        assertEq(inv(ud(0.05e18)), 20e18);
        assertEq(inv(ud(0.1e18)), 10e18);
        assertEq(inv(ud(1e18)), 1e18);
        assertEq(inv(ud(2e18)), 0.5e18);
        assertEq(inv(PI), 0.318309886183790671e18);
        assertEq(inv(ud(4e18)), 0.25e18);
        assertEq(inv(ud(22e18)), 0.045454545454545454e18);
        assertEq(inv(ud(100.135e18)), 0.00998651820042942e18);
        assertEq(inv(ud(772.05e18)), 0.001295252898128359e18);
        assertEq(inv(ud(2503e18)), 0.000399520575309628e18);
        assertEq(inv(ud(1e36)), 1);
        assertEq(inv(ud(1e36 + 1)), 0);
        assertEq(inv(MAX_WHOLE_UD60x18), 0);
        assertEq(inv(MAX_UD60x18), 0);
    }
}
