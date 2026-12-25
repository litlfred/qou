import QOU.Transcendental.MathlibExt.SmoothForms.DPostcomp

/-!
# Smooth forms on an open set of a normed space

Let `U` be an open subset of a real normed space `E` and `F` a real normed space.  A smooth
`F`-valued form on `U` is stored as a function on `E` that vanishes outside `U`, so that forms
on `U` are a submodule of a space of functions and two forms are equal when they agree on `U`.
This file gives the exterior derivative, the pullback along a smooth map and the composition of
the values with a continuous linear map, as linear maps that commute with one another.

* `SmoothForms.smoothForms`: the space of smooth forms.
* `SmoothForms.d`, `SmoothForms.d_d`: the exterior derivative and `d² = 0`.
* `SmoothForms.pull`, `SmoothForms.pull_pull`: the pullback and its functoriality.
* `SmoothForms.postcomp`: composition of the values with a linear map.
* `SmoothForms.d_pull`, `SmoothForms.d_postcomp`: compatibility with `d`.

Archimedean step: T3 `SmoothForms.pull_postcomp`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

variable {F' : Type*} [NormedAddCommGroup F'] [NormedSpace ℝ F']

theorem pull_postcomp {φ : E → E'} (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U V)
    (T : F →L[ℝ] F') (η : smoothForms F V n) :
    pull φ hφ h (postcomp T η) = postcomp T (pull φ hφ h η) := by
  ext1 x hx
  rw [pull_apply _ _ _ hx, postcomp_apply _ _ hx, postcomp_apply _ _ (h hx), pull_apply _ _ _ hx]
  rfl

end MathlibExt.SmoothForms
