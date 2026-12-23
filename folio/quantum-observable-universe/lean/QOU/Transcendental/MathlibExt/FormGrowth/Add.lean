import QOU.Transcendental.MathlibExt.FormGrowth.Mono

/-!
# Forms whose derivatives grow at most like a power of a weight, step 4 of 10: `add`

The overview is in `QOU.Transcendental.MathlibExt.FormGrowth`.

Archimedean step: T3 `SmoothForms.Growth.add`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace Poincare ManifoldForms
open scoped ContDiff Topology

variable {X E F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E} {n : ℕ}

namespace Growth

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ} {e e' : ℕ}
  {η ζ : smoothForms F U n}

theorem add (ho : o ∈ U) (h : Growth a ha o H e η) (h' : Growth a ha o H e ζ) :
    Growth a ha o H e (η + ζ) := fun j => by
  obtain ⟨C, hC, h⟩ := h j
  obtain ⟨C', hC', h'⟩ := h' j
  refine ⟨C + C', add_nonneg hC hC', fun x => ?_⟩
  rw [map_add, add_mul]
  refine (congrArg norm (iteratedFDeriv_add_apply (i := j) (x := o)
    ((contDiffAt _ ho).of_le (by exact_mod_cast le_top))
    ((contDiffAt _ ho).of_le (by exact_mod_cast le_top)))).trans_le ?_
  exact (norm_add_le _ _).trans (add_le_add (h x) (h' x))

end Growth

end MathlibExt.SmoothForms
