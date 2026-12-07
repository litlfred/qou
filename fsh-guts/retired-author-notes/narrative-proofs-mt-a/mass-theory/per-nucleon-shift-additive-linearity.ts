import { conjecture } from "../../schema/builders";

/**
 * Per-new-nucleon additive linearity of the atomic Markov-trace
 * denominator shift exponent: shift(Z+1, N) - shift(Z, N) = 18,
 * shift(Z, N+1) - shift(Z, N) = 21, fixing shift = 18Z + 21N + 1
 * for A >= 2 in the canonical pppnnn ordering.
 *
 * Verified at A = 2..6 (D, T, ³He, ⁴He, ⁵Li, ⁶Li) via the
 * markov_peel symbolic pipeline. Witness:
 *   computations/per-nucleon-shift-derivation.witness.json
 *
 * Conjecture: the increments are established only for the computed
 * transitions (A <= 6); the general step is not derived.
 *
 * Generator decomposition: each new nucleon adds 12 generators
 * (11 nucleon + 1 interface), DP-max increment 12, with
 * cancellation 3 (proton) or 1.5 (neutron) yielding shift 18 or 21.
 *
 * Use cases: closed-form D(u) prediction for ⁷Li, ⁸Be, ¹²C, etc.
 * without Hecke NF computation.
 */
export default conjecture({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Reclassified from proposition to conjecture (owner card, group B statement fixes): the increments 18 and 21 are checked only for A <= 6 and the inductive step is not derived. Label changed prop: -> conj: (the conjecture builder requires it); every in-paper reference was retargeted. The former proof block prf:per-nucleon-shift-additive-linearity was retired to fsh-guts; its content is kept as the Evidence paragraph of the statement." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration per_nucleon_shift_additive_linearity returns the two step increments, which are fields of its context; the increments $18$ and $21$ and the closed form $18Z + 21N + 1$ for the canonical atomic braid are not derived." },
  ],
  label: "conj:per-nucleon-shift-additive-linearity",
  renamedFrom: ["prop:per-nucleon-shift-additive-linearity"],
  lean: { ref: "qou:QOU.BraidsAndKnots.per_nucleon_shift_additive_linearity", validation: "not_checked" },
  title:
    "Per-new-nucleon additive linearity: $\\mathrm{shift}(Z, N) = 18Z + 21N + 1$ on canonical pppnnn ordering",
  uses: ["prop:alpha-shift-torus-knot"],
  computation: {
    engine: "python",
    script: "computations/per_nucleon_shift_derivation.py",
    witness: "computations/per-nucleon-shift-derivation.witness.json",
    status: "verified",
    requires: ["numpy"],
  },
  tags: [
    "atomic-markov-trace",
    "shift-exponent",
    "per-nucleon-decomposition",
    "additive-linearity",
    "canonical-pppnnn-ordering",
    "d-u-closed-form",
    "isotope-prediction",
  ],
});
