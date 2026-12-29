import Mathlib.Analysis.Calculus.ContDiff.Comp
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.LinearAlgebra.Dual.Lemmas
import QOU.Transcendental.MathlibExt.InvariantFrames.Basic
import Mathlib.Topology.Algebra.Module.FiniteDimension
import MathlibExt.SmoothnessOrder

/-!
# The level sets of the invariant functions

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`. Finitely many of the invariant
functions have independent differentials at `u₀` and the same common kernel as all of them. As the
rank is constant, this holds near `u₀`. So the common level set of all invariant functions is a
submanifold near `u₀`, and its tangent spaces are the values of the parallelism on the algebra of
`u₀`.

Archimedean step: T3 `MathlibExt.InvariantFrames.FrameSystem.exists_level`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology Module
open scoped ContDiff

variable {N 𝔞 : Type*} [NormedAddCommGroup N] [NormedSpace ℝ N] [NormedAddCommGroup 𝔞]
  [NormedSpace ℝ 𝔞] [FiniteDimensional ℝ 𝔞]
  {E : N → 𝔞 →L[ℝ] N} {𝓕 : Set N} {I : Set (N → ℝ)}

/-- **The level sets of the invariant functions are submanifolds** with the tangent spaces
`E(u) (stab E I u₀)`. -/
theorem FrameSystem.exists_level [CompleteSpace N] (S : FrameSystem E 𝓕 I) {u₀ : N} (h₀ : u₀ ∈ 𝓕) :
    ∃ p : stab E I u₀ → N, p 0 = u₀ ∧ (∀ᶠ a in 𝓝 0, ContDiffAt ℝ ∞ p a) ∧
      (∀ᶠ a in 𝓝 0, p a ∈ 𝓕 ∧ (∀ φ ∈ I, φ (p a) = φ u₀) ∧
        ∀ h, ∃ ξ ∈ stab E I u₀, fderiv ℝ p a h = E (p a) ξ) ∧
      (∀ h, fderiv ℝ p 0 h = E u₀ h) ∧
      ∀ A ∈ 𝓝 (0 : stab E I u₀), ∀ᶠ u in 𝓝 u₀, (∀ φ ∈ I, φ u = φ u₀) → ∃ a ∈ A, p a = u := by
  set L := stab E I u₀ with hL
  haveI := FiniteDimensional.complete ℝ L
  -- the functions with independent differentials
  let d (u : N) (φ : N → ℝ) : Dual ℝ 𝔞 := ((fderiv ℝ φ u).comp (E u)).toLinearMap
  obtain ⟨b, hb, hspan, hlin⟩ := exists_linearIndependent ℝ (d u₀ '' I)
  have hbf : Finite b := hlin.finite
  haveI := Fintype.ofFinite b
  choose! f hfI hf using fun x : 𝔞 →ₗ[ℝ] ℝ => fun hx : x ∈ d u₀ '' I => hx
  let Φ (u : N) (i : b) : ℝ := f i.1 u
  let T (u : N) : 𝔞 →L[ℝ] (b → ℝ) := (fderiv ℝ Φ u).comp (E u)
  have hI (i : b) : f i.1 ∈ I := hfI _ (hb i.2)
  have hΦs (u : N) (hu : u ∈ 𝓕) : ContDiffAt ℝ ∞ Φ u := contDiffAt_pi.mpr fun i =>
    (S.smooth _ (hI i)).contDiffAt (S.isOpen.mem_nhds hu)
  have hΦ (u : N) (ξ : 𝔞) : fderiv ℝ Φ u (E u ξ) = T u ξ := rfl
  have hTi (u : N) (hu : u ∈ 𝓕) (ξ : 𝔞) (i : b) : T u ξ i = fderiv ℝ (f i.1) u (E u ξ) := by
    have h1 : HasFDerivAt Φ (ContinuousLinearMap.pi fun i => fderiv ℝ (f i.1) u) u :=
      hasFDerivAt_pi.mpr fun i => (((S.smooth _ (hI i)).contDiffAt
        (S.isOpen.mem_nhds hu)).differentiableAt (by simp)).hasFDerivAt
    rw [← hΦ, h1.fderiv]; rfl
  have le (u : N) (hu : u ∈ 𝓕) : stab E I u ≤ LinearMap.ker (T u).toLinearMap := fun ξ hξ =>
    LinearMap.mem_ker.mpr (funext fun i => (hTi u hu ξ i).trans (hξ _ (hI i)))
  have hT0 : LinearMap.ker (T u₀).toLinearMap = L := by
    refine le_antisymm (fun ξ hξ φ hφ => ?_) (le u₀ h₀)
    have h1 : d u₀ φ ∈ Submodule.span ℝ b := hspan ▸ Submodule.subset_span ⟨φ, hφ, rfl⟩
    have h2 : Submodule.span ℝ b ≤ LinearMap.ker (Dual.eval ℝ 𝔞 ξ) := by
      refine Submodule.span_le.mpr fun x hx => ?_
      have h3 := congrFun (LinearMap.mem_ker.mp hξ) ⟨x, hx⟩
      have h4 : d u₀ (f x) = x := hf x (hb hx)
      change x ξ = 0
      rw [← h4]; exact (hTi u₀ h₀ ξ ⟨x, hx⟩).symm.trans h3
    exact h2 h1
  letI : DecidableEq b := (Finite.equivFin b).decidableEq
  have hTs : Function.Surjective (T u₀) := by
    have h1 : LinearIndependent ℝ fun i : b => LinearMap.proj (R := ℝ) i ∘ₗ (T u₀).toLinearMap := by
      convert hlin using 2 with i
      refine Eq.trans (b := d u₀ (f i.1)) (LinearMap.ext fun ξ => hTi u₀ h₀ ξ i) (hf i.1 (hb i.2))
    by_contra hs
    have h2 : LinearMap.range (T u₀).toLinearMap < ⊤ :=
      lt_top_iff_ne_top.mpr fun h => hs (LinearMap.range_eq_top.mp h)
    obtain ⟨g, hg, hg'⟩ := Submodule.exists_le_ker_of_lt_top _ h2
    refine hg (LinearMap.pi_ext' fun i => LinearMap.ext_ring ?_)
    refine Fintype.linearIndependent_iff.mp h1 (fun i => g (Pi.single i 1)) ?_ i
    ext ξ
    have h3 : g (T u₀ ξ) = 0 := hg' ⟨ξ, rfl⟩
    rw [LinearMap.zero_apply, ← h3, ← Finset.univ_sum_single (T u₀ ξ)]
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    have h4 : (Pi.single j (T u₀ ξ j) : b → ℝ) =
        T u₀ ξ j • (Pi.single j 1 : b → ℝ) := by
      ext k
      by_cases h : k = j
      · subst h; simp
      · simp [Pi.single_eq_of_ne h]
    rw [h4, map_smul, smul_eq_mul, smul_eq_mul, mul_comm]
    rfl
  -- near `u₀` the functions have the same common kernel as all invariant functions
  have hTc : ContinuousAt T u₀ := by
    have h1 : ContDiffAt ℝ ∞ T u₀ := ((hΦs u₀ h₀).fderiv_right (m := ∞) (by simp)).clm_comp
      (S.frame.contDiffAt (S.isOpen.mem_nhds h₀))
    exact h1.continuousAt
  have hker : ∀ᶠ u in 𝓝 u₀, LinearMap.ker (T u).toLinearMap = stab E I u := by
    obtain ⟨R, hR⟩ := (T u₀).toLinearMap.exists_rightInverse_of_surjective
      (LinearMap.range_eq_top.mpr hTs)
    have h1 : ContinuousAt (fun u => (T u).comp R.toContinuousLinearMap) u₀ :=
      (ContinuousLinearMap.compL ℝ (b → ℝ) 𝔞 (b → ℝ)).flip R.toContinuousLinearMap
        |>.continuous.continuousAt.comp hTc
    have h2 : (T u₀).comp R.toContinuousLinearMap =
        (ContinuousLinearEquiv.refl ℝ (b → ℝ) : (b → ℝ) →L[ℝ] (b → ℝ)) :=
      ContinuousLinearMap.ext fun x => LinearMap.congr_fun hR x
    have h3 := h1.eventually (h2 ▸ (ContinuousLinearEquiv.refl ℝ (b → ℝ)).nhds)
    filter_upwards [h3, S.isOpen.mem_nhds h₀] with u ⟨e, he⟩ hu
    have h4 : Function.Surjective (T u) := fun y => ⟨R (e.symm y), by
      have := DFunLike.congr_fun he (e.symm y)
      exact this.symm.trans (e.apply_symm_apply y)⟩
    refine (Submodule.eq_of_le_of_finrank_eq (le u hu) ?_).symm
    have r1 := LinearMap.finrank_range_add_finrank_ker (T u).toLinearMap
    have r2 := LinearMap.finrank_range_add_finrank_ker (T u₀).toLinearMap
    rw [(LinearMap.range_eq_top (f := (T u).toLinearMap)).mpr h4] at r1
    rw [(LinearMap.range_eq_top (f := (T u₀).toLinearMap)).mpr hTs, hT0] at r2
    have r3 : finrank ℝ (stab E I u) = finrank ℝ L := S.rank u hu u₀ h₀
    rw [r3]
    omega
  -- the chart
  obtain ⟨e₀, he₀⟩ := S.inv u₀ h₀
  obtain ⟨P₀, hP₀⟩ := L.subtype.exists_leftInverse_of_injective L.ker_subtype
  let P : 𝔞 →L[ℝ] L := P₀.toContinuousLinearMap
  have hP (ξ : L) : P ξ = ξ := LinearMap.congr_fun hP₀ ξ
  let Q (u : N) : L × (b → ℝ) := (P (e₀.symm (u - u₀)), Φ u)
  have hQs (u : N) (hu : u ∈ 𝓕) : ContDiffAt ℝ ∞ Q u :=
    ((P.comp (e₀.symm : N →L[ℝ] 𝔞)).contDiff.contDiffAt.comp u
      (contDiffAt_id.sub contDiffAt_const)).prodMk (hΦs u hu)
  have hQd (u : N) (hu : u ∈ 𝓕) : fderiv ℝ Q u =
      (P.comp (e₀.symm : N →L[ℝ] 𝔞)).prod (fderiv ℝ Φ u) := by
    refine HasFDerivAt.fderiv (HasFDerivAt.prodMk ?_
      ((hΦs u hu).differentiableAt (by simp)).hasFDerivAt)
    exact ((P.comp (e₀.symm : N →L[ℝ] 𝔞)).hasFDerivAt.comp u ((hasFDerivAt_id u).sub_const u₀))
  let R : 𝔞 →ₗ[ℝ] L × (b → ℝ) := P.toLinearMap.prod (T u₀).toLinearMap
  have hRi : Function.Injective R := by
    refine (injective_iff_map_eq_zero R).mpr fun ξ hξ => ?_
    have h1 : T u₀ ξ = 0 := congrArg Prod.snd hξ
    have h2 : P ξ = 0 := congrArg Prod.fst hξ
    have h3 : ξ ∈ L := hT0 ▸ LinearMap.mem_ker.mpr h1
    have h4 := hP ⟨ξ, h3⟩
    exact congrArg Subtype.val (h4.symm.trans h2)
  have hdim : finrank ℝ 𝔞 = finrank ℝ (L × (b → ℝ)) := by
    have r2 := LinearMap.finrank_range_add_finrank_ker (T u₀).toLinearMap
    rw [(LinearMap.range_eq_top (f := (T u₀).toLinearMap)).mpr hTs, hT0, finrank_top] at r2
    rw [finrank_prod, ← r2, add_comm]
  let Re : 𝔞 ≃L[ℝ] L × (b → ℝ) :=
    (LinearEquiv.ofInjectiveOfFinrankEq R hRi hdim).toContinuousLinearEquiv
  let De : N ≃L[ℝ] L × (b → ℝ) := e₀.symm.trans Re
  have hDe : fderiv ℝ Q u₀ = De := by
    rw [hQd u₀ h₀]
    refine ContinuousLinearMap.ext fun v => ?_
    obtain ⟨ξ, rfl⟩ := e₀.surjective v
    refine Prod.ext ?_ ?_
    · change P (e₀.symm (e₀ ξ)) = (R (e₀.symm (e₀ ξ))).1
      rfl
    · change fderiv ℝ Φ u₀ (e₀ ξ) = T u₀ (e₀.symm (e₀ ξ))
      rw [e₀.symm_apply_apply, ← hΦ u₀, ← he₀]; rfl
  have hstrict : HasStrictFDerivAt Q (De : N →L[ℝ] L × (b → ℝ)) u₀ :=
    hDe ▸ (hQs u₀ h₀).hasStrictFDerivAt (by simp)
  let H := hstrict.toOpenPartialHomeomorph Q
  have hH : (H : N → L × (b → ℝ)) = Q := hstrict.toOpenPartialHomeomorph_coe
  have hu₀ : u₀ ∈ H.source := hstrict.mem_toOpenPartialHomeomorph_source
  have hQ0 : Q u₀ = (0, Φ u₀) := by simp [Q]
  have ht₀ : ((0, Φ u₀) : L × (b → ℝ)) ∈ H.target := by
    rw [← hQ0, ← hH]; exact H.map_source hu₀
  let p (a : L) : N := H.symm (a, Φ u₀)
  have hp0 : p 0 = u₀ := by
    change H.symm (0, Φ u₀) = u₀
    rw [← hQ0, ← hH]; exact H.left_inv hu₀
  have ca : Tendsto (fun a : L => (a, Φ u₀)) (𝓝 0) (𝓝 (0, Φ u₀)) :=
    (Continuous.prodMk_left (Φ u₀)).tendsto 0
  have hpc : Tendsto p (𝓝 0) (𝓝 u₀) := by
    have := (H.symm.continuousAt ht₀).tendsto.comp ca
    change Tendsto p (𝓝 0) (𝓝 (p 0)) at this
    rwa [hp0] at this
  have good : ∀ᶠ u in 𝓝 u₀, (fderiv ℝ Q u).IsInvertible := by
    refine (((hQs u₀ h₀).fderiv_right (m := ∞) (by simp)).continuousAt).eventually ?_
    rw [hDe]; exact De.nhds
  have tgt : ∀ᶠ a : L in 𝓝 0, ((a, Φ u₀) : L × (b → ℝ)) ∈ H.target :=
    ca.eventually (H.open_target.mem_nhds ht₀)
  have hps : ∀ᶠ a in 𝓝 0, ContDiffAt ℝ ∞ p a := by
    filter_upwards [tgt, hpc.eventually good, hpc.eventually (S.isOpen.mem_nhds h₀)]
      with a k1 ⟨e, he⟩ k3
    have h1 : HasFDerivAt H (e : N →L[ℝ] L × (b → ℝ)) (H.symm (a, Φ u₀)) := by
      rw [hH, he]; exact ((hQs _ k3).differentiableAt (by simp)).hasFDerivAt
    have h2 : ContDiffAt ℝ ∞ H.symm (a, Φ u₀) :=
      H.contDiffAt_symm k1 h1 (by rw [hH]; exact hQs _ k3)
    exact h2.comp a (contDiffAt_id.prodMk contDiffAt_const)
  have hQp : ∀ᶠ a in 𝓝 0, Q (p a) = (a, Φ u₀) := by
    filter_upwards [tgt] with a k1
    rw [← hH]; exact H.right_inv k1
  -- the derivative lies in the algebra of the point
  have tan : ∀ᶠ a in 𝓝 0, ∀ h, ∃ ξ ∈ stab E I (p a), fderiv ℝ p a h = E (p a) ξ := by
    filter_upwards [hQp.eventually_nhds, hps, hpc.eventually hker,
      hpc.eventually (S.isOpen.mem_nhds h₀)] with a k1 k2 k3 k4 h
    obtain ⟨e, he⟩ := S.inv _ k4
    refine ⟨e.symm (fderiv ℝ p a h), ?_, ?_⟩
    · rw [← k3, LinearMap.mem_ker]
      change T (p a) _ = 0
      rw [← hΦ, ← he]
      change fderiv ℝ Φ (p a) (e (e.symm _)) = 0
      rw [e.apply_symm_apply]
      have h1 : HasFDerivAt (fun a => Φ (p a)) ((fderiv ℝ Φ (p a)).comp (fderiv ℝ p a)) a :=
        ((hΦs _ k4).differentiableAt (by simp)).hasFDerivAt.comp a
          (k2.differentiableAt (by simp)).hasFDerivAt
      have h2 := h1.unique ((hasFDerivAt_const (Φ u₀) a).congr_of_eventuallyEq
        (k1.mono fun a h => congrArg Prod.snd h))
      exact DFunLike.congr_fun h2 h
    · rw [← he]; exact (e.apply_symm_apply _).symm
  have lev : ∀ᶠ a in 𝓝 0, ∀ φ ∈ I, φ (p a) = φ u₀ := by
    obtain ⟨r, hr, hB⟩ := Metric.eventually_nhds_iff_ball.mp
      ((tan.and hps).and (hpc.eventually (S.isOpen.mem_nhds h₀)))
    filter_upwards [Metric.ball_mem_nhds 0 hr] with a ha φ hφ
    have h1 (x) (hx : x ∈ Metric.ball (0 : L) r) : HasFDerivAt (fun a => φ (p a))
        (0 : L →L[ℝ] ℝ) x := by
      have h2 := (((S.smooth φ hφ).contDiffAt (S.isOpen.mem_nhds (hB x hx).2)).differentiableAt
        (by simp)).hasFDerivAt.comp x ((hB x hx).1.2.differentiableAt (by simp)).hasFDerivAt
      convert h2 using 1
      try rfl
      refine ContinuousLinearMap.ext fun h => ?_
      obtain ⟨ξ, h3, h4⟩ := (hB x hx).1.1 h
      rw [ContinuousLinearMap.comp_apply, h4]
      exact (h3 φ hφ).symm
    have h2 := (convex_ball (0 : L) r).is_const_of_fderivWithin_eq_zero (𝕜 := ℝ)
      (fun x hx => (h1 x hx).differentiableAt.differentiableWithinAt)
      (fun x hx => (h1 x hx).hasFDerivWithinAt.fderivWithin
        (Metric.isOpen_ball.uniqueDiffWithinAt hx)) ha (Metric.mem_ball_self hr)
    change φ (p a) = φ (p 0) at h2
    rwa [hp0] at h2
  refine ⟨p, hp0, hps, ?_, fun h => ?_, fun A hA => ?_⟩
  · filter_upwards [hpc.eventually (S.isOpen.mem_nhds h₀), lev, tan] with a k1 k2 k3
    have k4 : stab E I (p a) = L := S.stab_eq k2
    rw [k4] at k3
    exact ⟨k1, k2, k3⟩
  · obtain ⟨ξ, h1, h2⟩ := tan.self_of_nhds h
    have dp := (hps.self_of_nhds.differentiableAt (by simp)).hasFDerivAt
    have dQ : HasFDerivAt Q (fderiv ℝ Q (p 0)) (p 0) := by
      rw [hp0]; exact ((hQs u₀ h₀).differentiableAt (by simp)).hasFDerivAt
    have h3 := (dQ.comp 0 dp).unique (((hasFDerivAt_id (0 : L)).prodMk
      (hasFDerivAt_const (Φ u₀) 0)).congr_of_eventuallyEq hQp)
    have h4 := congrArg Prod.fst (DFunLike.congr_fun h3 h)
    rw [hp0] at h1 h2 h4
    rw [hQd u₀ h₀] at h4
    change P (e₀.symm (fderiv ℝ p 0 h)) = h at h4
    rw [h2, ← he₀] at h4
    change P (e₀.symm (e₀ ξ)) = h at h4
    rw [e₀.symm_apply_apply] at h4
    rw [h2, ← h4]
    exact congrArg (E u₀) (congrArg Subtype.val (hP ⟨ξ, h1⟩)).symm
  · have h1 : Tendsto (fun u => (Q u).1) (𝓝 u₀) (𝓝 0) := by
      have := (continuous_fst.continuousAt.comp (hQs u₀ h₀).continuousAt).tendsto
      change Tendsto (fun u => (Q u).1) (𝓝 u₀) (𝓝 (Q u₀).1) at this
      rwa [hQ0] at this
    filter_upwards [H.open_source.mem_nhds hu₀, h1.eventually hA] with u k1 k2 k3
    refine ⟨(Q u).1, k2, ?_⟩
    have h2 : Q u = ((Q u).1, Φ u₀) := Prod.ext rfl (funext fun i => k3 _ (hI i))
    change H.symm ((Q u).1, Φ u₀) = u
    rw [← h2, ← hH]; exact H.left_inv k1

end MathlibExt.InvariantFrames
