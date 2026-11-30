// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { E, PI, UNIT, ZERO } from "src/ud60x18/Constants.sol";
import { PRBMath_UD60x18_Exp2_InputTooBig } from "src/ud60x18/Errors.sol";
import { pow, powu } from "src/ud60x18/Math.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Pow_Unit_Test is UD60x18_Unit_Test {
    function test_Pow_BaseZero_ExponentZero() external pure {
        UD60x18 x = ZERO;
        UD60x18 y = ZERO;
        UD60x18 actual = pow(x, y);
        UD60x18 expected = UNIT;
        assertEq(actual, expected, "UD60x18 pow");
    }

    function test_Pow_BaseZero_ExponentNotZero() external pure {
        UD60x18 x = ZERO;
        UD60x18 y = PI;
        UD60x18 actual = pow(x, y);
        UD60x18 expected = ZERO;
        assertEq(actual, expected, "UD60x18 pow");
    }

    modifier whenBaseNotZero() {
        _;
    }

    function test_Pow_BaseUnit() external pure whenBaseNotZero {
        UD60x18 x = UNIT;
        UD60x18 y = PI;
        UD60x18 actual = pow(x, y);
        UD60x18 expected = UNIT;
        assertEq(actual, expected, "UD60x18 pow");
    }

    modifier whenBaseNotUnit() {
        _;
    }

    function test_Pow_ExponentZero() external pure whenBaseNotZero whenBaseNotUnit {
        UD60x18 x = PI;
        UD60x18 y = ZERO;
        UD60x18 actual = pow(x, y);
        UD60x18 expected = UNIT;
        assertEq(actual, expected, "UD60x18 pow");
    }

    modifier whenExponentNotZero() {
        _;
    }

    function test_Pow_ExponentUnit() external pure whenBaseNotZero whenBaseNotUnit whenExponentNotZero {
        UD60x18 x = PI;
        UD60x18 y = UNIT;
        UD60x18 actual = pow(x, y);
        UD60x18 expected = x;
        assertEq(actual, expected, "UD60x18 pow");
    }

    modifier whenExponentNotUnit() {
        _;
    }

    function baseGtUnitSets() internal returns (Set[] memory) {
        delete sets;
        sets.push(set({ x: 1e18 + 1, y: 2e18, expected: 1e18 + 1 }));
        sets.push(set({ x: 2e18, y: 1.5e18, expected: 2_828427124746190097 }));
        sets.push(set({ x: E, y: 1.66976e18, expected: 5_310893029888037560 }));
        sets.push(set({ x: E, y: E, expected: 15_154262241479263793 }));
        sets.push(set({ x: PI, y: PI, expected: 36_462159607207910473 }));
        sets.push(set({ x: 11e18, y: 28.5e18, expected: 478290249106383504389245497918_050372801213485439 }));
        sets.push(set({ x: 32.15e18, y: 23.99e18, expected: 1436387590627448555101723413293079116_943375472179194989 }));
        sets.push(set({ x: 406e18, y: 0.25e18, expected: 4_488812947719016318 }));
        sets.push(set({ x: 1729e18, y: 0.98e18, expected: 1489_495149922256917866 }));
        sets.push(set({ x: 33441e18, y: 2.1891e18, expected: 8018621589_681923269491820156 }));
        sets.push(
            set({
                x: 340282366920938463463374607431768211455e18,
                y: 1e18 + 1,
                expected: 340282366920938487757736552507248225013_000000000004316573
            })
        );
        sets.push(
            set({ x: 2 ** 192 * 1e18 - 1, y: 1e18 - 1, expected: 6277101735386679823624773486129835356722228023657461399187e18 })
        );
        return sets;
    }

    function test_Pow_BaseGtUnit()
        external
        parameterizedTest(baseGtUnitSets())
        whenBaseNotZero
        whenBaseNotUnit
        whenExponentNotZero
        whenExponentNotUnit
    {
        UD60x18 actual = pow(s.x, s.y);
        assertEq(actual, s.expected);
    }

    function baseLtUnitSets() internal returns (Set[] memory) {
        delete sets;
        sets.push(set({ x: 0.000000000000000001e18, y: 1.78e18, expected: 0 }));
        sets.push(set({ x: 0.01e18, y: E, expected: 0.000003659622955309e18 }));
        sets.push(set({ x: 0.125e18, y: PI, expected: 0.001454987061394186e18 }));
        sets.push(set({ x: 0.25e18, y: 3e18, expected: 0.015625e18 }));
        sets.push(set({ x: 0.45e18, y: 2.2e18, expected: 0.172610627076774731e18 }));
        sets.push(set({ x: 0.5e18, y: 0.481e18, expected: 0.716480825186549911e18 }));
        sets.push(set({ x: 0.6e18, y: 0.95e18, expected: 0.615522152723696171e18 }));
        sets.push(set({ x: 0.7e18, y: 3.1e18, expected: 0.330981655626097448e18 }));
        sets.push(set({ x: 0.75e18, y: 4e18, expected: 0.316406250000000008e18 }));
        sets.push(set({ x: 0.8e18, y: 5e18, expected: 0.327680000000000015e18 }));
        sets.push(set({ x: 0.9e18, y: 2.5e18, expected: 0.768433471420916194e18 }));
        sets.push(set({ x: 1e18 - 1, y: 0.08e18, expected: 1e18 }));
        return sets;
    }

    function test_Pow_BaseLtUnit()
        external
        parameterizedTest(baseLtUnitSets())
        whenBaseNotZero
        whenBaseNotUnit
        whenExponentNotZero
        whenExponentNotUnit
    {
        UD60x18 actual = pow(s.x, s.y);
        assertEq(actual, s.expected);
    }

    function test_Pow_AboveUnitBase_ExponentAboveUnit() external pure {
        assertEq(pow(UD60x18.wrap(10e18), UD60x18.wrap(1e18 + 1)), UD60x18.wrap(10e18));
    }

    function test_Pow_BelowUnitBase_ExponentAboveUnit() external pure {
        assertEq(pow(UD60x18.wrap(0.9e18), UD60x18.wrap(1e18 + 1)), UD60x18.wrap(0.9e18));
    }

    function test_Pow_BelowUnitBase_ReciprocalExp2Limit() external pure {
        UD60x18 x = UD60x18.wrap(0.5e18);
        assertEq(pow(x, UD60x18.wrap(192e18 - 1)), ZERO);
        assertEq(pow(x, UD60x18.wrap(192e18)), ZERO);
    }

    function test_Pow_BelowUnitBase_AgreesWithPowuOnUnderflow() external pure {
        UD60x18 x = UD60x18.wrap(0.5e18);
        UD60x18 expected = powu(x, 200);
        assertEq(expected, ZERO);
        assertEq(pow(x, UD60x18.wrap(200e18)), expected);
    }

    function test_Pow_BelowUnitBase_ReciprocalProductOverflows() external pure {
        // The raw product would wrap to zero, even though the scaled product fits in uint256.
        assertEq(pow(UD60x18.wrap(0.5e18), UD60x18.wrap(1 << 255)), ZERO);
        // The scaled product itself would overflow.
        assertEq(pow(UD60x18.wrap(0.25e18), UD60x18.wrap(type(uint256).max)), ZERO);
    }

    function test_Pow_BelowUnitBase_FractionalReciprocalLog() external pure {
        assertEq(pow(UD60x18.wrap(0.75e18), UD60x18.wrap(500e18 + 1)), ZERO);
    }

    function test_Pow_BelowUnitBase_PrecisionFloor() external pure {
        UD60x18 x = UD60x18.wrap(0.5e18);
        assertEq(pow(x, UD60x18.wrap(59e18)), UD60x18.wrap(1));
        assertEq(pow(x, UD60x18.wrap(60e18)), ZERO);
    }

    function test_Pow_BelowUnitBase_ReciprocalLogRoundsToZero() external pure {
        UD60x18 x = UD60x18.wrap(1e18 - 1);
        assertEq(pow(x, UD60x18.wrap(2e18)), x);
    }

    function test_RevertWhen_Pow_AboveUnitBase_Exp2Limit() external {
        UD60x18 y = UD60x18.wrap(192e18);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Exp2_InputTooBig.selector, y));
        pow(UD60x18.wrap(2e18), y);
    }

    function test_Pow_BaseUnitNeighbors() external pure {
        assertEq(pow(UD60x18.wrap(1e18 + 1), UD60x18.wrap(1e18 + 1)), UD60x18.wrap(1e18 + 1));
        assertEq(pow(UD60x18.wrap(1e18 + 1), UD60x18.wrap(1e18 - 1)), UNIT);
        assertEq(pow(UD60x18.wrap(1e18 - 1), UD60x18.wrap(1e18 + 1)), UD60x18.wrap(1e18 - 1));
        assertEq(pow(UD60x18.wrap(1e18 - 1), UD60x18.wrap(1e18 - 1)), UNIT);
    }

    function test_Pow_ExponentUnitNeighbors() external pure {
        assertExponentUnitNeighbors(1);
        assertExponentUnitNeighbors(1e9);
        assertExponentUnitNeighbors(0.9e18);
        assertExponentUnitNeighbors(10e18);
        assertExponentUnitNeighbors(1e36);
    }

    function assertExponentUnitNeighbors(uint256 raw) internal pure {
        UD60x18 x = UD60x18.wrap(raw);
        uint256 below = pow(x, UD60x18.wrap(1e18 - 1)).unwrap();
        uint256 above = pow(x, UD60x18.wrap(1e18 + 1)).unwrap();
        assertEq(pow(x, UNIT), x);
        if (raw > 1e18) {
            assertLe(below, raw);
            assertGe(above, raw);
        } else {
            assertGe(below, raw);
            assertLe(above, raw);
        }
    }
}
