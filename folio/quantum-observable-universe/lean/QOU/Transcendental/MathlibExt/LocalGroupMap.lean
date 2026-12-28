import MathlibExt.SmoothnessOrder
import QOU.Transcendental.MathlibExt.LeftInvariantField
import QOU.Transcendental.MathlibExt.TotalDifferential
import QOU.Transcendental.MathlibExt.TotalDifferential.Smooth

/-!
# A Maurer–Cartan form is the logarithmic derivative of a map to the local group

Let `m` be a smooth local group on a Banach space `V`, and let `Θ` be a smooth 1-form near `0` in a
normed space `W` with values in the Lie algebra `V` of `m`. If `Θ` satisfies the equation of
Maurer and Cartan, `dΘ(h, k) = -[Θ h, Θ k]`, then there is a smooth map `ψ : W → V` with `ψ 0 = 0`
and `Dψ(a) k = ∂₂m(ψ a, 0) (Θ(a) k)` near `0` (`exists_localGroupMap`). So a homomorphism of Lie
algebras integrates to a map of local groups.

This is the theorem of Frobenius for the equation of `ψ`. The integrability is `leftField_bracket`.

Archimedean step: T3 `MathlibExt.LocalAction.exists_localGroupMap`
-/

namespace MathlibExt.LocalAction

open Filter Topology
open scoped ContDiff

variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]
  [NormedAddCommGroup W] [NormedSpace ℝ W]

/-- **A Maurer–Cartan form is the logarithmic derivative of a map to the local group.** -/
theorem exists_localGroupMap {m : V × V → V} (hms : ∀ᶠ p in 𝓝 ((0, 0) : V × V), ContDiffAt ℝ ∞ m p)
    (h0 : ∀ᶠ v in 𝓝 (0 : V), m (0, v) = v) (h1 : ∀ᶠ v in 𝓝 (0 : V), m (v, 0) = v)
    (assoc : ∀ᶠ p : V × V × V in 𝓝 0, m (m (p.1, p.2.1), p.2.2) = m (p.1, m (p.2.1, p.2.2)))
    {Θ : W → W →L[ℝ] V} (hΘs : ∀ᶠ a in 𝓝 0, ContDiffAt ℝ ∞ Θ a)
    (mc : ∀ᶠ a in 𝓝 (0 : W), ∀ h k, fderiv ℝ Θ a h k - fderiv ℝ Θ a k h =
      -(mixed m (Θ a h) (Θ a k) - mixed m (Θ a k) (Θ a h))) :
    ∃ ψ : W → V, ψ 0 = 0 ∧ ∀ᶠ a in 𝓝 0, ContDiffAt ℝ ∞ ψ a ∧
      HasFDerivAt ψ ((leftField m (ψ a)).comp (Θ a)) a := by
  have hm := hms.self_of_nhds
  have hΘ := hΘs.self_of_nhds
  have hL {v : V} (hv : ContDiffAt ℝ ∞ m (v, 0)) : ContDiffAt ℝ ∞ (leftField m) v := by
    have k1 : ContDiffAt ℝ ∞ (fderiv ℝ m) (v, 0) := hv.fderiv_right (by simp)
    have k2 : ContDiffAt ℝ ∞ (fun v : V => (v, (0 : V))) v := contDiffAt_id.prodMk contDiffAt_const
    exact (ContDiffAt.comp v (g := fderiv ℝ m) (f := fun v : V => (v, (0 : V))) k1 k2).clm_comp
      contDiffAt_const
  let A (p : W × V) : W →L[ℝ] V := (leftField m p.2).comp (Θ p.1)
  have hAs {p : W × V} (h2 : ContDiffAt ℝ ∞ m (p.2, 0)) (h3 : ContDiffAt ℝ ∞ Θ p.1) :
      ContDiffAt ℝ ∞ A p :=
    (ContDiffAt.comp p (g := leftField m) (f := Prod.snd) (hL h2) contDiffAt_snd).clm_comp
      (ContDiffAt.comp p (g := Θ) (f := Prod.fst) h3 contDiffAt_fst)
  have hA : ContDiffAt ℝ ∞ A (0, 0) := hAs hm hΘ
  have t1 : Tendsto (Prod.fst : W × V → W) (𝓝 (0, 0)) (𝓝 0) := continuous_fst.tendsto _
  have t2 : Tendsto (Prod.snd : W × V → V) (𝓝 (0, 0)) (𝓝 0) := continuous_snd.tendsto _
  have hint : ∀ᶠ p in 𝓝 ((0, 0) : W × V), ∀ h k,
      fderiv ℝ A p (h, A p h) k = fderiv ℝ A p (k, A p k) h := by
    filter_upwards [t1.eventually mc,
      t1.eventually ((hΘ.of_le (m := 1) (by exact_mod_cast le_top)).eventually (by simp)),
      t2.eventually (((hL hm).of_le (m := 1) (by exact_mod_cast le_top)).eventually (by simp)),
      t2.eventually (leftField_bracket (hm.of_le two_le_infty) h0 h1 assoc)] with p k1 k2 k3 k4 h k
    have d1 : HasFDerivAt (fun p : W × V => leftField m p.2)
        ((fderiv ℝ (leftField m) p.2).comp (ContinuousLinearMap.snd ℝ W V)) p :=
      HasFDerivAt.comp p (k3.differentiableAt le_rfl).hasFDerivAt hasFDerivAt_snd
    have d2 : HasFDerivAt (fun p : W × V => Θ p.1)
        ((fderiv ℝ Θ p.1).comp (ContinuousLinearMap.fst ℝ W V)) p :=
      HasFDerivAt.comp p (k2.differentiableAt le_rfl).hasFDerivAt hasFDerivAt_fst
    have d3 : fderiv ℝ A p = _ := (d1.clm_comp d2).fderiv
    have d4 (h k : W) : fderiv ℝ A p (h, A p h) k =
        fderiv ℝ (leftField m) p.2 (leftField m p.2 (Θ p.1 h)) (Θ p.1 k) +
          leftField m p.2 (fderiv ℝ Θ p.1 h k) := by
      rw [d3]
      simp [A, add_comm]
    have e1 := k4 (Θ p.1 h) (Θ p.1 k)
    have e2 := congrArg (leftField m p.2) (k1 h k)
    rw [map_neg, ← e1, map_sub] at e2
    rw [d4, d4]
    rw [← sub_eq_zero, ← eq_neg_iff_add_eq_zero.mp e2]
    abel
  obtain ⟨ψ, h2, h3⟩ := TotalDifferential.exists_solution (hA.of_le two_le_infty) hint
  have t3 : Tendsto (fun a => (ψ a, (0 : V))) (𝓝 0) (𝓝 (0, 0)) := by
    have := h3.self_of_nhds.continuousAt.tendsto.prodMk_nhds (tendsto_const_nhds (x := (0 : V)))
    rwa [h2] at this
  refine ⟨ψ, h2, ?_⟩
  filter_upwards [h3.eventually_nhds, t3.eventually hms, hΘs] with a k1 k2 k3
  exact ⟨TotalDifferential.contDiffAt_solution (hAs k2 k3) k1, k1.self_of_nhds⟩

end MathlibExt.LocalAction
