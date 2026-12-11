import { conjecture } from "../../schema/builders";

/**
 * JSJ additivity of nucleon braids.
 *
 * On its domain, the pure isotopes (N = 0 or Z = 0), the atom word is a
 * chain of A = Z + N Borromean blocks joined by single crossings; its
 * exterior JSJ-splits into A Borromean exteriors plus Seifert-fibred
 * composing spaces, glued along swallow-follow tori, and the volume class
 * is Vol = Z·Vol_p + N·Vol_n with Vol_p = Vol_n = Vol(𝓑₃) = 8[i] in the
 * Bloch group. Mixed isotopes have no atom word (the p–n connector is a
 * Hecke element, not a braid).
 *
 * Lean: lean/QOU/BraidsAndKnots/LinearJSJVolume.lean (namespace
 * QOU.BraidsKnots, re-encoded 2026-12-11). `JSJ_volume_additivity` is a
 * THEOREM, proved by induction (`vol_chainWord`) from the cited hypothesis
 * structure `JSJVolumeClass` (unknot = 0; Borromean = 8[i]
 * [thurston1978]; connected sum with 𝓑₃ through one crossing + JSJ
 * additivity [birman1974; thurston1978; gromov1982; soma1981]). Also
 * `atomWord_mixed`, the increments, `atomic_volume_additive`,
 * `borromeanClass_mem_blochGroup`, `regVolume_atom`.
 */
export default conjecture({
  label: "conj:jsj-decomposition-linearity",
  title: "JSJ additivity of nucleon braids",
  // The ref carries the MODULE path `QOU/BraidsKnots/LinearJSJVolume.lean`
  // plus the declaration name, which is how `lean.ref` resolves (§0a
  // candidate 2). The bare `QOU.BraidsKnots.JSJ_volume_additivity` did not
  // resolve: there is no `QOU/BraidsKnots.lean` and no
  // `QOU/BraidsKnots/JSJ_volume_additivity.lean`.
  //
  // Target: the theorem `JSJ_volume_additivity` in
  // `lean/QOU/BraidsAndKnots/LinearJSJVolume.lean` (namespace
  // QOU.BraidsKnots): on every isotope whose atom word exists (pure
  // isotopes), `vol w = Z • 8[i] + N • 8[i]`, proved from the cited
  // structure `JSJVolumeClass` (no axiom since the 2026-12-11 re-encoding).
  lean: { ref: "qou:QOU.BraidsKnots.JSJ_volume_additivity" },
  uses: [
    "def:atom-knot",
    "prop:thurston-volume-additivity",
  ],
  cites: ["thurston1978", "gromov1982", "soma1981", "birman1974"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Narrative brought in line with the re-encoded Lean (commit 9c7e8c31897; owner ruling 2026-12-11 \"Re-encode 3 Lean files\"): domain stated (pure isotopes only, `atomWord_mixed`); Vol_p = Vol_n = Vol(𝓑₃) = 8[i] as a Bloch class (`JSJ_volume_additivity`, `borromeanClass_mem_blochGroup`); JSJ pieces = Borromean exteriors + Seifert-fibred composing spaces glued along swallow-follow tori; the law is proved conditional on cited topology (Thurston, Gromov, Soma; Birman for the connected sum), via `JSJVolumeClass`. The block is still kind `conjecture`, label conj:jsj-decomposition-linearity: whether it becomes a conditional result (theorem/proposition conditional on cited topology) is the owner's call; not changed here. The former prose, moved here verbatim (no history in the paper, owner 2026-12-07):\n\n*Let $\\mathcal{K}(Z, N)$ denote the atomic knot complement of an isotope with $Z$ protons and $N$ neutrons ([atom knot](#def:atom-knot)). The inter-nucleon braids form essential tori, the complement decomposes under the Jaco--Shalen--Johannson (JSJ) decomposition into $Z$ proton-block pieces and $N$ neutron-block pieces with isotope-independent volume quanta $\\mathrm{Vol}_p$ and $\\mathrm{Vol}_n$, and consequently*\n\n$$\n  \\mathrm{Vol}\\bigl(\\mathcal{K}(Z, N)\\bigr) \\;=\\; Z \\cdot \\mathrm{Vol}_p \\;+\\; N \\cdot \\mathrm{Vol}_n .\n$$\n\nFor mixed isotopes ($Z \\geq 1$ and $N \\geq 1$) the knot $\\mathcal{K}(Z, N)$ is undefined, because the proton–neutron connector $\\tfrac{1}{2}(\\sigma + \\sigma^{-1})$ is a Hecke element, not a braid: it is the average of two braids, with crossing $\\sigma$ and with crossing $\\sigma^{-1}$, so it has no single closure and no single complement whose volume could be taken. Each choice of crossing sign does give a knot, but the choices need not have the same complement. As stated, the conjecture has content for mixed isotopes only once one such knot is singled out.\n\nAdditivity of hyperbolic volume over the pieces of the geometric decomposition along essential tori is a theorem of $3$-manifold topology (Thurston). The conjectural content therefore lies entirely in the decomposition hypothesis: that the atomic knot complement JSJ-decomposes along the inter-nucleon tori into exactly $Z$ :refterm[proton]{#categorical-proton} and $N$ :refterm[neutron]{#categorical-neutron} hyperbolic pieces, each carrying an isotope-independent volume quantum.\n\nIf the decomposition hypothesis holds, the linearity persists in the macroscopic topological limit: as the crossing number of a heavy-isotope knot grows large (crossing numbers well beyond $10^3$), the total volume tracks the linear JSJ sum rather than exhibiting nonlinear growth. This scaling consequence would provide a structural backstop for extrapolating nucleon volumes to heavy :refterm[isotopes]{#isotope-knot}; it is heuristic exactly to the extent that the decomposition hypothesis is open." },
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
    "jsj-decomposition",
    "hyperbolic-volume",
    "atomic-knot",
    "volume-additivity",
    "open-conjecture",
  ],
});
