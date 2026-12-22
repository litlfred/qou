/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Function.JacobianOneDim

/-!
# `lintegral_Ioo_triple`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_Ioo_triple`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- Tripling the angle does not change the integral over a full turn. -/
theorem lintegral_Ioo_triple (f : ℝ → ℝ≥0∞) (hf : ∀ θ, f (θ + 2 * π) = f θ) :
    ∫⁻ θ in Ioo (-π) π, f (3 * θ) = ∫⁻ θ in Ioo (-π) π, f θ := by
  have hpi := pi_pos
  have him : (fun t : ℝ => 3 * t) '' Ioo (-π) π = Ioo (-(3 * π)) (3 * π) := by
    rw [image_mul_left_Ioo (by norm_num)]; congr 1; ring
  have h1 : ∫⁻ θ in Ioo (-(3 * π)) (3 * π), f θ
      = ENNReal.ofReal 3 * ∫⁻ θ in Ioo (-π) π, f (3 * θ) := by
    rw [← him, lintegral_image_eq_lintegral_abs_deriv_mul measurableSet_Ioo (f' := fun _ => 3)
      (fun x _ => by simpa using ((hasDerivAt_id x).const_mul 3).hasDerivWithinAt)
      (fun x _ y _ h => mul_left_cancel₀ (by norm_num) h), abs_of_pos (by norm_num),
      lintegral_const_mul' _ _ ofReal_ne_top]
  have shift : ∀ a b : ℝ, ∫⁻ θ in Ioc (a + 2 * π) (b + 2 * π), f θ = ∫⁻ θ in Ioc a b, f θ := by
    intro a b
    have hm := measurePreserving_add_right (volume : Measure ℝ) (2 * π)
    have := hm.setLIntegral_comp_preimage_emb (measurableEmbedding_addRight (2 * π)) f
      (Ioc (a + 2 * π) (b + 2 * π))
    rw [← this]
    simp only [hf]
    congr 2
    ext x; simp
  have h2 : ∫⁻ θ in Ioo (-(3 * π)) (3 * π), f θ = 3 * ∫⁻ θ in Ioo (-π) π, f θ := by
    rw [setLIntegral_congr (Ioo_ae_eq_Ioc (a := -(3 * π))),
      setLIntegral_congr (Ioo_ae_eq_Ioc (a := -π)),
      ← Ioc_union_Ioc_eq_Ioc (a := -(3 * π)) (b := -π) (c := 3 * π) (by linarith) (by linarith),
      lintegral_union measurableSet_Ioc (by
        rw [Set.disjoint_left]; rintro x ⟨_, h⟩ ⟨h', _⟩; linarith),
      ← Ioc_union_Ioc_eq_Ioc (a := -π) (b := π) (c := 3 * π) (by linarith) (by linarith),
      lintegral_union measurableSet_Ioc (by
        rw [Set.disjoint_left]; rintro x ⟨_, h⟩ ⟨h', _⟩; linarith),
      ← shift (-(3 * π)) (-π), show -(3 * π) + 2 * π = -π by ring, show -π + 2 * π = π by ring,
      show 3 * π = π + 2 * π by ring, show Ioc π (π + 2 * π) = Ioc (-π + 2 * π) (π + 2 * π) by
        rw [show -π + 2 * π = π by ring], shift (-π) π]
    ring
  have h3 : ENNReal.ofReal 3 = 3 := by norm_num
  rw [h2, h3] at h1
  exact ((ENNReal.mul_right_inj (by norm_num) (by norm_num)).1 h1).symm

end MathlibExt.WatsonFCC
