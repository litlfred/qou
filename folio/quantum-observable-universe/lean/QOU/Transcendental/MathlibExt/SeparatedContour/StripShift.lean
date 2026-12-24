/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.SeparatedContour.ResidueEq
import QOU.Transcendental.MathlibExt.SeparatedContour.PolarPart
import QOU.Transcendental.MathlibExt.LineResidue.IntegralStrip
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartCompAffine
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartConstMul

/-!
# Moving a line across finitely many poles

Archimedean step: T3 `lineIntegral_sub`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial

namespace Complex.SeparatedContour
open Complex.LineResidue

/-- **Moving a line to its left** adds the residues that it crosses. -/
theorem lineIntegral_sub {f : ℂ → ℂ} {m D : ℂ} {y K T : ℝ} {S : Finset ℂ} (hD : D ≠ 0) (hy : 0 < y)
    (hS : ∀ p ∈ S, 0 < side m D p ∧ side m D p < y) (hm : ∀ p ∈ S, MeromorphicAt f p)
    (ha : ∀ u, 0 ≤ side m D u → side m D u ≤ y → u ∉ S → AnalyticAt ℂ f u)
    (hb : ∀ u, 0 ≤ side m D u → side m D u ≤ y → T ≤ |((u - m) / D).re| → ‖f u‖ ≤ K / ((u - m) / D).re ^ 2) :
    lineIntegral f m D - lineIntegral f (m + y * I * D) D = 2 * Real.pi * I * ∑ p ∈ S, residue f p := by
  have hback : ∀ s : ℂ, (m + s * D - m) / D = s := fun s => by field_simp; ring
  have hfwd : ∀ p : ℂ, m + (p - m) / D * D = p := fun p => by field_simp; ring
  set g : ℂ → ℂ := fun s => D * f (D * s + m) with hg
  have hinj : Function.Injective fun p : ℂ => (p - m) / D := fun p p' h => by
    have := congrArg (fun s => m + s * D) h
    simpa only [hfwd] using this
  set S' := S.image fun p => (p - m) / D with hS'
  choose! A hA using fun p hp => exists_hasPolarPart (hm p hp)
  have hgA : ∀ p ∈ S, HasPolarPart g ((p - m) / D) (C D * (A p).comp (C D⁻¹ * X)) := fun p hp =>
    ((hA p hp).comp_affine (d := m) (q := (p - m) / D) hD (by field_simp; ring)).const_mul D
  have hgr : ∀ p ∈ S, residue g ((p - m) / D) = residue f p := fun p hp => by
    rw [residue_eq (hgA p hp), residue_eq (hA p hp), coeff_C_mul]
    have : ((A p).comp (C D⁻¹ * X)).coeff 1 = (A p).coeff 1 * D⁻¹ := by
      rw [comp_C_mul_X_coeff]; simp
    rw [this]; field_simp
  -- the open set on which the only singularities are the points of `S`
  let U : Set ℂ := {s | AnalyticAt ℂ g s ∨ s ∈ S'}
  have hU : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    rintro s (hs | hs)
    · exact mem_of_superset hs.eventually_analyticAt fun _ h => Or.inl h
    · obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hs
      have hmg : MeromorphicAt g ((p - m) / D) := by
        obtain ⟨u, hu, e⟩ := hgA p hp
        refine MeromorphicAt.congr (f := fun z => (C D * (A p).comp (C D⁻¹ * X)).eval (z - (p - m) / D)⁻¹ + u z) ?_
          (by filter_upwards [e] with z hz using hz.symm)
        refine MeromorphicAt.add ?_ hu.meromorphicAt
        have hinv : MeromorphicAt (fun z => (z - (p - m) / D)⁻¹) ((p - m) / D) := by fun_prop
        generalize C D * (A p).comp (C D⁻¹ * X) = Q
        induction Q using Polynomial.induction_on' with
        | add Q R h1 h2 => simpa only [eval_add] using h1.add h2
        | monomial n c => simpa only [eval_monomial] using (MeromorphicAt.const c _).mul (hinv.pow n)
      have := hmg.eventually_analyticAt
      rw [eventually_nhdsWithin_iff] at this
      filter_upwards [this] with z hz
      by_cases h : z = (p - m) / D
      · exact Or.inr (h ▸ hs)
      · exact Or.inl (hz h)
  have hside : ∀ s : ℂ, side m D (D * s + m) = s.im := fun s => by
    rw [side, show (D * s + m - m) / D = s by field_simp; ring]
  have key := integral_strip (f := g) (U := U) (S := S') (y₀ := 0) (y₁ := y) (C := ‖D‖ * K) (X := T)
    (A := fun s => C D * (A (m + s * D)).comp (C D⁻¹ * X)) hy hU
    (fun s h0 h1 => by
      by_cases h : s ∈ S'
      · exact Or.inr h
      · refine Or.inl (analyticAt_const.mul (AnalyticAt.comp' (ha (D * s + m) (by rw [hside]; exact h0)
          (by rw [hside]; exact h1) fun hsS => h ?_) (by fun_prop)))
        exact Finset.mem_image.2 ⟨_, hsS, by field_simp; ring⟩)
    (fun s hs => by
      obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hs
      exact hS p hp)
    (fun s hs hsS => (hs.resolve_right hsS).differentiableAt)
    (fun s hs => by
      obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hs
      simpa only [hfwd] using hgA p hp)
    (fun s h0 h1 hX => by
      have e : (D * s + m - m) / D = s := by field_simp; ring
      have := hb (D * s + m) (by rw [hside]; exact h0) (by rw [hside]; exact h1) (by rw [e]; exact hX)
      rw [e] at this
      rw [norm_mul, mul_div_assoc]
      exact mul_le_mul_of_nonneg_left this (norm_nonneg _))
  have hsum : ∑ s ∈ S', (C D * (A (m + s * D)).comp (C D⁻¹ * X)).coeff 1 = ∑ p ∈ S, residue f p := by
    rw [hS', Finset.sum_image fun p _ p' _ h => hinj h]
    refine Finset.sum_congr rfl fun p hp => ?_
    simp only [hfwd]
    rw [← hgr p hp, residue_eq (hgA p hp)]
  rw [hsum] at key
  rw [← key]
  unfold lineIntegral
  congr 1
  · refine integral_congr_ae (Eventually.of_forall fun s => ?_)
    simp only [hg, ofReal_zero, zero_mul, add_zero]
    rw [mul_comm]; congr 2; ring
  · refine integral_congr_ae (Eventually.of_forall fun s => ?_)
    simp only [hg]
    rw [mul_comm]; congr 2; ring

end Complex.SeparatedContour
