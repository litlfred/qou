/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import MathlibExt.BalancedPolarPart
import QOU.Transcendental.MathlibExt.FaddeevIntegral.IntegralShiftToReal
import QOU.Transcendental.MathlibExt.LineResidue.BalancedPolarBound
import QOU.Transcendental.MathlibExt.LineResidue.BalancedPolarDifferentiableAt
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.ExistsDifferentiableOn
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartAdd
import QOU.Transcendental.MathlibExt.LineResidue.IntegralBalancedPolar

/-!
# Residues along horizontal lines

Archimedean step: T3 `integral_strip`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue
open Complex.Faddeev

/-- **The residue theorem for a strip.** -/
theorem integral_strip {f : ℂ → ℂ} {U : Set ℂ} {S : Finset ℂ} {A : ℂ → ℂ[X]} {y₀ y₁ C X : ℝ} (hy : y₀ < y₁)
    (hU : IsOpen U) (hsub : ∀ s : ℂ, y₀ ≤ s.im → s.im ≤ y₁ → s ∈ U)
    (hS : ∀ a ∈ S, y₀ < a.im ∧ a.im < y₁) (hf : ∀ s ∈ U, s ∉ S → DifferentiableAt ℂ f s)
    (hA : ∀ a ∈ S, HasPolarPart f a (A a))
    (hb : ∀ s : ℂ, y₀ ≤ s.im → s.im ≤ y₁ → X ≤ |s.re| → ‖f s‖ ≤ C / s.re ^ 2) :
    (∫ x : ℝ, f (x + y₀ * I)) - ∫ x : ℝ, f (x + y₁ * I) = 2 * Real.pi * I * ∑ a ∈ S, (A a).coeff 1 := by
  set b : ℂ := ((y₀ - 1 : ℝ) : ℂ) * I with hbd
  have hbi : b.im = y₀ - 1 := by simp [hbd]
  -- a smaller open set avoiding `b`
  set V : Set ℂ := U ∩ {s | y₀ - 1 < s.im} with hV
  have hVo : IsOpen V := hU.inter (isOpen_lt continuous_const continuous_im)
  have hVs : ∀ s : ℂ, y₀ ≤ s.im → s.im ≤ y₁ → s ∈ V := fun s h0 h1 => ⟨hsub s h0 h1, by simp only [mem_setOf_eq]; linarith⟩
  have hVb : ∀ s ∈ V, s ≠ b := fun s hs h => by have := hs.2; rw [h] at this; simp only [mem_setOf_eq, hbi] at this; exact lt_irrefl _ this
  obtain ⟨R, hR, hFR⟩ := exists_differentiableOn hVo S (fun s => f s - ∑ a ∈ S, balancedPolar (A a) (s - a)⁻¹ (s - b)⁻¹)
    (fun s hs hsS => (hf s hs.1 hsS).sub (DifferentiableAt.fun_sum fun a ha =>
      balancedPolar_differentiableAt _ (fun h => hsS (h ▸ ha)) (hVb s hs)))
    (fun p hp => by
      obtain ⟨g, hg, hge⟩ := hA p hp
      have hpV := hVs p (hS p hp).1.le (hS p hp).2.le
      refine ⟨fun s => g s + ((A p).coeff 0 + (A p).coeff 1 * (s - b)⁻¹) - ∑ a ∈ S.erase p, balancedPolar (A a) (s - a)⁻¹ (s - b)⁻¹, ?_, ?_⟩
      · refine (hg.add (analyticAt_const.add (analyticAt_const.mul
          ((analyticAt_id.sub analyticAt_const).inv (sub_ne_zero.2 (hVb p hpV)))))).sub ?_
        refine Finset.analyticAt_fun_sum _ fun a ha => ?_
        have hap : p ≠ a := (Finset.ne_of_mem_erase ha).symm
        rw [analyticAt_iff_eventually_differentiableAt]
        filter_upwards [isOpen_compl_singleton.mem_nhds hap, hVo.mem_nhds hpV] with s h1 h2
        exact balancedPolar_differentiableAt _ h1 (hVb s h2)
      · filter_upwards [hge] with s hs
        rw [hs, ← Finset.add_sum_erase S _ hp, ← eval_sub_balancedPolar (A p) (s - p)⁻¹ (s - b)⁻¹]; ring)
  -- the bound
  choose Cb Xb hCb using fun a => balancedPolar_bound b a (A a)
  set X' := max X (∑ a ∈ S, |Xb a| + ∑ a ∈ S, |a.re| + 1) with hX'
  have hbR : ∀ s : ℂ, y₀ ≤ s.im → s.im ≤ y₁ → X' ≤ |s.re| → ‖R s‖ ≤ (C + ∑ a ∈ S, Cb a) / s.re ^ 2 := by
    intro s h0 h1 hs
    have hs2 := (le_max_right _ _).trans hs
    have n1 : 0 ≤ ∑ a ∈ S, |Xb a| := Finset.sum_nonneg fun _ _ => abs_nonneg _
    have n2 : 0 ≤ ∑ a ∈ S, |a.re| := Finset.sum_nonneg fun _ _ => abs_nonneg _
    have hsS : s ∉ S := fun h => by
      have := Finset.single_le_sum (f := fun a : ℂ => |a.re|) (fun _ _ => abs_nonneg _) h
      (try simp only at this); linarith
    rw [← hFR s hsS, add_div, Finset.sum_div]
    refine (norm_sub_le _ _).trans (add_le_add (hb s h0 h1 ((le_max_left _ _).trans hs))
      ((norm_sum_le _ _).trans (Finset.sum_le_sum fun a ha => hCb a s ?_)))
    have := Finset.single_le_sum (f := fun a : ℂ => |Xb a|) (fun _ _ => abs_nonneg _) ha
    (try simp only at this); linarith [le_abs_self (Xb a)]
  have key := integral_shift_to_real (R := fun s => R (s + y₀ * I)) (U := (fun s : ℂ => s + y₀ * I) ⁻¹' V) (c := y₁ - y₀)
    (C := C + ∑ a ∈ S, Cb a) (X := X') (by linarith)
    (fun s h0 h1 => hVs _ (by simp; linarith) (by simp; linarith)) (hVo.preimage (by fun_prop))
    (hR.comp (by fun_prop) fun s hs => hs)
    (fun s h0 h1 h2 => by simpa using hbR (s + y₀ * I) (by simp; linarith) (by simp; linarith) (by simpa using h2))
  have e1 : ∀ x : ℝ, (x : ℂ) + ((y₁ - y₀ : ℝ) : ℂ) * I + y₀ * I = x + y₁ * I := fun x => by push_cast; ring
  simp only [e1] at key
  have hline : ∀ y : ℝ, y₀ ≤ y → y ≤ y₁ → (∀ a ∈ S, a.im ≠ y) → Integrable (fun x : ℝ => R (x + y * I)) →
      ∫ x : ℝ, f (x + y * I) = (∫ x : ℝ, R (x + y * I)) + ∑ a ∈ S, if y < a.im then 2 * Real.pi * I * (A a).coeff 1 else 0 := by
    intro y h0 h1 hy' hi
    have hby : b.im < y := by rw [hbi]; linarith
    have e : ∀ x : ℝ, f (x + y * I) = R (x + y * I) + ∑ a ∈ S, balancedPolar (A a) ((x : ℂ) + y * I - a)⁻¹ ((x : ℂ) + y * I - b)⁻¹ := fun x => by
      rw [← hFR _ (fun h => hy' _ h (by simp))]; ring
    simp_rw [e]
    rw [integral_add hi (integrable_finset_sum _ fun a ha => (integral_balancedPolar _ hby (hy' a ha)).1),
      integral_finset_sum _ fun a ha => (integral_balancedPolar _ hby (hy' a ha)).1]
    congr 1
    exact Finset.sum_congr rfl fun a ha => (integral_balancedPolar _ hby (hy' a ha)).2
  have i0 : Integrable (fun x : ℝ => R (x + y₀ * I)) := by simpa using key.1 0 le_rfl (by linarith)
  have i1 : Integrable (fun x : ℝ => R (x + y₁ * I)) := by simpa only [e1] using key.1 (y₁ - y₀) (by linarith) le_rfl
  rw [hline y₀ le_rfl hy.le (fun a ha => (hS a ha).1.ne') i0, hline y₁ hy.le le_rfl (fun a ha => (hS a ha).2.ne) i1, key.2,
    Finset.mul_sum, Finset.sum_congr rfl fun a ha => if_pos (hS a ha).1,
    Finset.sum_congr rfl fun a ha => if_neg (not_lt.2 (hS a ha).2.le)]
  simp

end Complex.LineResidue
