import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:unitarity-does-not-fix-frobenius-positivity",
  title: "Unitarity of the category does not fix the sign of the Frobenius pairing",
  lean: {
    ref: "qou:QOU.IndefinitePairing.unitarity_does_not_fix_positivity_every_item",
    validation: "leanok",
  },
  proofs: ["prf:unitarity-does-not-fix-frobenius-positivity"],
  uses: ["meqou-geometry-and-mass:prop:unitarity-leaves-frobenius-sign-open", "meqou-foundations:def:frobenius-hopf-aether"],
  cites: ["wenzl1988",
    "neshveyev-tuset2014-cqg",
    "woronowicz1988",
  ],
  tags: ["wenzl-positivity", "frobenius-pairing", "counterexample"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.IndefinitePairing.unitarity_does_not_fix_positivity_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21214." },
    { kind: "status", date: "2026-12-22", body: "Lean: QOU.Core.AetherPositivityNotForced (`negForm`, `reflected_negForm`) for part 1 and QOU.Core.AetherIndefinitePairing (`indefAether`, `reflected_a₀`, `reflected_a₁`, `neither_sign_positive`) for part 2. The unitarity of Rep U_q(sl₂) is cited, not formalised. It complements prop:haploid-aether-q-system: B is not haploid." },
  ],
});
