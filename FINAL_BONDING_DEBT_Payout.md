# Final Pre-Seed/Seed Investor Debt UBQ Payout

## Overview

This document describes the final UBQ debt payout for pre-seed/seed investors whose bonds expired in June 2025.

## Background

See: https://github.com/ubiquity/ubiquity-dollar/issues/937

The Ubiquity protocol had a staking rewards multiplier issue affecting the first six bond holders who migrated from MasterChef V1 to V2 and then to V2.1. A first compensation payout was made via the `BondingDebt` contract (deployed with amounts simulated at block 19810615 on May 6, 2024).

Since all bonds have now expired (Bond 6 expired at block 22676978 around June 7, 2025), a **final** payout is needed to compensate bond holders for the remaining UBQ debt.

## Bond Holder Details

| Bond ID | Holder Address | Bond Expiry Block | Notes |
|---------|---------------|-------------------|-------|
| 1 | 0x89eae71B865A2A39cBa62060aB1b40bbFFaE5b0D | 21124941 | Nov 2024 |
| 2 | 0x4007CE2083c7F3E18097aeB3A39bb8eC149a341d | 22618922 | May 2025 |
| 3 | 0x7c76f4DB70b7E2177de10DE3e2f668daDcd11108 | 22624203 | May 2025 |
| 5 | 0xa53A6fE2d8Ad977aD926C485343Ba39f32D3A3F6 | 22647574 | Jun 2025 |
| 6 | 0xCEFD0E73cC48B0b9d4C8683E52B7d7396600AbB2 | 22676978 | Jun 2025 |

Note: Bond 4 (0x0000CE08fa224696A819877070BF378e8B131ACF) expired early and was already withdrawn - not included in payouts.

## Previous Payout (BondingDebt)

The first `BondingDebt` contract was deployed with these amounts (simulated at block 19810615):

| Bond ID | Holder UBQ | Treasury UBQ |
|---------|-----------|-------------|
| 1 | 35,704,952,407,232,639,376 | 7,140,990,481,446,527,875 |
| 2 | 2,630,501,621,780,289,065,714,618 | 526,100,324,356,057,813,142,923 |
| 3 | 1,577,484,595,484,460,523,315,806 | 315,496,919,096,892,104,663,161 |
| 5 | 329,713,782,662,103,366,904,643 | 65,942,756,532,420,673,380,928 |
| 6 | 317,041,833,739,125,580,390,236 | 63,408,366,747,825,116,078,047 |

## Final Payout Steps

### Step 1: Update Block Number (DONE)

The `tasks/simulateBondingDebt.ts` has been updated to use block `24000000` (estimated Oct/Nov 2025, well after all bond expiry dates).

### Step 2: Run Simulation

```bash
npx hardhat simulateBondingDebt
```

This will fork Ethereum mainnet at block 24000000, query the current state of bonds and MasterChef, and output the final UBQ debt amounts for each bond holder.

**IMPORTANT**: You need an Alchemy API key set in `ALCHEMY_API_KEY` environment variable.

### Step 3: Update BondingDebtV2 Contract

After running the simulation, update `contracts/BondingDebtV2.sol` with the actual amounts from the simulation output. The amounts should represent the REMAINING debt after subtracting what was already paid via the first `BondingDebt` payout.

### Step 4: Deploy BondingDebtV2

```bash
npx hardhat deploy --tags BondingDebtV2 --network mainnet
```

Or if using a deployment script, create one similar to other deployment scripts in `deploy/`.

### Step 5: Grant UBQ_MINTER_ROLE

The deployer/dao needs to grant `UBQ_MINTER_ROLE` to the BondingDebtV2 contract:

```solidity
manager.grantRole(UBQ_MINTER_ROLE, bondingDebtV2Address);
```

### Step 6: Execute Claims

After deployment, the DAO or admin should call `claim()` for each bond holder address.

## Contract Addresses

- UBQ Token: `0x4e38D89362f7e5db0096CE44ebD021C3962aA9a0`
- Treasury: `0xefC0e701A824943b469a694aC564Aa1efF7Ab7dd`
- Manager: `0x4DA97a8b831C345dBe6d16FF7432DF2b7b776d98`
- BondingShareV2: `0x2dA07859613C14F6f05c97eFE37B9B4F212b5eF5`
- MasterChefV2.1: `0xdae807071b5AC7B6a2a343beaD19929426dBC998`

## Notes

- The simulation computes the total UBQ debt from bond creation until the simulation block
- Previous payouts (BondingDebt) must be subtracted to avoid double-payment
- All bonds have expired, so no new rewards are accruing - this is the FINAL settlement
