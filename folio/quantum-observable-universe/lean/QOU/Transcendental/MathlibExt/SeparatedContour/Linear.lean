/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.SeparatedContour.PolarPart
import QOU.Transcendental.MathlibExt.SeparatedContour.ResidueEq
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartSum
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartCongr
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartConstMul
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartCompAffine
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartOfAnalyticAt

/-!
# The separated integral is linear and translation invariant

Archimedean step: T3 `separatedIntegral_sum`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial

namespace Complex.SeparatedContour
open Complex.LineResidue

theorem residue_congr {f g : ℂ → ℂ} {p : ℂ} (hg : MeromorphicAt g p) (h : ∀ᶠ z in 𝓝[≠] p, f z = g z) :
    residue f p = residue g p := by
  obtain ⟨A, u, hu, e⟩ := exists_hasPolarPart hg
  rw [residue_eq (A := A) ⟨u, hu, e⟩, residue_eq (f := f) (A := A) ⟨u, hu, by filter_upwards [e, h] with z a b; rw [b, a]⟩]

theorem residue_of_analyticAt {f : ℂ → ℂ} {p : ℂ} (h : AnalyticAt ℂ f p) : residue f p = 0 := by
  rw [residue_eq (A := 0) ⟨f, h, by simp⟩, coeff_zero]

theorem meromorphicAt_sum {κ : Type*} (s : Finset κ) {F : κ → ℂ → ℂ} (c : κ → ℂ) {p : ℂ}
    (h : ∀ k ∈ s, MeromorphicAt (F k) p) : MeromorphicAt (fun z => ∑ k ∈ s, c k * F k z) p := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using MeromorphicAt.const (0 : ℂ) p
  | insert k s hk ih =>
    simp only [Finset.sum_insert hk]
    exact ((MeromorphicAt.const _ _).mul (h k (Finset.mem_insert_self _ _))).add
      (ih fun k' hk' => h k' (Finset.mem_insert_of_mem hk'))

theorem residue_sum {κ : Type*} (s : Finset κ) {F : κ → ℂ → ℂ} (c : κ → ℂ) {p : ℂ} (h : ∀ k ∈ s, MeromorphicAt (F k) p) :
    residue (fun z => ∑ k ∈ s, c k * F k z) p = ∑ k ∈ s, c k * residue (F k) p := by
  choose! A hA using fun k hk => exists_hasPolarPart (h k hk)
  choose! u hu e using hA
  have : HasPolarPart (fun z => ∑ k ∈ s, c k * F k z) p (∑ k ∈ s, C (c k) * A k) := by
    refine ⟨fun z => ∑ k ∈ s, c k * u k z, Finset.analyticAt_fun_sum _ fun k hk => analyticAt_const.mul (hu k hk), ?_⟩
    filter_upwards [(Finset.eventually_all _).2 e] with z hz
    rw [eval_finset_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun k hk => by rw [hz k hk, eval_mul, eval_C]; ring
  rw [residue_eq this, finset_sum_coeff]
  exact Finset.sum_congr rfl fun k hk => by rw [coeff_C_mul, residue_eq ⟨u k, hu k hk, e k hk⟩]

theorem residue_translate {f : ℂ → ℂ} {p : ℂ} (c : ℂ) (h : MeromorphicAt f (p + c)) :
    residue (fun z => f (z + c)) p = residue f (p + c) := by
  obtain ⟨A, hA⟩ := exists_hasPolarPart h
  have := hA.comp_affine (c := 1) (d := c) (q := p) one_ne_zero (by rw [one_mul])
  simp only [one_mul, inv_one, C_1, comp_X] at this
  rw [residue_eq hA, residue_eq this]

/-- **Linearity.** -/
theorem separatedIntegral_sum {κ : Type*} {s : Finset κ} {f : ℂ → ℂ} {F : κ → ℂ → ℂ} {c : κ → ℂ} {L : Set ℂ} {m D : ℂ}
    (hfin : {p | p ∈ L ∧ side m D p < 0}.Finite) (hi : ∀ k ∈ s, Integrable fun t : ℝ => F k (m + t * D))
    (hl : ∀ t : ℝ, f (m + t * D) = ∑ k ∈ s, c k * F k (m + t * D))
    (hm : ∀ k ∈ s, ∀ p ∈ L, MeromorphicAt (F k) p)
    (hn : ∀ p ∈ L, ∀ᶠ z in 𝓝[≠] p, f z = ∑ k ∈ s, c k * F k z) :
    separatedIntegral f L m D = ∑ k ∈ s, c k * separatedIntegral (F k) L m D := by
  have h1 : lineIntegral f m D = ∑ k ∈ s, c k * lineIntegral (F k) m D := by
    simp only [lineIntegral, hl, Finset.sum_mul, mul_assoc]
    rw [integral_finset_sum _ fun k hk => ((hi k hk).mul_const D).const_mul (c k)]
    exact Finset.sum_congr rfl fun k _ => integral_const_mul _ _
  have h2 : ∑ᶠ p ∈ {p | p ∈ L ∧ side m D p < 0}, residue f p =
      ∑ k ∈ s, c k * ∑ᶠ p ∈ {p | p ∈ L ∧ side m D p < 0}, residue (F k) p := by
    simp only [finsum_mem_eq_finite_toFinset_sum _ hfin, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun p hp => ?_
    have hpL := (hfin.mem_toFinset.1 hp).1
    rw [← residue_sum s c fun k hk => hm k hk p hpL]
    exact residue_congr (meromorphicAt_sum s c fun k hk => hm k hk p hpL) (hn p hpL)
  simp only [separatedIntegral, h1, h2, mul_add, Finset.sum_add_distrib, Finset.mul_sum]
  congr 1
  exact Finset.sum_congr rfl fun k _ => by ring

theorem separatedIntegral_slide (f : ℂ → ℂ) (L : Set ℂ) (m D : ℂ) (s : ℝ) (hD : D ≠ 0) :
    separatedIntegral f L (m + s * D) D = separatedIntegral f L m D := by
  have h1 : lineIntegral f (m + s * D) D = lineIntegral f m D := by
    rw [lineIntegral, lineIntegral, ← integral_add_right_eq_self (μ := volume) (fun t : ℝ => f (m + t * D) * D) s]
    refine integral_congr_ae (Eventually.of_forall fun t => ?_)
    simp only [ofReal_add]; congr 2; ring
  have h2 : ∀ p, side (m + s * D) D p = side m D p := fun p => by
    rw [side, side, show (p - (m + s * D)) / D = (p - m) / D - s by field_simp; ring]
    simp
  simp only [separatedIntegral, h1, h2]

/-- **Translation.** Points of `L` that are not poles of the translate do no harm. -/
theorem separatedIntegral_translate {f : ℂ → ℂ} {L L' : Set ℂ} {m D : ℂ} (c : ℂ) (hD : D ≠ 0)
    (hL : ∀ p, p + c ∈ L → p ∈ L') (hf : ∀ p ∈ L', p + c ∉ L → AnalyticAt ℂ f (p + c))
    (hm : ∀ p ∈ L, MeromorphicAt f p) :
    separatedIntegral (fun z => f (z + c)) L' m D = separatedIntegral f L (m + c) D := by
  classical
  have h1 : lineIntegral (fun z => f (z + c)) m D = lineIntegral f (m + c) D := by
    simp only [lineIntegral]
    refine integral_congr_ae (Eventually.of_forall fun t => ?_)
    simp only; congr 2; ring
  have h2 : ∀ p, side (m + c) D (p + c) = side m D p := fun p => by rw [side, side]; congr 2; ring
  have hr : ∀ p ∈ L', residue (fun z => f (z + c)) p = if p + c ∈ L then residue f (p + c) else 0 := fun p hp => by
    split_ifs with h
    · exact residue_translate c (hm _ h)
    · exact residue_of_analyticAt (AnalyticAt.comp' (f := fun z => z + c) (hf p hp h) (by fun_prop))
  rw [separatedIntegral, separatedIntegral, h1]
  congr 2
  rw [finsum_mem_congr rfl fun p hp => hr p hp.1]
  have h3 : ∀ p, (∑ᶠ _ : p ∈ {p | p ∈ L' ∧ side m D p < 0}, if p + c ∈ L then residue f (p + c) else 0) =
      ∑ᶠ _ : p + c ∈ {p | p ∈ L ∧ side (m + c) D p < 0}, residue f (p + c) := fun p => by
    by_cases h : p + c ∈ L
    · simp only [mem_setOf_eq, h, hL p h, h2, true_and, if_true]
    · simp [mem_setOf_eq, h]
  simp only [h3]
  exact finsum_comp_equiv (Equiv.addRight c) (f := fun p => ∑ᶠ _ : p ∈ {p | p ∈ L ∧ side (m + c) D p < 0}, residue f p)

end Complex.SeparatedContour
