import QOU.Transcendental.MathlibExt.FormGrowth.Zsmul

/-!
# Forms whose derivatives grow at most like a power of a weight, step 7 of 10: `sub`

The overview is in `QOU.Transcendental.MathlibExt.FormGrowth`.

Archimedean step: T3 `SmoothForms.Growth.sub`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace Poincare ManifoldForms
open scoped ContDiff Topology

variable {X E F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E} {n : ℕ}

namespace Growth

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ} {e e' : ℕ}
  {η ζ : smoothForms F U n}

theorem sub (ho : o ∈ U) (h : Growth a ha o H e η) (h' : Growth a ha o H e ζ) :
    Growth a ha o H e (η - ζ) := by
  rw [sub_eq_add_neg, ← neg_one_zsmul]
  exact h.add ho (h'.zsmul ho _)

end Growth

end MathlibExt.SmoothForms
