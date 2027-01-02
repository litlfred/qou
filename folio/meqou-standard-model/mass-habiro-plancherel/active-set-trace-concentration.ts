import { proposition } from "../../schema/builders";

/**
 * Fusion bound on the trace-active set.
 *
 * Conjectures that the canonical atom braid of mass number A factors
 * through (H_3)^{⊗A} with each nucleon in the symmetric ground state
 * [3], so the Markov-trace-active Wedderburn blocks are contained in
 * the Littlewood-Richardson / induction support of [3]^{⊗A} — i.e.
 * partitions λ ⊢ 3A with at most A rows, multiplicity the Kostka
 * number K_{λ,(3^A)}. Blocks with more than A rows carry zero trace
 * for a ground-state nucleus.
 *
 * The A = 4 support (34 of 77 partitions of 12) and the per-block
 * empirical shares quoted in the .md are pinned to the committed
 * He-4 fingerprint witness; the two-row *dominance* itself is the
 * separately verified prop:he4-two-row-dominance and is compatible
 * with, but not implied by, this support bound.
 */
export default proposition({
  label: "prop:active-set-trace-concentration",
  lean: { ref: "qou:QOU.MassTheory.ActiveSetTwoRows.trace_eq_sum_rows_le", validation: "validated" },
  renamedFrom: ["conj:active-set-trace-concentration"],
  title: "The trace of a braid on 3A strands is carried by the blocks with at most A rows",
  uses: [
    "prop:he4-two-row-dominance",
    "def:two-row-stratum",
    "def:atomic-braid",
  ],
  computation: {
    engine: "python",
    script: "computations/active_set_lr_profile.py",
    witness: "computations/active-set-lr-scaling-profile.witness.json",
    status: "verified",
  },
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture drain of 2027-01-02 (owner card tap 10:12Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDY8Cz6KtHks2s75LNNrS7y, option \"Apply all, two PRs\"; old text in fsh-guts retired-text/habiro-mass-theorems-2027-01-02): the displayed bound is proved for A >= 2 from the weights of the trace. Lean: trace_eq_sum_rows_le and active_rows_le; the equality of the two sets uses QOU.MassTheory.ActiveSetDominance.dominatesRect_iff_length_le and the classical Kostka criterion. The factorisation through nucleon ground states is not used and is marked as a reading." },
    { kind: "status", date: "2026-12-25", body: "He-4 figures corrected on the owner's card (thread \"Write proof sketches out as full proofs\"): the earlier 92.7 %, (9,3) 29.0 %, (8,4) 23.6 %, (8,3,1) about 4 % and sign block about 5e-10 came from the convention-C weights (bean qou-bm4i). Under the canonical weights the two-row stratum carries the whole trace and every block with three or more rows is 0 (prop:he4-two-row-dominance). The conjecture (support bound l(lambda) <= A) is unchanged." },
    { kind: "note", date: "2026-12-15", body: "Proved sub-result for the second equality of the display: a partition λ of cA, written as a weakly decreasing list, dominates the rectangle (c^A) if and only if it has at most A parts (`QOU.MassTheory.ActiveSetDominance.dominatesRect_iff_length_le`, c = 3 here). With the classical fact that K_{λμ} > 0 exactly when λ dominates μ (Macdonald I.6), this gives {λ : K_{λ,(3^A)} > 0} = {λ : ℓ(λ) ≤ A}. The first inclusion (that the atom braid factors through (H_3)^{⊗A} in the ground state) stays open, bean qou-cj05. Owner card tap 17:32:25Z 2026-12-15, verbatim option \"That, plus bin refuted blocks\" (issue #14945)." },
    { kind: "note", date: "2026-12-07", body: "Tracking: bean qou-cj05 holds the open work on this conjecture (result-completeness case (b), issue #13032)." },
    {
      kind: "caveat",
      date: "2026-07-12",
      body:
        "The original orphan draft displayed an 8-term decomposition of " +
        "$[3]^{\\otimes 4}$ (two-row terms plus $(4,4,4)$ only, with " +
        "coefficient 3 at $(6,6)$) and claimed the other 69 partitions " +
        "vanish. Direct Kostka enumeration ($K_{\\lambda,(3,3,3,3)}$) " +
        "corrects this: the support is exactly the 34 partitions of 12 " +
        "with at most 4 rows, $(6,6)$ has multiplicity 4, and three-row " +
        "components such as $(8,3,1)$ (multiplicity 15, $\\approx 4\\%$ " +
        "of the observed trace) are inside the support. The block-share " +
        "percentages were re-pinned to " +
        "`computations/he4-canonical-tr-m-block-fingerprint.witness.json` " +
        "((9,3) 28.99%, (8,4) 23.56%, two-row stratum 92.66%) in place " +
        "of the draft's unwitnessed 32%/26%/95% figures.",
    },
    {
      kind: "note",
      date: "2026-07-12",
      body:
        "Integrated from an orphan `.md` (no manifest) per the 2026-07-12 " +
        "exposition-drain ledger §5.",
    },
  ],
  tags: [
    "active-set",
    "trace-concentration",
    "littlewood-richardson",
    "kostka",
    "wedderburn",
    "he4",
  ],
});
