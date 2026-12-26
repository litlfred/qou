import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sweedler-hopf-algebra",
  title: "Sweedler's four-dimensional Hopf algebra and its maps into square-zero extensions",
  lean: { ref: "qou:QOU.LiftingDescent.Sweedler.antipode_laws",
    validation: "not_checked",
  },
  cites: ["sweedler1969"],
  proofs: ["prf:sweedler-hopf-algebra"],
  tags: ["hopf-algebra", "sweedler-algebra", "square-zero-extension", "jet-bundle"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d); written in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/SweedlerJet.lean." },
    { kind: "status", date: "2026-12-25", body: "lean.ref names antipode_laws, the antipode axioms of the instance instHopfAlgebra (instBialgebra supplies the coproduct and counit). Added so that lean.ref names a theorem (proved-result axiom audit); axioms: propext, Classical.choice, Quot.sound only." },
  ],
});
