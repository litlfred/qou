/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.ResidueTheorem.Decomposition
import QOU.Transcendental.MathlibExt.ResidueTheorem.ClosedCurve
import Mathlib.Analysis.Complex.HasPrimitives

/-!
# The residue theorem in the plane

Let `f` be meromorphic on `ℂ` with poles in a finite set `P`, and let `γ` be a closed piecewise `C¹`
curve that avoids `P`. Then `∮ f dz = 2πi ∑_{p ∈ P} n(γ, p) Res_p f` (`residue_theorem`), where
`n(γ, p)` is the winding number.

The proof needs no homology. Outside `P`, `f` is the sum of its principal parts and an entire
function (`exists_decomposition`). The entire function has a primitive, and so has `(z - p)⁻ᵏ⁻¹` for
`k ≥ 1`, so these integrate to zero along a closed curve. What is left is `∑ₚ Res_p f ∮ dz/(z - p)`.

Archimedean step: T3 `residue_theorem`

-- Ref: [ahlfors1979] Ch. 4, §5.1, Thm 17.
-- Ref: [forster1981] Thm. 10.21.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.ResidueTheorem

open Filter Topology Set intervalIntegral

variable {γ γ' : ℝ → ℂ} {a b : ℝ} {s : Set ℝ}

/-- **The residue theorem.** For `f` meromorphic on `ℂ` with poles in the finite set `P`, with residue
`r p` at `p`, and a closed curve `γ` that avoids `P`:
`∮_γ f dz = 2πi ∑_{p ∈ P} n(γ, p) · r p`. -/
theorem residue_theorem (h : IsClosedCurve γ γ' a b s) {f : ℂ → ℂ} {P : Finset ℂ} {r : ℂ → ℂ}
    (hd : ∀ z ∉ P, DifferentiableAt ℂ f z) (hr : ∀ p ∈ P, IsResidue f p (r p))
    (hP : ∀ t ∈ Icc a b, γ t ∉ P) :
    curveIntegral γ γ' a b f = 2 * Real.pi * Complex.I * ∑ p ∈ P, winding γ γ' a b p * r p := by
  obtain ⟨N, c, G, hG, hc, hfG⟩ := exists_decomposition hd hr
  have hne : ∀ t ∈ Icc a b, ∀ p ∈ P, γ t - p ≠ 0 := fun t ht p hp e =>
    hP t ht (by rwa [sub_eq_zero.mp e])
  -- it integrates to zero
  obtain ⟨R, hR⟩ := (isCompact_Icc.image_of_continuousOn h.cont).isBounded.subset_ball 0
  obtain ⟨F, hF⟩ := (hG.differentiableOn (s := Metric.ball 0 R)).isExactOn_ball
  have hγR : ∀ t ∈ Icc a b, γ t ∈ Metric.ball (0 : ℂ) R := fun t ht => hR (mem_image_of_mem γ ht)
  have hGc : ContinuousOn (fun t => G (γ t)) (Icc a b) := hG.continuous.comp_continuousOn h.cont
  have h0 : curveIntegral γ γ' a b G = 0 := h.integral_deriv (fun t ht => hF _ (hγR t ht)) hGc
  -- the powers
  have hinv : ∀ p ∈ P, ContinuousOn (fun t => (γ t - p)⁻¹) (Icc a b) := fun p hp =>
    (h.cont.sub continuousOn_const).inv₀ fun t ht => hne t ht p hp
  have hpow : ∀ p ∈ P, ∀ k, 1 ≤ k →
      curveIntegral γ γ' a b (fun z => (z - p)⁻¹ ^ (k + 1)) = 0 := by
    intro p hp k hk
    refine h.integral_deriv (F := fun z => -(k : ℂ)⁻¹ * (z - p)⁻¹ ^ k) (fun t ht => ?_)
      ((hinv p hp).pow _)
    have h₁ := ((((hasDerivAt_id (γ t)).sub_const p).inv (hne t ht p hp)).pow k).const_mul
      (-(k : ℂ)⁻¹)
    refine h₁.congr_deriv ?_
    obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
    have hk0 : ((m + 1 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero m
    have h2 : ((m + 1 : ℕ) : ℂ)⁻¹ * ((m + 1 : ℕ) : ℂ) = 1 := inv_mul_cancel₀ hk0
    simp only [Nat.add_sub_cancel, id, div_eq_mul_inv, ← inv_pow, Pi.inv_apply]
    linear_combination ((γ t - p)⁻¹ ^ (m + 1 + 1)) * h2
  have hint : ∀ u : ℝ → ℂ, ContinuousOn u (Icc a b) →
      IntervalIntegrable (fun t => u t * γ' t) MeasureTheory.volume a b := fun u hu =>
    h.int.continuousOn_mul (by rwa [uIcc_of_le h.le])
  have hterm : ∀ p ∈ P, ∀ k, IntervalIntegrable
      (fun t => c p k * (γ t - p)⁻¹ ^ (k + 1) * γ' t) MeasureTheory.volume a b := fun p hp k =>
    hint _ (continuousOn_const.mul ((hinv p hp).pow _))
  have hprin : ∀ p ∈ P, curveIntegral γ γ' a b (principal p (N p) (c p)) =
      2 * Real.pi * Complex.I * (winding γ γ' a b p * r p) := by
    intro p hp
    have e₁ : curveIntegral γ γ' a b (principal p (N p) (c p)) =
        ∑ k ∈ Finset.range (N p + 1),
          c p k * curveIntegral γ γ' a b (fun z => (z - p)⁻¹ ^ (k + 1)) := by
      simp only [curveIntegral, principal, Finset.sum_mul]
      rw [integral_finset_sum fun k _ => hterm p hp k]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [← integral_const_mul]
      exact integral_congr fun t _ => by ring
    rw [e₁, Finset.sum_range_succ', Finset.sum_eq_zero fun k _ => by
      rw [hpow p hp (k + 1) (by omega), mul_zero], hc p hp, winding]
    have hpi : (2 * Real.pi * Complex.I : ℂ) ≠ 0 := by
      simp [Real.pi_ne_zero, Complex.I_ne_zero]
    simp only [zero_add, pow_one]
    rw [← mul_assoc, ← mul_assoc, mul_inv_cancel₀ hpi]; ring
  -- assemble
  have e : curveIntegral γ γ' a b f =
      ∑ p ∈ P, curveIntegral γ γ' a b (principal p (N p) (c p)) + curveIntegral γ γ' a b G := by
    have hcp : ∀ p ∈ P, IntervalIntegrable (fun t => principal p (N p) (c p) (γ t) * γ' t)
        MeasureTheory.volume a b := fun p hp => hint _ <| by
      unfold principal
      exact continuousOn_finset_sum _ fun k _ => continuousOn_const.mul ((hinv p hp).pow _)
    have hs : IntervalIntegrable (fun t => ∑ p ∈ P, principal p (N p) (c p) (γ t) * γ' t)
        MeasureTheory.volume a b := by
      convert IntervalIntegrable.sum P hcp using 1
      ext t; simp
    simp only [curveIntegral]
    rw [← integral_finset_sum hcp, ← integral_add hs (hint _ hGc)]
    refine integral_congr fun t ht => ?_
    rw [uIcc_of_le h.le] at ht
    have := hfG (γ t) (hP t ht)
    simp only [← Finset.sum_mul]
    rw [← this]; ring
  rw [e, h0, add_zero, Finset.sum_congr rfl hprin, Finset.mul_sum]

end QOU.MathlibExt.ResidueTheorem
