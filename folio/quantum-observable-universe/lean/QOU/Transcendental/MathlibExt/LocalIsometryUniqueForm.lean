import QOU.Transcendental.MathlibExt.LocalIsometryUnique

/-!
# Local homotheties have unique continuation: metrics as bilinear forms

This is `MathlibExt.LocalAction.homothety_eq_of_frequently` for a metric that is a map to the space
of bilinear forms.

Archimedean step: T3 `MathlibExt.LocalAction.homothety_eq_of_frequently_form`
-/

namespace MathlibExt.LocalAction

open Filter Topology

/-- **Local homotheties have unique continuation**, for metrics written as bilinear forms. -/
theorem homothety_eq_of_frequently_form {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] {g₀ g : E → E →L[ℝ] E →L[ℝ] ℝ} {F F' : E → E} {a : E} {c : ℝ}
    (hc : 0 < c) (hg : ContDiffAt ℝ 2 g₀ a) (hsymm : ∀ u v w, g₀ u v w = g₀ u w v)
    (hpos : ∀ v, v ≠ 0 → 0 < g₀ a v v) (hF : ContDiffAt ℝ 2 F a) (hF' : ContDiffAt ℝ 2 F' a)
    (iso : ∀ᶠ u in 𝓝 a, ∀ v w, g (F u) (fderiv ℝ F u v) (fderiv ℝ F u w) = c * g₀ u v w)
    (iso' : ∀ᶠ u in 𝓝 a, ∀ v w, g (F' u) (fderiv ℝ F' u v) (fderiv ℝ F' u w) = c * g₀ u v w)
    (heq : ∃ᶠ z in 𝓝 a, F =ᶠ[𝓝 z] F') : F =ᶠ[𝓝 a] F' :=
  homothety_eq_of_frequently (T := ContinuousLinearMap.id ℝ (E →L[ℝ] E →L[ℝ] ℝ)) (g := g) one_pos
    (fun k v w => by rw [one_mul]; exact k.le_opNorm₂ v w) hc hg
    (Eventually.of_forall hsymm) hpos hF hF' iso iso' heq

end MathlibExt.LocalAction
