import QOU.Transcendental.MathlibExt.FormGrowth.Smul

/-!
# Forms whose derivatives grow at most like a power of a weight, step 7 of 11: `zsmul`

The overview is in `QOU.Transcendental.MathlibExt.FormGrowth`.

Archimedean step: T3 `SmoothForms.Growth.zsmul`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace Poincare ManifoldForms
open scoped ContDiff Topology

variable {X E F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E} {n : ℕ}

namespace Growth

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ} {e e' : ℕ}
  {η ζ : smoothForms F U n}

theorem zsmul (ho : o ∈ U) (c : ℤ) (h : Growth a ha o H e η) : Growth a ha o H e (c • η) := by
  rw [← Int.cast_smul_eq_zsmul ℝ]
  exact h.smul ho _

end Growth

end MathlibExt.SmoothForms
