import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.MathlibExt.TotalDifferential
import QOU.Transcendental.MathlibExt.TotalDifferential.UniformSolution

/-!
# Two forms with the same structure equation

Let `Θ` be a form on `W` and `Ω` a coframe on `V`, both with values in `L`, and let both satisfy the
structure equation `dΘ(h, k) = -B(Θ h, Θ k)` with one bracket `B`. Then `Θ` is locally the
pull-back of `Ω` by a map `ψ : W → V` with a given value at a given point. This is Cartan's
theorem on the equivalence of coframes with constant structure functions. The size of the domain of
`ψ` does not depend on the given values.

## References

* É. Cartan, *Les sous-groupes des groupes continus de transformations*.
* S. Sternberg, *Lectures on differential geometry*, V.2.

Archimedean step: T3 `MathlibExt.exists_maurerCartan_map`
-/

namespace MathlibExt

open Filter Topology Metric

variable {V W L : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]
  [NormedAddCommGroup W] [NormedSpace ℝ W] [NormedAddCommGroup L] [NormedSpace ℝ L]

/-- **A form that satisfies the structure equation of a coframe is a pull-back of the coframe.** -/
theorem exists_maurerCartan_map {Θ : W → W →L[ℝ] L} {Ω : V → V →L[ℝ] L} {a : W} {b : V}
    (hΘ : ContDiffAt ℝ 2 Θ a) (hΩ : ContDiffAt ℝ 2 Ω b) (hb : (Ω b).IsInvertible) {B : L → L → L}
    (mcΘ : ∀ᶠ t in 𝓝 a, ∀ h k, fderiv ℝ Θ t h k - fderiv ℝ Θ t k h = -B (Θ t h) (Θ t k))
    (mcΩ : ∀ᶠ x in 𝓝 b, ∀ h k, fderiv ℝ Ω x h k - fderiv ℝ Ω x k h = -B (Ω x h) (Ω x k))
    {N : Set (W × V)} (hN : N ∈ 𝓝 (a, b)) :
    ∃ r > 0, ∀ᶠ p in 𝓝 (a, b), ∃ ψ : W → V, ψ p.1 = p.2 ∧ ∀ t ∈ ball a r, (t, ψ t) ∈ N ∧
      HasFDerivAt ψ ((Ω (ψ t)).inverse.comp (Θ t)) t ∧
        ∀ h, Ω (ψ t) ((Ω (ψ t)).inverse (Θ t h)) = Θ t h := by
  obtain ⟨e, he⟩ := hb
  have hi : ContDiffAt ℝ 2 (fun x => (Ω x).inverse) b := by
    have h1 : ContDiffAt ℝ 2 ContinuousLinearMap.inverse (Ω b) := he ▸ contDiffAt_map_inverse e
    exact h1.comp b hΩ
  have inv : ∀ᶠ x in 𝓝 b, (Ω x).IsInvertible := by
    have h1 : ∀ᶠ T : V →L[ℝ] L in 𝓝 (e : V →L[ℝ] L), T.IsInvertible := e.nhds
    exact hΩ.continuousAt.eventually (by rwa [← he])
  have hA : ContDiffAt ℝ 2 (fun p : W × V => (Ω p.2).inverse.comp (Θ p.1)) (a, b) :=
    (ContDiffAt.comp (a, b) hi contDiffAt_snd).clm_comp (ContDiffAt.comp (a, b) hΘ contDiffAt_fst)
  have t1 : Tendsto (Prod.fst : W × V → W) (𝓝 (a, b)) (𝓝 a) := continuous_fst.tendsto _
  have t2 : Tendsto (Prod.snd : W × V → V) (𝓝 (a, b)) (𝓝 b) := continuous_snd.tendsto _
  have int : ∀ᶠ p : W × V in 𝓝 (a, b), ∀ h k,
      fderiv ℝ (fun p : W × V => (Ω p.2).inverse.comp (Θ p.1)) p
        (h, (Ω p.2).inverse.comp (Θ p.1) h) k =
      fderiv ℝ (fun p : W × V => (Ω p.2).inverse.comp (Θ p.1)) p
        (k, (Ω p.2).inverse.comp (Θ p.1) k) h := by
    filter_upwards [t1.eventually mcΘ, t2.eventually mcΩ, t2.eventually inv,
      t1.eventually (hΘ.eventually (by simp)), t2.eventually (hΩ.eventually (by simp))]
      with p k1 k2 k3 k4 k5 h k
    obtain ⟨E, hE⟩ := k3
    have dΘ := (k4.differentiableAt two_ne_zero).hasFDerivAt
    have dΩ := (k5.differentiableAt two_ne_zero).hasFDerivAt
    have dI : HasFDerivAt (fun x => (Ω x).inverse) (fderiv ℝ (fun x => (Ω x).inverse) p.2) p.2 := by
      have h1 : ContDiffAt ℝ 2 ContinuousLinearMap.inverse (Ω p.2) := hE ▸ contDiffAt_map_inverse E
      exact ((h1.comp p.2 k5).differentiableAt two_ne_zero).hasFDerivAt
    have e1 (v : V) : (Ω p.2).inverse (Ω p.2 v) = v := by
      rw [← hE, ContinuousLinearMap.inverse_equiv]; exact E.symm_apply_apply v
    have e2 (l : L) : Ω p.2 ((Ω p.2).inverse l) = l := by
      rw [← hE, ContinuousLinearMap.inverse_equiv]; exact E.apply_symm_apply l
    -- the derivative of the inverse
    have dI' (y : V) (l : L) : fderiv ℝ (fun x => (Ω x).inverse) p.2 y l =
        -(Ω p.2).inverse (fderiv ℝ Ω p.2 y ((Ω p.2).inverse l)) := by
      have h1 := dI.clm_comp dΩ
      have h2 : (fun x => (Ω x).inverse.comp (Ω x)) =ᶠ[𝓝 p.2] fun _ =>
          ContinuousLinearMap.id ℝ V := by
        have : ∀ᶠ x in 𝓝 p.2, (Ω x).IsInvertible :=
          k5.continuousAt.eventually (hE ▸ E.nhds)
        filter_upwards [this] with x ⟨E', hE'⟩
        rw [← hE', ContinuousLinearMap.inverse_equiv]
        exact ContinuousLinearMap.ext E'.symm_apply_apply
      have h3 := h1.unique ((hasFDerivAt_const _ _).congr_of_eventuallyEq h2)
      have h4 := DFunLike.congr_fun (DFunLike.congr_fun h3 y) ((Ω p.2).inverse l)
      simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply,
        ContinuousLinearMap.compL_apply, ContinuousLinearMap.flip_apply, e2,
        ContinuousLinearMap.zero_apply] at h4
      exact eq_neg_of_add_eq_zero_right h4
    have D (h k : W) : fderiv ℝ (fun p : W × V => (Ω p.2).inverse.comp (Θ p.1)) p
        (h, (Ω p.2).inverse.comp (Θ p.1) h) k =
        (Ω p.2).inverse (fderiv ℝ Θ p.1 h k) - (Ω p.2).inverse (fderiv ℝ Ω p.2
          ((Ω p.2).inverse (Θ p.1 h)) ((Ω p.2).inverse (Θ p.1 k))) := by
      have h1 := HasFDerivAt.clm_comp (HasFDerivAt.comp p dI hasFDerivAt_snd)
        (HasFDerivAt.comp p dΘ hasFDerivAt_fst)
      have h2 := DFunLike.congr_fun (DFunLike.congr_fun h1.fderiv
        (h, (Ω p.2).inverse.comp (Θ p.1) h)) k
      refine h2.trans ?_
      simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply,
        ContinuousLinearMap.compL_apply, ContinuousLinearMap.flip_apply,
        ContinuousLinearMap.coe_fst', ContinuousLinearMap.coe_snd', Function.comp_apply, dI']
      rw [sub_eq_add_neg]
    rw [D, D, ← sub_eq_zero]
    have q1 := k1 h k
    have q2 := k2 ((Ω p.2).inverse (Θ p.1 h)) ((Ω p.2).inverse (Θ p.1 k))
    rw [e2, e2, ← q1] at q2
    have q3 := congrArg (Ω p.2).inverse q2
    simp only [map_sub] at q3
    rw [sub_sub_sub_comm, q3, sub_self]
  obtain ⟨r, hr, H⟩ := TotalDifferential.exists_uniform_solution hA int
    (inter_mem hN (t2.eventually inv))
  refine ⟨r, hr, ?_⟩
  filter_upwards [H] with p ⟨ψ, h1, h2⟩
  refine ⟨ψ, h1, fun t ht => ⟨(h2 t ht).1.1, (h2 t ht).2, fun h => ?_⟩⟩
  obtain ⟨E, hE⟩ : (Ω (ψ t)).IsInvertible := (h2 t ht).1.2
  rw [← hE, ContinuousLinearMap.inverse_equiv]
  exact E.apply_symm_apply _

end MathlibExt
