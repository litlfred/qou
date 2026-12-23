import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:atom-word-mass-derivation",
  proofs: ["prf:atom-word-mass-derivation-sketch"],
  title:
    "End-to-end derivation of atomic binding energies $B = m_e \\cdot \\nu_{\\mathrm{SDP}} \\cdot \\mathrm{tr}_M(T_w)|_{q_0}$ from the categorical action",
  lean: {
    ref: "qou:QOU.BraidKnot.atom_word_mass_derivation",
    validation: "not_checked",
  },
  uses: [
    "conj:alpha-k-derivation-procedure",
    "def:recursive-atom-atlas",
  ],
  tags: [
    "mass-derivation",
    "two-leg",
    "geometric-leg",
    "algebraic-leg",
    "stokes",
    "frobenius-pairing",
    "reeb-density",
    "wedderburn",
    "hecke-trace",
    "gb-filtration",
    "jet-order",
    "volume-conjecture",
    "principled-pipeline",
    "algorithm",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/d_from_scratch.py",
    witness: [
      "computations/d-from-scratch.witness.json",
      "computations/unified-low-isotope-predictor.witness.json",
    ],
    status: "not_run",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): revision history: \"A former $E_2$-collapse hypothesis, which reduced to $2 = 2$, was removed on 2026-12-04.\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"and stabilises at $E_5$, so whether higher slices contribute is open (corrected 2026-12-04).\". Corrected 2026-12-04 (the earlier text asserted $E_2$ collapse)." },
    { kind: "note", date: "2026-12-07", body: "Tracking: bean qou-twjt holds the open work on this conjecture (result-completeness case (b), issue #13032)." },
    {
      kind: "refined-framing",
      date: "2026-12-07",
      body: "`MassIdentity` is B_pred ≥ 0, derived in the conjecture class from B = m_e·M(𝔥) with m_e, M ≥ 0; the AME comparison is recorded data (`ameRelativeResidual`) with no bound.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Conjecture: the `uses[]` cone reaches `terms-2-6-higher-operations` and `spectral-sequence-h3-explicit`, which state open research claims (the Term 2/6 Wedderburn/residue identifications; the explicit d_1, d_2 on H_3).",
    },
    {
      kind: "note",
      body: "**Notation.** The prefactor is ν_SDP ∈ Z_{>0}, the SDP-solution multiplicity in the Wedderburn decomposition. It is distinct from the categorical density ρ_K of `def:atomic-mass-gb-nf` and from the Hoefsmit representations ρ_λ.",
      date: "2026-12-07",
    },
    {
      kind: "caveat",
      body: "**Caveat (structural form).** The multi-term formula is the **first-principles structural form** of the mass invariant. At the substrate value $q_0$ it predicts $m_{\\mathfrak{p}} \\approx 5\\,\\mathrm{MeV}$ (off CODATA $938\\,\\mathrm{MeV}$ by $\\approx 173\\times$). The remaining factor is the **categorical density $\\rho_K$** of `def:atomic-mass-gb-nf`, whose substrate-only derivation is an **open problem**. This block formalises what the brane-tower contributes; closure of the nucleon-mass anchors requires the additional categorical content in $\\rho_K$.",
    },
    {
      kind: "status",
      body: "**Class-A discipline status.** The 173$\\times$ shortfall is captured by $\\rho_K$ in `def:atomic-mass-gb-nf`, which admits a **graded substrate expansion** (`rem:rho-k-graded-expansion`) — the LO piece $Z m_{\\mathfrak{p}} + N m_{\\mathfrak{n}} + Z m_e$ is **proved** (Wenzl 1988 Markov multiplicativity); the single-gen piece closes empirically to $0.18\\%$; the pair-gen piece is open. On the nucleon-anchor side, $m_{\\mathfrak{p}}$ has a **conjectural substrate form** (`prop:lambda-scale-aether-form`) matching CODATA to ~5.4 ppm. This proposition is therefore a Class-A opt-out (conditional on the substrate forms above) per the three-calibration discipline; the structural form (this block) is correct and independent of the open pieces.",
    },
  ],
});
