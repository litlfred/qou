import { definition } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:weak-axial-cabibbo-cayley",
  renamedFrom: ["conj:weak-axial-cabibbo-cayley"],
  title: "Reflection-depleted axial coupling and the Cayley Cabibbo weight (a choice of the model)",
  lean: { ref: "qou:QOU.StandardModel.WeakAxialAndCabibboCayleyClass" },
  uses: ["prop:weak-axial-cabibbo-consequences"],
  tags: ["weak-interaction", "axial-coupling", "cabibbo"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 01:19:31Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMR3jmAVMFZ8tPKWtvXRyozp), option \"Name the conflict on the page\". Added the paragraph on the conflict: mirror braid statistics plus covariant one-strand currents give g_A/g_V = ([3]^2+1)/([3]([3]-1)) at every q (NucleonCovariantAxial.lean axial_over_charge, audit 2026-12-24-weak-coupling-premises.md), so under those premises the closure-trace factor would be 1. Verdict note /mnt/project-files/selected-to-derived-2027-01-01/choices-36-37/note.md. Wording only, no number changes, the nine rows stay Selected." },
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:23:13Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3zGKXcaDhR2xb3mQuP3bnB), option \"Yes, the eight, one PR each\", applying the one-rule ruling of 2027-01-01. Was conj:weak-axial-cabibbo-cayley. The block said: the depletion block and the channel assignment are the hypotheses. Both are choices of which model quantity is read as g_A and as the Cabibbo weights, so the block is a definition. Its proved consequences (3 g_A numerator = 5[3], skein excess 5h^2, cleared unitarity, the q-free sum rule) are now prop:weak-axial-cabibbo-consequences. The nine accuracy rows that rest on it (g_a_zero, v_ud_cayley, the four lifetime rows that named it, ft_00_superallowed and the two half-life rows) are Selected (rule of 2026-12-10). Old text in fsh-guts/retired-blocks/one-rule-2027-01-01-dtg4/ (b2de77bdf1). Bean qou-wk5c. No number changes." },
    { kind: "status", date: "2026-12-26", body: "Axial clause restated around the closure trace (owner card 2026-12-26 11:54Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4Xc1kwFiF2Y23Gqn7SSpva, verbatim option \"Restate it, open the PR\"). The old (2,1) reflection-block wording was misleading because the (2,1) block alone gives weight 1/2. The clause now names the state (normalised closure trace) and [3]_q/[2]_q^2 follows from `tl3_markov_trace_unique` / `tl3_markov_jw2_q`. Remaining premise: g_A^(0) is read in the Markov state. Old wording in fsh-guts at superseded-wording/2026-12-26-weak-axial-cabibbo-cayley/." },
    { kind: "note", date: "2026-12-18", body: "Observability test (owner ruling 2026-12-18, sixth axiom, fibre rank n = 2): under n = 2 the depletion weight tr(f2) is forced among states compatible with the closure trace tau. Every trace on TL_3 is a block combination (`tl3_trace_eq_blocks`); the normalised Markov trace is unique (`tl3_markov_trace_unique`) and gives [2]^2 tr(f2) = [3] (`tl3_markov_jw2_q`); the nucleon (2,1) block state is Markov only if q^4 + 1 = 0 (`nucleonBlock_markov_iff_q`), and the current-inserted loop state only if 2 = 0 (`currentLoop_not_markov`; its f2 value is ([2]^2+1)/([2]^2+2), 5/6 classically). The H_3 half (n = 2 fixes the Ocneanu parameter and kills the (1,1,1) block) is `QOU.BraidsAndKnots.twoDimFibre_pins_h3_weights` on main. Remaining premise, not forced by observability: that g_A^(0) is read in a tau-compatible (Markov) state rather than in the nucleon block. All in `QOU.StandardModel.WeakAxialCabibboCayleyStructure` section 6; preregistration computations/probes/vud_ga_cabibbo_cayley/PREREGISTRATION-observability-markov.md; audit docs/audits/2026-12-18-sm-conditional-vud-ga.md step 6." },
    { kind: "note", date: "2026-12-18", body: "Cabibbo clause restated as two-generation, leading order (owner card 2026-12-18, \"Restate as two-generation, leading order\"); the old wording asserted V_ub = 0 with three generations and is in fsh-guts at superseded-wording/2026-12-18-weak-axial-cabibbo-cayley/. Lean for the q-free sum rule: `QOU.StandardModel.WeakAxialCabibboCayleyStructure.q_free_sum_rule` in [`WeakAxialCabibboCayleyStructure.lean`](../../quantum-observable-universe/lean/QOU/StandardModel/WeakAxialCabibboCayleyStructure.lean); audit docs/audits/2026-12-18-sm-conditional-vud-ga.md." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner card 2026-12-04)\" after \"$V_{ub} = 0$\"." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `WeakAxialAndCabibboCayleyClass` and theorem `weak_axial_and_cabibbo_derived` in [`WeakDecayKMSPassivityAndCouplings.lean`](../../quantum-observable-universe/lean/QOU/StandardModel/WeakDecayKMSPassivityAndCouplings.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-wk5c: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
