import QOU.Transcendental.MathlibExt.StdSimplexCompact
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Topology.Algebra.Module.LocallyConvex

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinearSimplices

open Set NNReal

theorem coe_eq {p : ℕ} (x y : Δ p) (h : ∀ j : Fin (p + 1), (x.1 j : ℝ) = y.1 j) : x = y :=
  Subtype.ext (funext fun j => NNReal.coe_injective (h j))

/-- The simplex contracts to a vertex along straight lines. -/
instance (p : ℕ) : ContractibleSpace (Δ p) := by
  rw [contractible_iff_id_nullhomotopic]
  let a : unitInterval → ℝ≥0 := fun s => ⟨1 - s, sub_nonneg.2 s.2.2⟩
  let b : unitInterval → ℝ≥0 := fun s => ⟨s, s.2.1⟩
  have hab : ∀ s, a s + b s = 1 := fun s => NNReal.eq (sub_add_cancel (1 : ℝ) s)
  have ha : Continuous a := by fun_prop
  have hb : Continuous b := by fun_prop
  refine ⟨vert p 0, ⟨⟨⟨fun x => ⟨fun j : Fin (p + 1) => a x.1 * x.2.1 j + b x.1 * (vert p 0).1 j, ?_⟩,
    ?_⟩, fun t => ?_, fun t => ?_⟩⟩⟩
  · show ∑ j : Fin (p + 1), (a x.1 * x.2.1 j + b x.1 * (vert p 0).1 j) = 1
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, sum_coord, sum_coord, mul_one,
      mul_one, hab]
  · refine Continuous.subtype_mk (continuous_pi fun j => ?_) _
    exact ((ha.comp continuous_fst).mul ((continuous_apply j).comp
      (continuous_subtype_val.comp continuous_snd))).add ((hb.comp continuous_fst).mul
      continuous_const)
  · exact coe_eq _ _ fun j => by simp [a, b]
  · exact coe_eq _ _ fun j => by simp [a, b]

/-- The simplex is a retract of an open subset of `ℝᵖ⁺¹`, so it is locally path connected. -/
instance (p : ℕ) : LocPathConnectedSpace (Δ p) := by
  let U : Set (Fin (p + 1) → ℝ) := {x | 0 < ∑ j, (x j).toNNReal}
  have hc : Continuous fun x : Fin (p + 1) → ℝ => ∑ j, (x j).toNNReal := by fun_prop
  have hU : IsOpen U := isOpen_lt continuous_const hc
  haveI : LocPathConnectedSpace U := hU.locPathConnectedSpace
  let r : U → Δ p := fun x => ⟨fun j : Fin (p + 1) => (x.1 j).toNNReal / ∑ i, (x.1 i).toNNReal, by
    show ∑ j : Fin (p + 1), (x.1 j).toNNReal / ∑ i, (x.1 i).toNNReal = 1
    simp only [div_eq_mul_inv]; rw [← Finset.sum_mul]
    exact mul_inv_cancel₀ (ne_of_gt x.2)⟩
  let s : Δ p → U := fun t => ⟨emb t, by
    show 0 < ∑ j : Fin (p + 1), (emb t j).toNNReal
    simp only [emb, Real.toNNReal_coe, sum_coord]; exact one_pos⟩
  have hr : Continuous r := by
    refine Continuous.subtype_mk (continuous_pi fun j => ?_) _
    exact (continuous_real_toNNReal.comp ((continuous_apply j).comp continuous_subtype_val)).div₀
      (hc.comp continuous_subtype_val) fun x => ne_of_gt x.2
  have hs : Continuous s := (isometry_emb p).continuous.subtype_mk _
  have hrs : r ∘ s = id := funext fun t => Subtype.ext (funext fun j => by
    show (emb t j).toNNReal / ∑ i, (emb t i).toNNReal = t.1 j
    simp only [emb, Real.toNNReal_coe, sum_coord, div_one])
  exact (Topology.IsQuotientMap.of_comp hs hr (hrs ▸ Topology.IsQuotientMap.id)).locPathConnectedSpace

variable {Y M : Type*} [TopologicalSpace Y] [TopologicalSpace M]

/-- A singular simplex lifts along a surjective covering. -/
theorem exists_lift {p : C(Y, M)} (hp : IsCoveringMap p) (hs : Function.Surjective p) {n : ℕ}
    (σ : C(Δ n, M)) : ∃ τ : C(Δ n, Y), p.comp τ = σ := by
  obtain ⟨y, hy⟩ := hs (σ (vert n 0))
  obtain ⟨F, ⟨_, hF⟩, _⟩ := hp.existsUnique_continuousMap_lifts σ (vert n 0) y hy
  exact ⟨F, ContinuousMap.ext fun a => congrFun hF a⟩

/-- Two lifts that agree at a point are equal. -/
theorem lift_unique {p : C(Y, M)} (hp : IsCoveringMap p) {n : ℕ} {τ τ' : C(Δ n, Y)}
    (h : p.comp τ = p.comp τ') {t : Δ n} (ht : τ t = τ' t) : τ = τ' :=
  ContinuousMap.ext fun a => congrFun (hp.eq_of_comp_eq τ.continuous τ'.continuous
    (funext fun a => DFunLike.congr_fun h a) t ht) a

end MathlibExt.LinearSimplices
