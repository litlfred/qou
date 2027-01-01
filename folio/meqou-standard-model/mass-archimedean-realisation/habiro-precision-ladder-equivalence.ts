import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:habiro-precision-ladder-equivalence",
  title:
    "Precision-ladder coefficients are Habiro integer evaluations",
  lean: {
    ref: "qou:QOU.BraidKnot.habiro_expansion_atomic",
  },
  uses: [
    "meqou-foundations:thm:jones-markov-trace",
  ],
  proofs: ["prf:habiro-precision-ladder-equivalence"],
  cites: [
    "habiro2008",
    "jones1987",
    "wenzl1988",
  ],
  tags: [
    "habiro-ring",
    "precision-ladder",
    "cyclotomic-integrality",
    "1ppQ",
    "categorical-derivation",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body: "**Scope.** The coefficients c_k of a product-form ladder ∏_k (1 + c_k (bħ_q²)^k) are not the Taylor coefficients of the exact Habiro sum: the derived expansion (the tr_M form, `conj:tau-M-asymptotic-rep-theory`) is derived only at k = 1, and higher c_k tuned against experiment are excluded from the canonical chain. This proposition asserts only the integrality and finiteness of the a_m.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "The exact algebraic values at q_0 are kept in the audit ledger, which the prose does not cite.",
    },
  ],
});
