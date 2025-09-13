const hre = require("hardhat");

async function main() {
  const Faucet = await hre.ethers.getContractFactory("Faucet");
  const faucet = await Faucet.deploy("0x542aeb92a64dA6e48137a5b3120Fa3B2A7846F88");

  await faucet.waitForDeployment();

  console.log("Faucet contract deployed: ", await faucet.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});