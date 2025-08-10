const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("CryptoLocker", function () {
  let CryptoLocker, cryptoLocker, owner, addr1;

  beforeEach(async function () {
    [owner, addr1] = await ethers.getSigners();

    CryptoLocker = await ethers.getContractFactory("CryptoLocker");
    cryptoLocker = await CryptoLocker.deploy();
    await cryptoLocker.waitForDeployment(); // ✅ Hardhat's way
  });

  it("Should deposit ETH with lock time", async function () {
    const lockTime = 60; // seconds
    const depositAmount = ethers.parseEther("1");

    await cryptoLocker.connect(addr1).deposit(lockTime, { value: depositAmount });

    const balance = await ethers.provider.getBalance(cryptoLocker.target);
    expect(balance).to.equal(depositAmount);
  });
});
