import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:kenyon-wilson-grove-polynomials",
  title: "Grove sums are integer polynomials in the response matrix (Kenyon–Wilson)",
  lean: { ref: "qou:MathlibExt.Electrical.AllMinors.kenyon_wilson_response",
    validation: "not_checked",
  },
  uses: ["def:electrical-network", "prop:kron-reduction"],
  cites: ["kenyon-wilson2011"],
  proofs: ["prf:kenyon-wilson-grove-polynomials"],
  tags: ["electrical-network", "groves", "noncrossing-partition", "response-matrix", "kron-reduction", "matrix-tree"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Modules: lean/MathlibExt/Electrical/KenyonWilson.lean, Groves.lean, NoncrossingMinors.lean; no sorry and no axiom. Item 1 is MathlibExt.Electrical.AllMinors.kenyon_wilson_response; item 2 is AllMinors.kenyon_wilson_resistance; the ring-level forms are grove_response and grove_resistance (same file). The proof uses MathlibExt.Electrical.AllMinors.minor_eq_sum_grove (Groves.lean) (all-minors matrix-tree), grove_eq_zero (planarity), MathlibExt.Electrical.AllMinors.exists_separating (NoncrossingMinors.lean), minor_response, minor_resistance and grove_pos. The proof is not the one of the source." },
  ],
});
