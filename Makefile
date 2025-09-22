-include .env

.PHONY: all test clean deploy fund help install snapshot format anvil zktest

DEFAULT_ANVIL_KEY := 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
ANVIL_RPC_URL := http://127.0.0.1:8545

anvil :; anvil -m 'test test test test test test test test test test test junk' --steps-tracing --block-time 1

remove :; rm -rf .gitmodules && rm -rf .git/modules/* && rm -rf lib && touch .gitmodules && git add . && git commit -m "modules"

install :; forge install cyfrin/foundry-devops && forge install foundry-rs/forge-std && forge install openzeppelin/openzeppelin-contracts

deploy-anvil:
	forge script script/DeployBasicNft.s.sol:DeployBasicNft \
		--rpc-url $(ANVIL_RPC_URL) \
		--private-key $(DEFAULT_ANVIL_KEY) \
		--broadcast

mint-anvil:
	forge script script/Interactions.s.sol:MintBasicNft \ 
		--rpc-url $(ANVIL_RPC_URL) \ 
		--private-key $(DEFAULT_ANVIL_KEY) \ 
		--broadcast