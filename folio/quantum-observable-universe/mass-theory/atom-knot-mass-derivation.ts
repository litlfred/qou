import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:atom-knot-mass-derivation",
  title:
    "End-to-end derivation of atomic binding energies $B = \\nu_{\\mathrm{SDP}} \\cdot m_e \\cdot \\mathrm{Vol}_{\\mathrm{hyp}}(\\widehat{T_w})$ from the categorical action",
  lean: {
    ref: "qou:QOU.BraidKnot.atom_knot_mass_identity",
    validation: "not_checked",
  },
  uses: [
    "conj:alpha-k-derivation-procedure",
    "def:recursive-atom-knot-atlas",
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
    { kind: "status", date: "2026-12-11", body: "lean.ref repointed from `atom_knot_mass_derivation` (which proves only B_pred ≥ 0) to `atom_knot_mass_identity`, the identity M = ν[tr_M(T_w) + tower + tr_M(C)] = ν[tr_M(T_w + C) + tower] on the actual Markov trace of H₃(q) (owner card 2026-12-11, \"Apply all\"). The spectral-sequence framing is dropped from the statement, the proof sketch and Table 1 (finiteness comes from the Wedderburn decomposition); the electron word is σ₀σ₁σ₀ ∈ B₃, and the Table 3 row computed for σ₁³ = T_{2,3} was removed (it is in fsh-guts with the superseded wording)." },
    { kind: "status", date: "2026-12-11", body: "Lean strengthened (agent:strengthen-2026-12-11), section ActualTrace: the identity M = ν[tr_M(T_w) + tower + tr_M(C)] is now on the actual Markov trace of H₃(q) (QOU.Machinery.H3.trM from HeckeTemperleyLieb/MarkovTraceOnHecke.lean). letterAct / wordNF reduce a braid word to GB normal form (inverse letter σ - h, letterAct_inv_σ₀ checks it); massInvariantH3 defines M; atom_knot_mass_identity proves M equals categoricalMassInvariant on the actual traces and M = ν[tr_M(T_w + C) + tower] (trace linearity, trM_add); atom_knot_binding_expand splits m_e·M; massInvariantH3_trace_cyclic records conjugation invariance (trM_cyclic); trM_electron_word (σ₀σ₁σ₀ ↦ hz² + z) and trM_trefoil_word (σ₀³ ↦ h + (1+h²)z) are worked values. OPEN: H₃ only (no H_n normal form for n > 3 used); the tower term stays a symbol (transcendental); C_{dim_q} is undefined at z = q³/(q²+1), so the identity is proved for every C but not evaluated there. The conjecture's lean ref atom_knot_mass_derivation is unchanged (still B ≥ 0 under the pipeline class)." },
    { kind: "status", date: "2026-12-11", body: "Lean made symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"): the AME field B_AME_MeV, err_ppb, ameRelativeResidual and the ten per-atom certificates with their norm_num MassIdentity theorems are removed; added categoricalMassInvariant, realisedBinding (with expansion, ν-linearity and non-negativity) and massIdentity_of_realisation over symbols. The per-atom predictions and the AME comparison moved to rem:atom-knot-mass-derivation-measured-comparison. The conjecture's lean ref atom_knot_mass_derivation is unchanged; it still proves only B_pred ≥ 0 (trivial once symbolic: a product of non-negatives); the identity M = ν[tr_M + tower + tr_M(C)] for the actual traces is not proved." },
    { kind: "note", date: "2026-12-07", body: "Tracking: bean qou-twjt holds the open work on this conjecture (result-completeness case (b), issue #13032)." },
    {
      kind: "refined-framing",
      date: "2026-12-07",
      body: "`MassIdentity` is B_pred ≥ 0, derived in the conjecture class from B = m_e·M(𝔥) with m_e, M ≥ 0; the AME comparison is in rem:atom-knot-mass-derivation-measured-comparison (until 2026-12-11 it was recorded data `ameRelativeResidual` in Lean), with no bound.",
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
