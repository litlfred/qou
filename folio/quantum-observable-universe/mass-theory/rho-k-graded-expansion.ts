import { remark } from "../../schema/builders";

/**
 * The unified ρ_K formula — graded expansion replacing the empirical
 * LO ansatz from `prop:atomic-mass-gb-nf`.  Categorically derived
 * from Markov multiplicativity (Wenzl 1988) for the constituent
 * piece, plus the Wedderburn-decomposed brane tower for binding
 * corrections matching T_2, T_3, ... of `conj:knot-mass-formula-unified`.
 *
 * Status:
 *   - constituent (LO) piece: PROVED via Markov multiplicativity
 *     (`rho-k-markov-multiplicativity.witness.json`).
 *   - single-gen log-volume correction: PROVED via
 *     `sec:atomic-braid-mass-foundations` (0.18 % across Z=1..20).
 *   - pair-gen Wedderburn-coupling correction: OPEN — the naive
 *     log-additive form fails (`rho-k-pair-gen-extension.witness.json`);
 *     proper Wedderburn-block coupling needed.
 */
export default remark({
  label: "rem:rho-k-graded-expansion",
  title:
    "Graded expansion of the categorical density $\\rho_K = \\rho_K^{\\mathrm{LO}} + \\rho_K^{\\text{single-gen}} + \\rho_K^{\\text{pair-gen}} + \\dots$",
  cites: ["wenzl1988"],
  computation: {
    engine: "mpmath",
    // Production route (bean 1o2j): atomic mass through the proved
    // LO (canonical_mass facade) + single-gen tiers; pair-gen reported
    // as the OPEN residual, never wired. The LO-piece Markov-
    // multiplicativity verification stays as the second witness.
    script: "computations/rho_k_graded_atomic_mass.py",
    witness: [
      "computations/rho-k-graded-atomic-mass.witness.json",
      "computations/probes/rho-k-markov-multiplicativity.witness.json",
    ],
    status: "verified",
    requires: ["numpy", "sympy", "mpmath"],
  },
  lean: {
    ref: "qou:QOU.BraidKnot.GradedRhoKExpansion.rhoKGradedExpansion",
    validation: "not_checked",
  },
  uses: [
    "prop:atomic-mass-gb-nf",
    "thm:wedderburn-mass-formula",
  ],
  tags: [
    "mass",
    "categorical-density",
    "graded-expansion",
    "markov-multiplicativity",
    "brane-tower",
    "wedderburn-coupling",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Reclassified from a proposition to a remark: its only support is a fit or a comparison with measured data, so it is not proved (owner card 2026-12-07, thread \"Write mass-theory narrative proofs\")." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The script `rho-k-markov-multiplicativity.witness.json` numerically verifies the\n\n (see `atomic-braid-mass-paper-formula.witness.json` and the `rho-k-pair-gen-extension.witness.json` table)." },
    {
      kind: "note",
      date: "2026-08-08",
      body: "The open $H_{3A}$ re-weighting correction mentioned in the prose (per-generator volumes currently carry the static $H_3$-weight convention) is scoped in `docs/audits/2026-05-25-h3-vs-h3a-legacy-bug-audit.md` §7 Tier 2. That audit is a branch-local working note and is deliberately not cited from the published prose.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([binding scale](#conj:binding-scale-catalan))" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): Per [atomic braid mass](#thm:wedderburn-mass-formula)," },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): , [Catalan binding](#conj:binding-scale-catalan)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): from the [unified knot mass formula](#conj:knot-mass-formula-unified)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): from [Wedderburn mass](#thm:wedderburn-mass-formula)" },
  ],
});
