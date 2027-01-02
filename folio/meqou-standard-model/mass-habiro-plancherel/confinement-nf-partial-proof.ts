import { proposition } from "../../schema/builders";

/**
 * Partial formal proof of `prop:confinement-nf-structure-forcing` (formerly a conjecture).
 *
 * T3 (strong duality) and T1 (an optimal dual whose active set contains
 * every everywhere-tight constraint) are proved in Lean for the
 * partition-indexed program (`QOU.Confinement.GoldmanTucker`: Farkas →
 * strong duality with attainment → Goldman–Tucker strict complementarity).
 * T2 (the shift decomposition) is proved with Sub-lemma 2.1 as an explicit
 * hypothesis. `confinement_nf_partial_proof` states all three parts.
 */
export default proposition({
  label: "prop:confinement-nf-partial-proof",
  title:
    "Partial formal proof of $\\mathrm{conj}:\\mathrm{confinement\\text{-}nf\\text{-}structure\\text{-}forcing}$: $T_1$ and $T_3$ from standard LP duality; $T_2$ reduces to Sub-lemma 2.1",
  uses: [
    "meqou-foundations:thm:lp-duality-ordered-ring",
    "def:lp-duality-hypothesis-class",
    "prop:alpha-shift-torus-knot",
  ],
  proofs: ["prf:confinement-nf-partial-proof"],
  cites: ["goldman-tucker1956", "macdonald1995"],
  lean: { ref: "qou:QOU.BraidKnot.ConfinementNFPartial.confinement_nf_partial_proof" },
  tags: [
    "lp-duality",
    "complementary-slackness",
    "wedderburn-maximizer",
    "branching-rule",
    "littlewood-richardson",
    "partial-proof",
  ],
  computation: {
    engine: "sympy",
    script: "computations/shift_from_nf_basis.py",
    witness: "computations/shift-from-nf-basis.witness.json",
    status: "verified",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "The closed form $18Z + 21N + 1$ formerly quoted here is superseded: prop:per-nucleon-shift-additive-linearity proves that, for the production word in convention D, the pole order at $u = 0$ is $12Z + 20N + 14$ for $Z, N \\geq 1$ (owner card 19:34:20Z 2026-12-15, \"Proposition, 12Z+20N+14\"). The text of this block was rewritten to the proved law on 2026-12-15 (owner card 20:21:00Z, \"Rewrite all three\"); the earlier wording is in fsh-guts under retired-text/pole-order-18-21-1." },
    {
      kind: "status",
      date: "2026-12-14",
      body: "Proved (bean qou-wsyv). All three parts are machine-checked: `lean.ref` is `QOU.BraidKnot.ConfinementNFPartial.confinement_nf_partial_proof`, stated for the program indexed by `Nat.Partition n` with the single hypothesis `b ≥ 0`; part 3 keeps Sub-lemma 2.1 as a hypothesis, as the statement does. Parts 1 and 2 come from the new module `QOU.Confinement.GoldmanTucker` over ℝ: `farkas_fintype` (Farkas for inequality systems over finite index types, transported from `FinitelyGeneratedConeClosed.farkas_inequality`), `exists_optimal_pair` (both programs feasible ⇒ an optimal pair with equal objectives, attainment included, no compactness), `homog_cert` and `row_dichotomy` (per constraint: a slack primal optimum or a positively priced dual optimum), `goldman_tucker` (averaging over the constraints), and `PartitionLP.strict_complementary_optimum`. Axioms `propext`, `Classical.choice`, `Quot.sound`; no `sorry`. `provedIn` (Schrijver Cor. 7.1g / §7.9, goldman-tucker1956) and `tracking` removed; both references stay in `cites`. The base field is ℝ because the Farkas lemma used is proved by Euclidean separation; a version over an arbitrary ordered field (Fourier–Motzkin) is not done.",
    },
    {
      kind: "note",
      date: "2026-12-14",
      body: "[Superseded 2026-12-14: parts 1 and 2 are proved in Lean, see the status note above.] Cited result (case (c)) with its block-specific step proved. Parts 1 ($T_3$, LP strong duality) and 2 ($T_1$, via Goldman–Tucker strict complementarity) are classical and cited (`provedIn` schrijver1986theory); the locator was corrected from \"§7.2 / §7.4 / §7.9\" to Corollary 7.1g (duality theorem) and §7.9 (complementary slackness), the two numbers checked against a set of lecture notes that cite Schrijver by them; the section of the strict form is given at chapter level because it could not be checked. Standard-form LP strong duality is already machine-checked as `QOU.Optimization.lp_strong_duality_uncond`; specialising it to this program and formalising Goldman–Tucker needs a tracking bean. Part 3 ($T_2$) is proved in Lean: `lean.ref` moved from `theorem_3_strong_duality` (a projection of the class `HasFiniteLPDuality`, which carries the cited theorem) to `QOU.BraidKnot.ConfinementNFPartial.theorem_2_shift_decomposition_of_zero_gap`, with the corollary `theorem_2_shift_decomposition_of_lpDuality` for a library LP; axioms `propext`, `Classical.choice`, `Quot.sound`. The old vacuous `theorem_2_shift_decomposition` and its uninhabited class `HasBranchingBlockLemma` stay in the file, flagged by `hasBranchingBlockLemma_isEmpty`.",
    },
    {
      kind: "note",
      date: "2026-12-09",
      body: "[Superseded 2026-12-14: locators now Cor. 7.1g and §7.9, with Goldman–Tucker cited to goldman-tucker1956.] Finite-dimensional LP strong duality ($T_3$), complementary slackness, and Goldman–Tucker strict complementarity ($T_1$) are cited (`provedIn`) to Schrijver Ch. 7 (§7.2, §7.4, §7.9), while $T_2$ is stated explicitly as a conditional reduction to Sub-lemma 2.1 (`|Δ_resid| ≤ duality_gap` plus `duality_gap = 0 ⇒ Δ_resid = 0`, verified in `ConfinementNFPartial`).",
    },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:crystal-graph-realization` from uses: T1 and T3 are LP duality and T2 is proved as a reduction to Sub-lemma 2.1; the conjecture is cited only for the operator-valued strengthening of Sub-lemma 2.1, which the proof does not use." },
    { kind: "note", date: "2026-12-07", body: "Stale wording corrected on the owner's card of 2026-12-07 (\"Do all of these\"). The two status notes below said the Lean side of $T_1$ and $T_3$ was \"currently `sorry`-stubs against an LP-duality library; routine integration with Mathlib's LP infrastructure once it lands\" and that it remained \"routine integration with Mathlib's LP-duality library — three `sorry`s in `confinement-nf-partial-proof.lean`\". The Lean file has no `sorry` (it consumes `HasFiniteLPDuality`, per the note of 2026-11-20), and since 2026-12-07 (bean `qou-k7ra` item 7) it uses the library LP objects." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): — Lean side now consumes the `HasFiniteLPDuality` class instance rather than carrying a free-standing `sorry`." },
    {
      kind: "note",
      date: "2026-08-08",
      body: "Provenance dropped from the published prose of the $T_2$ item: the operator-valued form of Sub-lemma 2.1 is closed conditional on `conj:crystal-graph-realization` via the combinatorial $R$-matrix on $B_\\mu \\otimes B_\\nu$ at $q \\to 0$, written up in [`docs/audits/-crystal-r-matrix-sublemma-2-1.md`](../../../docs/audits/-crystal-r-matrix-sublemma-2-1.md). The scalar-form audit is already linked in the note below.",
    },
    {
      kind: "note",
      date: "2026-12-14",
      body: "[Superseded 2026-12-14: the statement treats Sub-lemma 2.1 as a hypothesis of part 3, not as established, and the T₂ named by `lean.ref` is proved, not vacuous.] - **Sub-lemma 2.1** is established categorically in [`docs/audits/-sub-lemma-2-1-categorical-proof.md`](../../../docs/audits/-sub-lemma-2-1-categorical-proof.md). The block decomposition of $\\rho_\\lambda(I)$ uses standard branching (Macdonald §I.5) + Hoefsmit seminormal form, with off-diagonal Case-B contributions shown to vanish in the trace.\n- **Lean formalisation of $T_1$ and $T_3$**: see [`confinement-nf-partial-proof.lean`](#), which is `sorry`-free and uses the library objects `OperatorSelectionLP` and `HasFiniteLPDuality` (`ToricConicOpt/LpDualityHypothesisClass.lean`). $T_3$ (zero duality gap) and complementary slackness (active $\\Rightarrow$ tight) are proved from the certified optimal pair that `HasFiniteLPDuality` carries; $T_1$ is proved conditional on strict complementarity (`HasStrictComplementarity`).\n- The atomic n-context shifts $\\mathrm{shift}_{\\mathrm{NF}}(\\mathcal{B}_p) = 18$ and $\\mathrm{shift}_{\\mathrm{NF}}(\\mathcal{B}_n) = 21$ are derived in commit [`2f186ebc9`](https://github.com/litlfred/qou/commit/2f186ebc9) on `claude/improve-charge-precision-AXKIA`. The coefficients emerge as **per-NEW-nucleon additive contributions**:\n\n| Per new nucleon | $\\Delta\\sigma$ | $\\Delta\\sigma^{-1}$ | $\\Delta$avg | $\\Delta$total generators | $\\Delta$pole order | $\\Delta$cancellation | **$\\Delta$shift** |\n|---|---:|---:|---:|---:|---:|---:|---:|\n| +proton | +7 | +3 | +2 | +12 | +9.0 | +3.0 | **+18** |\n| +neutron | +5 | +5 | +2 | +12 | +10.5 | +1.5 | **+21** |\n\n   Verified at all 6 atomic transitions D$\\to$T, D$\\to$${}^{3}$He, T$\\to$${}^{4}$He, ${}^{3}$He$\\to$${}^{4}$He, ${}^{4}$He$\\to$${}^{5}$Li, ${}^{5}$Li$\\to$${}^{6}$Li. Per-new-proton = 18 and per-new-neutron = 21 hold **independent of the host nucleus**, giving the additive linearity in (Z, N) that the empirical formula encodes.",
    },
    {
      kind: "note",
      date: "2026-12-14",
      body: "[Superseded 2026-12-14: the statement treats Sub-lemma 2.1 as a hypothesis of part 3, not as established, and the T₂ named by `lean.ref` is proved, not vacuous.] | Factor | Status |\n|---|---|\n| $2^{2A+1}$ | **Fully proved** (averaged-crossing count, this branch) |\n| $(1 + u^2)^{3A-1}$ | **Fully proved** (Markov $z^{n-1}$, this branch) |\n| $u^{18Z + 21N + 1}$ | **Categorically proved** (Sub-lemma 2.1 is now established categorically in the audit doc above; combined with the AXKIA-derived per-new-nucleon (18, 21, 1) decomposition and the LP duality of Theorems $T_1$ and $T_3$, all factors are categorically grounded.  In [`confinement-nf-partial-proof.lean`](#), which is `sorry`-free, $T_3$ is proved from `HasFiniteLPDuality` and $T_1$ from it together with `HasStrictComplementarity`) |\n\nThe W-3 D(u) closed-form proof is now categorically complete (3/3 factors derived).  Sub-lemma 2.1 — the previously-open Hecke-rep-theory step — is established in the [audit doc](../../../docs/audits/-sub-lemma-2-1-categorical-proof.md), and the per-new-nucleon (18, 21, 1) decomposition is independently derived on the AXKIA branch.  The Lean file [`confinement-nf-partial-proof.lean`](#) has no `sorry`: $T_1$ and $T_3$ are proved conditional on the LP-duality classes above, and $T_2$ is stated conditional on `HasBranchingBlockLemma`, which as stated has no instance (`hasBranchingBlockLemma_isEmpty`), so the Lean $T_2$ is vacuous until Sub-lemma 2.1 is restated over the branching's pole orders.",
    },
  ],
});
