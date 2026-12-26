import QOU.Transcendental.MathlibExt.PoincareLemma
import QOU.Transcendental.MathlibExt.PullbackSmooth

/-!
# Smooth forms on an open set of a normed space, step 1 of 17: `ext`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.ext`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The smooth `F`-valued forms of degree `n` on the open set `U`, extended by zero. -/
def smoothForms (U : Opens E) (n : ℕ) : Submodule ℝ (E → E [⋀^Fin n]→L[ℝ] F) where
  carrier := {η | ContDiffOn ℝ ∞ η U ∧ ∀ x ∉ U, η x = 0}
  zero_mem' := ⟨contDiffOn_const, fun _ _ => rfl⟩
  add_mem' h h' := ⟨h.1.add h'.1, fun x hx => by
    rw [Pi.add_apply, h.2 x hx, h'.2 x hx, add_zero]⟩
  smul_mem' c _ h := ⟨h.1.const_smul c, fun x hx => by rw [Pi.smul_apply, h.2 x hx, smul_zero]⟩

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

@[ext]
theorem ext {η ζ : smoothForms F U n} (h : ∀ x ∈ U, η.1 x = ζ.1 x) : η = ζ := by
  refine Subtype.ext (funext fun x => ?_)
  by_cases hx : x ∈ U
  · exact h x hx
  · rw [η.2.2 x hx, ζ.2.2 x hx]

end MathlibExt.SmoothForms
