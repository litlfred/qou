import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import QOU.Transcendental.MathlibExt.LocalIsometryRigidity

/-!
# Local homotheties have unique continuation

Let `g₀` and `g` be metrics of class `C²` on a finite-dimensional real vector space, and let `F` and
`F'` be maps of class `C²` near `a` that multiply the metric by the same constant `c > 0`. If `F`
and `F'` agree near points arbitrarily close to `a`, then they agree near `a`
(`homothety_eq_of_frequently`).

Near `a` the map `F'` has an inverse, and `F'⁻¹ ∘ F` is an isometry of `g₀`. By continuity it has
the first jet of the identity at `a`, so it is the identity (`isometry_eq_id`).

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
  haveI := FiniteDimensional.complete ℝ E
  have h0 : F a = F' a := tendsto_nhds_unique_of_frequently_eq hF.continuousAt hF'.continuousAt
    (heq.mono fun z hz => hz.eq_of_nhds)
  -- the local inverse of `F'`
  have inj : Function.Injective (fderiv ℝ F' a : E →ₗ[ℝ] E) := by
    refine (injective_iff_map_eq_zero _).mpr fun v hv => ?_
    by_contra hne
    have h1 := iso'.self_of_nhds v v
    rw [show fderiv ℝ F' a v = 0 from hv, map_zero] at h1
    exact (mul_pos hc (hpos v hne)).ne h1
  let L : E ≃L[ℝ] E := (LinearEquiv.ofInjectiveEndo _ inj).toContinuousLinearEquiv
  have hL : HasStrictFDerivAt F' (L : E →L[ℝ] E) a := by
    have h1 := hF'.hasStrictFDerivAt two_ne_zero
    exact h1
  let φ := hL.toOpenPartialHomeomorph F'
  have ha : a ∈ φ.source := hL.mem_toOpenPartialHomeomorph_source
  have hφ (u : E) : φ u = F' u := rfl
  have ht : F' a ∈ φ.target := φ.map_source ha
  have hI : ContDiffAt ℝ 2 φ.symm (F' a) := φ.contDiffAt_symm ht
    (f₀' := L) (by rw [← hφ, φ.left_inv ha]; exact hL.hasFDerivAt)
    (by rw [← hφ, φ.left_inv ha]; exact hF')
  have hh : ContDiffAt ℝ 2 (φ.symm ∘ F) a := ContDiffAt.comp a (h0 ▸ hI) hF
  have hha : (φ.symm ∘ F) a = a := by
    change φ.symm (F a) = a
    rw [h0, ← hφ, φ.left_inv ha]
  have hht : Tendsto (φ.symm ∘ F) (𝓝 a) (𝓝 a) := by
    simpa only [hha] using hh.continuousAt.tendsto
  have hFt : ∀ᶠ u in 𝓝 a, F u ∈ φ.target :=
    hF.continuousAt.eventually_mem (φ.open_target.mem_nhds (h0 ▸ ht))
  have hinv : ∀ᶠ u in 𝓝 a, F' ((φ.symm ∘ F) u) = F u := hFt.mono fun u hu => φ.right_inv hu
  -- it is the identity near points close to `a`
  have hid : ∃ᶠ z in 𝓝 a, (φ.symm ∘ F) =ᶠ[𝓝 z] id := by
    refine (heq.and_eventually (φ.open_source.mem_nhds ha)).mono fun z hz => ?_
    filter_upwards [hz.1, φ.open_source.mem_nhds hz.2] with u h1 h2
    change φ.symm (F u) = u
    rw [h1, ← hφ, φ.left_inv h2]
  have hh1 : fderiv ℝ (φ.symm ∘ F) a = ContinuousLinearMap.id ℝ E :=
    tendsto_nhds_unique_of_frequently_eq
      ((hh.fderiv_right (m := 1) le_rfl).continuousAt) tendsto_const_nhds
      (hid.mono fun z hz => by rw [hz.fderiv_eq, fderiv_id])
  have key : ∀ᶠ u in 𝓝 a, (φ.symm ∘ F) u = u := by
    refine isometry_eq_id hC hT hg hsymm hpos hh ?_ hha hh1
    filter_upwards [hinv.eventually_nhds, iso, hht.eventually iso', hh.eventually (by simp),
      hht.eventually (hF'.eventually (by simp))] with u k1 k2 k3 k4 k5 v w
    have d1 : fderiv ℝ F u =
        (fderiv ℝ F' ((φ.symm ∘ F) u)).comp (fderiv ℝ (φ.symm ∘ F) u) := by
      rw [← fderiv_comp u (k5.differentiableAt two_ne_zero) (k4.differentiableAt two_ne_zero)]
      exact (Filter.EventuallyEq.fderiv_eq (k1 : F' ∘ (φ.symm ∘ F) =ᶠ[𝓝 u] F)).symm
    have e1 := k2 v w
    have e2 := k3 (fderiv ℝ (φ.symm ∘ F) u v) (fderiv ℝ (φ.symm ∘ F) u w)
    rw [d1, ← k1.self_of_nhds] at e1
    exact mul_left_cancel₀ hc.ne' (e2.symm.trans e1)
  filter_upwards [key, hinv] with u h1 h2
  rw [← h2, h1]

end MathlibExt.LocalAction
