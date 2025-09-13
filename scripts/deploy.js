const hre = require("hardhat");

async function main() {
  const WahyuCoin = await hre.ethers.getContractFactory("WahyuCoin");
  const wahyuCoin = await WahyuCoin.deploy(100000000, 50);


  const deployedAddress = await wahyuCoin.getAddress();

  console.log("Wahyu Coin deployed to:", deployedAddress);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});