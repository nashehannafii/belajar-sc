pragma solidity ^0.8.24;

import "forge-std/Script.sol";
import "../src/SimpleUCT.sol";
import "../src/SimpleCredential.sol";

contract DeploySimple is Script {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(pk);

        SimpleUCT token = new SimpleUCT(2000000);
        SimpleCredential credential = new SimpleCredential();

        vm.stopBroadcast();

        console.log("SimpleUCT Address        :", address(token));
        console.log("SimpleCredential Address :", address(credential));
    }
}