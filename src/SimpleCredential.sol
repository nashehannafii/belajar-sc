pragma solidity ^0.8.24;

contract SimpleCredential {
    address public admin;
    mapping(bytes32 => uint256) public issuedAt; // 0 = tidak valid, >0 = timestamp sah

    event CredentialIssued(bytes32 indexed docHash, uint256 timestamp);

    constructor() {
        admin = msg.sender;
    }

    function issue(bytes32 docHash) external {
        require(msg.sender == admin, "Hanya admin kampus");
        require(issuedAt[docHash] == 0, "Ijazah sudah tercatat");
        issuedAt[docHash] = block.timestamp;
        emit CredentialIssued(docHash, block.timestamp);
    }

    function verify(bytes32 docHash) external view returns (bool valid, uint256 timestamp) {
        return (issuedAt[docHash] > 0, issuedAt[docHash]);
    }
}