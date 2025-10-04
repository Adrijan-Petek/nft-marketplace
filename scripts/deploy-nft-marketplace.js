const hre = require("hardhat");
require("dotenv").config();
async function main() {
  const [deployer] = await hre.ethers.getSigners();
  console.log("Deploying with", deployer.address);
  const MyNFT = await hre.ethers.getContractFactory("MyNFT");
  const nft = await MyNFT.deploy("DemoNFT", "DNFT");
  await nft.waitForDeployment();
  console.log("MyNFT:", await nft.getAddress());
  const Market = await hre.ethers.getContractFactory("SimpleMarketplace");
  const market = await Market.deploy();
  await market.waitForDeployment();
  console.log("Marketplace:", await market.getAddress());
}
main().catch(e => { console.error(e); process.exitCode = 1; });
