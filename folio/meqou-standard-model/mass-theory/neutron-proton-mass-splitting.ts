import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "status", date: "2026-12-19", body: "Restated on the fibre weights (owner card 2026-12-19, verbatim: \"Restate on weights\"). Flavour is the weight of V (d = e₁ on K = q, ruling 2026-12-05), the neutron is the (2,1) weight space and the proton the (1,2) one, and Φ_w is the log of the quantum trace of a braid word on that space. ΔΦ_w = 2 log q for every word with non-zero plain trace (Lean `QOU.NeutronProtonSplitting.deltaPhi_eq`, from `NucleonWeightSpaceTraces.quantumTrace_ratio`; axioms propext, Classical.choice, Quot.sound). Model value 0.7814 MeV (−39.6 % vs CODATA), replacing 1.0541 MeV (−18.5 %) from the crossing-type rule uu→σ, dd→σ⁻¹, ud→(σ+σ⁻¹)/2, which is no longer used. (H_α) is still a named hypothesis with no instance. Probe: computations/probes/np_splitting/np_weight_reading_restatement_probe.py (preregistered, 9/9)." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Neutron heavier for $1 < q \\le 23/20$: Lean `QOU.Nuclear.NPSplittingSign.np_pos_of_positive_betaMinus`." },
    { kind: "status", date: "2026-12-07", body: "Re-kinded from proposition to definition (owner card 2026-12-07, verbatim: \"Definition plus comparison remark\"; thread \"Back knots, observation and fluid proofs with Lean\"). The block defines the model splitting Δm under (H_α); the evaluation at q₀, the measured value (an input) and the second model route are in rem:neutron-proton-mass-splitting-comparison. The proof block prf:neutron-proton-mass-splitting and the numeric Lean theorems splitting_value / splitting_of_scaleHypothesis (hard-coded rounded volumes, 50-digit q₀ pin, α = 3.7445) were retired to fsh-guts (retired-blocks/observations/, retired-lean/observations/). Lean is now symbolic in q: massSplitting, massSplitting_nonneg, massSplitting_smul, ScaleHypothesis; axioms propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: (owner ruling 2026-12-05)" },
    {
      kind: "status",
      date: "2026-11-21",
      body:
        "Two n–p values now coexist. This block: 1.0541 MeV (−18.5 %) at the time, 0.7814 MeV (−39.6 %) since the 2026-12-19 weight restatement; conditional on (H_α). " +
        "Owner ruling 2026-11-20 (D1 = A, D2 = Q_β): |t_n − t_p|·E₀^full = 0.325434 MeV is Q_β, " +
        "so Q_β + m_e = 0.836433 MeV (−35.33 %). The sign of the mass ordering is open. " +
        "See np-splitting audit §23, bean qou-99qc, issue #7965.",
      see: "docs/audits/2026-11-15-np-splitting-error-budget.md",
    },
    { kind: "note", date: "2026-11-21", body: "Moved out of the prose by the voice-leak drain (qou-d4kh, W14b, 2026-11-21): Lean for the 2026-11-20 update: `QOU.BraidsAndKnots.NucleonWeightSpaceQTrace.qtrace_crossing_eq_zD` (quantum trace reproduces z_D), `deltaT_allPairs_connected_eq_zero`, `deltaT_adjacent_connected_eq`." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The files `QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm`, `QOU.BraidsAndKnots.NucleonIdempotentModifiedTrace` and `QOU.QuantumObservableUniverses.CategoricalLagrangianTwoTermBridge` prove, sorry-free, facts about the 3-strand weight spaces $W_p = (2,1)$ and $W_n = (1,2)$: the quark-charge operators $Q_iQ_j$ break the intertwiner $P(q)$ of `NucleonWeightSpaceTraces`; … $E_0 = m_e/(q(q-1))$ (a definition; `hadronicScale_mul_q_sq_hbar_eq_me` unfolds it)." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    {
      kind: "caveat",
      date: "2026-10-10",
      body:
        "**Convention-C site, and no detector in the repo can see it.** Measured against `main`: " +
        "`4993/10000` is the rounded $z_C$, so the convention survives here as an *integer numerator* " +
        "folded into the closed form's coefficients — there is no `z` symbol, no `Real.sqrt`, and no " +
        "`markovZ`-shaped definition anywhere in the sibling `.lean`. Both `convention-c-producer-audit.py` " +
        "and `scripts/lean-markov-convention-audit.py` report the file clean, verified by running them; " +
        "a structural scan of the whole tree for this spelling finds this declaration and its provenance " +
        "audit doc and nothing else. Recorded as a detector blind spot alongside the re-derivation under " +
        "$z_D$ in bean `qou-wgta`, whose critical item 2 this is — the other three criticals it names " +
        "(`borromean_binding_recompute.py`, `y_lambda_wenzl_bridge.py`, `hecke/hecke_symbolic.py`) are all " +
        "fixed. The coefficients are `10000·(z q² + 2q − z)`, `5000·(q² − 2z q − 1)` and " +
        "`10000·(q² − z q − 1)` at `z = z_C`; do **not** substitute $z_D$ into them to improve the " +
        "residual, which would pick a convention by its miss.",
    },
    {
      kind: "status",
      date: "2026-11-15",
      body:
        "**Switched to convention D (owner ruling 2026-11-15: replace convention-C values with " +
        "convention D even if worse).** This supersedes the 2026-10-10 caveat's instruction not to " +
        "substitute $z_D$. The Lean closed form is now written in `z` and evaluated at " +
        "`zD = q0^3/(q0^2+1)`; the pins are Phi(uud) = -0.614886, Phi(udd) = -0.896395 (50 dps), " +
        "model value 1.0541 MeV, -18.5 % vs CODATA. The convention-C 1.302 MeV (+0.64 %) stays in " +
        "the prose only as a labelled historical comparison.",
    },
    {
      kind: "caveat",
      date: "2026-11-15",
      body:
        "**The scale step (H_α) is not derived** (owner ruling 2026-11-15: state it as a named hypothesis). " +
        "Two further points are open, recorded in `docs/audits/2026-11-15-np-splitting-error-budget.md` (PR #7966). " +
        "§11: the traced product ∏ᵢ∏_{j>i}(σᵢ+dᵢⱼ) equals the half-twist trace for uud but not for udd. " +
        "§13–§18: the first derived u/d difference is the level-2 weight q^{∓2}; its sign is derived (u = e₁), its MeV scale is not. " +
        "The tautological Lean def `same_scale_both_levels` (`m_e·volB3 = m_e·volB3 := rfl`), which stood in for (H_α), is removed.",
    },
    {
      kind: "status",
      date: "2026-11-18",
      body:
        "**Two-term categorical Lagrangian & connected 4th-order Borromean V³ QED trace formalized (Epic qou-7xl8, 0 sorry).** " +
        "`QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm` (`trace_QAdjp_borromeanV3`, `trace_QAdjn_borromeanV3_connected`, " +
        "`trace_QAdj_connected_diff_borromeanV3`, `trace_e21_strong_cartan_diff_borromeanV3`), " +
        "`QOU.BraidsAndKnots.NucleonIdempotentModifiedTrace` (`chi21Reduced_ratio_at_one`, `tMod111_neutron_eq_q_sq_mul_proton`), " +
        "and `QOU.QuantumObservableUniverses.CategoricalLagrangianTwoTermBridge` (`hadronicScale_mul_q_sq_hbar_eq_me`, " +
        "`trace_lagrangian_diff_concrete_borromean_connected`) formalize two-term charge-insertion algebra on $W_p=(2,1)$ and $W_n=(1,2)$. The mass scale and the adjacent-pair restriction are choices; see the 2026-11-19 caveat.",
    },
    {
      kind: "caveat",
      date: "2026-11-19",
      body:
        "The 2026-11-18 two-term figures (M_p^QED,conn = +0.22 keV, Δm_QED^conn = −0.33 keV, the μ–p and Q_β residual reductions) are selections, not derivations. " +
        "Summed over all three quark pairs the charge insertion is word-independent (`trace_QPair_diff_word`); the word dependence comes from dropping pair 1–3, which the Borromean word does not single out. " +
        "The scale (m_e, E_0, α_bind) and the four weightings were compared against targets. Measured in bean qou-99qc, 2026-11-19 00:10Z.",
    },
  ],
  label: "def:neutron-proton-mass-splitting",
  renamedFrom: ["prop:neutron-proton-mass-splitting"],
  title: "Model neutron--proton mass splitting from the fibre weights",
  lean: { ref: "qou:QOU.NeutronProtonSplitting.massSplitting",
    validation: "not_checked",
  },
  uses: ["def:nuclear-isospin", "thm:wedderburn-mass-formula", "def:beta-decay-skein"],
  computation: {
    engine: "python",
    script: "computations/probes/np_splitting/np_weight_reading_restatement_probe.py",
    status: "verified",
  },
});
