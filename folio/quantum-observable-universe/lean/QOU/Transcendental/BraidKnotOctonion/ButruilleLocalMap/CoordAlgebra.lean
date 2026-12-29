import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ActionAlgebra
import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ContDiffAtClmOfApply

/-!
# The Lie algebra of a transitive group, in coordinates

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.exists_coord_algebra`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter NormedSpace MathlibExt.InvariantFrames

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- **The Lie algebra of a transitive group, in coordinates.** In the coordinates `T` of the tangent
space, the element `A` of the group moves the base point to `F A` with the differential `L A`. The
derivatives `f a` and `l a` of `F` and `L` at `1` in the direction `a ∈ 𝔤` give the map of `𝔤` to
the algebra of infinitesimal automorphisms: its first component is `f a`, and it is zero only if
`f a` and `l a` are zero. -/
theorem ChartedAction.exists_coord_algebra {G M : Type} [Group G] [TopologicalSpace M]
    [MulAction G M] {C : ChartedAction G M} {S : NKStructure C.Space}
    (hS : ∀ g : G, IsNKMap S S fun x : C.Space => g • x)
    {Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6} (geo : Geometry (chartAt E6 C.base).target
      (metricAt S C.base) (endoAt S C.base) Γ)
    {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] [FiniteDimensional ℝ 𝔸]
    (𝔤 : LieSubalgebra ℝ 𝔸) (ρ : G →* 𝔸) (ex : ∀ a ∈ 𝔤, ∃ g, ρ g = exp a)
    {K : Type*} [NormedAddCommGroup K] [NormedSpace ℝ K] (T : E6 ≃L[ℝ] K)
    {F : 𝔸 → K} {L : 𝔸 → K →ₗ[ℝ] K} (hF : ContDiffAt ℝ 1 F 1)
    (hL : ∀ w, ContDiffAt ℝ 1 (fun A => L A w) 1) (F1 : F 1 = 0) (L1 : ∀ w, L 1 w = w)
    (near : ∀ᶠ A in 𝓝 (1 : 𝔸), ∀ g, ρ g = A → g • C.o ∈ C.φ.source ∧
      T (C.move g 0) = F A ∧ ∀ v, T (fderiv ℝ (C.move g) 0 v) = L A (T v))
    {f : 𝔤 → K} {l : 𝔤 → K → K}
    (hf : ∀ a : 𝔤, HasDerivAt (fun t : ℝ => F (1 + t • (a : 𝔸))) (f a) 0)
    (hl : ∀ (a : 𝔤) w, HasDerivAt (fun t : ℝ => L (1 + t • (a : 𝔸)) w) (l a w) 0) :
    ∃ j : 𝔤 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6), IsAlgebraMap S C.base Γ j ∧
      (∀ a, T (j a).1 = f a) ∧ ∀ a, j a = 0 → f a = 0 ∧ ∀ w, l a w = 0 := by
  let Λ (A : 𝔸) : E6 →L[ℝ] E6 := LinearMap.toContinuousLinearMap
    (T.symm.toLinearEquiv.toLinearMap ∘ₗ L A ∘ₗ T.toLinearEquiv.toLinearMap)
  have hΛ (A : 𝔸) (v : E6) : Λ A v = T.symm (L A (T v)) := rfl
  let Φ (A : 𝔸) : E6 × (E6 →L[ℝ] E6) := (T.symm (F A), Λ A)
  have s1 : ContDiffAt ℝ 1 (fun A => T.symm (F A)) 1 :=
    T.symm.contDiff.contDiffAt.comp (1 : 𝔸) hF
  have s2 (v : E6) : ContDiffAt ℝ 1 (fun A => Λ A v) 1 :=
    T.symm.contDiff.contDiffAt.comp (1 : 𝔸) (hL (T v))
  have s3 : ContDiffAt ℝ 1 Λ 1 := contDiffAt_clm_of_apply s2
  have d1 := s1.differentiableAt one_ne_zero
  have d2 := s3.differentiableAt one_ne_zero
  have hΦ : DifferentiableAt ℝ Φ 1 := d1.prodMk d2
  have line (a : 𝔸) : HasDerivAt (fun t : ℝ => 1 + t • a) a 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const a).const_add 1
  have e0 (a : 𝔸) : 1 + (0 : ℝ) • a = 1 := by rw [zero_smul, add_zero]
  have dF (a : 𝔤) : (fderiv ℝ Φ 1 a).1 = T.symm (f a) := by
    have h1 : HasFDerivAt (fun A => T.symm (F A)) (fderiv ℝ (fun A => T.symm (F A)) 1)
        (1 + (0 : ℝ) • (a : 𝔸)) := by rw [e0]; exact d1.hasFDerivAt
    have h2 := h1.comp_hasDerivAt (0 : ℝ) (line a)
    have h3 := T.symm.hasFDerivAt.comp_hasDerivAt (0 : ℝ) (hf a)
    rw [show fderiv ℝ Φ 1 = _ from d1.fderiv_prodMk d2]
    exact h2.unique h3
  have dL (a : 𝔤) (v : E6) : (fderiv ℝ Φ 1 a).2 v = T.symm (l a (T v)) := by
    have h0 : HasFDerivAt (fun A => Λ A v) ((fderiv ℝ Λ 1).flip v) (1 + (0 : ℝ) • (a : 𝔸)) := by
      rw [e0]
      have := d2.hasFDerivAt.clm_apply (hasFDerivAt_const v (1 : 𝔸))
      refine this.congr_fderiv ?_
      ext b
      simp
    have h2 := h0.comp_hasDerivAt (0 : ℝ) (line a)
    have h3 := T.symm.hasFDerivAt.comp_hasDerivAt (0 : ℝ) (hl a (T v))
    rw [show fderiv ℝ Φ 1 = _ from d1.fderiv_prodMk d2]
    exact h2.unique h3
  obtain ⟨j, h1, h2⟩ := exists_action_algebra hS geo 𝔤 ρ ex hΦ
    (Prod.ext (by change T.symm (F 1) = 0; rw [F1, map_zero]) (ContinuousLinearMap.ext fun v => by
      change T.symm (L 1 (T v)) = v
      rw [L1, T.symm_apply_apply])) (near.mono fun A hA g hg => by
      obtain ⟨k1, k2, k3⟩ := hA g hg
      refine ⟨k1, Prod.ext ?_ (ContinuousLinearMap.ext fun v => ?_)⟩
      · change T.symm (F A) = _
        rw [← k2, T.symm_apply_apply]
      · change T.symm (L A (T v)) = _
        rw [← k3, T.symm_apply_apply])
  refine ⟨j, h1, fun a => ?_, fun a ha => ?_⟩
  · have h3 : (frameField Γ (chartAt E6 C.base C.base, ContinuousLinearMap.id ℝ E6) (j a)).1 =
        (fderiv ℝ Φ 1 a).1 := congrArg Prod.fst (h2 a)
    change (j a).1 = _ at h3
    rw [h3, dF, T.apply_symm_apply]
  · have h3 := h2 a
    rw [ha, map_zero] at h3
    refine ⟨T.symm.map_eq_zero_iff.mp ?_, fun w => T.symm.map_eq_zero_iff.mp ?_⟩
    · rw [← dF, ← h3]; rfl
    · have h4 := dL a (T.symm w)
      rw [T.apply_symm_apply] at h4
      rw [← h4, ← h3]; rfl

end QOU.Eightfold.ButruilleNK
