// SPDX-License-Identifier: MIT
pragma solidity >=0.8.19 <0.9.0;

import { sqrt } from "src/Common.sol";

import { Base_Test } from "../../Base.t.sol";

contract Common_Sqrt_Test is Base_Test {
    uint256 internal constant MAX_SQRT = type(uint128).max;

    function testFuzz_Sqrt_OfPowerOfTwo(uint8 x) external pure {
        vm.assume(x % 2 == 0);
        assertEq(sqrt(2 ** x), 2 ** (x / 2), "sqrt of a power of two");
    }

    function testFuzz_Sqrt_OfPerfectSquare(uint256 x) external pure {
        x = bound(x, 0, MAX_SQRT);
        assertEq(sqrt(x ** 2), x, "sqrt of a perfect square");
    }

    function testFuzz_Sqrt_OfAlmostPerfectSquare(uint256 x) external pure {
        x = bound(x, 1, MAX_SQRT);
        assertEq(sqrt(x ** 2 - 1), x - 1, "sqrt just below a perfect square");
    }

    function testFuzz_Sqrt_OfVeryLargeNumber(uint256 x) external pure {
        x = bound(x, MAX_SQRT ** 2, type(uint256).max);
        assertEq(sqrt(x), MAX_SQRT, "sqrt at or above the largest perfect square");
    }

    function testFuzz_Sqrt(uint256 x) external pure {
        x = bound(x, 0, MAX_SQRT ** 2 - 1);
        uint256 result = sqrt(x);
        assertLt(result, MAX_SQRT, "sqrt(x) must be below MAX_SQRT when x < MAX_SQRT^2");
        assertLe(result ** 2, x, "sqrt(x)^2 must be at most x");
        assertLt(x, (result + 1) ** 2, "x must be below (sqrt(x) + 1)^2");
    }

    function test_Sqrt_OfPowerOfTwo_AllInputs() external view {
        for (uint256 i = 0; i <= type(uint8).max; i += 2) {
            this.testFuzz_Sqrt_OfPowerOfTwo(uint8(i));
        }
    }
}
