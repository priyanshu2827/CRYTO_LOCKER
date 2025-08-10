async function main() {
  const CryptoLocker = await ethers.getContractFactory("CryptoLocker");
  const cryptoLocker = await CryptoLocker.deploy();
  await cryptoLocker.deployed();
  console.log(`CryptoLocker deployed to: ${cryptoLocker.address}`);
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
