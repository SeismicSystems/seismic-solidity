// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract C {
    function verify(bytes calldata signature, bytes32 digest) external view returns (bool) {
        return ml_dsa_65_verify(signature, digest);
    }

    function verifySigner(bytes memory signature, bytes32 digest, address payable signer)
        external view returns (bool)
    {
        return ml_dsa_65_verify(signature, digest, signer);
    }
}
// ----
