import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:frobenius-positivity-separation",
  title: "Coordinatewise nonnegativity implies Frobenius positivity exactly when the Gram matrix is entrywise nonnegative",
  lean: { ref: "qou:QOU.ParticleInteractions.coordPos_imp_frobPos_iff_entriesNonneg",
    validation: "not_checked",
  },
  proofs: ["prf:frobenius-positivity-separation"],
  uses: ["def:stable-atom"],
  cites: [],
  tags: ["stability", "gram-matrix", "frobenius-positivity", "idempotent"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/FrobeniusPositivityPredicate.lean." },
    { kind: "status", date: "2026-12-25", body: "The Lean module's docstring quotes an older wording of def:stable-atom (primitive Wedderburn basis, an existential over x). Its StableAt and stableAt_trivial formalise that older wording and are not used here; the current definition fixes x as the coefficient vector of T_K, which is what G-positivity of a given x in this block matches. The docstring of entriesNonneg_gram_of_symm_idem says it makes EntriesNonneg hold for the corpus G; that is not so for the normal-form Gram matrix, and the block does not claim it." },
  ],
});
