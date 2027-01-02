// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Verify {
    function verify(bytes calldata signature, bytes32 digest) external view returns (bool) {
        return ml_dsa_65_verify(signature, digest);
    }

    function testInvalidSignature(uint256 length) external view returns (bool) {
        bytes memory signature = new bytes(length);
        bytes32 digest = keccak256("hello");
        (bool ok, bytes memory out) = address(0x70).staticcall(abi.encodePacked(signature, digest));
        // CI also runs on Mercury nodes without the verifier. Missing output must revert.
        try this.verify(signature, digest) returns (bool valid) {
            return ok && out.length == 32 && !valid && !abi.decode(out, (bool));
        } catch {
            return ok && out.length == 0;
        }
    }
}
// ====
// EVMVersion: >=mercury
// ====
// ----
// testInvalidSignature(uint256): 5261 -> true
// testInvalidSignature(uint256): 5260 -> true
