-include .env

.PHONY: all test clean deploy fund help install snapshot format anvil zktest

DEFAULT_ANVIL_KEY := 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
ANVIL_RPC_URL := http://127.0.0.1:8545

clean  :; forge clean

remove :; rm -rf .gitmodules && rm -rf .git/modules/* && rm -rf lib && touch .gitmodules && git add . && git commit -m "modules"

build:; forge build

test :; forge test 

install :; forge install cyfrin/foundry-devops && forge install foundry-rs/forge-std && forge install openzeppelin/openzeppelin-contracts

anvil :; anvil -m 'test test test test test test test test test test test junk' --steps-tracing --block-time 1

deploy-anvil:
	@forge script script/DeployBasicNft.s.sol:DeployBasicNft \
		--rpc-url $(ANVIL_RPC_URL) \
		--private-key $(DEFAULT_ANVIL_KEY) \
		--broadcast

deploy-sepolia:
	@forge script script/DeployBasicNft.s.sol:DeployBasicNft \
		--rpc-url $(SEPOLIA_RPC_URL) \
		--account base_sepolia --broadcast \
		--verify --etherscan-api-key $(ETHERSCAN_API_KEY)
		
mint-anvil:
	@forge script script/Interactions.s.sol:MintBasicNft \
		--rpc-url $(ANVIL_RPC_URL) \
		--private-key $(DEFAULT_ANVIL_KEY) \
		--broadcast

mint-sepolia:
	@forge script script/Interactions.s.sol:MintBasicNft \
		--rpc-url $(SEPOLIA_RPC_URL) \
		--account base_sepolia --broadcast \

deployMood-anvil:
	@forge script script/DeployMoodNft.s.sol:DeployMoodNft \
	 	--rpc-url $(ANVIL_RPC_URL) \
		--private-key $(DEFAULT_ANVIL_KEY) \
		--broadcast

deployMood-sepolia:
	@forge script script/DeployMoodNft.s.sol:DeployMoodNft \
		--rpc-url $(SEPOLIA_RPC_URL) \
		--account base_sepolia --broadcast \
		--verify --etherscan-api-key $(ETHERSCAN_API_KEY)

mintMood-anvil:
	@forge script script/Interactions.s.sol:MintMoodNft \
		--rpc-url $(ANVIL_RPC_URL) \
		--private-key $(DEFAULT_ANVIL_KEY) \
		--broadcast

mintMood-sepolia:
	@forge script script/Interactions.s.sol:MintMoodNft \
		--rpc-url $(SEPOLIA_RPC_URL) \
		--account base_sepolia --broadcast

flipMood-anvil:
	@forge script script/Interactions.s.sol:FlipMoodNft \
		--rpc-url $(ANVIL_RPC_URL) \
		--private-key $(DEFAULT_ANVIL_KEY) \
		--broadcast

flipMood-sepolia:
	@forge script script/Interactions.s.sol:FlipMoodNft \
		--rpc-url $(SEPOLIA_RPC_URL) \
		--account base_sepolia --broadcast