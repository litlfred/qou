import { proposition } from "../../schema/builders";

/**
 * Branch-mean volume linearity of nucleon braids.
 *
 * The mean simplicial volume over the branch links of the atom word of an
 * isotope (Z, N) is Z·v̄_p + N·v̄_n. Proved from additivity of simplicial
 * volume across one joining crossing (thm:closed-braid-simplicial-volume,
 * part 3) and linearity of the uniform mean over independent branch choices.
 *
 * Lean: QOU/MassTheory/BranchMeanVolume.lean (`branch_mean_linkVol`,
 * sorry-free, axioms propext / Classical.choice / Quot.sound).
 */
export default proposition({
  label: "prop:branch-mean-volume-linearity",
  title: "Branch-mean volume linearity of nucleon braids",
  lean: { ref: "qou:QOU.MassTheory.BranchMeanVolume.branch_mean_linkVol" },
  uses: [
    "def:atom-word",
    "meqou-geometry-and-mass:thm:closed-braid-simplicial-volume",
    "prop:per-nucleon-shift-additive-linearity",
  ],
  cites: ["frigerio-moraschini2021", "thurston1978"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card tap 02:35:01Z 2026-12-27, verbatim option \"Restate and prove it\" on \"Restate the JSJ volume claim as a proved proposition about the branch mean?\". Restated from conj:jsj-decomposition-linearity (JSJ pieces, hyperbolic volume, assumed decomposition) to this proposition on the uniform branch mean of simplicial volume, proved in Lean by QOU.MassTheory.BranchMeanVolume.branch_mean_linkVol from MathlibExt.LinkVolume.linkVol_join. The axiom file QOU/BraidsAndKnots/LinearJSJVolume.lean is no longer referenced by this block and is left in place. Bean qou-jsjv." },
    { kind: "status", date: "2026-12-15", body: "Owner card tap 19:34:37Z 2026-12-15, verbatim option \"Add trace part, keep volume open\" on \"Restate the JSJ volume-linearity conjecture how?\" (thread \"Prove the nuclear pole-order pullbacks\"). Added the proved trace statement (the trace is a product over nucleons and bonds: Lean QOU.Mass.AtomTraceFactorisation.tr_atomWord, QOU.Mass.AtomTracePoleOrder) and the note that the production nucleon blocks contain averaged letters, so the atom word is not a braid. The volume claim stays a conjecture; bean qou-jsjv tracks it." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: PROVABLE on the pp/nn braid word; UNDEFINED for pn. If the atom word is the blocks ⊗ (σ₀σ₁⁻¹)³ joined by single crossings σ_{3k+2}^{±1}, its closure is the connected sum of A Borromean links (closure of β₁·σ_m·β₂ is β̂₁ # β̂₂), and hyperbolic volume is additive under connected sum, so Vol = A·Vol(B₃) ≈ 7.3277·A with Vol_p = Vol_n. The pn connector σ_avg = (σ + σ⁻¹)/2 is a Hecke element, not a braid, so the \"knot\" is undefined there; def:atom-knot's \"any braid representative of T_w\" is also not well defined. Lean projects the split from a context class.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "note",
      date: "2026-08-08",
      body: `**Base ring (§7c) — \`ℝ\` is load-bearing by meaning.** \`Vol\` is the hyperbolic volume (Gromov norm; Thurston) of a knot complement, and \`Vol_p\` / \`Vol_n\` are the proton/neutron volume quanta. No ordering tactic appears — the arithmetic is \`ring\` — but a hyperbolic volume is a real number, not an element of a generic commutative ring, so this is not a gratuitous specialisation. Same class as the topological-mass cluster verdict (bean \`tmvac\`): a norm/volume is \`ℝ\` by what it *is*, not by what is done to it.`,
    },
    {
      kind: "caveat",
      date: "2026-07-12",
      body:
        "The original draft of this block quoted working values " +
        "$\\mathrm{Vol}_p \\approx 13.948$ and $\\mathrm{Vol}_n \\approx 3.664$ " +
        "for the nucleon volume quanta. No committed witness pins those " +
        "numbers, and the canonical knot atlas " +
        "(appendix-knot-periodic-table) identifies both nucleon braids " +
        "with the Borromean complement $\\mathcal{B}_3$ " +
        "($\\mathrm{Vol} \\approx 7.33$), so the draft values are recorded " +
        "here as placeholders rather than asserted in prose. The linearity " +
        "claim is independent of the specific quanta.",
    },
    {
      kind: "note",
      date: "2026-07-12",
      body:
        "Integrated from an orphan `.md` (no manifest) per the 2026-07-12 " +
        "exposition-drain ledger §5; the Lean code fence formerly pasted " +
        "into the prose now lives only in the referenced library file " +
        "`lean/QOU/BraidsKnots/LinearJSJVolume.lean`.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ; it is the same additivity principle as the per-tetrahedron decomposition of [Thurston volume additivity](#prop:thurston-volume-additivity)" },
  ],
  tags: [
    "simplicial-volume",
    "hyperbolic-volume",
    "atom-word",
    "volume-additivity",
    "branch-link",
  ],
});
