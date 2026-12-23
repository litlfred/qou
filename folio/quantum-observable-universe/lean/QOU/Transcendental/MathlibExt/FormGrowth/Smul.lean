import QOU.Transcendental.MathlibExt.FormGrowth.Add

/-!
# Forms whose derivatives grow at most like a power of a weight, step 6 of 11: `smul`

The overview is in `QOU.Transcendental.MathlibExt.FormGrowth`.

Archimedean step: T3 `SmoothForms.Growth.smul`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace Poincare ManifoldForms
open scoped ContDiff Topology

variable {X E F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E} {n : ℕ}

namespace Growth

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ} {e e' : ℕ}
  {η ζ : smoothForms F U n}

theorem smul (ho : o ∈ U) (c : ℝ) (h : Growth a ha o H e η) : Growth a ha o H e (c • η) :=
  fun j => by
  obtain ⟨C, hC, h⟩ := h j
  refine ⟨|c| * C, mul_nonneg (abs_nonneg c) hC, fun x => ?_⟩
  rw [map_smul, mul_assoc]
  refine (congrArg norm (iteratedFDeriv_const_smul_apply (i := j) (x := o) (a := c)
    ((contDiffAt _ ho).of_le (by exact_mod_cast le_top)))).trans_le ?_
  refine (norm_smul_le c (iteratedFDeriv ℝ j
    (pull (a x) (a x).contDiff.contDiffOn (ha x) η).1 o)).trans ?_
  exact mul_le_mul_of_nonneg_left (h x) (abs_nonneg c)

end Growth

end MathlibExt.SmoothForms
