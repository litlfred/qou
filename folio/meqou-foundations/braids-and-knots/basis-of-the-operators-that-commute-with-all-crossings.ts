import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:basis-of-the-operators-that-commute-with-all-crossings",
  title: "A basis of the operators that commute with all crossings",
  lean: { ref: "qou:QOU.SchurWeyl.QSchurStandardBasis.qSchur_standard_basis" },
  proofs: ["prf:basis-of-the-operators-that-commute-with-all-crossings"],
  uses: ["prop:quantum-schur-weyl-duality"],
  cites: ["dipper-james1986", "dipper-james1989", "dipper-james1991"],
  tags: ["hecke-algebra", "q-schur-algebra", "roots-of-unity", "schur-weyl-duality", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 10). Lean: BraidKnotOctonion/QSchurStandardBasis.lean, new with this page. The theorem qSchur_standard_basis has the basis, its coefficients and the number of pairs; the uniqueness is entries_injective (from eq_zero_of_coeffs in QSchurUpperBound.lean, which was there before), the relations are crossing_comm, crossing_braid and crossing_quad, the extension is exists_commuting with exists_family, the vectors are blockVec, and the change of the ring is standardBasis_map. Lean writes n as m + 1 and N as d, numbers the letters from 0, and orders the induction by a weighted sum of the letters in place of the number of inversions. The explicit form of X e_u is part of the proof of entries_surjective and not a theorem of its own. Not in Lean: the example, the remark on the matrices a_ij (Lean counts multisets of cells), and two sentences that follow at once from Lean theorems: that the coefficients are Laurent polynomials (from standardBasis_map) and the rule for X e_{s_k b} (from the commutation). QSchurFreeBasis.lean has a basis from divided powers under the assumption of a triangular family, which is not proved there; this page does not use it. The script b10_chk.py checks the explicit form for N = 2, n = 2, 3, 4 and N = 3, n = 2, 3, for a general q, for q^2 = -1 and for q = 1, modulo a prime." },
  ],
});
