import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sweedler-antipode-from-frobenius",
  title: "The antipode of Sweedler's algebra is built from its integral and Frobenius form",
  lean: { ref: "qou:QOU.LiftingDescent.Sweedler.sweedler_antipode_from_frobenius",
    validation: "not_checked",
  },
  uses: ["prop:sweedler-hopf-algebra", "prop:sweedler-frobenius-nakayama"],
  cites: ["collins-duncan2019-hopf-frobenius", "larson-sweedler1969"],
  proofs: ["prf:sweedler-antipode-from-frobenius"],
  tags: ["hopf-algebra", "frobenius-algebra", "antipode", "integral", "sweedler-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-swcp: lean.ref is now `sweedler_antipode_from_frobenius` (`lean/TwistedFrobeniusHopf/SweedlerStatements.lean`), which states every item of the page; before, it named the theorem for one item." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d); written in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/SweedlerAntipodeFromFrobenius.lean." },
  ],
});
