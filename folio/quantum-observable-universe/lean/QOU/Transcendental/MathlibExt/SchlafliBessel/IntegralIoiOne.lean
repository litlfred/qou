/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegrableOnEuler
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegrableOnExpExp

/-!
# `integral_Ioi_one`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral for −2 < s < −1. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `integral_Ioi_one`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem integral_Ioi_one {a s : ℝ} (ha : 0 < a) (hs : s < 0) :
    ∫ x in Ioi (0 : ℝ), Real.exp (-(a * Real.exp x) - s * x) =
      ∫ t in Ioi (1 : ℝ), t ^ (-s - 1) * Real.exp (-(a * t)) := by
  have e : (fun x : ℝ => Real.exp x •
      ((fun t : ℝ => t ^ (-s - 1) * Real.exp (-(a * t))) ∘ Real.exp) x) =
      fun x => Real.exp (-(a * Real.exp x) - s * x) := by
    funext x
    simp only [Function.comp, smul_eq_mul]
    rw [← Real.exp_mul, ← Real.exp_add, ← Real.exp_add]
    congr 1
    ring
  have himg : Real.exp '' Ici 0 ⊆ Ioi 0 := by
    rintro _ ⟨x, _, rfl⟩
    exact Real.exp_pos x
  have h := integral_comp_smul_deriv_Ioi (f := Real.exp) (f' := Real.exp) (a := 0)
    (g := fun t => t ^ (-s - 1) * Real.exp (-(a * t))) (by fun_prop) Real.tendsto_exp_atTop
    (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt)
    (fun t ht => by
      have ht0 : t ≠ 0 := (himg (image_mono Ioi_subset_Ici_self ht)).ne'
      exact ((Real.continuousAt_rpow_const t _ (Or.inl ht0)).mul
        (by fun_prop)).continuousWithinAt)
    ((integrableOn_euler ha hs).mono_set himg)
    (by
      rw [e, integrableOn_Ici_iff_integrableOn_Ioi]
      exact integrableOn_exp_exp ha s 0)
  rw [e, Real.exp_zero] at h
  exact h

end MathlibExt.BesselAiry
