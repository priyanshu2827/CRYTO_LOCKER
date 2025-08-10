# Crypto Locker Smart Contract

A simple Ethereum smart contract that locks deposited ETH for a specified period.

## Features
- Deposit ETH with a lock time.
- Withdraw only after lock time has passed.
- Check remaining lock time.

## Setup
```bash
npm install
```

## Run Tests
```bash
npx hardhat test
```

## Deploy Locally
```bash
npx hardhat run scripts/deploy.js --network hardhat
```
