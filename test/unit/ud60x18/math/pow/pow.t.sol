// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { ud } from "src/ud60x18/Casting.sol";
import { E, PI, UNIT, ZERO } from "src/ud60x18/Constants.sol";
import { PRBMath_UD60x18_Exp2_InputTooBig } from "src/ud60x18/Errors.sol";
import { pow, powu } from "src/ud60x18/Math.sol";
import { UD60x18 } from "src/ud60x18/ValueType.sol";

import { UD60x18_Unit_Test } from "../../UD60x18.t.sol";

contract Pow_Unit_Test is UD60x18_Unit_Test {
    function test_Pow_BaseZero_ExponentZero() external pure {
        assertEq(pow(ZERO, ZERO), UNIT);
    }

    function test_Pow_BaseZero_ExponentNotZero() external pure {
        assertEq(pow(ZERO, PI), ZERO);
    }

    function test_Pow_BaseUnit() external pure {
        assertEq(pow(UNIT, PI), UNIT);
    }

    function test_Pow_ExponentZero() external pure {
        assertEq(pow(PI, ZERO), UNIT);
    }

    function test_Pow_ExponentUnit() external pure {
        assertEq(pow(PI, UNIT), PI);
    }

    function test_Pow_BaseGtUnit() external pure {
        assertEq(pow(ud(1e18 + 1), ud(2e18)), 1e18 + 1);
        assertEq(pow(ud(2e18), ud(1.5e18)), 2_828427124746190097);
        assertEq(pow(E, ud(1.66976e18)), 5_310893029888037560);
        assertEq(pow(E, E), 15_154262241479263793);
        assertEq(pow(PI, PI), 36_462159607207910473);
        assertEq(pow(ud(11e18), ud(28.5e18)), 478290249106383504389245497918_050372801213485439);
        assertEq(pow(ud(32.15e18), ud(23.99e18)), 1436387590627448555101723413293079116_943375472179194989);
        assertEq(pow(ud(406e18), ud(0.25e18)), 4_488812947719016318);
        assertEq(pow(ud(1729e18), ud(0.98e18)), 1489_495149922256917866);
        assertEq(pow(ud(33441e18), ud(2.1891e18)), 8018621589_681923269491820156);
        assertEq(
            pow(ud(340282366920938463463374607431768211455e18), ud(1e18 + 1)),
            340282366920938487757736552507248225013_000000000004316573
        );
        assertEq(pow(ud(2 ** 192 * 1e18 - 1), ud(1e18 - 1)), 6277101735386679823624773486129835356722228023657461399187e18);
    }

    function test_Pow_BaseLtUnit() external pure {
        assertEq(pow(ud(1), ud(1.78e18)), 0);
        assertEq(pow(ud(0.01e18), E), 0.000003659622955309e18);
        assertEq(pow(ud(0.125e18), PI), 0.001454987061394186e18);
        assertEq(pow(ud(0.25e18), ud(3e18)), 0.015625e18);
        assertEq(pow(ud(0.45e18), ud(2.2e18)), 0.172610627076774731e18);
        assertEq(pow(ud(0.5e18), ud(0.481e18)), 0.716480825186549911e18);
        assertEq(pow(ud(0.6e18), ud(0.95e18)), 0.615522152723696171e18);
        assertEq(pow(ud(0.7e18), ud(3.1e18)), 0.330981655626097448e18);
        assertEq(pow(ud(0.75e18), ud(4e18)), 0.316406250000000008e18);
        assertEq(pow(ud(0.8e18), ud(5e18)), 0.327680000000000015e18);
        assertEq(pow(ud(0.9e18), ud(2.5e18)), 0.768433471420916194e18);
        assertEq(pow(ud(1e18 - 1), ud(0.08e18)), 1e18);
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
        vm.expectRevert(abi.encodeWithSelector(PRBMath_UD60x18_Exp2_InputTooBig.selector, UD60x18.wrap(192e18)));
        pow(UD60x18.wrap(4e18), UD60x18.wrap(96e18));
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
