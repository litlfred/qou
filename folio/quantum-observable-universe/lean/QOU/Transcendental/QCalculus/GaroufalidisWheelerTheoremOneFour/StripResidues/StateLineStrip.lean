/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.StripResidues.StripDecay
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stateLine_strip`

The state integral is a finite sum of residues and an integral along a shifted line.

Archimedean step: T3 `stateLine_strip`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- the residue at a pole of the `j`-th family -/
noncomputable def residueAt [DecidableEq ι] (z : ℂ) (A B : ι → ℂ) (τ : ℂ) (t : ι × ℕ × ℕ) : ℂ :=
  poleResidue z A B τ t.1 * (∏ l ∈ Finset.range t.2.1, stepTau z A B τ t.1 l) * ∏ l ∈ Finset.range t.2.2, stepOne z A B τ t.1 l

/-- The state integral changes by the residues at the poles crossed. -/
theorem stateLine_strip [DecidableEq ι] {z τ c : ℂ} {A B : ι → ℂ} (h : GenericLine A B τ c) (hR : ∀ i, latLevel τ (c + B i) < 2) (hB : GenericLower B τ)
    (h0 : 0 < ((τ - 1) * z / τ).im) (h1 : ((τ - 1) * (z + ∑ i, (A i - B i)) / τ).im < 0) {M : ℕ} (hM : 0 < M) :
    stateLine (c + M) (τ - 1) z A B τ - stateLine c (τ - 1) z A B τ =
      2 * Real.pi * I * ∑ t ∈ poleSet (fun i => ⌊latLevel τ (c + B i)⌋) M, residueAt z A B τ t := by
  have hp := h.im_pos
  have hi := hp.ne'
  have hs : τ ∈ slitPlane := Or.inr hi
  have hd : τ - 1 ≠ 0 := fun h' => hi (by rw [sub_eq_zero.1 h', one_im])
  set d := τ - 1 with hdd
  set L := -latLevel τ (I * d) with hL
  have hL0 : 0 < L := by
    have : L = τ.im + (1 - τ.re) ^ 2 / τ.im := by rw [hL, hdd]; unfold latLevel; simp; field_simp; ring
    rw [this]; positivity
  have hlw : ∀ w : ℂ, latLevel τ (c + w * d) = latLevel τ c - w.im * L := fun w => by
    conv_lhs => rw [← re_add_im w, add_mul, ← add_assoc, mul_assoc]
    rw [latLevel_add, latLevel_line hi, latLevel_real_mul, hL]; ring
  set r := ((M : ℂ) / d).re
  have hMd : (M : ℂ) = (r + (-(M / L) : ℝ) * I) * d := by
    have h2 := hlw ((M : ℂ) / d)
    rw [div_mul_cancel₀ _ hd, latLevel_add, latLevel_nat] at h2
    have h3 : ((M : ℂ) / d).im = -(M / L) := by field_simp; linarith
    rw [← h3, re_add_im, div_mul_cancel₀ _ hd]
  obtain ⟨η, hη0, hη⟩ := exists_lb (ε := fun i => ⌊latLevel τ (c + B i)⌋ + 1 - latLevel τ (c + B i)) fun i => sub_pos.2 (Int.lt_floor_add_one _)
  set T := poleSet (fun i => ⌊latLevel τ (c + B i)⌋) M with hT
  let φ : ι × ℕ × ℕ → ℂ := fun t => (polePoint B τ t.1 + t.2.1 * τ + t.2.2 - c) / d
  have hφ : Function.Injective φ := fun s t hst =>
    fam_injective hi hB (sub_left_injective ((div_left_inj' hd).1 hst))
  have hφd : ∀ t, d * φ t + c = polePoint B τ t.1 + t.2.1 * τ + t.2.2 := fun t => by simp only [φ]; field_simp; ring
  have hφi : ∀ t, (φ t).im * L = latLevel τ (c + B t.1) - 2 - t.2.1 - t.2.2 := fun t => by
    have h2 := hlw (φ t)
    rw [show c + φ t * d = d * φ t + c by ring, hφd, latLevel_add, latLevel_add, latLevel_nat_mul, latLevel_nat, latLevel_tau hi, polePoint, latLevel_sub, latLevel_add, latLevel_one, latLevel_tau hi] at h2
    rw [latLevel_add]; linarith
  have hleft : ∀ j i, 0 < latLevel τ (polePoint B τ j + A i) := fun j i => by
    have h2 := h.left i
    have h3 := hR j
    rw [latLevel_add] at h2 h3
    rw [latLevel_add, polePoint, latLevel_sub, latLevel_add, latLevel_one, latLevel_tau hi]; linarith
  let P : ℂ → Polynomial ℂ := Function.extend φ (fun t => Polynomial.C (residueAt z A B τ t * d⁻¹) * Polynomial.X) 0
  have hP : ∀ t, P (φ t) = Polynomial.C (residueAt z A B τ t * d⁻¹) * Polynomial.X := fun t => hφ.extend_apply _ _ _
  obtain ⟨C, X, hCX⟩ := strip_decay (c := c) hp h0 h1 (-(M / L)) 0
  have hM' : (0:ℝ) < M := by exact_mod_cast hM
  have key := LineResidue.integral_strip (f := fun w => integrand z A B τ (d * w + c)) (y₀ := -(M / L)) (y₁ := 0) (S := T.image φ) (A := P)
    (U := {w | (∀ i, 0 < latLevel τ (c + w * d + A i)) ∧ latLevel τ (c + w * d) < latLevel τ c + M + η}) (C := C) (X := X)
    (by have := div_pos hM' hL0; linarith) ?_ ?_ ?_ ?_ ?_ ?_
  · rw [Finset.sum_image fun s _ t _ hst => hφ hst] at key
    simp only [hP, Polynomial.coeff_C_mul, Polynomial.coeff_X_one, mul_one] at key
    rw [← Finset.sum_mul] at key
    have e1 : stateLine (c + M) d z A B τ = (∫ x : ℝ, integrand z A B τ (d * (x + (-(M / L) : ℝ) * I) + c)) * d := by
      rw [← stateLine_shift _ _ _ _ _ _ (-r), stateLine, integral_mul_const]
      congr 1
      refine integral_congr_ae (Eventually.of_forall fun s => ?_)
      exact congrArg (integrand z A B τ) (by rw [hMd]; push_cast; ring)
    have e2 : stateLine c d z A B τ = (∫ x : ℝ, integrand z A B τ (d * (x + (0 : ℝ) * I) + c)) * d := by
      rw [stateLine, integral_mul_const]
      congr 1
      refine integral_congr_ae (Eventually.of_forall fun s => ?_)
      exact congrArg (integrand z A B τ) (by push_cast; ring)
    rw [e1, e2, ← sub_mul, key]; field_simp
  · refine IsOpen.inter ?_ ?_
    · have h2 : ∀ i, IsOpen {w : ℂ | 0 < latLevel τ (c + w * d + A i)} := fun i =>
        isOpen_lt continuous_const ((continuous_latLevel τ).comp (by fun_prop))
      refine (congrArg IsOpen ?_).mpr (isOpen_iInter_of_finite h2)
      ext w; simp only [mem_iInter]; exact Iff.rfl
    · exact isOpen_lt ((continuous_latLevel τ).comp (by fun_prop)) continuous_const
  · intro w h2 h3
    have h4 : w.im * L ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h3 hL0.le
    have h5 : -M ≤ w.im * L := by have := mul_le_mul_of_nonneg_right h2 hL0.le; rwa [neg_mul, div_mul_cancel₀ _ hL0.ne'] at this
    refine ⟨fun i => ?_, ?_⟩
    · have := h.left i
      rw [latLevel_add] at this
      rw [latLevel_add, hlw]; linarith
    · rw [hlw]; linarith
  · intro a ha
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.1 ha
    have ht2 := (Finset.mem_filter.1 ht).2
    have h2 := hφi t
    have h3 := hR t.1
    have h4 : (2 + t.2.1 + t.2.2 : ℝ) < M + latLevel τ (c + B t.1) := by
      have h5 : ((2 + t.2.1 + t.2.2 : ℤ) : ℝ) ≤ ((M + ⌊latLevel τ (c + B t.1)⌋ : ℤ) : ℝ) := by exact_mod_cast ht2
      push_cast at h5
      have := (Int.floor_le (latLevel τ (c + B t.1))).lt_of_ne fun h' => h.off t.1 _ h'.symm
      linarith
    constructor
    · rw [← neg_div, div_lt_iff₀ hL0, h2]; linarith
    · have : (φ t).im * L < 0 := by rw [h2]; have : (0:ℝ) ≤ t.2.1 := by positivity
                                    have : (0:ℝ) ≤ t.2.2 := by positivity
                                    linarith
      exact (neg_iff_pos_of_mul_neg this).2 hL0
  · rintro w ⟨hw1, hw2⟩ hwS
    have hoff : OffPoles A B τ (d * w + c) := fun i => by
      refine ⟨not_cone_neg hi (by rw [show d * w + c = c + w * d by ring]; exact hw1 i), ?_⟩
      rintro ⟨m, k, hmk⟩
      have hwt : w = φ (i, k, m) := by
        simp only [φ]; rw [eq_div_iff hd]; unfold polePoint; linear_combination hmk
      have h2 := hφi (i, k, m)
      rw [← hwt] at h2
      rw [hlw] at hw2
      refine hwS (Finset.mem_image.2 ⟨(i, k, m), Finset.mem_filter.2 ?_, hwt.symm⟩)
      simp only at h2 ⊢
      have h3 := hη i
      have h4 : (2 + k + m : ℤ) < M + ⌊latLevel τ (c + B i)⌋ + 1 := by
        have : ((2 + k + m : ℤ) : ℝ) < ((M + ⌊latLevel τ (c + B i)⌋ + 1 : ℤ) : ℝ) := by push_cast; linarith
        exact_mod_cast this
      have h5 : ⌊latLevel τ (c + B i)⌋ < 2 := Int.floor_lt.2 (by exact_mod_cast hR i)
      refine ⟨?_, by omega⟩
      simp only [Finset.mem_product, Finset.mem_univ, Finset.mem_range, true_and]
      omega
    refine (analyticAt_integrand (z := fun _ => z) (T := fun _ => τ) (A := fun _ => A) (B := fun _ => B) (y := fun w => d * w + c) hs hoff
      analyticAt_const analyticAt_const ?_ (fun _ => analyticAt_const) (fun _ => analyticAt_const)).differentiableAt
    exact (analyticAt_const.mul analyticAt_id).add analyticAt_const
  · intro a ha
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.1 ha
    rw [hP]
    have := LineResidue.HasPolarPart.comp_affine hd (hφd t) (SimplePole_fam hp hB t.1 (hleft t.1) t.2.1 t.2.2 (z := z)).polar
    convert this using 1
    simp only [Polynomial.mul_comp, Polynomial.C_comp, Polynomial.X_comp, residueAt]
    rw [← mul_assoc, ← Polynomial.C_mul]
  · intro w h2 h3 hX
    have := hCX w.im ⟨h2, h3⟩ w.re hX
    rw [show c + w.im * I * (τ - 1) + w.re * (τ - 1) = d * w + c by
      conv_rhs => rw [← re_add_im w]
      ring] at this
    exact this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
