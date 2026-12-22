import { conjecture } from "../../schema/builders";

/**
 * Operator-valued Wenzl branching combiner — convergence.
 *
 * For an A-nucleon atom with canonical braid β_atom at H_{3A}, the
 * iterated application of `prop:crystal-r-matrix-sub-lemma` (operator-
 * valued Sub-lemma 2.1) at each peel level n_k = 3(A-k+1) assembles
 * into a convergent representation of χ^λ(β_atom): the value at level
 * A+1 is the LR-weighted value at level A, so the χ-value of any atom
 * is the deuteron (A=2) base case accumulated through the
 * Littlewood-Richardson weight tower.
 *
 * Conditional-class status (AGENTS.md §3b-cond): the missing
 * `WenzlAOperator` instance (universal H_9+ extracts, research-grade)
 * IS the conjecture; the convergence theorem is fully Lean-verified
 * (`Nat.rec`) modulo that instance hypothesis. The downstream
 * dependency cone reaches `conj:crystal-graph-realization` through
 * `prop:crystal-r-matrix-sub-lemma`.
 *
 * Production wiring: `compute_tr_m_via_branching`
 * (`canonical_tr_m_via_branching.py`, `--method branching` in
 * `canonical_mass_table_extended.py`) realises the A=2 recursion end-
 * to-end; A≥3 delegates to the native Hoefsmit Σ_λ y_λ χ^λ kernel.
 */
export default conjecture({
  label: "conj:operator-valued-combiner-convergence",
  tracking: ["qou-qkev"],
  title:
    "Operator-valued combiner convergence: " +
    "the Markov trace of the atomic braid assembles from the deuteron base case",
  uses: [
    "prop:crystal-r-matrix-sub-lemma",
    "prop:lr-coefficient-hecke",
  ],
  cites: ["wenzl1988"],
  defines: [],
  lean: {
    ref: "qou:QOU.BraidKnot.OperatorValuedCombiner.WenzlAOperator.operator_valued_combiner_convergence",
    validation: "stub",
  },
  computation: {
    engine: "python",
    script: "computations/canonical_tr_m_via_branching.py",
    witness: [
      "computations/canonical-mass-table-extended.witness.json",
    ],
    status: "verified",
    requires: [],
  },
  tags: [
    "operator-valued",
    "wenzl-branching",
    "combiner",
    "convergence",
    "binding-tower",
    "littlewood-richardson",
    "conditional-class",
    "section-3b-cond",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated with cv(A) := tr_M(beta_atom), owner card 11:01:22Z 2026-12-22, option \"Use the Markov trace tr_M\"; the single-crossing join is recorded in the statement and no candidate weight is preregistered, owner card 11:21:10Z, option \"Keep open, no test now\" (issue #14939, qou-qkev). The earlier candidate w(A) (LR multiplicities times the content-sum eigenvalue of the double braiding, computations/probes/peel_weight_combiner/PREREGISTRATION.md) modelled a double-braiding interface, not the single crossing the canonical word uses; the preregistered run stopped at step one (RESULT.md in the same directory)." },
    { kind: "status", date: "2026-12-15", body: "Candidate w(A) stated and preregistered (computations/probes/peel_weight_combiner/PREREGISTRATION.md) by owner card tap 17:27:56Z 2026-12-15, option \"Candidate formula, preregistered test\" (issue #14939). The exact test for A = 2, 3 has not been run; tracked by qou-qkev." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"which is not proved; the Lean class that states it has no instance.\"" },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-qkev. The Lean takes the boxed recursion as the class field WenzlAOperator.branching_recursion and only unwinds it by induction (hypothesis equals conclusion); cv(A) and w(A) are not defined from the atomic braid.",
    },
  ],
});
