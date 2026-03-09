// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/utils/cryptography/EIP712.sol";
import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";

contract MyContract is EIP712 {
    bytes32 private constant ORDER_TYPEHASH =
    keccak256("Order(address buyer,uint256 amount)");

    constructor() EIP712("MyDapp","1"){}

    function verify (
        address buyer,
        uint256 amount,
        bytes calldata signature
    )external view returns (bool){
        bytes32 structHash = keccak256(abi.encode(
            ORDER_TYPEHASH,
            buyer,
            amount
        ));
        bytes32 digest = _hashTypedDataV4(structHash);
        address signer = ECDSA.recover(digest, signature);
        return signer == buyer;
    }
}