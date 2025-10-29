// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script, console} from "forge-std/Script.sol";
import {MoodNft} from "src/MoodNft.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract DeployMoodNft is Script {
    function run() external returns(MoodNft){
        string memory sadSvg = vm.readFile("./images/dynamicNft/sad.svg");
        string memory happySvg = vm.readFile("./images/dynamicNft/happy.svg");
        string memory sadSvgUri = svgToImageURI(sadSvg);
        string memory happySvgUri = svgToImageURI(happySvg);

        vm.startBroadcast();
        MoodNft moodNft = new MoodNft(sadSvgUri, happySvgUri);
        vm.stopBroadcast();
        return moodNft;
    }

    function svgToImageURI(string memory svg) public pure returns(string memory){
        // example
        // input: <svg width="1024px" height="1024px" ...>
        // output: data:image/svg+xml;base64,PHN2ZyB...
        string memory baseURL = "data:image/svg+xml;base64,";
        string memory svgBase64Encoded = Base64.encode(abi.encodePacked(svg));
        return string.concat(baseURL, svgBase64Encoded);
    }
}
