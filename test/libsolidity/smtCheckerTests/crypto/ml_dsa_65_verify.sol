contract C {
	function verify(bytes memory signature, bytes32 digest) public view {
		bool valid = ml_dsa_65_verify(signature, digest);
		assert(valid == ml_dsa_65_verify(signature, digest));
	}
}
// ====
// SMTEngine: bmc
// ----
// Info 6002: BMC: 1 verification condition(s) proved safe! Enable the model checker option "show proved safe" to see all of them.
