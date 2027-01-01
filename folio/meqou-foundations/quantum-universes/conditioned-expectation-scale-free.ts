import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:conditioned-expectation-scale-free",
  title: "Conditioned expectations do not see a rescaling of the trace",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.conditioned_expectation_scale_free",
    validation: "not_checked",
  },
  proofs: ["prf:conditioned-expectation-scale-free"],
  uses: ["lem:frobenius-form-scale-free"],
  cites: [],
  tags: ["trace", "expectation", "normalisation", "scale"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-frbn. lean.ref now names one theorem that states every item, in lean/TwistedFrobeniusHopf/NakayamaStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/FrobeniusSchurExpectationCancellation.lean." },
    { kind: "status", date: "2026-12-25", body: "Parts 1, 3, 4 and 5 are existsUnique_isStateExpectation, framedTrace_cross_invariant, framedTrace_ne_of_ne_one and stateExpectation_idempotent_normalized_and_invariant, and the power case of part 2 is expectation_qPower_framing_invariant, all in the same module; lean.ref names part 2." },
  ],
});
