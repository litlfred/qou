import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cyclotomic-dimension-upper-bound",
  of: "prop:cyclotomic-dimension-upper-bound",
  title: "Upper bound for the cyclotomic dimension count",
  uses: [
    "prop:cyclotomic-dimension-upper-bound",
    "meqou-geometry-and-mass:prop:jonquiere-cyclotomic-bernoulli-rationality",
    "prop:cyclotomic-orbit-sum-all-depths",
  ],
  cites: ["lewin1981"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: **Lean.** `QOU.BraidKnot.CyclotomicDimensionUpperBound` proves Step 4 for any $\\mathbb{Q}$-vector space $W$, subspace $L$ and families `re`, `im` indexed by $m$ pairs: `finrank_newSpan_le` gives $\\dim \\leq m$ when every `im j` lies in $L$, and `finrank_newSpan_le_pred` gives $\\dim \\leq m-1$ when moreover $\\sum_j$ `re j` lies in $L$. Steps 2 and 3 enter as those two hypotheses; they are the cited propositions." },
  ],
});
