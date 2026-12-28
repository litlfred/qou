import QOU.Transcendental.MathlibExt.LocalIsometryJet

/-!
# Local homotheties have unique continuation

Let `g₀` and `g` be metrics of class `C²` on a finite-dimensional real vector space, and let `F` and
`F'` be maps of class `C²` near `a` that multiply the metric by the same constant `c > 0`. If `F`
and `F'` agree near points arbitrarily close to `a`, then they agree near `a`
(`homothety_eq_of_frequently`).

By continuity `F` and `F'` have the same first jet at `a`, so this is `homothety_eq_of_jet`.

Archimedean step: T3 `MathlibExt.LocalAction.homothety_eq_of_frequently`
-/

namespace MathlibExt.LocalAction

open Filter Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {H : Type*} [NormedAddCommGroup H]
  [NormedSpace ℝ H] {T : H →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {C : ℝ}

/-- **Local homotheties have unique continuation.** -/
theorem homothety_eq_of_frequently [FiniteDimensional ℝ E] (hC : 0 < C)
    (hT : ∀ h v w, |T h v w| ≤ C * ‖h‖ * ‖v‖ * ‖w‖) {g₀ g : E → H} {F F' : E → E} {a : E} {c : ℝ}
    (hc : 0 < c) (hg : ContDiffAt ℝ 2 g₀ a)
    (hsymm : ∀ᶠ u in 𝓝 a, ∀ v w, T (g₀ u) v w = T (g₀ u) w v)
    (hpos : ∀ v, v ≠ 0 → 0 < T (g₀ a) v v) (hF : ContDiffAt ℝ 2 F a) (hF' : ContDiffAt ℝ 2 F' a)
    (iso : ∀ᶠ u in 𝓝 a, ∀ v w,
      T (g (F u)) (fderiv ℝ F u v) (fderiv ℝ F u w) = c * T (g₀ u) v w)
    (iso' : ∀ᶠ u in 𝓝 a, ∀ v w,
      T (g (F' u)) (fderiv ℝ F' u v) (fderiv ℝ F' u w) = c * T (g₀ u) v w)
    (heq : ∃ᶠ z in 𝓝 a, F =ᶠ[𝓝 z] F') : F =ᶠ[𝓝 a] F' := by
  exact homothety_eq_of_jet hC hT hc hg hsymm hpos hF hF' iso iso'
    (tendsto_nhds_unique_of_frequently_eq hF.continuousAt hF'.continuousAt
      (heq.mono fun z hz => hz.eq_of_nhds))
    (tendsto_nhds_unique_of_frequently_eq (hF.fderiv_right (m := 1) le_rfl).continuousAt
      (hF'.fderiv_right (m := 1) le_rfl).continuousAt (heq.mono fun z hz => hz.fderiv_eq))

end MathlibExt.LocalAction
