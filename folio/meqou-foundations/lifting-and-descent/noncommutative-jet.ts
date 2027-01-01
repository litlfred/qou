import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:noncommutative-jet",
  title: "The noncommutative first-order jet and square-zero skew-primitives",
  lean: { ref: "qou:QOU.LiftingDescent.noncommutative_jet",
    validation: "not_checked",
  },
  uses: ["prop:categorical-jet-prolongation", "rem:jet-comul-does-not-restrict"],
  proofs: ["prf:noncommutative-jet"],
  tags: ["jet", "square-zero-extension", "skew-primitive", "noncommutative"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-swcp: lean.ref is now `noncommutative_jet` (`lean/TwistedFrobeniusHopf/SweedlerStatements.lean`), which states every item of the page; before, it named the theorem for one item." },
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/NoncommJet.lean: ncJet_retract_section, ncJet_section_mul, ncJet_retract_mul, ncJet_inr_sq, skewPrimitive_sq, involution_anticommutes_d. The identification of k[Z/2] ⋉ Ω¹_u with Sweedler's algebra is not stated as a result here (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
