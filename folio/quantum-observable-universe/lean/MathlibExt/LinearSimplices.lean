import Mathlib.AlgebraicTopology.TopologicalSimplex
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.Convex.Combination
import Mathlib.Topology.Instances.NNReal.Lemmas

/-!
# Linear maps of standard simplices

For points `w_0, …, w_m` of the standard simplex `Δ^p`, the linear simplex
`lin w : Δ^m → Δ^p` sends `t` to `Σ_i t_i w_i`. These maps are closed under composition
(`lin_lin`), contain the identity (`lin_vert`) and the maps `toTopMap φ` of the simplex category
(`toTopMap_eq_lin`), and send barycentres to barycentres (`lin_baryΔ`). The standard simplex is
compact (`isCompact_univ_toTopObj`), and the image of a linear simplex lies in the convex hull of
its vertices (`emb_lin_mem_convexHull`), where `emb : Δ^p → ℝ^{p+1}` is the coordinate embedding.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinearSimplices

open SimplexCategory NNReal Simplicial Set

/-- The standard topological `p`-simplex. -/
abbrev Δ (p : ℕ) := ⦋p⦌.toTopObj

theorem sum_coord {p : ℕ} (x : Δ p) : ∑ j : Fin (p + 1), x.1 j = 1 := x.2

/-- The linear simplex with vertices `w`: `t ↦ Σ_i t_i w_i`. -/
def lin {m p : ℕ} (w : Fin (m + 1) → Δ p) (t : Δ m) : Δ p :=
  ⟨fun j : Fin (p + 1) => ∑ i : Fin (m + 1), t.1 i * (w i).1 j, by
    show ∑ j : Fin (p + 1), ∑ i : Fin (m + 1), t.1 i * (w i).1 j = 1
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, sum_coord, mul_one]⟩

theorem lin_apply {m p : ℕ} (w : Fin (m + 1) → Δ p) (t : Δ m) (j : Fin (p + 1)) :
    (lin w t).1 j = ∑ i : Fin (m + 1), t.1 i * (w i).1 j := rfl

theorem continuous_lin {m p : ℕ} (w : Fin (m + 1) → Δ p) : Continuous (lin w) := by
  refine Continuous.subtype_mk (continuous_pi fun j => ?_) _
  refine continuous_finset_sum _ fun i _ => ?_
  exact ((continuous_apply i).comp continuous_subtype_val).mul continuous_const

/-- `lin w` as a continuous map. -/
def linC {m p : ℕ} (w : Fin (m + 1) → Δ p) : C(Δ m, Δ p) := ⟨lin w, continuous_lin w⟩

/-- The vertex `e_i` of `Δ^p`. -/
def vert (p : ℕ) (i : Fin (p + 1)) : Δ p :=
  ⟨Pi.single i 1, by show ∑ j : Fin (p + 1), (Pi.single i (1 : ℝ≥0) : Fin (p + 1) → ℝ≥0) j = 1
                     simp⟩

theorem lin_vert_apply {m p : ℕ} (w : Fin (m + 1) → Δ p) (i : Fin (m + 1)) :
    lin w (vert m i) = w i := by
  apply Subtype.ext; funext j
  simp [lin_apply, vert, Pi.single_apply]

theorem lin_vert (p : ℕ) (t : Δ p) : lin (vert p) t = t := by
  apply Subtype.ext; funext j
  simp [lin_apply, vert, Pi.single_apply]

theorem lin_lin {m n p : ℕ} (u : Fin (n + 1) → Δ p) (v : Fin (m + 1) → Δ n) (t : Δ m) :
    lin u (lin v t) = lin (fun l => lin u (v l)) t := by
  apply Subtype.ext; funext j
  simp only [lin_apply, Finset.sum_mul, Finset.mul_sum, mul_assoc]
  exact Finset.sum_comm

theorem lin_comp_vert {m n p : ℕ} (w : Fin (n + 1) → Δ p) (g : Fin (m + 1) → Fin (n + 1))
    (t : Δ m) : lin w (lin (fun l => vert n (g l)) t) = lin (w ∘ g) t := by
  rw [lin_lin]
  simp only [lin_vert_apply]
  rfl

/-- The maps of the simplex category are linear. -/
theorem toTopMap_eq_lin {m p : ℕ} (φ : ⦋m⦌ ⟶ ⦋p⦌) (t : Δ m) :
    toTopMap φ t = lin (fun k => vert p (φ k)) t := by
  classical
  apply Subtype.ext; funext j
  simp only [coe_toTopMap, lin_apply, vert, Pi.single_apply, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_filter]
  exact Finset.sum_congr rfl fun a _ => by simp only [eq_comm]

/-- The barycentre of `m + 1` points of `Δ^p`. -/
def baryΔ (m : ℕ) {p : ℕ} (w : Fin (m + 1) → Δ p) : Δ p :=
  lin w ⟨fun _ => ((m : ℝ≥0) + 1)⁻¹, by
    show ∑ _i : Fin (m + 1), ((m : ℝ≥0) + 1)⁻¹ = 1
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    push_cast
    exact mul_inv_cancel₀ (by positivity)⟩

theorem lin_baryΔ {n p : ℕ} (m : ℕ) (u : Fin (n + 1) → Δ p) (w : Fin (m + 1) → Δ n) :
    lin u (baryΔ m w) = baryΔ m (fun l => lin u (w l)) := lin_lin u w _

/-- The coordinate embedding `Δ^p → ℝ^{p+1}`. -/
def emb {p : ℕ} (x : Δ p) : Fin (p + 1) → ℝ := fun j => (x.1 j : ℝ)

theorem emb_injective (p : ℕ) : Function.Injective (emb (p := p)) := by
  intro x y h
  apply Subtype.ext; funext j
  exact NNReal.coe_injective (congrFun h j)

theorem isometry_emb (p : ℕ) : Isometry (emb (p := p)) := by
  refine Isometry.of_dist_eq fun x y => ?_
  rw [Subtype.dist_eq, dist_pi_def, dist_pi_def]
  rfl

theorem emb_lin {m p : ℕ} (w : Fin (m + 1) → Δ p) (t : Δ m) :
    emb (lin w t) = ∑ i, (t.1 i : ℝ) • emb (w i) := by
  funext j
  simp [emb, lin_apply, Finset.sum_apply]
  rfl

theorem emb_lin_mem_convexHull {m p : ℕ} (w : Fin (m + 1) → Δ p) (t : Δ m) :
    emb (lin w t) ∈ convexHull ℝ (range (emb ∘ w)) := by
  rw [emb_lin]
  refine (convex_convexHull ℝ _).sum_mem (fun i _ => (t.1 i).2) ?_
    fun i _ => subset_convexHull ℝ _ (mem_range_self i)
  have := congrArg ((↑) : ℝ≥0 → ℝ) (sum_coord t)
  push_cast at this
  exact this

theorem emb_baryΔ (m : ℕ) {p : ℕ} (w : Fin (m + 1) → Δ p) :
    emb (baryΔ m w) = ((m : ℝ) + 1)⁻¹ • ∑ i, emb (w i) := by
  rw [baryΔ, emb_lin, Finset.smul_sum]
  push_cast
  rfl

/-- The standard simplex is compact. -/
theorem isCompact_univ_toTopObj (p : ℕ) : IsCompact (univ : Set (Δ p)) := by
  rw [Subtype.isCompact_iff, image_univ, Subtype.range_coe]
  refine (isCompact_univ_pi fun _ => isCompact_Icc (a := (0 : ℝ≥0)) (b := 1)).of_isClosed_subset
    ?_ ?_
  · exact isClosed_eq (continuous_finset_sum _ fun j _ => continuous_apply j) continuous_const
  · intro x hx
    simp only [mem_pi, mem_univ, mem_Icc, zero_le, true_and, forall_const]
    intro j
    have hx' : ∑ i : Fin (p + 1), x i = 1 := hx
    rw [← hx']
    exact Finset.single_le_sum (fun i _ => zero_le (x i)) (Finset.mem_univ j)

instance (p : ℕ) : CompactSpace (Δ p) := ⟨isCompact_univ_toTopObj p⟩

end MathlibExt.LinearSimplices

end
