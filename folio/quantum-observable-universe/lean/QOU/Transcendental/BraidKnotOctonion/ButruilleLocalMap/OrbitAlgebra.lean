import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ChartHom
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.OfPairs
import QOU.Transcendental.MathlibExt.InvariantFrames.GroupOrbit

/-!
# The Lie algebra of a group of automorphisms

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.exists_orbit_algebra`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter NormedSpace MathlibExt.InvariantFrames

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- The value and the differential of a map at the point `x`, in the chart at `x`. -/
noncomputable def frameOf {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] (x : M)
    (φ : M → M) : E6 × (E6 →L[ℝ] E6) :=
  (chartAt E6 x (φ x), fderiv ℝ (inChart x x φ) (chartAt E6 x x))

/-- **The Lie algebra of a group of automorphisms.** Let `R A φ` say that the automorphism `φ` is
given by the element `A` of an algebra, and let `𝔤` be a Lie algebra with `exp 𝔤` in the group. If
near `1` the map `Φ` gives the frame of `φ` as a function of `A`, then `𝔤` maps to the algebra of
infinitesimal automorphisms, by the differential of `Φ`. -/
theorem exists_orbit_algebra {M : Type} [TopologicalSpace M] [ChartedSpace E6 M]
    [IsManifold 𝓘(ℝ, E6) ∞ M] {S : NKStructure M} {x : M} {Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G : Geometry (chartAt E6 x).target (metricAt S x) (endoAt S x) Γ)
    {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] [FiniteDimensional ℝ 𝔸]
    (𝔤 : LieSubalgebra ℝ 𝔸) {R : 𝔸 → (M → M) → Prop}
    (aut : ∀ A φ, R A φ → IsNKMap S S φ)
    (mul : ∀ A B φ ψ, R A φ → R B ψ → R (A * B) (φ ∘ ψ))
    (ex : ∀ a ∈ 𝔤, ∃ φ, R (exp a) φ)
    {Φ : 𝔸 → E6 × (E6 →L[ℝ] E6)} (hΦ : DifferentiableAt ℝ Φ 1)
    (Φ1 : Φ 1 = (chartAt E6 x x, ContinuousLinearMap.id ℝ E6))
    (near : ∀ᶠ A in 𝓝 (1 : 𝔸), ∀ φ, R A φ →
      φ x ∈ (chartAt E6 x).source ∧ Φ A = frameOf x φ) :
    ∃ j : 𝔤 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6), IsAlgebraMap S x Γ j ∧
      ∀ a : 𝔤, frameField Γ (chartAt E6 x x, ContinuousLinearMap.id ℝ E6) (j a) =
        fderiv ℝ Φ 1 a := by
  haveI := FiniteDimensional.complete ℝ 𝔸
  letI : NormedAlgebra ℚ 𝔸 := NormedAlgebra.restrictScalars ℚ ℝ 𝔸
  let v : 𝔤 →L[ℝ] 𝔸 := LinearMap.toContinuousLinearMap 𝔤.toSubmodule.subtype
  have hx := mem_chart_target E6 x
  have cexp : Continuous (exp : 𝔸 → 𝔸) := exp_continuous
  have c0 : Tendsto (fun a : 𝔤 => exp (v a)) (𝓝 0) (𝓝 1) := by
    have : ContinuousAt (fun a : 𝔤 => exp (v a)) 0 := (cexp.comp v.continuous).continuousAt
    simpa only [ContinuousAt, map_zero, exp_zero] using this
  obtain ⟨j, h1, h2, h3⟩ := G.exists_orbit_map
    (u₀ := (chartAt E6 x x, ContinuousLinearMap.id ℝ E6))
    ⟨hx, ContinuousLinearEquiv.refl ℝ E6, rfl⟩ v Subtype.val_injective
    (fun a b => ⟨⁅a, b⁆, rfl⟩) hΦ Φ1 (by
      filter_upwards [c0.eventually near.eventually_nhds] with a ha
      obtain ⟨φ, hφ⟩ := ex (v a) a.2
      obtain ⟨φ', hφ'⟩ := ex (-v a) (𝔤.neg_mem a.2)
      obtain ⟨k1, k2⟩ := ha.self_of_nhds φ hφ
      have aφ := aut _ _ hφ
      have loc : IsLocalAut (chartAt E6 x).target (metricAt S x) (endoAt S x) (inChart x x φ)
          (chartAt E6 x x) :=
        ((isNKHomothetyNear_iff.mpr aφ _).in_chart (mem_chart_source E6 x) k1).mono fun u h4 => by
          obtain ⟨k1, k2, k3, k4, k5, -⟩ := h4
          exact ⟨k1, (chartAt E6 x).map_source k2, k3, fun v w => (k4 v w).trans (one_mul _),
            fun v => (k5 v).trans (one_smul _ _)⟩
      refine ⟨inChart x x φ, loc, ?_⟩
      have m1 : exp (v a) * exp (-v a) = 1 := by
        rw [← exp_add_of_commute (Commute.refl (v a)).neg_right, add_neg_cancel, exp_zero]
      have m2 : exp (-v a) * exp (v a) = 1 := by
        rw [← exp_add_of_commute (Commute.refl (v a)).neg_left, neg_add_cancel, exp_zero]
      have c1 : Tendsto (fun b : 𝔤 => exp (v b)) (𝓝 a) (𝓝 (exp (v a))) :=
        (cexp.comp v.continuous).continuousAt
      have c2 : Tendsto (fun b : 𝔤 => exp (-v a) * exp (v b)) (𝓝 a) (𝓝 1) := by
        have := c1.const_mul (exp (-v a))
        rwa [m2] at this
      -- the points stay in the domain of `σ`
      have d1 : ∀ᶠ y in 𝓝 (chartAt E6 x x), ContDiffAt ℝ ∞ (inChart x x φ) y :=
        loc.mono fun u h => h.2.2.1
      have cΦ : ContinuousAt (fun A => (Φ A).1) 1 := hΦ.continuousAt.fst
      have d2 : ∀ᶠ A in 𝓝 (1 : 𝔸), ContDiffAt ℝ ∞ (inChart x x φ) (Φ A).1 := by
        refine cΦ.eventually ?_
        change ∀ᶠ y in 𝓝 (Φ 1).1, _
        rw [Φ1]; exact d1
      filter_upwards [c1.eventually ha, c2.eventually near, c2.eventually d2] with b b1 b2 b3
      obtain ⟨ψ, hψ⟩ := ex (v b) b.2
      have r1 := mul _ _ _ _ hφ' hψ
      obtain ⟨s1, s2⟩ := b2 _ r1
      have r2 := mul _ _ _ _ hφ r1
      rw [← mul_assoc, m1, one_mul] at r2
      obtain ⟨s3, s4⟩ := b1 _ r2
      rw [s2] at b3
      rw [s4, s2]
      -- the map `φ' ∘ ψ` in the chart
      have e1 := (isNKHomothetyNear_iff.mpr (aut _ _ r1) x).in_chart (mem_chart_source E6 x) s1
      have e2 : inChart x x (φ ∘ φ' ∘ ψ) =ᶠ[𝓝 (chartAt E6 x x)]
          inChart x x φ ∘ inChart x x (φ' ∘ ψ) := by
        filter_upwards [e1] with u hu
        change chartAt E6 x (φ _) = chartAt E6 x (φ ((chartAt E6 x).symm (chartAt E6 x _)))
        exact congrArg _ (congrArg φ ((chartAt E6 x).left_inv hu.2.1).symm)
      have e3 : inChart x x (φ' ∘ ψ) (chartAt E6 x x) = chartAt E6 x ((φ' ∘ ψ) x) := by
        change chartAt E6 x ((φ' ∘ ψ) ((chartAt E6 x).symm (chartAt E6 x x))) = _
        rw [(chartAt E6 x).left_inv (mem_chart_source E6 x)]
      refine Prod.ext ?_ ?_
      · change inChart x x φ (chartAt E6 x ((φ' ∘ ψ) x)) = _
        change chartAt E6 x (φ ((chartAt E6 x).symm (chartAt E6 x ((φ' ∘ ψ) x)))) = _
        rw [(chartAt E6 x).left_inv s1]
        rfl
      · change (fderiv ℝ (inChart x x φ) (chartAt E6 x ((φ' ∘ ψ) x))).comp
          (fderiv ℝ (inChart x x (φ' ∘ ψ)) (chartAt E6 x x)) =
          fderiv ℝ (inChart x x (φ ∘ φ' ∘ ψ)) (chartAt E6 x x)
        rw [e2.fderiv_eq, fderiv_comp, e3]
        · rw [e3]; exact b3.differentiableAt (by simp)
        · exact e1.self_of_nhds.2.2.1.differentiableAt (by simp))
  exact ⟨j.toLinearMap, ⟨h2, fun a b => h3 a b ⁅a, b⁆ rfl⟩, h1⟩

end QOU.Eightfold.ButruilleNK
