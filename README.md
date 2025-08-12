  
# Writing and testing a Solidity smart contract using **Foundry**.

## Project Overview
The project contains:
- A `TestContract.sol` smart contract with deposit & withdraw logic.
- A `TestContract.t.sol` test file for validating the contract's functionality using Foundry.

## Install Foundry (if not installed already)

```shell
curl -L https://foundry.paradigm.xyz | bash

foundryup
```

##  Install Dependencies

```shell
forge install
```

## Compile the Contract

```shell
forge build
```

## Run tests

```shell
forge test
```

## Run tests with verbose gas output

```shell
forge test -vv
```

## Run a single test by name

```shell
forge test --match-test testWithdraw
```

## Debug a single test

```shell
forge test --match-test testWithdraw --debug
```

## Optional: Run a Local Node & Interact

```shell
anvil
```
## Deploy locally 

```shell
forge create src/SimpleBank.sol:SimpleBank --rpc-url http://127.0.0.1:8545 --private-key <PRIVATE_KEY>
```
## Use cast to interact

```shell
# read balance (call view)
cast call <CONTRACT_ADDRESS> "getBalance()" --rpc-url http://127.0.0.1:8545

# send deposit (send ETH)
cast send <CONTRACT_ADDRESS> "deposit()" --value 1ether --private-key <PRIVATE_KEY> --rpc-url http://127.0.0.1:8545

# withdraw
cast send <CONTRACT_ADDRESS> "withdraw(uint256)" 500000000000000000 --private-key <PRIVATE_KEY> --rpc-url http://127.0.0.1:8545
```
## End of the Project




