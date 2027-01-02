import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:products-of-two-quantum-symmetric-powers",
  title: "Products of two quantum symmetric powers",
  lean: { ref: "qou:QOU.Mass.QuantumSl2.Alg.pair_decomposition" },
  proofs: ["prf:products-of-two-quantum-symmetric-powers"],
  uses: [],
  cites: ["toledano-laredo2000"],
  tags: ["quantum-group", "symmetric-power", "highest-weight", "pieri-rule", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 8). Lean: BraidKnotOctonion/QuantumPairDecomposition.lean. All parts are pair_decomposition. Lean numbers the variables from 0 and has n = N - 1. Simplicity is stated for submodules: a submodule of A v_i lies in I A v_i, or together with I A v_i it is all of A v_i. That the quotient is not zero follows from isUnit_pairForm_highVec and is not in the statement. The two cases of chi are pair_units_pow and pair_units_exp. The norm is pairForm_highVec (QuantumPairNorm.lean), the highest weight vectors modulo I are exists_highVec (QuantumPairHighest.lean), the adjoints are pairForm_E and pairForm_F (QuantumPairForm.lean). Not in Lean: that A is the image of the quantum group, the remark on N = 2 and the example with [2] = 0. The script b8_chk.py checks the highest weight vectors, the norm, the adjoints, the orthogonality and the ranks for N up to 4, and the example, modulo a prime." },
  ],
});
