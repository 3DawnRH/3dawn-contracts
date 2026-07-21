const { ethers } = require("hardhat");

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying with:", deployer.address);
  console.log("Balance:", ethers.formatEther(await ethers.provider.getBalance(deployer.address)), "ETH");

  const ThreeDawnNFT = await ethers.getContractFactory("ThreeDawnNFT");
  const nft = await ThreeDawnNFT.deploy();
  await nft.waitForDeployment();

  const address = await nft.getAddress();
  console.log("\n✅ ThreeDawnNFT deployed to:", address);
  console.log("   Explorer:", "https://robinhoodchain.blockscout.com/address/" + address);
  console.log("\nAdd to your .env:");
  console.log("VITE_CONTRACT_ADDRESS=" + address);
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
