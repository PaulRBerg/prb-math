// SPDX-License-Identifier: MIT
pragma solidity >=0.8.19 <0.9.0;

import { msb } from "src/Common.sol";

import { Base_Test } from "../../Base.t.sol";

contract Common_Msb_Test is Base_Test {
    function test_Msb_Zero() external pure {
        assertEq(msb(0), 0);
    }

    function testFuzz_Msb_ShiftsXToOneBit(uint256 x) external pure {
        vm.assume(x != 0);
        assertEq(x >> msb(x), 1, "x >> msb(x)");
    }
}
