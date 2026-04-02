// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;

import "./interfaces/IERC20Ubiquity.sol";
import "./UbiquityAlgorithmicDollarManager.sol";

// Final Pre-Seed/Seed Investor Debt UBQ payout
// This contract handles the FINAL UBQ debt payout for bond holders after all bonds have expired.
// Bonds expired in June 2025 (Bond 6 @ block 22676978).
//
// IMPORTANT: The amounts below are PLACEHOLDERS and must be updated by running:
//   $ npx hardhat simulateBondingDebt
// at block 24000000 or later to get the actual final amounts.
//
// The simulation will output the missing UBQ amounts for each bond holder.
// Subtract amounts already paid via BondingDebt (first payout) to get remaining amounts.
//
// Full explanation: https://github.com/ubiquity/ubiquity-dollar/issues/937
//
// @see BondingDebt.sol for the first payout amounts
contract BondingDebtV2 {
    mapping(address => bool) public isUserClaimed;

    // Ubiquity Manager
    UbiquityAlgorithmicDollarManager public manager;

    // ----------- Modifiers -----------
    modifier onlyTokenManager() {
        require(
            manager.hasRole(manager.UBQ_TOKEN_MANAGER_ROLE(), msg.sender),
            "BondingDebtV2: not UBQ manager"
        );
        _;
    }

    constructor(address _manager) {
        manager = UbiquityAlgorithmicDollarManager(_manager);
    }

    // TODO: Update these amounts after running simulation at block 24000000+
    // The claim function will revert if called with unupdated amounts.
    function claim(address toClaim) external onlyTokenManager {
        require(!isUserClaimed[toClaim], "Already claimed");

        address governanceToken = 0x4e38D89362f7e5db0096CE44ebD021c3962aA9a0;
        address treasuryAddress = 0xefC0e701A824943b469a694aC564Aa1efF7Ab7dd;

        // Bond 1 (0x89eae71B865A2A39cBa62060aB1b40bbFFaE5b0D)
        // Previous payout (BondingDebt): 35704952407232639376 UBQ to holder, 7140990481446527875 to treasury
        // Final amount TBD after simulation
        if (toClaim == address(0x89eae71B865A2A39cBa62060aB1b40bbFFaE5b0D)) {
            // TODO: Update with final amounts from simulation
            revert("BondingDebtV2: update amounts before deploying");
        }

        // Bond 2 (0x4007CE2083c7F3E18097aeB3A39bb8eC149a341d) - Largest position
        // Previous payout (BondingDebt): 2630501621780289065714618 UBQ to holder, 526100324356057813142923 to treasury
        // Final amount TBD after simulation
        if (toClaim == address(0x4007CE2083c7F3E18097aeB3A39bb8eC149a341d)) {
            // TODO: Update with final amounts from simulation
            revert("BondingDebtV2: update amounts before deploying");
        }

        // Bond 3 (0x7c76f4DB70b7E2177de10DE3e2f668daDcd11108)
        // Previous payout (BondingDebt): 1577484595484460523315806 UBQ to holder, 315496919096892104663161 to treasury
        // Final amount TBD after simulation
        if (toClaim == address(0x7c76f4DB70b7E2177de10DE3e2f668daDcd11108)) {
            // TODO: Update with final amounts from simulation
            revert("BondingDebtV2: update amounts before deploying");
        }

        // Bond 5 (0xa53A6fE2d8Ad977aD926C485343Ba39f32D3A3F6)
        // Previous payout (BondingDebt): 329713782662103366904643 UBQ to holder, 65942756532420673380928 to treasury
        // Final amount TBD after simulation
        if (toClaim == address(0xa53A6fE2d8Ad977aD926C485343Ba39f32D3A3F6)) {
            // TODO: Update with final amounts from simulation
            revert("BondingDebtV2: update amounts before deploying");
        }

        // Bond 6 (0xCEFD0E73cC48B0b9d4C8683E52B7d7396600AbB2)
        // Previous payout (BondingDebt): 317041833739125580390236 UBQ to holder, 63408366747825116078047 to treasury
        // Final amount TBD after simulation
        if (toClaim == address(0xCEFD0E73cC48B0b9d4C8683E52B7d7396600AbB2)) {
            // TODO: Update with final amounts from simulation
            revert("BondingDebtV2: update amounts before deploying");
        }

        isUserClaimed[toClaim] = true;
    }
}
