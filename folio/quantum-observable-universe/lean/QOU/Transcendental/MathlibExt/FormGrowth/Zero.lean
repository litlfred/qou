import QOU.Transcendental.MathlibExt.FormGrowth.Sub

/-!
# Forms whose derivatives grow at most like a power of a weight, step 8 of 10: `zero`

The overview is in `QOU.Transcendental.MathlibExt.FormGrowth`.

Archimedean step: T3 `SmoothForms.Growth.zero`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace Poincare ManifoldForms
open scoped ContDiff Topology

variable {X E F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E} {n : ℕ}

namespace Growth

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ} {e e' : ℕ}
  {η ζ : smoothForms F U n}

theorem zero : Growth a ha o H e (0 : smoothForms F U n) := fun j =>
  ⟨0, le_rfl, fun x => by
    rw [map_zero, zero_mul]
    change ‖iteratedFDeriv ℝ j (fun _ => 0) o‖ ≤ 0
    rw [← Pi.zero_def, iteratedFDeriv_zero, Pi.zero_apply, norm_zero]⟩

end Growth

end MathlibExt.SmoothForms
