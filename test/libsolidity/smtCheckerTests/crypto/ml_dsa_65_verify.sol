contract C {
	function verify(bytes memory signature, bytes32 digest) public view {
		bool valid = ml_dsa_65_verify(signature, digest);
		assert(valid == ml_dsa_65_verify(signature, digest));
		bool signedByA = ml_dsa_65_verify(signature, digest, address(1));
		assert(!signedByA || valid);
		assert(!signedByA || !ml_dsa_65_verify(signature, digest, address(2)));
	}
}
// ====
// SMTEngine: bmc
// ----
// Info 6002: BMC: 3 verification condition(s) proved safe! Enable the model checker option "show proved safe" to see all of them.
