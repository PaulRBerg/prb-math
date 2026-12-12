// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.19 <0.9.0;

import { sd } from "src/sd59x18/Casting.sol";
import { E, PI, UNIT, ZERO } from "src/sd59x18/Constants.sol";
import { PRBMath_SD59x18_Log_InputTooSmall } from "src/sd59x18/Errors.sol";
import { pow } from "src/sd59x18/Math.sol";
import { SD59x18 } from "src/sd59x18/ValueType.sol";

import { SD59x18_Unit_Test } from "../../SD59x18.t.sol";

contract Pow_Unit_Test is SD59x18_Unit_Test {
    function test_Pow_BaseZero_ExponentZero() external pure {
        assertEq(pow(ZERO, ZERO), UNIT);
    }

    function test_Pow_BaseZero_ExponentNotZero() external pure {
        assertEq(pow(ZERO, UNIT), ZERO);
    }

    function test_Pow_BaseUnit() external pure {
        assertEq(pow(UNIT, sd(-1e18)), UNIT);
        assertEq(pow(UNIT, NEGATIVE_PI), UNIT);
        assertEq(pow(UNIT, sd(2e18)), UNIT);
        assertEq(pow(UNIT, PI), UNIT);
    }

    function test_Pow_ExponentZero() external pure {
        assertEq(pow(PI, ZERO), UNIT);
    }

    function test_Pow_ExponentUnit() external pure {
        assertEq(pow(PI, UNIT), PI);
    }

    function test_Pow_NegativeExponent() external pure {
        assertEq(pow(sd(1), sd(-1)), 1e18 + 40);
        assertEq(pow(sd(0.000000000001e18), sd(-4.4e9)), 1_000000121576500300);
        assertEq(pow(sd(0.1e18), sd(-0.8e18)), 6_309573444801932444);
        assertEq(pow(sd(0.24e18), sd(-11e18)), 6571678_991286039528731186);
        assertEq(pow(sd(0.5e18), sd(-0.7373e18)), 1_667053032211341971);
        assertEq(pow(sd(0.799291e18), sd(-69e18)), 5168450_048540730175583501);
        assertEq(pow(sd(2e18), sd(-1.5e18)), 0.353553390593273762e18);
        assertEq(pow(E, NEGATIVE_E), 0.065988035845312538e18);
        assertEq(pow(E, sd(-1.66976e18)), 0.18829225035644931e18);
        assertEq(pow(PI, sd(-1.5e18)), 0.179587122125166564e18);
        assertEq(pow(sd(11e18), sd(-28.5e18)), 0);
        assertEq(pow(sd(32.15e18), sd(-23.99e18)), 0);
        assertEq(pow(sd(406e18), sd(-0.25e18)), 0.222776046060941016e18);
        assertEq(pow(sd(1729e18), sd(-0.98e18)), 0.00067136841637396e18);
        assertEq(pow(sd(33441e18), sd(-2.1891e18)), 0.000000000124709713e18);
        assertEq(pow(sd(2 ** 128 * 1e18 - 1), sd(-1e18)), 0);
        assertEq(pow(sd(2 ** 192 * 1e18 - 1), sd(-1e18)), 0);
    }

    function test_Pow_PositiveExponent() external pure {
        assertEq(pow(sd(1), sd(1)), 0.99999999999999996e18);
        assertEq(pow(sd(1e6), sd(4.4e9)), 0.99999987842351448e18);
        assertEq(pow(sd(0.1e18), sd(0.8e18)), 0.158489319246111349e18);
        assertEq(pow(sd(0.24e18), sd(11e18)), 0.000000152168114316e18);
        assertEq(pow(sd(0.5e18), sd(0.7373e18)), 0.59986094064056398e18);
        assertEq(pow(sd(0.799291e18), sd(69e18)), 0.000000193481602919e18);
        assertEq(pow(sd(2e18), sd(1.5e18)), 2_828427124746190097);
        assertEq(pow(E, E), 15_154262241479263793);
        assertEq(pow(E, sd(1.66976e18)), 5_310893029888037560);
        assertEq(pow(PI, PI), 36_462159607207910473);
        assertEq(pow(sd(11e18), sd(28.5e18)), 478290249106383504389245497918_050372801213485439);
        assertEq(pow(sd(32.15e18), sd(23.99e18)), 1436387590627448555101723413293079116_943375472179194989);
        assertEq(pow(sd(406e18), sd(0.25e18)), 4_488812947719016318);
        assertEq(pow(sd(1729e18), sd(0.98e18)), 1489_495149922256917866);
        assertEq(pow(sd(33441e18), sd(2.1891e18)), 8018621589_681923269491820156);
        assertEq(
            pow(sd(340282366920938463463374607431768211455e18), sd(1e18 + 1)),
            340282366920938487757736552507248225013_000000000004316573
        );
        assertEq(pow(sd(2 ** 192 * 1e18 - 1), sd(1e18 - 1)), 6277101735386679823624773486129835356722228023657461399187e18);
    }

    function test_Pow_AboveUnitBase_ExponentAboveUnit() external pure {
        assertEq(pow(SD59x18.wrap(10e18), SD59x18.wrap(1e18 + 1)), SD59x18.wrap(10e18));
    }

    function test_Pow_BelowUnitBase_ExponentAboveUnit() external pure {
        assertEq(pow(SD59x18.wrap(0.9e18), SD59x18.wrap(1e18 + 1)), SD59x18.wrap(0.9e18));
    }

    function test_Pow_BaseUnitNeighbors() external pure {
        assertEq(pow(SD59x18.wrap(1e18 + 1), SD59x18.wrap(1e18 + 1)), SD59x18.wrap(1e18 + 1));
        assertEq(pow(SD59x18.wrap(1e18 + 1), SD59x18.wrap(1e18 - 1)), UNIT);
        assertEq(pow(SD59x18.wrap(1e18 - 1), SD59x18.wrap(1e18 + 1)), SD59x18.wrap(1e18 - 1));
        assertEq(pow(SD59x18.wrap(1e18 - 1), SD59x18.wrap(1e18 - 1)), UNIT);
    }

    function test_Pow_ExponentUnitNeighbors() external pure {
        assertExponentUnitNeighbors(1);
        assertExponentUnitNeighbors(1e9);
        assertExponentUnitNeighbors(0.9e18);
        assertExponentUnitNeighbors(10e18);
        assertExponentUnitNeighbors(1e36);
    }

    function assertExponentUnitNeighbors(int256 raw) internal pure {
        SD59x18 x = SD59x18.wrap(raw);
        int256 below = pow(x, SD59x18.wrap(1e18 - 1)).unwrap();
        int256 above = pow(x, SD59x18.wrap(1e18 + 1)).unwrap();
        assertEq(pow(x, UNIT), x);
        if (raw > 1e18) {
            assertLe(below, raw);
            assertGe(above, raw);
        } else {
            assertGe(below, raw);
            assertLe(above, raw);
        }
    }

    function test_Pow_NegativeBase_EarlyReturns() external pure {
        SD59x18 x = SD59x18.wrap(-1);
        assertEq(pow(x, ZERO), UNIT);
        assertEq(pow(x, UNIT), x);
        x = SD59x18.wrap(type(int256).min);
        assertEq(pow(x, ZERO), UNIT);
        assertEq(pow(x, UNIT), x);
    }

    function test_RevertWhen_Pow_NegativeBase_GeneralExponent() external {
        SD59x18 x = SD59x18.wrap(-1);
        vm.expectRevert(abi.encodeWithSelector(PRBMath_SD59x18_Log_InputTooSmall.selector, x));
        pow(x, SD59x18.wrap(2e18));
    }
}
