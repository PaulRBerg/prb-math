// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19;

import { StdAssertions } from "forge-std/src/StdAssertions.sol";

import { SD1x18 } from "../../src/sd1x18/ValueType.sol";
import { SD21x18 } from "../../src/sd21x18/ValueType.sol";
import { SD59x18 } from "../../src/sd59x18/ValueType.sol";
import { UD2x18 } from "../../src/ud2x18/ValueType.sol";
import { UD21x18 } from "../../src/ud21x18/ValueType.sol";
import { UD60x18 } from "../../src/ud60x18/ValueType.sol";

contract PRBMathAssertions is StdAssertions {
    /*//////////////////////////////////////////////////////////////////////////
                                       SD1X18
    //////////////////////////////////////////////////////////////////////////*/

    function assertEq(SD1x18 a, SD1x18 b) internal pure {
        assertEq(SD1x18.unwrap(a), SD1x18.unwrap(b));
    }

    function assertEq(SD1x18 a, SD1x18 b, string memory err) internal pure {
        assertEq(SD1x18.unwrap(a), SD1x18.unwrap(b), err);
    }

    function assertEq(SD1x18 a, int64 b) internal pure {
        assertEq(SD1x18.unwrap(a), b);
    }

    function assertEq(SD1x18 a, int64 b, string memory err) internal pure {
        assertEq(SD1x18.unwrap(a), b, err);
    }

    function assertEq(int64 a, SD1x18 b) internal pure {
        assertEq(a, SD1x18.unwrap(b));
    }

    function assertEq(int64 a, SD1x18 b, string memory err) internal pure {
        assertEq(a, SD1x18.unwrap(b), err);
    }

    function assertEq(SD1x18[] memory a, SD1x18[] memory b) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b));
    }

    function assertEq(SD1x18[] memory a, SD1x18[] memory b, string memory err) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b), err);
    }

    function assertEq(SD1x18[] memory a, int64[] memory b) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b));
    }

    function assertEq(SD1x18[] memory a, int64[] memory b, string memory err) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b), err);
    }

    function assertEq(int64[] memory a, SD1x18[] memory b) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b));
    }

    function assertEq(int64[] memory a, SD1x18[] memory b, string memory err) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b), err);
    }

    /*//////////////////////////////////////////////////////////////////////////
                                       SD21X18
    //////////////////////////////////////////////////////////////////////////*/

    function assertEq(SD21x18 a, SD21x18 b) internal pure {
        assertEq(SD21x18.unwrap(a), SD21x18.unwrap(b));
    }

    function assertEq(SD21x18 a, SD21x18 b, string memory err) internal pure {
        assertEq(SD21x18.unwrap(a), SD21x18.unwrap(b), err);
    }

    function assertEq(SD21x18 a, int128 b) internal pure {
        assertEq(SD21x18.unwrap(a), b);
    }

    function assertEq(SD21x18 a, int128 b, string memory err) internal pure {
        assertEq(SD21x18.unwrap(a), b, err);
    }

    function assertEq(int128 a, SD21x18 b) internal pure {
        assertEq(a, SD21x18.unwrap(b));
    }

    function assertEq(int128 a, SD21x18 b, string memory err) internal pure {
        assertEq(a, SD21x18.unwrap(b), err);
    }

    function assertEq(SD21x18[] memory a, SD21x18[] memory b) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b));
    }

    function assertEq(SD21x18[] memory a, SD21x18[] memory b, string memory err) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b), err);
    }

    function assertEq(SD21x18[] memory a, int128[] memory b) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b));
    }

    function assertEq(SD21x18[] memory a, int128[] memory b, string memory err) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b), err);
    }

    function assertEq(int128[] memory a, SD21x18[] memory b) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b));
    }

    function assertEq(int128[] memory a, SD21x18[] memory b, string memory err) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b), err);
    }

    function assertEq(SD21x18[] memory a, int64[] memory b) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b));
    }

    function assertEq(SD21x18[] memory a, int64[] memory b, string memory err) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b), err);
    }

    function assertEq(int64[] memory a, SD21x18[] memory b) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b));
    }

    function assertEq(int64[] memory a, SD21x18[] memory b, string memory err) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b), err);
    }

    /*//////////////////////////////////////////////////////////////////////////
                                       SD59X18
    //////////////////////////////////////////////////////////////////////////*/

    function assertEq(SD59x18 a, SD59x18 b) internal pure {
        assertEq(SD59x18.unwrap(a), SD59x18.unwrap(b));
    }

    function assertEq(SD59x18 a, SD59x18 b, string memory err) internal pure {
        assertEq(SD59x18.unwrap(a), SD59x18.unwrap(b), err);
    }

    function assertEq(SD59x18 a, int256 b) internal pure {
        assertEq(SD59x18.unwrap(a), b);
    }

    function assertEq(SD59x18 a, int256 b, string memory err) internal pure {
        assertEq(SD59x18.unwrap(a), b, err);
    }

    function assertEq(int256 a, SD59x18 b) internal pure {
        assertEq(a, SD59x18.unwrap(b));
    }

    function assertEq(int256 a, SD59x18 b, string memory err) internal pure {
        assertEq(a, SD59x18.unwrap(b), err);
    }

    function assertEq(SD59x18[] memory a, SD59x18[] memory b) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b));
    }

    function assertEq(SD59x18[] memory a, SD59x18[] memory b, string memory err) internal pure {
        assertEq(_asInt256Array(a), _asInt256Array(b), err);
    }

    function assertEq(SD59x18[] memory a, int256[] memory b) internal pure {
        assertEq(_asInt256Array(a), b);
    }

    function assertEq(SD59x18[] memory a, int256[] memory b, string memory err) internal pure {
        assertEq(_asInt256Array(a), b, err);
    }

    function assertEq(int256[] memory a, SD59x18[] memory b) internal pure {
        assertEq(a, _asInt256Array(b));
    }

    function assertEq(int256[] memory a, SD59x18[] memory b, string memory err) internal pure {
        assertEq(a, _asInt256Array(b), err);
    }

    // Compare the raw two's-complement words as uint256 values for legacy mixed-array callers.
    function assertEq(uint256[] memory a, SD59x18[] memory b) internal pure {
        assertEq(a, _asUint256Array(b));
    }

    function assertEq(uint256[] memory a, SD59x18[] memory b, string memory err) internal pure {
        assertEq(a, _asUint256Array(b), err);
    }

    /*//////////////////////////////////////////////////////////////////////////
                                       UD2X18
    //////////////////////////////////////////////////////////////////////////*/

    function assertEq(UD2x18 a, UD2x18 b) internal pure {
        assertEq(UD2x18.unwrap(a), UD2x18.unwrap(b));
    }

    function assertEq(UD2x18 a, UD2x18 b, string memory err) internal pure {
        assertEq(UD2x18.unwrap(a), UD2x18.unwrap(b), err);
    }

    function assertEq(UD2x18 a, uint64 b) internal pure {
        assertEq(UD2x18.unwrap(a), uint256(b));
    }

    function assertEq(UD2x18 a, uint64 b, string memory err) internal pure {
        assertEq(UD2x18.unwrap(a), uint256(b), err);
    }

    function assertEq(uint64 a, UD2x18 b) internal pure {
        assertEq(uint256(a), UD2x18.unwrap(b));
    }

    function assertEq(uint64 a, UD2x18 b, string memory err) internal pure {
        assertEq(uint256(a), UD2x18.unwrap(b), err);
    }

    function assertEq(UD2x18[] memory a, UD2x18[] memory b) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b));
    }

    function assertEq(UD2x18[] memory a, UD2x18[] memory b, string memory err) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b), err);
    }

    function assertEq(UD2x18[] memory a, uint64[] memory b) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b));
    }

    function assertEq(UD2x18[] memory a, uint64[] memory b, string memory err) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b), err);
    }

    function assertEq(uint64[] memory a, UD2x18[] memory b) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b));
    }

    function assertEq(uint64[] memory a, UD2x18[] memory b, string memory err) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b), err);
    }

    /*//////////////////////////////////////////////////////////////////////////
                                       UD21X18
    //////////////////////////////////////////////////////////////////////////*/

    function assertEq(UD21x18 a, UD21x18 b) internal pure {
        assertEq(UD21x18.unwrap(a), UD21x18.unwrap(b));
    }

    function assertEq(UD21x18 a, UD21x18 b, string memory err) internal pure {
        assertEq(UD21x18.unwrap(a), UD21x18.unwrap(b), err);
    }

    function assertEq(UD21x18 a, uint128 b) internal pure {
        assertEq(UD21x18.unwrap(a), uint256(b));
    }

    function assertEq(UD21x18 a, uint128 b, string memory err) internal pure {
        assertEq(UD21x18.unwrap(a), uint256(b), err);
    }

    function assertEq(uint128 a, UD21x18 b) internal pure {
        assertEq(uint256(a), UD21x18.unwrap(b));
    }

    function assertEq(uint128 a, UD21x18 b, string memory err) internal pure {
        assertEq(uint256(a), UD21x18.unwrap(b), err);
    }

    function assertEq(UD21x18[] memory a, UD21x18[] memory b) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b));
    }

    function assertEq(UD21x18[] memory a, UD21x18[] memory b, string memory err) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b), err);
    }

    function assertEq(UD21x18[] memory a, uint128[] memory b) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b));
    }

    function assertEq(UD21x18[] memory a, uint128[] memory b, string memory err) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b), err);
    }

    function assertEq(uint128[] memory a, UD21x18[] memory b) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b));
    }

    function assertEq(uint128[] memory a, UD21x18[] memory b, string memory err) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b), err);
    }

    /*//////////////////////////////////////////////////////////////////////////
                                       UD60X18
    //////////////////////////////////////////////////////////////////////////*/

    function assertEq(UD60x18 a, UD60x18 b) internal pure {
        assertEq(UD60x18.unwrap(a), UD60x18.unwrap(b));
    }

    function assertEq(UD60x18 a, UD60x18 b, string memory err) internal pure {
        assertEq(UD60x18.unwrap(a), UD60x18.unwrap(b), err);
    }

    function assertEq(UD60x18 a, uint256 b) internal pure {
        assertEq(UD60x18.unwrap(a), b);
    }

    function assertEq(UD60x18 a, uint256 b, string memory err) internal pure {
        assertEq(UD60x18.unwrap(a), b, err);
    }

    function assertEq(uint256 a, UD60x18 b) internal pure {
        assertEq(a, UD60x18.unwrap(b));
    }

    function assertEq(uint256 a, UD60x18 b, string memory err) internal pure {
        assertEq(a, UD60x18.unwrap(b), err);
    }

    function assertEq(UD60x18[] memory a, UD60x18[] memory b) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b));
    }

    function assertEq(UD60x18[] memory a, UD60x18[] memory b, string memory err) internal pure {
        assertEq(_asUint256Array(a), _asUint256Array(b), err);
    }

    function assertEq(UD60x18[] memory a, uint256[] memory b) internal pure {
        assertEq(_asUint256Array(a), b);
    }

    function assertEq(UD60x18[] memory a, uint256[] memory b, string memory err) internal pure {
        assertEq(_asUint256Array(a), b, err);
    }

    function assertEq(uint256[] memory a, UD60x18[] memory b) internal pure {
        assertEq(a, _asUint256Array(b));
    }

    function assertEq(uint256[] memory a, UD60x18[] memory b, string memory err) internal pure {
        assertEq(a, _asUint256Array(b), err);
    }

    /*//////////////////////////////////////////////////////////////////////////
                                      ARRAY VIEWS
    //////////////////////////////////////////////////////////////////////////*/

    // Memory arrays store each element in a 32-byte word, so these views reuse the original memory allocation.
    function _asInt256Array(SD1x18[] memory values) private pure returns (int256[] memory result) {
        assembly {
            result := values
        }
    }

    function _asInt256Array(int64[] memory values) private pure returns (int256[] memory result) {
        assembly {
            result := values
        }
    }

    function _asInt256Array(SD21x18[] memory values) private pure returns (int256[] memory result) {
        assembly {
            result := values
        }
    }

    function _asInt256Array(int128[] memory values) private pure returns (int256[] memory result) {
        assembly {
            result := values
        }
    }

    function _asInt256Array(SD59x18[] memory values) private pure returns (int256[] memory result) {
        assembly {
            result := values
        }
    }

    function _asUint256Array(SD59x18[] memory values) private pure returns (uint256[] memory result) {
        assembly {
            result := values
        }
    }

    function _asUint256Array(UD2x18[] memory values) private pure returns (uint256[] memory result) {
        assembly {
            result := values
        }
    }

    function _asUint256Array(uint64[] memory values) private pure returns (uint256[] memory result) {
        assembly {
            result := values
        }
    }

    function _asUint256Array(UD21x18[] memory values) private pure returns (uint256[] memory result) {
        assembly {
            result := values
        }
    }

    function _asUint256Array(uint128[] memory values) private pure returns (uint256[] memory result) {
        assembly {
            result := values
        }
    }

    function _asUint256Array(UD60x18[] memory values) private pure returns (uint256[] memory result) {
        assembly {
            result := values
        }
    }
}
