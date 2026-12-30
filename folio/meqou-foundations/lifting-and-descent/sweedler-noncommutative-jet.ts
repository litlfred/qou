import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sweedler-noncommutative-jet",
  title: "Sweedler's algebra is the noncommutative first jet of $k[\\mathbb{Z}/2]$",
  lean: { ref: "qou:QOU.LiftingDescent.Sweedler.sweedler_jet_every_item",
    validation: "not_checked",
  },
  uses: ["prop:sweedler-hopf-algebra"],
  proofs: ["prf:sweedler-noncommutative-jet"],
  tags: ["hopf-algebra", "sweedler-algebra", "universal-differentials", "jet-bundle"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.LiftingDescent.Sweedler.sweedler_jet_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21223." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d); written in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/SweedlerJetIso.lean." },
    { kind: "status", date: "2026-12-25", body: "lean.ref names jetMap_bijective; jetEquiv packages the bijective algebra map as an isomorphism. Added so that lean.ref names a theorem (proved-result axiom audit); axioms: propext, Classical.choice, Quot.sound only." },
  ],
});
