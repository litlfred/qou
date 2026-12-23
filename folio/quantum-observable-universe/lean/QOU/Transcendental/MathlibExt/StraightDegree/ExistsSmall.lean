import MathlibExt.SmallCentredSimplex
import QOU.Transcendental.MathlibExt.StraightDegree.ExistsConv

/-!
# Small straight simplices

Archimedean step: T3 exists_small

In a geometry that fills its hyperplane locally, every neighbourhood of a point `x` contains a straight
simplex of degree `1` at `x`, together with its hull.

**Why.** Around `L x` there are arbitrarily small independent vectors `X₀, …, X_d` in the hyperplane with
barycentre `L x` and positive determinant (`SmallCentredSimplex.exists_centred`). The linear simplex on them
stays in a small ball, and the geometry fills this ball, so it lifts to `Y`.
-/

set_option autoImplicit false

namespace MathlibExt.StraightDegree

open Set Filter Topology MathlibExt.OrderedConeCocycle MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SingularAffine MathlibExt.SmallCentredSimplex

/-- **Small straight simplices.** Every neighbourhood of a point `x` contains a straight simplex of
degree `1` at `x`, together with its hull. -/
theorem Geom.Full.exists_small {m : ℕ} {Y : Type*} [TopologicalSpace Y] {g : Geom (m + 1) Y}
    (hg : g.Full) (x : Y) {U : Set Y} (hUo : IsOpen U) (hxU : x ∈ U) :
    ∃ τ : C(Δ (m + 1), Y), g.FaceStraight τ ∧ (∀ j : Fin (m + 2), x ∉ g.hull (vts τ ∘ j.succAbove)) ∧
      g.dg (vts τ) x = 1 ∧ range τ ⊆ U ∧ g.hull (vts τ) ⊆ U := by
  obtain ⟨C, hCo, hxC, hCU, hC⟩ := g.exists_conv hUo hxU
  obtain ⟨W, hWo, hxW, hW⟩ := hg x
  have hC' : ∀ᶠ w in 𝓝 (g.L x), ∀ y, g.L y = w → y ∈ C := by
    have h := hCo.mem_nhds hxC
    rw [g.ind.nhds_eq_comap, mem_comap] at h
    obtain ⟨T, hT, hTC⟩ := h
    filter_upwards [hT] with w hw y hy
    exact hTC (by rw [mem_preimage, hy]; exact hw)
  obtain ⟨ε, hε, hb⟩ := Metric.eventually_nhds_iff_ball.1 ((eventually_of_mem (hWo.mem_nhds hxW) hW).and hC')
  obtain ⟨X, hX1, hXε, hXs, hXd⟩ := exists_centred (g.φ_L x) hε
  have hXb : ∀ i, X i ∈ Metric.ball (g.L x) ε := fun i => by
    rw [Metric.mem_ball, dist_eq_norm]; exact hXε i
  -- the linear simplex on the vectors `X i`
  let F : Δ (m + 1) → Fin (m + 2) → ℝ := fun t => ∑ i : Fin (m + 2), ((t.1 i : NNReal) : ℝ) • X i
  have hsum : ∀ t : Δ (m + 1), ∑ i : Fin (m + 2), ((t.1 i : NNReal) : ℝ) = 1 := fun t => by
    exact_mod_cast congrArg NNReal.toReal (sum_coord t)
  have hFb : ∀ t, F t ∈ Metric.ball (g.L x) ε := fun t =>
    (convex_ball _ _).sum_mem (fun i _ => NNReal.coe_nonneg _) (hsum t) fun i _ => hXb i
  have hF1 : ∀ t, g.φ (F t) = 1 := fun t => by
    simp only [F, map_sum, map_smul, hX1, smul_eq_mul, mul_one]; exact hsum t
  choose f hf using fun t => (hb (F t) (hFb t)).1 (hF1 t)
  have hFc : Continuous F := continuous_finset_sum _ fun i _ =>
    ((NNReal.continuous_coe.comp ((continuous_apply i).comp continuous_subtype_val)).smul
      continuous_const)
  have hfc : Continuous f := g.ind.continuous_iff.2 (by
    rw [show g.L ∘ f = F from funext hf]; exact hFc)
  have hv : ∀ i, g.L (f (vert (m + 1) i)) = X i := fun i => by
    rw [hf]
    simp only [F]
    rw [Finset.sum_eq_single i]
    · simp [vert]
    · intro j _ hj; simp [vert, hj]
    · simp
  have hvX : g.L ∘ vts (⟨f, hfc⟩ : C(Δ (m + 1), Y)) = X := funext hv
  have hvC : ∀ i, vts (⟨f, hfc⟩ : C(Δ (m + 1), Y)) i ∈ C := fun i => (hb _ (hXb i)).2 _ (hv i)
  have hcent : ((m + 2 : ℕ) : ℝ) • g.L x = ∑ i, (1 : ℝ) • X i := by simp only [one_smul]; exact hXs.symm
  have hin : g.L x ∈ cone (K := ℝ) X := ⟨_, by positivity, _, fun _ => zero_le_one, hcent⟩
  refine ⟨⟨f, hfc⟩, fun j t => ?_, fun j hj => ?_, ?_, ?_, (hC _ _ hvC).trans hCU⟩
  · show g.L (f _) ∈ cone (K := ℝ) (g.L ∘ vts (⟨f, hfc⟩ : C(Δ (m + 1), Y)) ∘ j.succAbove)
    rw [← Function.comp_assoc, hvX, hf]
    refine ⟨1, one_pos, fun a => ((t.1 a : NNReal) : ℝ), fun a => NNReal.coe_nonneg _, ?_⟩
    rw [one_smul]
    simp only [F, lin_apply, NNReal.coe_sum, NNReal.coe_mul, Finset.sum_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Finset.sum_eq_single (j.succAbove a)]
    · simp [fv, vert]
    · intro i _ hi; simp [fv, vert, hi]
    · simp
  · obtain ⟨r, hr, c, hc, h⟩ := hj
    rw [← Function.comp_assoc, hvX] at h
    have hli := Matrix.linearIndependent_rows_iff_isUnit.2
      ((Matrix.isUnit_iff_isUnit_det _).2 (IsUnit.mk0 _ hXd.ne'))
    have h2 : ∑ i, (r - ((m + 2 : ℕ) : ℝ) * (Fin.insertNth j 0 c : Fin (m + 2) → ℝ) i) • X i = 0 := by
      simp only [sub_smul, Finset.sum_sub_distrib, MulAction.mul_smul, ← Finset.smul_sum]
      rw [hXs, Fin.sum_univ_succAbove _ j]
      simp only [Fin.insertNth_apply_same, zero_smul, Fin.insertNth_apply_succAbove, zero_add]
      rw [smul_comm, h]
      exact sub_self _
    have h3 := Fintype.linearIndependent_iff.1 hli _ h2 j
    simp only [Fin.insertNth_apply_same, mul_zero, sub_zero] at h3
    exact hr.ne' h3
  · show deg (g.L ∘ vts (⟨f, hfc⟩ : C(Δ (m + 1), Y))) (g.L x) = 1
    rw [hvX, deg_of_mem hin, sign_pos hXd]; rfl
  · rintro _ ⟨t, rfl⟩
    exact hCU ((hb _ (hFb t)).2 _ (hf t))

end MathlibExt.StraightDegree
