import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:higman-norm-map",
  title: "The Higman norm map of a Casimir element",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Higman.higman_norm_map",
    validation: "not_checked",
  },
  proofs: ["prf:higman-norm-map"],
  cites: ["higman1955"],
  tags: ["casimir-element", "higman-norm", "centre", "trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-frbn. lean.ref now names one theorem that states every item, in lean/TwistedFrobeniusHopf/NakayamaStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/HigmanNormMap.lean." },
  ],
});
