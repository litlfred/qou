import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sweedler-noncommutative-jet",
  title: "Sweedler's algebra is the noncommutative first jet of $k[\\mathbb{Z}/2]$",
  lean: { ref: "qou:QOU.LiftingDescent.Sweedler.jetEquiv",
    validation: "not_checked",
  },
  uses: ["prop:sweedler-hopf-algebra"],
  proofs: ["prf:sweedler-noncommutative-jet"],
  tags: ["hopf-algebra", "sweedler-algebra", "universal-differentials", "jet-bundle"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d); written in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/SweedlerJetIso.lean." },
  ],
});
