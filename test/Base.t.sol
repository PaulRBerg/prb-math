// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { Vm } from "forge-std/src/Vm.sol";

import { PRBMathAssertions } from "./utils/Assertions.sol";
import { PRBMathUtils } from "./utils/Utils.sol";

abstract contract Base_Test is PRBMathAssertions, PRBMathUtils {
    Vm internal constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code")))));

    int256 internal constant MAX_INT256 = type(int256).max;
    int256 internal constant MIN_INT256 = type(int256).min;
    uint128 internal constant MAX_UINT128 = type(uint128).max;
    uint40 internal constant MAX_UINT40 = type(uint40).max;
}
