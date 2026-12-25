// SPDX-License-Identifier: LicenseRef-DCL-1.0
// SPDX-FileCopyrightText: Copyright (c) 2020 Rain Open Source Software Ltd
pragma solidity =0.8.25;

import {Test} from "forge-std-1.17.0/src/Test.sol";
import {PythStructs} from "@pythnetwork-pyth-sdk-solidity-4.3.1/PythStructs.sol";
import {LibPyth} from "rain-pyth-0.1.11/src/lib/pyth/LibPyth.sol";

/// @title PythInterfaceProdTest
/// @notice Calls the one `IPyth` method `PythOracle` uses against the live
/// Pyth deployment on Arbitrum, holding the SDK's `IPyth` to the on-chain ABI.
contract PythInterfaceProdTest is Test {
    /// Pyth is a pull oracle: a tight window at the latest block reverts
    /// `StalePrice` whenever BTC/USD has not been pushed recently.
    uint256 constant STALE_AFTER = 36500 days;

    function testPythGetPriceNoOlderThan() external {
        vm.createSelectFork(vm.envString("ARBITRUM_RPC_URL"));
        PythStructs.Price memory p =
            LibPyth.PRICE_FEED_CONTRACT_ARBITRUM.getPriceNoOlderThan(LibPyth.PRICE_FEED_ID_CRYPTO_BTC_USD, STALE_AFTER);
        assertTrue(p.price > 0, "BTC price is non-positive");
        assertTrue(p.conf > 0, "BTC confidence is zero");
        assertTrue(p.publishTime > 0, "BTC publishTime is zero");
        assertEq(p.expo, -8, "unexpected BTC expo");
    }
}
