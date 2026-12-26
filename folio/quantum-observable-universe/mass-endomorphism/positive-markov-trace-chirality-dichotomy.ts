import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:positive-markov-trace-chirality-dichotomy",
  title: "Positive Markov traces on $H_3(q)$: the difference $y_{(3)} - y_{(1^3)}$ is $1$ or at most the convention-D value",
  lean: { ref: "qou:QOU.Confinement.QBetaChiralityMarkovGap.positive_markov_tauJ_dichotomy",
    validation: "not_checked",
  },
  uses: ["thm:jones-markov-trace", "prop:h3-markov-wenzl-weights", "prop:hoefsmit-seminormal-form"],
  cites: ["jones1987"],
  proofs: ["prf:positive-markov-trace-chirality-dichotomy"],
  tags: ["markov-trace", "hecke-algebra", "wedderburn-weights", "positivity", "ordered-ring", "convention-d"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Confinement Lean module with no block (bean qou-luez, epic qou-qm2d). Module: lean/QOU/Confinement/QBetaChiralityMarkovGap.lean and lean/QOU/Confinement/QBetaChiralitySymmetricPoint.lean, no sorry and no axiom. Part 1 is markov_tauJ_affine, markov_y21_closed and markov_y111_closed (any commutative ring, q·q⁻¹ = 1); part 2, named by lean.ref, is positive_markov_tauJ_dichotomy (linearly ordered commutative ring, IsStrictOrderedRing, 0 < q); part 3 is QBetaChiralitySymmetricPoint: markov_symmetric_iff (q² + 1 a unit), symmetric_weights and symmetric_positive (ordered, 0 < q). symmetric_tauJ_zero (y₃ = y₁₁₁ gives y₃ − y₁₁₁ = 0) is a one-line identity and is used only implicitly. The Lean carries the three Markov equations as hypotheses on the weights (the H₃ character values written out), not as a trace on a Hecke-algebra type. The modules' Q_β reading is left out of the statement." },
  ],
});
