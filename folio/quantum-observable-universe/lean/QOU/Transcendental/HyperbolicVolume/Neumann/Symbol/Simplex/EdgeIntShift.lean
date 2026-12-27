import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceSub

/-!
# The edge integral of two functions that change by constants

Archimedean step: T3 edgeInt_add_const
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set

/-- **The integral of `½ (f dg - g df)`** when `f` and `g` change by constants. -/
theorem edgeInt_add_const {f g : (Fin 2 → ℝ) → ℂ} {V : Set (Fin 2 → ℝ)} (hV : IsOpen V) (hS : corner ℝ 2 ⊆ V) (hf : ContDiffOn ℝ 1 f V)
    (hg : ContDiffOn ℝ 1 g V) (α β : ℂ) :
    edgeInt (fun r => f r + α) (fun r => g r + β) =
      edgeInt f g + (α * (g ![0, 1] - g ![1, 0]) - β * (f ![0, 1] - f ![1, 0])) / 2 := by
  let φ : ℝ → Fin 2 → ℝ := fun t => ![1 - t, t]
  have hφ : ContDiff ℝ 1 φ := contDiff_pi.2 fun j => by
    fin_cases j
    exacts [contDiff_const.sub contDiff_id, contDiff_id]
  have hφS : ∀ t ∈ Icc (0 : ℝ) 1, φ t ∈ V := fun t ht => hS
    ⟨fun j => by fin_cases j <;> [exact sub_nonneg.2 ht.2; exact ht.1], by simp [φ, Fin.sum_univ_two]⟩
  have hW : IsOpen (φ ⁻¹' V) := hV.preimage hφ.continuous
  have hc : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 1 k V → ContDiffOn ℝ 1 (fun t => k (φ t)) (φ ⁻¹' V) := fun hk => hk.comp hφ.contDiffOn fun t ht => ht
  have hd : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 1 k V → ∀ t ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun t => k (φ t)) (deriv (fun t => k (φ t)) t) t :=
    fun hk t ht => by
      rw [uIcc_of_le zero_le_one] at ht
      exact (((hc hk).contDiffAt (hW.mem_nhds (hφS t ht))).differentiableAt le_rfl).hasDerivAt
  have hdc : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 1 k V → ContinuousOn (deriv fun t => k (φ t)) (uIcc 0 1) := fun hk => by
    rw [uIcc_of_le zero_le_one]
    exact ((hc hk).continuousOn_deriv_of_isOpen hW le_rfl).mono hφS
  have hkc : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 1 k V → ContinuousOn (fun t => k (φ t)) (uIcc 0 1) := fun hk => by
    rw [uIcc_of_le zero_le_one]
    exact (hc hk).continuousOn.mono hφS
  have hft : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 1 k V → ∫ t in (0 : ℝ)..1, deriv (fun t => k (φ t)) t = k ![0, 1] - k ![1, 0] := fun hk => by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (hd hk) (hdc hk).intervalIntegrable]
    simp [φ]
  have hθ : IntervalIntegrable (theta (fun t => f (φ t)) fun t => g (φ t)) volume 0 1 :=
    ((((hkc hf).mul (hdc hg)).sub ((hkc hg).mul (hdc hf))).div_const 2).intervalIntegrable
  have e : theta (fun t => f (φ t) + α) (fun t => g (φ t) + β) = fun t => theta (fun t => f (φ t)) (fun t => g (φ t)) t +
      (α * deriv (fun t => g (φ t)) t - β * deriv (fun t => f (φ t)) t) / 2 := by
    funext t
    simp only [theta, deriv_add_const]
    ring
  have h1 : IntervalIntegrable (fun t => α * deriv (fun t => g (φ t)) t) volume 0 1 := (continuousOn_const.mul (hdc hg)).intervalIntegrable
  have h2 : IntervalIntegrable (fun t => β * deriv (fun t => f (φ t)) t) volume 0 1 := (continuousOn_const.mul (hdc hf)).intervalIntegrable
  show ∫ t in (0 : ℝ)..1, theta (fun t => f (φ t) + α) (fun t => g (φ t) + β) t = (∫ t in (0 : ℝ)..1, theta (fun t => f (φ t)) (fun t => g (φ t)) t) + _
  rw [e, intervalIntegral.integral_add hθ ((h1.sub h2).div_const 2), intervalIntegral.integral_div, intervalIntegral.integral_sub h1 h2,
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hft hf, hft hg]

end QOU.HyperbolicVolume.Neumann
