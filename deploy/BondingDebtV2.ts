import { HardhatRuntimeEnvironment } from "hardhat/types";
import { DeployFunction } from "hardhat-deploy/types";
import { Deploy } from "hardhat-deploy/dist/types";

const func: DeployFunction = async (hre: HardhatRuntimeEnvironment) => {
  const { deployments, getNamedAccounts, network } = hre;
  const { deploy } = deployments;
  const { deployer, admin } = await getNamedAccounts();

  console.log("Deploying BondingDebtV2...");

  const managerDeployment = await deployments.get("UbiquityAlgorithmicDollarManager");

  const deployResult = await deploy("BondingDebtV2", {
    from: deployer,
    args: [managerDeployment.address],
    log: true,
    autoMine: true,
  });

  console.log(`BondingDebtV2 deployed at: ${deployResult.address}`);

  // The UBQ_MINTER_ROLE will be granted separately after deployment
  // This follows the same pattern as the original BondingDebt deployment
};

export default func;
