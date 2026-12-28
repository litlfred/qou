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
theorem exists_localGroupMap {m : V × V → V} (hm : ContDiffAt ℝ ∞ m (0, 0))
    (h0 : ∀ᶠ v in 𝓝 (0 : V), m (0, v) = v) (h1 : ∀ᶠ v in 𝓝 (0 : V), m (v, 0) = v)
    (assoc : ∀ᶠ p : V × V × V in 𝓝 0, m (m (p.1, p.2.1), p.2.2) = m (p.1, m (p.2.1, p.2.2)))
    {Θ : W → W →L[ℝ] V} (hΘ : ContDiffAt ℝ ∞ Θ 0)
    (mc : ∀ᶠ a in 𝓝 (0 : W), ∀ h k, fderiv ℝ Θ a h k - fderiv ℝ Θ a k h =
      -(mixed m (Θ a h) (Θ a k) - mixed m (Θ a k) (Θ a h))) :
    ∃ ψ : W → V, ψ 0 = 0 ∧ ContDiffAt ℝ ∞ ψ 0 ∧
      ∀ᶠ a in 𝓝 0, HasFDerivAt ψ ((leftField m (ψ a)).comp (Θ a)) a := by
  have hL : ContDiffAt ℝ ∞ (leftField m) 0 := by
    have k1 : ContDiffAt ℝ ∞ (fderiv ℝ m) ((0, 0) : V × V) := hm.fderiv_right (by simp)
    have k2 : ContDiffAt ℝ ∞ (fun v : V => (v, (0 : V))) 0 := contDiffAt_id.prodMk contDiffAt_const
    exact (ContDiffAt.comp (0 : V) (g := fderiv ℝ m) (f := fun v : V => (v, (0 : V))) k1 k2).clm_comp contDiffAt_const
  let A (p : W × V) : W →L[ℝ] V := (leftField m p.2).comp (Θ p.1)
  have hA : ContDiffAt ℝ ∞ A (0, 0) :=
    (ContDiffAt.comp ((0, 0) : W × V) (g := leftField m) (f := Prod.snd) hL
      contDiffAt_snd).clm_comp
      (ContDiffAt.comp ((0, 0) : W × V) (g := Θ) (f := Prod.fst) hΘ contDiffAt_fst)
  have t1 : Tendsto (Prod.fst : W × V → W) (𝓝 (0, 0)) (𝓝 0) := continuous_fst.tendsto _
  have t2 : Tendsto (Prod.snd : W × V → V) (𝓝 (0, 0)) (𝓝 0) := continuous_snd.tendsto _
  have hint : ∀ᶠ p in 𝓝 ((0, 0) : W × V), ∀ h k,
      fderiv ℝ A p (h, A p h) k = fderiv ℝ A p (k, A p k) h := by
    filter_upwards [t1.eventually mc,
      t1.eventually ((hΘ.of_le (m := 1) (by exact_mod_cast le_top)).eventually (by simp)),
      t2.eventually ((hL.of_le (m := 1) (by exact_mod_cast le_top)).eventually (by simp)),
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
  exact ⟨ψ, h2, TotalDifferential.contDiffAt_solution (by rw [h2]; exact hA) h3, h3⟩

end MathlibExt.LocalAction
