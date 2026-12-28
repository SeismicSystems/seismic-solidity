contract C layout at uint64(bytes8(bytes.concat("ABCD", "EFGH"))) {}
// ----
// TypeError 6396: (21-65): The base slot of the storage layout must evaluate to a rational number.
