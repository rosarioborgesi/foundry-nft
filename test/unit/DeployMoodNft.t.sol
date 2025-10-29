// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test, console2} from "forge-std/Test.sol";
import {DeployMoodNft} from "script/DeployMoodNft.s.sol";

contract DeployMoodNftTest is Test {
    DeployMoodNft public deployer;
    function setUp() public {
        deployer = new DeployMoodNft();
    }

    function testViewSvgToImageURI() public view {
        string memory expectedUri = "data:image/svg+xml;base64,PHN2ZyB4bWxzPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyIgd2lkdGg9IjUwMCIgaGVpZ2h0PSI1MDAiPjx0ZXh0IHg9IjAiIHk9IjE1IiBmaWxsPSJibGFjayI+SGkgeW91IGRlY29kZWQgdGhpcyEhPC90ZXh0Pjwvc3ZnPg==";
        string memory svg = '<svg xmls="http://www.w3.org/2000/svg" width="500" height="500"><text x="0" y="15" fill="black">Hi you decoded this!!</text></svg>';
        string memory actualUri = deployer.svgToImageURI(svg);
        assert(keccak256(abi.encodePacked(actualUri)) == keccak256(abi.encodePacked(expectedUri)));
    }
}