import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.EndoAtCenter
import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.MetricAtCenter
import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ContDiffAtEndoAt
import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ContDiffAtMetricAt
import QOU.Transcendental.MathlibExt.InvariantFrames.Pair

/-!
# Algebras of infinitesimal automorphisms of a nearly Kähler 6-manifold are nearly Kähler pairs

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.exists_chartPair`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.InvariantFrames MathlibExt.ThreeSymmetric MathlibExt.LocalAction

/-- **Algebras of infinitesimal automorphisms of a nearly Kähler 6-manifold are nearly Kähler
pairs.** Here `u₀` is a frame at the centre of the chart at a point `x` with `∇J ≠ 0`, and `j` is an
injective map of a Lie algebra to the algebra of `u₀`, with first component onto. -/
theorem exists_chartPair {M : Type} [TopologicalSpace M] [ChartedSpace E6 M]
    [IsManifold 𝓘(ℝ, E6) ∞ M] {S : NKStructure M} {x : M}
    (hx : S.nablaJ x ≠ 0) {Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G : Geometry (chartAt E6 x).target (metricAt S x) (endoAt S x) Γ) {u₀ : E6 × (E6 →L[ℝ] E6)}
    (hu : u₀.1 = chartAt E6 x x) (h₀ : u₀ ∈ frames (chartAt E6 x).target)
    {𝔤 : Type*} [LieRing 𝔤] [LieAlgebra ℝ 𝔤] [FiniteDimensional ℝ 𝔤]
    (j : 𝔤 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6))
    (hj : ∀ a, j a ∈ stab (frameField Γ)
      (invariants (chartAt E6 x).target (metricAt S x) (endoAt S x)) u₀)
    (hbr : ∀ a b, j ⁅a, b⁆ = structureFn (frameField Γ) u₀ (j a) (j b))
    (inj : Function.Injective j) (sur : Function.Surjective fun a => (j a).1) :
    ∃ (ι : E6 →ₗ[ℝ] 𝔤) (Λ : E6 →ₗ[ℝ] Module.End ℝ E6),
      IsNearlyKahlerPair (formMap (S.g x)) (endoMap (S.J x)) Λ ι
        (u₀.2.toLinearMap ∘ₗ LinearMap.fst ℝ E6 (E6 →L[ℝ] E6) ∘ₗ j) := by
  obtain ⟨y, e⟩ := u₀
  obtain rfl : y = chartAt E6 x x := hu
  have hg0 : metricAt S x (chartAt E6 x x) = S.g x := by
    ext v w; exact metricAt_center S x v w
  have hJ0 : endoAt S x (chartAt E6 x x) = S.J x := by
    ext1 v; exact endoAt_center S x v
  have hgd := (contDiffAt_metricAt S x).differentiableAt (by simp)
  have hJd := (contDiffAt_endoAt S x).differentiableAt (by simp)
  have dg (u v w : E6) : fderiv ℝ (metricAt S x) (chartAt E6 x x) u v w =
      fderiv ℝ (chartMetric S.g x v w) (chartAt E6 x x) u := by
    have h : HasFDerivAt (chartMetric S.g x v w) _ (chartAt E6 x x) :=
      (hgd.hasFDerivAt.clm_apply (hasFDerivAt_const v _)).clm_apply (hasFDerivAt_const w _)
    rw [h.fderiv]
    simp
  have dJ (u v : E6) : fderiv ℝ (endoAt S x) (chartAt E6 x x) u v =
      fderiv ℝ (chartEndo S.J x v) (chartAt E6 x x) u := by
    have h : HasFDerivAt (chartEndo S.J x v) _ (chartAt E6 x x) :=
      hJd.hasFDerivAt.clm_apply (hasFDerivAt_const v _)
    rw [h.fderiv]
    simp
  obtain ⟨ι, Λ, h, -⟩ := G.exists_pair h₀ (nJ := endoMap ∘ₗ (S.nablaJ x).toLinearMap)
    (fun v => by rw [hJ0]; exact S.J_sq x v)
    (fun v w => by
      rw [hJ0, hg0, ← S.J_orth x (S.J x v) w, S.J_sq, map_neg, ContinuousLinearMap.neg_apply])
    (fun u v w => by
      rw [hg0, hJ0]
      have h := S.nablaJ_eq x u v w
      simp only [ButruilleNK.christoffel, ← dg, ← dJ] at h
      exact h)
    (fun u => S.nearlyKahler x u)
    (fun h => hx (by ext1 u; ext1 v; exact LinearMap.congr_fun (LinearMap.congr_fun h u) v))
    j hj hbr inj sur
  rw [hg0, hJ0] at h
  exact ⟨ι, Λ, h⟩

end QOU.Eightfold.ButruilleNK
