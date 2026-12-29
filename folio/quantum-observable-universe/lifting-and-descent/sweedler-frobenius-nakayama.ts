import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sweedler-frobenius-nakayama",
  title: "A nondegenerate form on Sweedler's algebra, symmetric only up to a Nakayama twist",
  lean: { ref: "qou:QOU.LiftingDescent.Sweedler.sweedler_frobenius_nakayama",
    validation: "not_checked",
  },
  uses: ["prop:sweedler-hopf-algebra", "prop:sweedler-noncommutative-jet"],
  cites: ["larson-sweedler1969", "taft1971"],
  proofs: ["prf:sweedler-frobenius-nakayama"],
  tags: ["frobenius-algebra", "sweedler-algebra", "nakayama-automorphism"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-swcp: lean.ref is now `sweedler_frobenius_nakayama` (`lean/TwistedFrobeniusHopf/SweedlerStatements.lean`), which states every item of the page; before, it named the theorem for one item." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d); written in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/SweedlerFrobenius.lean." },
  ],
});
