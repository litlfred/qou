import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-trace-frobenius-selection",
  title: "Markov-trace selection on $H_3(R, q)$ — the row cap, not non-degeneracy",
  cites: ["jones1987", "wenzl1988", "yekutieli2015", "kimlee2018", "webster-williamson-2014-markov"],
  uses: [
    "meqou-foundations:lem:feynman-eigenbasis-decomposition",
    "prop:convention-d-kills-antisymmetriser",
    "prop:markov-trace-hecke-functional",
    "meqou-standard-model:prop:y-lambda-closed-form-wenzl-bridge",
    "thm:hecke-radical-is-tl-kernel",
  ],
  defines: [],
  tags: [
    "normalization",
    "frobenius",
    "no-fitting",
    "uniqueness",
    "trace-convention",
    "conditional",
  ],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.markovWeights_eq_jones_of_fibre_categorical",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-03",
      body: "The open antecedent `MassTraceIsFibreCategorical` now has an instance: `QOU.BraidsAndKnots.FibreQuantumDimension.fibreQuantumDimensionTrace` (lean/BraidKnotOctonion/FibreQuantumDimensionTrace.lean, sorry-free, axioms propext/Classical.choice/Quot.sound) builds it from the quantum dimensions [dim V_λ]_q/[2]_q^3, checks the three Markov equations at z = q^3/(q^2+1), and composes with the forcing theorem. What remains assumed: the mass channel is read on the closed-diagram layer (named choice N13), and closure = quantum trace is cited (Turaev), not formalised.",
    },
    { kind: "note", date: "2026-12-27", body: "Closure = quantum trace is now proved in Lean, over every commutative ring and for every rank (thm:braid-closure-quantum-trace, `BraidClosureQuantumTrace.braid_closure_is_quantum_trace`); the text links it in place of the citation of Turaev. The remaining premise is the choice of the closed-diagram layer (N13)." },
    { kind: "status", date: "2026-12-08", body: "Narrowed to the level-3 selection that Lean `markovWeights_eq_jones_of_fibre_categorical` proves (row cap and faithfulness from the two-dimensional fibre, with M1 and M3, force $[2]_q^2 y_{(2,1)} = 1$, $y_{(3)} = 1 - 2y_{(2,1)}$, $z[2]_q = q^2$). Uniqueness at fixed $z$, the general-$n$ weights and the Temperley–Lieb radical are now cited context, not claims; their formalisation is tracked by bean qou-ryeb. Owner card answer \"Apply all 9\" (2026-12-08)." },
    {
      kind: "note",
      date: "2026-11-21",
      body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner: fix issues): The QOU mass identity uses the Frobenius co-Casimir trace identity ([Frobenius co-Casimir universal](#thm:frobenius-codim-universal)):",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): in [Gram-matrix spectral connection](#rem:gram-matrix-spectral-connection)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): *Formalised at $n = 3$, division-free, over a generic commutative domain: `QOU.BraidsAndKnots.markovWeights_eq_jones_of_threeRow_eq_zero` ([`MarkovTraceTLUniqueness.lean`](../../quantum-observable-universe/lean/QOU/BraidsAndKnots/MarkovTraceTLUniqueness.lean)), with the fibre-side antecedent in `markovWeights_eq_jones_of_fibre_categorical` ([`FibreCategoricalTraceForcesJones.lean`](../../quantum-observable-universe/lean/QOU/BraidsAndKnots/FibreCategoricalTraceForcesJones.lean)).*" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): ... and proved in Lean only as fixed-$n$ instances of the recursion ..." },
    {
      kind: "note",
      date: "2026-08-09",
      body:
        "Wired to the derived characterisation (detangler decision 7). The replacement " +
        "criterion is faithfulness on the non-radical blocks together with the row cap, and " +
        "it is now backed by an exposition block rather than by this note alone: " +
        "prop:convention-d-kills-antisymmetriser, carrying " +
        "qou:QOU.QBeta.TemperleyLiebTower.antisym_vanishes_only_at_two_roots (the antisymmetric " +
        "weight vanishes at exactly two values of z) and z_eq_q_forces_trivial (the branch z = q " +
        "collapses the trace to the one-dimensional character). Convention D is thereby the " +
        "UNIQUE non-trivial Markov trace on H_3(q) killing the three-strand antisymmetriser, " +
        "and convention C is excluded by derivation rather than by ruling. The uses[] edge " +
        "added here is the editorial one: a reader needs the characterisation to see why the " +
        "row cap selects rather than merely describes.",
    },
    {
      kind: "note",
      date: "2026-08-09",
      body: "Restated (detangler decision 2). The selection criterion was NON-DEGENERACY, which convention D provably violates: y_(1^3) = 0 exactly, so the block published a derivation arguing against the convention it adopted. Criterion replaced by {row cap: y_lambda = 0 for l(lambda) >= 3} + {faithfulness: y_lambda != 0 for l(lambda) <= 2}, which — unlike non-degeneracy — DERIVES z*[2]_q = q^2. The hypotheses bite at level 3: at n <= 2 the row cap is vacuous and z is genuinely free, so the selection theorem is stated with its level-3 weight vector rather than at an arbitrary n; stated at arbitrary n it would be false, since at n = 2 the two hypotheses hold for a one-parameter family of traces. Uniqueness at fixed z was never a consequence of non-degeneracy and is unchanged. The pairing is degenerate on H_n with radical exactly the Temperley-Lieb ideal, and non-degenerate on TL_n. lean.ref repointed off qou_markov_trace_is_jones_markov, whose MarkovTraceUniqueness class is unsatisfiable over any field with an element outside {0,1}.",
    },
    {
      kind: "note",
      date: "2026-05-29",
      body: "The degenerate Schur–Weyl candidate τ_SW was purged per owner decision A' (PR #1422). An earlier 2026-05-11 escalation framed the from-scratch result as a τ_M / τ_SW conflation; it is read instead as a different braid's τ_M.",
    },
    { kind: "note", date: "2026-12-23", body: "The three framing facts are proved in Lean in their own blocks, which the text now links: markov_trace_hecke_functional_whole and markov_unique (existence, uniqueness), the weight formula of prop:y-lambda-closed-form-wenzl-bridge, and hecke_radical_is_tl_kernel." },
  ],
});
