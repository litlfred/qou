import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:koide-fibre-generation-weight",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.KoideFibreGenerationWeight.koide_fibre_generation_weight",
  },
  title: "The post-transcription module trace fixes the Koide quotient at two thirds",
  uses: ["meqou-foundations:def:quantum-observable-universe", "meqou-foundations:prop:spin-labels"],
  tags: ["koide", "tau-lepton", "fibre-functor", "derived", "schur-weyl", "key-result"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "fix7 (owner standing rule 2026-12-11, cases 2 and 3): the statement now names the Lean hypotheses (12c a unit, the dimension weights, the rank condition) and concludes the cleared form 3‖u‖² = 2S² that `koide_fibre_generation_weight` proves. The q-dependent claims and the step 2, 4 and 5 readings moved to rem:koide-fibre-generation-weight-readings; the measured m_τ/m_e paragraph moved to rem:koide-fibre-generation-weight-comparison. The proof is rewritten to follow the Lean." },
    { kind: "status", date: "2026-12-08", body: "Lean `QOU.MassTheory.Backing.KoideFibreGenerationWeight` formalises steps 1, 2, 3 and 5 ring-first: the projection algebra (`balance_expand`, `three_normSq_sub_sq`, ordered floor `sq_sum_le_three_normSq`), a cyclic functional on the full matrix algebra is $c\\,\\mathrm{tr}$ (reusing `tracial_eq_smul_trace`), $\\binom{n}{2} = 1 \\Rightarrow n = 2$, and the balance at the dimension weights then gives $3\\lVert u\\rVert^2 = 2S^2$ (`koide_fibre_generation_weight`). Owner card answer \"Apply all 9\" (2026-12-08)." },
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Promoted to Derived (`prop:koide-fibre-generation-weight`, retiring N14) under Ruling D + owner selection Q1-B + the 2026-12-01 Canonical Mathematical Object ruling: determining an invariant from the canonical, non-contrived mathematical object suited to the problem layer — here the unique cyclic module trace tr_R on post-τ generation endomorphisms End_R(τ(V)^⊗3) (`QOU/StandardModel/OpenStrandTraceUniqueness.lean`: `tracial_eq_smul_trace`, `pivotalK_tracial_forces`, `tracial_weight_balance`), shared with sin²θ_W(0) = 3/8, N_c = 3, and the 1/2 trace scale of v_weak — is derivation, not fitting. Rank dim τ(V) = 2 is proved algebraically via the q → 1 classical exterior-rank correspondence `classical_flip_exterior_rank_two` (`choose n 2 = 1 ⇔ n = 2`) and `koide_classical_match_forces_two` (`n²/(3(n² - 2)) = 2/3 ⇔ n = 2`), excluding all non-unitary n ≥ 3 Bichon fibre functors (`e3_fibre`, `koide_bichon_higher_rank_excluded`) with zero Hilbert-unitarity assumption and zero unformalised BDV citation, while `estd_rational_suq2_duality` proves rational n = 2 SU_q(2) skew-duality over `[Field K]`. Pre-τ closed-braid KMS Haar purity (`kmsDensity`, `kmsPurity`, `tr_rho_sq`, `koide_pivotal_eq_inv_three_kmsPurity`) gives Q_piv(q) = [2]_q²/(3[2]_{q²}) = 1/(3 Tr(ρ_K²)) ∈ (1/3, 2/3] (`koide_pivotal_in_interval`, `koide_pivotal_eq_two_thirds_iff`), bounded below by Cauchy–Schwarz `koide_quotient_ge_one_third` (`= 1/3 ⇔ u₀ = u₁ = u₂`, `koide_quotient_eq_one_third_iff`), with hyperbolic-secant evaluation `koide_pivotal_sech` in `QOU/StandardModel/KoideQVersionReal.lean` and dimension formula `koide_from_dimension` in `QOU/StandardModel/KoideFibreDimension.lean`; all sorry-free. Explicit fallback remark retained for readers who treat the post-τ generation-layer assignment (`UntwistedYukawaProjectorBridge` in `QOU/StandardModel/KoideIdempotentRankProtectionAndWhiteheadBridge.lean`) as a named structural premise.",
    },
  ],
});
