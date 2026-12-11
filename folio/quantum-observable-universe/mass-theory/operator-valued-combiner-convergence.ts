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
 * Conjecture: the class `WenzlAOperator` carries the boxed recursion as
 * its field and has no instance; the Lean theorem only iterates that
 * field (`Nat.rec`), so it does not prove the recursion (bean qou-qkev). The downstream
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
    "Operator-valued combiner recursion: " +
    "$\\chi^\\lambda(\\beta_{\\mathrm{atom}})$ assembles from the deuteron base case",
  uses: [
    "prop:crystal-r-matrix-sub-lemma",
    "prop:lr-coefficient-hecke",
  ],
  cites: ["wenzl1988"],
  defines: [],
  tracking: ["qou-qkev", "qou-30to"],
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
    {
      kind: "status",
      date: "2026-12-11",
      body: "Kind changed proposition -> conjecture (owner card 2026-12-11, \"Apply all\"): the boxed recursion is the field WenzlAOperator.branching_recursion of a class with no instance, and the Lean theorem only iterates it; cv(A) and w(A) are not tied to a character or an LR weight. Tracking bean qou-qkev (prove or refute the recursion; earlier bean qou-30to).",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-qkev. The Lean takes the boxed recursion as the class field WenzlAOperator.branching_recursion and only unwinds it by induction (hypothesis equals conclusion); cv(A) and w(A) are not defined from the atomic braid.",
    },
  ],
});
