// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract C {
    function verify(bytes calldata signature, bytes32 digest) external pure returns (bool) {
        return ml_dsa_65_verify(signature, digest);
    }
}
// ----
// TypeError 2527: (178-213): Function declared as pure, but this expression (potentially) reads from the environment or state and thus requires "view".
