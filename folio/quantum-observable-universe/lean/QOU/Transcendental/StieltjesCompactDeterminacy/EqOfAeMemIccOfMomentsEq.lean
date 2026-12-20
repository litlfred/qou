import QOU.Transcendental.StieltjesCompactDeterminacy.IntegrableAndIntegralEval
import QOU.Transcendental.FrechetShohat
import Mathlib.Topology.ContinuousMap.Weierstrass
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `StieltjesCompactDeterminacy`, step 5 of 10: `eq_of_ae_mem_Icc_of_moments_eq`

Split from `QOU.Transcendental.StieltjesCompactDeterminacy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 eq_of_ae_mem_Icc_of_moments_eq
-/

namespace QOU.MathlibExt.StieltjesCompactDeterminacy
open MeasureTheory Filter Topology Set
open QOU.MathlibExt.FrechetShohat

/-- **Compact-support moment uniqueness.** Two finite measures on `ℝ`,
both concentrated on `[a, b]`, whose monomials are integrable with equal
integrals, are equal. -/
theorem eq_of_ae_mem_Icc_of_moments_eq {μ ν : Measure ℝ} [IsFiniteMeasure μ]
    [IsFiniteMeasure ν] {a b : ℝ}
    (hμ : ∀ᵐ s ∂μ, s ∈ Icc a b) (hν : ∀ᵐ s ∂ν, s ∈ Icc a b)
    (hμi : ∀ k : ℕ, Integrable (fun s : ℝ => s ^ k) μ)
    (hνi : ∀ k : ℕ, Integrable (fun s : ℝ => s ^ k) ν)
    (hmom : ∀ k : ℕ, ∫ s, s ^ k ∂μ = ∫ s, s ^ k ∂ν) : μ = ν := by
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  set K : ℝ := μ.real univ + ν.real univ with hK
  have hK0 : 0 ≤ K := add_nonneg measureReal_nonneg measureReal_nonneg
  apply eq_of_forall_dist_le
  intro ε hε
  set δ : ℝ := ε / (K + 1) with hδ
  have hδpos : 0 < δ := div_pos hε (by linarith)
  obtain ⟨p, hp⟩ := exists_polynomial_near_of_continuousOn a b (fun x => f x)
    f.continuous.continuousOn δ hδpos
  obtain ⟨hpμ, hpμ'⟩ := integrable_and_integral_eval hμi p
  obtain ⟨hpν, hpν'⟩ := integrable_and_integral_eval hνi p
  have hpeq : ∫ s, p.eval s ∂μ = ∫ s, p.eval s ∂ν := by
    rw [hpμ', hpν']
    exact Finset.sum_congr rfl fun i _ => by rw [hmom i]
  -- error estimates
  have herr : ∀ (ρ : Measure ℝ) [IsFiniteMeasure ρ], (∀ᵐ s ∂ρ, s ∈ Icc a b) →
      Integrable (fun s => p.eval s) ρ →
      |∫ s, f s ∂ρ - ∫ s, p.eval s ∂ρ| ≤ δ * ρ.real univ := by
    intro ρ _ hρ hpρ
    rw [← integral_sub (f.integrable ρ) hpρ]
    have := norm_integral_le_of_norm_le_const (μ := ρ)
      (f := fun s => f s - p.eval s) (C := δ) (hρ.mono fun s hs => by
        have := hp s hs
        rw [Real.norm_eq_abs, abs_sub_comm]; exact this.le)
    simpa [Real.norm_eq_abs] using this
  have e1 := herr μ hμ hpμ
  have e2 := herr ν hν hpν
  rw [Real.dist_eq]
  have hsum : |∫ s, f s ∂μ - ∫ s, f s ∂ν| ≤ δ * K := by
    have htri : ∫ s, f s ∂μ - ∫ s, f s ∂ν
        = (∫ s, f s ∂μ - ∫ s, p.eval s ∂μ) - (∫ s, f s ∂ν - ∫ s, p.eval s ∂ν) := by
      rw [hpeq]; ring
    rw [htri, hK, mul_add]
    exact le_trans (abs_sub _ _) (add_le_add e1 e2)
  have hδK : δ * K ≤ ε := by
    rw [hδ, div_mul_eq_mul_div, div_le_iff₀ (by linarith)]
    nlinarith
  linarith
end QOU.MathlibExt.StieltjesCompactDeterminacy
