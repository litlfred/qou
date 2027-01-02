import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ActionFieldEqZero

/-!
# Step 30 of 31: `exists_isNearlyKahlerPair`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.exists_isNearlyKahlerPair`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction MathlibExt.ThreeSymmetric

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {G : Type*} [TopologicalSpace G] [ChartedSpace V G] [Group G]
  {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] [MulAction G M]

variable [IsManifold 𝓘(ℝ, V) ∞ G] [IsManifold 𝓘(ℝ, E6) ∞ M]

variable (hmul : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, V)) 𝓘(ℝ, V) ∞ fun p : G × G => p.1 * p.2)
  (hact : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, E6)) 𝓘(ℝ, E6) ∞ fun p : G × M => p.1 • p.2)

variable {S : NKStructure M} (haut : ∀ h : G, IsNKMap S S fun y => h • y)

variable {L : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]

/-- `L` is the Lie algebra of `G`: it is the tangent space at `1`, and the bracket is the commutator
of the mixed second derivative of the product in the chart at `1`. -/
def IsLieAlgebraOf (G : Type*) [TopologicalSpace G] [ChartedSpace V G] [Group G] {L : Type*}
    [LieRing L] [LieAlgebra ℝ L] (e : L ≃ₗ[ℝ] V) : Prop :=
  ∀ a b, e ⁅a, b⁆ = mixed (chartProd G) (e a) (e b) - mixed (chartProd G) (e b) (e a)

include hmul hact haut in
/-- **The Lie algebra of a transitive group of automorphisms of a nearly Kähler 6-manifold is a
nearly Kähler pair.** The projection of the pair is the map from `L` to the tangent space at a
point `x`. -/
theorem exists_isNearlyKahlerPair [ConnectedSpace M]
    (htrans : ∀ x : M, Function.Surjective (actionField (V := V) G x))
    (heff : ∀ a : V, (∀ x : M, actionField G x a = 0) → a = 0) (e : L ≃ₗ[ℝ] V)
    (he : IsLieAlgebraOf G e) :
    ∃ (x : M) (ι : E6 →ₗ[ℝ] L) (Λ : E6 →ₗ[ℝ] Module.End ℝ E6),
      IsNearlyKahlerPair (formMap (S.g x)) (endoMap (S.J x)) Λ ι
        ((actionField (V := V) G x).toLinearMap ∘ₗ e.toLinearMap) ∧
        ∀ v w, covDerivJ (endoMap (S.J x)) Λ v w = S.nablaJ x v w := by
  obtain ⟨x, hx⟩ := S.strict
  have hg0 : metricAt S x (chartAt E6 x x) = S.g x := by
    ext v w; exact metricAt_center S x v w
  have hJ0 : endoAt S x (chartAt E6 x x) = S.J x := by
    ext1 v; exact endoAt_center S x v
  have hgs := contDiffAt_metricAt S x
  have hJs := contDiffAt_endoAt S x
  have hgd := hgs.differentiableAt (by simp)
  have hJd := hJs.differentiableAt (by simp)
  have dg : ∀ u v w, fderiv ℝ (metricAt S x) (chartAt E6 x x) u v w =
      fderiv ℝ (chartMetric S.g x v w) (chartAt E6 x x) u := fun u v w => by
    have h := HasFDerivAt.clm_apply (HasFDerivAt.clm_apply
      (DifferentiableAt.hasFDerivAt (𝕜 := ℝ) (F := E6 →L[ℝ] E6 →L[ℝ] ℝ) hgd)
      (hasFDerivAt_const v (chartAt E6 x x))) (hasFDerivAt_const w (chartAt E6 x x))
    have h2 := DFunLike.congr_fun (HasFDerivAt.fderiv h) u
    have h3 : (fun u => metricAt S x u v w) = chartMetric S.g x v w := rfl
    rw [h3] at h2
    rw [h2]
    simp
  have dJ : ∀ u v, fderiv ℝ (endoAt S x) (chartAt E6 x x) u v =
      fderiv ℝ (chartEndo S.J x v) (chartAt E6 x x) u := fun u v => by
    have h := hJd.hasFDerivAt.clm_apply (hasFDerivAt_const v (chartAt E6 x x))
    have h2 := DFunLike.congr_fun h.fderiv u
    have h3 : (fun u => endoAt S x u v) = chartEndo S.J x v := rfl
    rw [h3] at h2
    rw [h2]
    simp
  have hA := contDiffAt_chartAct (V := V) (G := G) hact x
  have ti : Tendsto (fun h : V => ((h, chartAt E6 x x) : V × E6)) (𝓝 0)
      (𝓝 (0, chartAt E6 x x)) := (continuous_id.prodMk continuous_const).tendsto _
  have key := exists_pair_of_effective_action (L := L) (J := endoAt S x) (g := metricAt S x)
    ((contDiffAt_chartProd hmul).of_le MathlibExt.two_le_infty) (chartProd_left G) (chartProd_right G)
    e.toLinearMap he (hA.of_le MathlibExt.three_le_infty) (chartAct_zero x) (chartAct_mul hmul hact x)
    (hgs.of_le MathlibExt.two_le_infty) (Eventually.of_forall fun u v w => metricAt_symm S x u v w)
    (fun v hv => by rw [hg0]; exact S.g_pos x v hv) hJd
    (fun v => by rw [hJ0]; exact S.J_sq x v)
    (fun v w => by
      rw [hJ0, hg0, ← S.J_orth x (S.J x v) w, S.J_sq, map_neg, ContinuousLinearMap.neg_apply])
    (metricAt_invariant hact haut x)
    ((ti.eventually (endoAt_invariant hact haut x)).mono fun h hh v => hh v)
    (nJ := endoMap ∘ₗ (S.nablaJ x).toLinearMap)
    (fun u v w => by
      rw [hg0, hJ0]
      have h := S.nablaJ_eq x u v w
      simp only [ButruilleNK.christoffel, ← dg, ← dJ] at h
      exact h)
    (fun u => S.nearlyKahler x u)
    (fun h => hx (by ext1 u; ext1 v; exact LinearMap.congr_fun (LinearMap.congr_fun h u) v))
    (fun v => by
      obtain ⟨a, ha⟩ := htrans x v
      refine ⟨e.symm a, ?_⟩
      rw [LinearEquiv.coe_coe, e.apply_symm_apply, field_chartAct_center hact, ha])
    fun a ha => by
      have h := actionField_eq_zero hact haut ((field_eventually_zero_iff hact x _).mp ha)
      exact e.map_eq_zero_iff.mp (heff _ h)
  obtain ⟨ι, Λ, h1, h2⟩ := key
  have hπ : fieldMap (chartAct (V := V) G x) (chartAt E6 x x) =
      (actionField (V := V) G x).toLinearMap :=
    LinearMap.ext fun a => field_chartAct_center hact x a
  rw [hπ, hg0, hJ0] at h1
  rw [hJ0] at h2
  exact ⟨x, ι, Λ, h1, h2⟩

end QOU.Eightfold.ButruilleNK
