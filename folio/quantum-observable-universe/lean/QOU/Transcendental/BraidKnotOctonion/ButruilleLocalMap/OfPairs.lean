import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.OfUniformGerm
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.UniformGerm
import QOU.Transcendental.MathlibExt.ExistsMaurerCartanForm
import QOU.Transcendental.MathlibExt.InvariantFrames.CompLeft
import QOU.Transcendental.MathlibExt.InvariantFrames.ExistsFrameFamily

/-!
# A common Lie algebra of infinitesimal automorphisms gives a finite quotient

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.isFiniteQuotientOf_of_algebra`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt MathlibExt.InvariantFrames

/-- The algebra of the unit frame at the centre of the chart at `x`. -/
noncomputable def centreAlgebra {M : Type} [TopologicalSpace M] [ChartedSpace E6 M]
    (S : NKStructure M) (x : M) (Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6) :
    Submodule ℝ (E6 × (E6 →L[ℝ] E6)) :=
  stab (frameField Γ) (invariants (chartAt E6 x).target (metricAt S x) (endoAt S x))
    (chartAt E6 x x, ContinuousLinearMap.id ℝ E6)

/-- A map of a Lie algebra to the algebra of the unit frame at `x` that respects the brackets. -/
structure IsAlgebraMap {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] (S : NKStructure M)
    (x : M) (Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6) {𝔤 : Type*} [LieRing 𝔤] [LieAlgebra ℝ 𝔤]
    (j : 𝔤 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)) : Prop where
  mem : ∀ a, j a ∈ centreAlgebra S x Γ
  lie : ∀ a b, j ⁅a, b⁆ =
    structureFn (frameField Γ) (chartAt E6 x x, ContinuousLinearMap.id ℝ E6) (j a) (j b)

/-- **A common Lie algebra of infinitesimal automorphisms gives a finite quotient.** Let `𝔤` be a
Lie algebra of elements of an algebra, with maps to the algebras of the unit frames of the homogeneous
manifolds `Y` and `X`. The projection to the tangent space of `Y` is onto, and the projection for
`X` is its composition with a homothety `U`. If `Y` is compact and simply connected, then `X` is a
finite quotient of `Y`, up to homothety. -/
theorem isFiniteQuotientOf_of_algebra {X Y : NKManifold6} [SimplyConnectedSpace Y.M]
    [CompactSpace Y.M] (hX : X.IsHomogeneous) (hY : Y.IsHomogeneous) {o : Y.M} {x : X.M}
    {Γ' Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G' : Geometry (chartAt E6 o).target (metricAt Y.nk o) (endoAt Y.nk o) Γ')
    (G : Geometry (chartAt E6 x).target (metricAt X.nk x) (endoAt X.nk x) Γ)
    {𝔸 𝔤 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] [FiniteDimensional ℝ 𝔸] [LieRing 𝔤]
    [LieAlgebra ℝ 𝔤] (i : 𝔤 →ₗ[ℝ] 𝔸) (hi : Function.Injective i)
    (br : ∀ a b, i ⁅a, b⁆ = i a * i b - i b * i a) {j' j : 𝔤 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)}
    (hj' : IsAlgebraMap Y.nk o Γ' j') (hj : IsAlgebraMap X.nk x Γ j)
    (sur : Function.Surjective fun a => (j' a).1) {U : E6 →ₗ[ℝ] E6}
    (hU : ∀ a, (j a).1 = U (j' a).1) {c r : ℝ} (hc : 0 < c) (hr : r = 1 ∨ r = -1)
    (hUg : ∀ v w, X.nk.g x (U v) (U w) = c * Y.nk.g o v w)
    (hUJ : ∀ v, U (Y.nk.J o v) = r • X.nk.J x (U v)) : IsFiniteQuotientOf X Y := by
  obtain ⟨W, e, ϑ, sϑ, ϑ0, mc⟩ := exists_maurerCartan_form i hi br
  -- the two forms
  let k' : W →L[ℝ] E6 × (E6 →L[ℝ] E6) := LinearMap.toContinuousLinearMap (j' ∘ₗ e.toLinearMap)
  let k : W →L[ℝ] E6 × (E6 →L[ℝ] E6) := LinearMap.toContinuousLinearMap (j ∘ₗ e.toLinearMap)
  obtain ⟨s', d'⟩ := comp_left_smooth k' sϑ
  obtain ⟨s, d⟩ := comp_left_smooth k sϑ
  obtain ⟨q, sec, hq, hq'⟩ := G'.exists_frameFamily (chart_homogeneous hY o)
    (mem_chart_target E6 o) (Θ := fun a => k'.comp (ϑ a))
    (Eventually.of_forall fun a => s'.contDiffAt)
    (Eventually.of_forall fun a h => hj'.mem _)
    (Eventually.of_forall fun a h k => by
      rw [d', d', ← map_sub]
      refine (congrArg j' (mc a h k)).trans ?_
      rw [map_neg, hj'.lie]
      rfl)
    (fun v => by
      obtain ⟨a, ha⟩ := sur v
      refine ⟨e.symm a, ?_⟩
      change (j' (e (ϑ 0 (e.symm a)))).1 = v
      rw [ϑ0]
      exact (congrArg (fun a => (j' a).1) (e.apply_symm_apply a)).trans ha)
  have hg0 : metricAt Y.nk o (chartAt E6 o o) = Y.nk.g o := by
    ext v w; exact metricAt_center Y.nk o v w
  have hJ0 : endoAt Y.nk o (chartAt E6 o o) = Y.nk.J o := by
    ext1 v; exact endoAt_center Y.nk o v
  rw [hg0, hJ0] at hq
  obtain ⟨V, hV, hoV, h1, h2⟩ := exists_uniform_germ hX G hq (Θ := fun a => k.comp (ϑ a))
    (Eventually.of_forall fun a => s.contDiffAt)
    (Eventually.of_forall fun a h => hj.mem _)
    (Eventually.of_forall fun a h k => by
      rw [d, d, ← map_sub]
      refine (congrArg j (mc a h k)).trans ?_
      rw [map_neg, hj.lie]
      rfl)
    (U := LinearMap.toContinuousLinearMap U)
    (hq'.mono fun a ha h v hv => (hU _).trans (congrArg U (ha h v hv)))
    hc (by rcases hr with rfl | rfl <;> norm_num) hUg hUJ
  exact isFiniteQuotientOf_of_uniform_germ hX hY hc hr hV hoV h1 h2

end QOU.Eightfold.ButruilleNK
