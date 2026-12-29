import QOU.Transcendental.MathlibExt.InvariantFrames.FderivComp
import QOU.Transcendental.MathlibExt.InvariantFrames.Level
import QOU.Transcendental.MathlibExt.InvariantFrames.PullBack
import QOU.Transcendental.MathlibExt.MaurerCartanMap
import QOU.Transcendental.MathlibExt.TotalDifferential.Smooth

/-!
# Maps to the frames with a given form

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`. A form `Θ` on `W` with values in
the algebra of `u₀` that satisfies the structure equation of `u₀` comes from a map to the common
level set of the invariant functions. The size of the domain does not depend on the initial value.

Archimedean step: T3 `MathlibExt.InvariantFrames.FrameSystem.exists_map`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology Module Metric
open scoped ContDiff

variable {N 𝔞 W : Type*} [NormedAddCommGroup N] [NormedSpace ℝ N] [NormedAddCommGroup 𝔞]
  [NormedSpace ℝ 𝔞] [FiniteDimensional ℝ 𝔞] [NormedAddCommGroup W] [NormedSpace ℝ W]
  {E : N → 𝔞 →L[ℝ] N} {𝓕 : Set N} {I : Set (N → ℝ)}

/-- **Maps to the frames with a given form.** -/
theorem FrameSystem.exists_map [CompleteSpace N] (S : FrameSystem E 𝓕 I) {u₀ : N} (h₀ : u₀ ∈ 𝓕)
    {Θ : W → W →L[ℝ] 𝔞} {a₀ : W} (hΘ : ∀ᶠ a in 𝓝 a₀, ContDiffAt ℝ ∞ Θ a)
    (hΘL : ∀ᶠ a in 𝓝 a₀, ∀ h, Θ a h ∈ stab E I u₀)
    (mc : ∀ᶠ a in 𝓝 a₀, ∀ h k, fderiv ℝ Θ a h k - fderiv ℝ Θ a k h =
      -structureFn E u₀ (Θ a h) (Θ a k)) {A : Set N} (hA : A ∈ 𝓝 u₀) :
    ∃ r > 0, ∀ᶠ p in 𝓝 (a₀, u₀), (∀ φ ∈ I, φ p.2 = φ u₀) → ∃ ψ : W → N, ψ p.1 = p.2 ∧
      ∀ t ∈ ball a₀ r, ψ t ∈ A ∧ ψ t ∈ 𝓕 ∧ (∀ φ ∈ I, φ (ψ t) = φ u₀) ∧ ContDiffAt ℝ ∞ ψ t ∧
        HasFDerivAt ψ ((E (ψ t)).comp (Θ t)) t := by
  have lev := S.exists_level h₀
  generalize stab E I u₀ = L at lev hΘL
  obtain ⟨p, p0, ps, pl, pd, pn⟩ := lev
  haveI := FiniteDimensional.complete ℝ L
  haveI := FiniteDimensional.complete ℝ 𝔞
  obtain ⟨P₀, hP₀⟩ := L.subtype.exists_leftInverse_of_injective L.ker_subtype
  let P : 𝔞 →L[ℝ] L := P₀.toContinuousLinearMap
  have hP {ξ : 𝔞} (h : ξ ∈ L) : (P ξ : 𝔞) = ξ :=
    congrArg Subtype.val (LinearMap.congr_fun hP₀ ⟨ξ, h⟩)
  have iv {u : N} (hu : u ∈ 𝓕) (v : 𝔞) : (E u).inverse (E u v) = v := by
    obtain ⟨e, he⟩ := S.inv u hu
    rw [← he, ContinuousLinearMap.inverse_equiv]; exact e.symm_apply_apply v
  have pc : Tendsto p (𝓝 0) (𝓝 u₀) := by
    have := ps.self_of_nhds.continuousAt.tendsto
    rwa [p0] at this
  -- the form of the level set
  let Ω₀ (x : L) : L →L[ℝ] 𝔞 := (E (p x)).inverse.comp (fderiv ℝ p x)
  have Ω₀s : ∀ᶠ x in 𝓝 0, ContDiffAt ℝ ∞ Ω₀ x := by
    filter_upwards [ps, pl] with x k1 k2
    obtain ⟨e, he⟩ := S.inv _ k2.1
    have h1 : ContDiffAt ℝ ∞ ContinuousLinearMap.inverse (E (p x)) := he ▸ contDiffAt_map_inverse e
    exact (h1.comp x ((S.frame.contDiffAt (S.isOpen.mem_nhds k2.1)).comp x k1)).clm_comp
      (ContDiffAt.fderiv_right (m := ∞) k1 (by simp))
  have Ω₀L : ∀ᶠ x in 𝓝 0, ∀ h, Ω₀ x h ∈ L ∧ fderiv ℝ p x h = E (p x) (Ω₀ x h) := by
    filter_upwards [pl] with x k2 h
    obtain ⟨ξ, h1, h2⟩ := k2.2.2 h
    have h3 : Ω₀ x h = ξ := by
      change (E (p x)).inverse (fderiv ℝ p x h) = ξ
      rw [h2, iv k2.1]
    rw [h3]; exact ⟨h1, h2⟩
  have cst {u : N} (hu : ∀ φ ∈ I, φ u = φ u₀) (ξ η : 𝔞) :
      structureFn E u ξ η = structureFn E u₀ ξ η := by
    refine sub_eq_zero.mp ((Module.forall_dual_apply_eq_zero_iff ℝ _).mp fun l => ?_)
    rw [map_sub, sub_eq_zero]
    exact hu _ (S.bracket l.toContinuousLinearMap ξ η)
  let Ω (x : L) : L →L[ℝ] L := P.comp (Ω₀ x)
  let Θ' (a : W) : W →L[ℝ] L := P.comp (Θ a)
  have mcΩ : ∀ᶠ x in 𝓝 0, ∀ h k, fderiv ℝ Ω x h k - fderiv ℝ Ω x k h =
      -P (structureFn E u₀ (Ω x h) (Ω x k)) := by
    filter_upwards [ps.eventually_nhds, Ω₀L.eventually_nhds, Ω₀s, pl] with x k1 k2 k3 k4 h k
    have h1 := structure_equation (E := E) (q := p) (Θ := Ω₀) (a := x) (by
        filter_upwards [k1, k2] with y j1 j2
        refine (ContDiffAt.differentiableAt j1 (by simp)).hasFDerivAt.congr_fderiv ?_
        exact ContinuousLinearMap.ext fun h => (j2 h).2)
      ((S.frame.contDiffAt (S.isOpen.mem_nhds k4.1)).differentiableAt (by simp))
      (ContDiffAt.differentiableAt k3 (by simp)) (S.inv _ k4.1) h k
    rw [fderiv_clm_comp_const P (ContDiffAt.differentiableAt k3 (by simp)),
      fderiv_clm_comp_const P (ContDiffAt.differentiableAt k3 (by simp)), ← map_sub, h1,
      map_neg, cst k4.2.1]
    congr 3
    · exact (hP (k2.self_of_nhds h).1).symm
    · exact (hP (k2.self_of_nhds k).1).symm
  have mcΘ : ∀ᶠ a in 𝓝 a₀, ∀ h k, fderiv ℝ Θ' a h k - fderiv ℝ Θ' a k h =
      -P (structureFn E u₀ (Θ' a h) (Θ' a k)) := by
    filter_upwards [mc, hΘL, hΘ] with a k1 k2 k3 h k
    rw [fderiv_clm_comp_const P (ContDiffAt.differentiableAt k3 (by simp)),
      fderiv_clm_comp_const P (ContDiffAt.differentiableAt k3 (by simp)), ← map_sub, k1,
      map_neg]
    congr 3
    · exact (hP (k2 h)).symm
    · exact (hP (k2 k)).symm
  have Ω0 : Ω 0 = (ContinuousLinearEquiv.refl ℝ L : L →L[ℝ] L) := by
    refine ContinuousLinearMap.ext fun h => Subtype.ext ?_
    change (P ((E (p 0)).inverse (fderiv ℝ p 0 h)) : 𝔞) = h
    rw [pd, p0, iv h₀, hP h.2]
  obtain ⟨r₁, hr₁, H⟩ := exists_maurerCartan_map (Θ := Θ') (Ω := Ω) (a := a₀) (b := 0)
    ((contDiffAt_const.clm_comp hΘ.self_of_nhds).of_le two_le_infty)
    ((contDiffAt_const.clm_comp Ω₀s.self_of_nhds).of_le two_le_infty) ⟨_, Ω0.symm⟩
    (B := fun ξ η => P (structureFn E u₀ ξ η)) mcΘ mcΩ
    (((continuous_snd.tendsto (a₀, (0 : L))).eventually
      ((ps.and (pl.and Ω₀L)).and (pc.eventually hA))))
  obtain ⟨r₂, hr₂, hB⟩ := Metric.eventually_nhds_iff_ball.mp (hΘL.and hΘ)
  refine ⟨min r₁ r₂, lt_min hr₁ hr₂, ?_⟩
  obtain ⟨A₁, hA₁, A₂, hA₂, H⟩ := eventually_prod_iff.mp (nhds_prod_eq (X := W) (Y := L) ▸ H)
  rw [nhds_prod_eq]
  refine eventually_prod_iff.mpr ⟨A₁, hA₁, _, pn _ hA₂, fun {a} ha {u} hu hI => ?_⟩
  obtain ⟨x, hx, rfl⟩ := hu hI
  obtain ⟨ψ, h1, h2⟩ := H ha hx
  have main (t) (ht : t ∈ ball a₀ (min r₁ r₂)) : p (ψ t) ∈ A ∧ p (ψ t) ∈ 𝓕 ∧
      (∀ φ ∈ I, φ (p (ψ t)) = φ u₀) ∧
        HasFDerivAt (fun t => p (ψ t)) ((E (p (ψ t))).comp (Θ t)) t := by
    obtain ⟨⟨⟨k1, k2, k3⟩, k4⟩, k5, k6⟩ := h2 t (ball_subset_ball (min_le_left _ _) ht)
    have k7 := hB t (ball_subset_ball (min_le_right _ _) ht)
    refine ⟨k4, k2.1, k2.2.1, ?_⟩
    refine ((ContDiffAt.differentiableAt k1 (by simp)).hasFDerivAt.comp t k5).congr_fderiv ?_
    refine ContinuousLinearMap.ext fun h => ?_
    change fderiv ℝ p (ψ t) ((Ω (ψ t)).inverse (Θ' t h)) = E (p (ψ t)) (Θ t h)
    rw [(k3 _).2]
    congr 1
    have h3 := congrArg Subtype.val (k6 h)
    change ((P (Ω₀ (ψ t) _) : L) : 𝔞) = P (Θ t h) at h3
    rwa [hP (k3 _).1, hP (k7.1 h)] at h3
  refine ⟨fun t => p (ψ t), congrArg p h1, fun t ht => ?_⟩
  obtain ⟨k1, k2, k3, k4⟩ := main t ht
  refine ⟨k1, k2, k3, ?_, k4⟩
  refine TotalDifferential.contDiffAt_solution (A := fun q : W × N => (E q.2).comp (Θ q.1)) ?_ ?_
  · exact ((S.frame.contDiffAt (S.isOpen.mem_nhds k2)).comp (t, p (ψ t)) contDiffAt_snd).clm_comp
      ((hB t (ball_subset_ball (min_le_right _ _) ht)).2.comp (t, p (ψ t)) contDiffAt_fst)
  · filter_upwards [isOpen_ball.mem_nhds ht] with s hs using (main s hs).2.2.2

end MathlibExt.InvariantFrames
