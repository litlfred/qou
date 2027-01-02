import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bar-involution-plancherel",
  of: "prop:bar-involution-plancherel",
  title: "Bar and transpose invariance of the Plancherel weights",
  uses: ["prop:bar-involution-plancherel"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: **Lean.** `QOU.SchurWeyl.PlancherelWeightBar` works over any commutative ring with the pair $u, v$. `qInt_mul_sub` is the geometric-sum identity, `qInt_swap` the reindexing, and `bar_qFact_hookProd` is (1). `hookProd_transpose` reindexes the hook product along the swap bijection using Mathlib's `hookLength_transpose`, `card_cells_transpose` gives the size, and `transpose_qFact_hookProd` is (2). `bar_involution_plancherel` states (1) and (2) together." },
  ],
});
