import MathlibExt.Electrical.RingFoster
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

set_option autoImplicit false

/-!
# Kirchhoff's matrix-tree theorem over a commutative ring

`c x y` is a conductance from `x` to `y` in a commutative ring `R`, and `r` is a grounded vertex.
The reduced Laplacian `redLap c r` is the Laplacian with the row and column of `r` removed.

* `det_redLap` (Tutte's directed form, no symmetry needed): its determinant is the sum, over all
  maps `f` that send each vertex `x ≠ r` to a vertex `f x` and lead every vertex to `r`, of
  `∏ x ≠ r, c x (f x)`.
* `matrix_tree` (Kirchhoff): if `c` is symmetric, given by a weight `w` on unordered pairs, the
  determinant is the sum over spanning trees `T` of the product of `w` over the edges of `T`.
* `RNetwork.det_redLap_eq_trees`: the same for the reduced Laplacian of `RingFoster.lean`. Foster's
  theorem there assumes that this determinant is a unit.

The proof expands the determinant along the rows. Row `x` is `∑ z, c x z • (e_x - e_z)`, with
`e_r = 0`, so the determinant is a sum over maps `f`, and the coefficient of `f` is the determinant
of `1 - P_f`, where `P_f` is the transition matrix of `f`. It is `1` when `f` leads to `r`, by
triangularity in the number of steps, and `0` otherwise, because the indicator of the vertices that
never reach `r` is in the kernel.

-- Ref: [biggs1993] N. Biggs, Algebraic Graph Theory, 2nd ed. (1993), Ch. 6.
-/

namespace MathlibExt.Electrical.MatrixTree

open Finset

variable {V : Type*} [DecidableEq V] {R : Type*} [CommRing R]

/-- The Laplacian of the conductances `c`, with the row and column of `r` removed. -/
def redLap [Fintype V] (c : V → V → R) (r : V) : Matrix {x // x ≠ r} {x // x ≠ r} R :=
  fun x y => (if x = y then ∑ z, c x z else 0) - c x y

/-- One step along `f`, with `r` fixed. -/
def step {r : V} (f : {x // x ≠ r} → V) (x : V) : V := if h : x = r then r else f ⟨x, h⟩

@[simp] theorem step_root {r : V} (f : {x // x ≠ r} → V) : step f r = r := by simp [step]

@[simp] theorem step_val {r : V} (f : {x // x ≠ r} → V) (x : {x // x ≠ r}) : step f x = f x := by
  simp [step, x.2]

/-- `f` leads every vertex to `r`. -/
def Leads {r : V} (f : {x // x ≠ r} → V) : Prop := ∀ x, ∃ n : ℕ, (step f)^[n] x = r

/-- The matrix of `1 - P_f`: row `x` is `e_x - e_{f x}`, with `e_r = 0`. -/
def stepMat {r : V} (f : {x // x ≠ r} → V) : Matrix {x // x ≠ r} {x // x ≠ r} ℤ :=
  fun x y => (if x = y then 1 else 0) - if f x = y then 1 else 0

theorem redLap_eq_sum [Fintype V] (c : V → V → R) (r : V) :
    redLap c r = fun x : {x // x ≠ r} => ∑ z, c x z • fun y : {x // x ≠ r} =>
      (((if x = y then 1 else 0) - if z = (y : V) then 1 else 0 : ℤ) : R) := by
  funext x y
  simp only [redLap, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Int.cast_sub, Int.cast_ite,
    Int.cast_one, Int.cast_zero, mul_sub, mul_ite, mul_one, mul_zero, Finset.sum_sub_distrib,
    Finset.sum_ite_eq', Finset.mem_univ, if_true]
  split_ifs <;> simp

theorem det_redLap_expand [Fintype V] (c : V → V → R) (r : V) :
    (redLap c r).det = ∑ f : {x // x ≠ r} → V, (∏ x : {x // x ≠ r}, c x (f x)) * ((stepMat f).det : R) := by
  have h := (Matrix.detRowAlternating (R := R) (n := {x // x ≠ r})).toMultilinearMap.map_sum
    (fun (x : {x // x ≠ r}) (z : V) => c x z • fun y : {x // x ≠ r} =>
      (((if x = y then 1 else 0) - if z = (y : V) then 1 else 0 : ℤ) : R))
  rw [redLap_eq_sum]
  refine h.trans (Finset.sum_congr rfl fun f _ => ?_)
  rw [MultilinearMap.map_smul_univ, smul_eq_mul]
  congr 1
  rw [Int.cast_det]
  rfl

section Leads

variable {r : V} {f : {x // x ≠ r} → V}

/-- The number of steps to `r`. -/
def depth (hf : Leads f) (x : V) : ℕ := Nat.find (hf x)

theorem depth_spec (hf : Leads f) (x : V) : (step f)^[depth hf x] x = r := Nat.find_spec (hf x)

theorem depth_lt (hf : Leads f) (x : {x // x ≠ r}) : depth hf (f x) < depth hf x := by
  have h := depth_spec hf x
  obtain ⟨n, hn⟩ : ∃ n, depth hf x = n + 1 := Nat.exists_eq_succ_of_ne_zero fun h0 => by
    rw [h0] at h; exact x.2 h
  rw [hn, Function.iterate_succ_apply, step_val] at h
  rw [hn]
  exact Nat.lt_succ_of_le (Nat.find_min' (hf (f x)) h)

theorem ne_self (hf : Leads f) (x : {x // x ≠ r}) : f x ≠ x := fun h =>
  absurd (depth_lt hf x) (by rw [h]; exact lt_irrefl _)

theorem det_stepMat_of_leads [Fintype V] (hf : Leads f) : (stepMat f).det = 1 := by
  have hz : ∀ x y : {x // x ≠ r}, depth hf x ≤ depth hf y → x ≠ y → stepMat f x y = 0 := by
    intro x y hxy hne
    have : f x ≠ y := fun h => absurd (depth_lt hf x) (by rw [h]; exact not_lt.mpr hxy)
    simp [stepMat, hne, this]
  have ht : (stepMat f).BlockTriangular (fun x => OrderDual.toDual (depth hf x)) :=
    fun x y h => hz x y (le_of_lt h) fun e => by subst e; exact lt_irrefl _ h
  rw [ht.det]
  refine Finset.prod_eq_one fun a _ => ?_
  convert Matrix.det_one (n := {x // OrderDual.toDual (depth hf (x : {x // x ≠ r})) = a}) (R := ℤ)
  ext x y
  by_cases h : x = y
  · subst h
    simp [Matrix.toSquareBlock, Matrix.toSquareBlockProp, stepMat, ne_self hf]
  · rw [Matrix.one_apply_ne h]
    exact hz _ _ (le_of_eq (OrderDual.toDual.injective (x.2.trans y.2.symm)))
      fun e => h (Subtype.ext e)

end Leads

theorem det_stepMat_of_not_leads [Fintype V] {r : V} {f : {x // x ≠ r} → V} (hf : ¬ Leads f) :
    (stepMat f).det = 0 := by
  classical
  obtain ⟨x₀, hx₀⟩ := not_forall.mp hf
  let v : V → ℤ := fun x => if ∃ n : ℕ, (step f)^[n] x = r then 0 else 1
  have hr : v r = 0 := if_pos ⟨0, rfl⟩
  have hv : ∀ x : {x // x ≠ r}, v (f x) = v x := by
    intro x
    have : (∃ n : ℕ, (step f)^[n] (f x) = r) ↔ ∃ n : ℕ, (step f)^[n] (x : V) = r := by
      constructor
      · rintro ⟨n, hn⟩; exact ⟨n + 1, by rwa [Function.iterate_succ_apply, step_val]⟩
      · rintro ⟨n, hn⟩
        cases n with
        | zero => exact absurd hn x.2
        | succ n => exact ⟨n, by rwa [Function.iterate_succ_apply, step_val] at hn⟩
    simp only [v, this]
  have h₀ : x₀ ≠ r := fun h => hx₀ ⟨0, h⟩
  refine Matrix.exists_mulVec_eq_zero_iff.mp ⟨fun x => v x, fun h => ?_, ?_⟩
  · have := congrFun h ⟨x₀, h₀⟩
    simp [v, hx₀] at this
  · funext x
    have key : ∑ y : {x // x ≠ r}, (if f x = y then v y else 0) = v (f x) := by
      by_cases h : f x = r
      · rw [h, hr]
        exact Finset.sum_eq_zero fun y _ => if_neg fun e => y.2 e.symm
      · rw [Finset.sum_eq_single ⟨f x, h⟩ (fun y _ hy => if_neg fun e => hy (Subtype.ext e.symm))
          (by simp)]
        simp
    simp only [Matrix.mulVec, dotProduct, stepMat, sub_mul, ite_mul, one_mul, zero_mul,
      Finset.sum_sub_distrib, key, hv, Pi.zero_apply]
    simp

/-- **Matrix-tree theorem, directed form** (Tutte). -/
theorem det_redLap [Fintype V] (c : V → V → R) (r : V) [DecidablePred (Leads (r := r))] :
    (redLap c r).det = ∑ f : {x // x ≠ r} → V with Leads f, ∏ x : {x // x ≠ r}, c x (f x) := by
  rw [det_redLap_expand, Finset.sum_filter]
  refine Finset.sum_congr rfl fun f _ => ?_
  split_ifs with h
  · rw [det_stepMat_of_leads h, Int.cast_one, mul_one]
  · rw [det_stepMat_of_not_leads h, Int.cast_zero, mul_zero]

/-- The graph with edges `{x, f x}`. -/
def graph {r : V} (f : {x // x ≠ r} → V) : SimpleGraph V :=
  SimpleGraph.fromEdgeSet (Set.range fun x : {x // x ≠ r} => s((x : V), f x))

section Graph

variable {r : V} {f g : {x // x ≠ r} → V}

theorem edgeSet_graph (hf : Leads f) :
    (graph f).edgeSet = Set.range fun x : {x // x ≠ r} => s((x : V), f x) := by
  rw [graph, SimpleGraph.edgeSet_fromEdgeSet, sdiff_eq_left, Set.disjoint_left]
  rintro _ ⟨x, rfl⟩ h
  exact ne_self hf x (Sym2.mk_isDiag_iff.mp h).symm

theorem edge_injective (hf : Leads f) :
    Function.Injective fun x : {x // x ≠ r} => s((x : V), f x) := by
  intro x y h
  rcases Sym2.eq_iff.mp h with ⟨h, -⟩ | ⟨h₁, h₂⟩
  · exact Subtype.ext h
  · have a := depth_lt hf x
    have b := depth_lt hf y
    rw [h₂] at a; rw [← h₁] at b
    exact absurd (a.trans b) (lt_irrefl _)

theorem connected_graph (hf : Leads f) : (graph f).Connected := by
  have hs : ∀ x, (graph f).Reachable x (step f x) := by
    intro x
    by_cases h : x = r
    · subst h; rw [step_root]
    · refine SimpleGraph.Adj.reachable ?_
      rw [← SimpleGraph.mem_edgeSet, edgeSet_graph hf]
      exact ⟨⟨x, h⟩, by simp [step, h]⟩
  have hn : ∀ (n : ℕ) x, (graph f).Reachable x ((step f)^[n] x) := by
    intro n
    induction n with
    | zero => exact fun x => SimpleGraph.Reachable.refl _
    | succ n ih => exact fun x => (hs x).trans (by
        rw [Function.iterate_succ_apply]; exact ih _)
  have hr : ∀ x, (graph f).Reachable x r := fun x => by
    have := hn (depth hf x) x; rwa [depth_spec] at this
  haveI : Nonempty V := ⟨r⟩
  exact ⟨fun x y => (hr x).trans (hr y).symm⟩

theorem isTree_graph [Fintype V] (hf : Leads f) : (graph f).IsTree := by
  refine SimpleGraph.isTree_iff_connected_and_card.mpr ⟨connected_graph hf, ?_⟩
  rw [edgeSet_graph hf, Nat.card_range_of_injective (edge_injective hf), Nat.card_eq_fintype_card,
    Nat.card_eq_fintype_card, Fintype.card_subtype_compl, Fintype.card_subtype_eq]
  exact Nat.sub_add_cancel (Fintype.card_pos_iff.mpr ⟨r⟩)

theorem graph_injective (hf : Leads f) (hg : Leads g) (h : graph f = graph g) : f = g := by
  have key : ∀ (n : ℕ) (x : {x // x ≠ r}), depth hf x = n → f x = g x := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro x hx
      have hm : s((x : V), f x) ∈ (graph g).edgeSet := by
        rw [← h, edgeSet_graph hf]; exact ⟨x, rfl⟩
      rw [edgeSet_graph hg] at hm
      obtain ⟨y, hy⟩ := hm
      rcases Sym2.eq_iff.mp hy with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
      · rw [← h₂, Subtype.ext h₁]
      · have lt : depth hf y < n := by rw [h₁, ← hx]; exact depth_lt hf x
        have e := ih _ lt y rfl
        have := depth_lt hf y
        rw [e, h₂, hx] at this
        exact absurd (this.trans lt) (lt_irrefl _)
  exact funext fun x => key _ x rfl

theorem exists_graph_eq (r : V) {T : SimpleGraph V} (hT : T.IsTree) :
    ∃ f : {x // x ≠ r} → V, Leads f ∧ graph f = T := by
  have hc := hT.isConnected
  have hnext : ∀ x : {x // x ≠ r}, ∃ y, T.Adj x y ∧ T.dist y r < T.dist x r := by
    intro x
    obtain ⟨x, hx⟩ := x
    obtain ⟨p, hp⟩ := (hc x r).exists_walk_length_eq_dist
    cases p with
    | nil => exact absurd rfl hx
    | cons hadj q =>
      refine ⟨_, hadj, ?_⟩
      rw [← hp, SimpleGraph.Walk.length_cons]
      exact Nat.lt_succ_of_le (SimpleGraph.dist_le q)
  choose f hadj hlt using hnext
  have hf : Leads f := by
    have : ∀ (n : ℕ) x, T.dist x r = n → ∃ k : ℕ, (step f)^[k] x = r := by
      intro n
      induction n using Nat.strong_induction_on with
      | _ n ih =>
        intro x hx
        by_cases h : x = r
        · exact ⟨0, h⟩
        · obtain ⟨k, hk⟩ := ih _ (hx ▸ hlt ⟨x, h⟩) (f ⟨x, h⟩) rfl
          exact ⟨k + 1, by rw [Function.iterate_succ_apply]; simpa [step, h] using hk⟩
    exact fun x => this _ x rfl
  refine ⟨f, hf, ?_⟩
  have hle : graph f ≤ T := by
    rw [← SimpleGraph.edgeSet_subset_edgeSet, edgeSet_graph hf]
    rintro _ ⟨x, rfl⟩
    exact hadj x
  exact le_antisymm hle
    ((SimpleGraph.isTree_iff_minimal_connected.mp hT).2 (connected_graph hf) hle)

end Graph

/-- **Kirchhoff's matrix-tree theorem.** For a weight `w` on unordered pairs of vertices, the
determinant of the Laplacian with one vertex `r` removed is the sum over the spanning trees of the
product of the weights of their edges. A weight of `0` removes an edge, so this covers every graph
on `V`. -/
theorem matrix_tree [Fintype V] (w : Sym2 V → R) (r : V) [DecidablePred (SimpleGraph.IsTree (V := V))]
    [∀ T : SimpleGraph V, Fintype T.edgeSet] :
    (redLap (fun x y => w s(x, y)) r).det =
      ∑ T : SimpleGraph V with T.IsTree, ∏ e ∈ T.edgeFinset, w e := by
  classical
  rw [det_redLap]
  refine Finset.sum_bij (fun f _ => graph f) (fun f hf => ?_) (fun f hf g hg h => ?_)
    (fun T hT => ?_) (fun f hf => ?_)
  · simpa using isTree_graph (Finset.mem_filter.mp hf).2
  · exact graph_injective (Finset.mem_filter.mp hf).2 (Finset.mem_filter.mp hg).2 h
  · obtain ⟨f, hf, h⟩ := exists_graph_eq r (Finset.mem_filter.mp hT).2
    exact ⟨f, by simpa using hf, h⟩
  · have hL := (Finset.mem_filter.mp hf).2
    have : (graph f).edgeFinset = Finset.univ.image fun x : {x // x ≠ r} => s((x : V), f x) := by
      ext e
      rw [SimpleGraph.mem_edgeFinset, edgeSet_graph hL]
      simp
    rw [this, Finset.prod_image fun x _ y _ h => edge_injective hL h]

end MathlibExt.Electrical.MatrixTree

namespace MathlibExt.Electrical.RNetwork

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V] {R : Type*} [CommRing R]

theorem redLap_eq (N : RNetwork V R) (r : V) : N.redLap r = MatrixTree.redLap N.c r := by
  funext x y
  by_cases h : x = y
  · subst h
    have := add_sum_erase univ (fun z => N.c x z) (mem_univ (x : V))
    simp only [redLap, MatrixTree.redLap, lapOf, degree, if_true, ← this, add_sub_cancel_left]
  · simp [redLap, MatrixTree.redLap, lapOf, h, Subtype.coe_injective.ne h]

/-- **Matrix-tree theorem for a network over a commutative ring.** The determinant of the grounded
Laplacian is the sum over the spanning trees of the products of their conductances. -/
theorem det_redLap_eq_trees (N : RNetwork V R) (r : V)
    [DecidablePred (SimpleGraph.IsTree (V := V))] [∀ T : SimpleGraph V, Fintype T.edgeSet] :
    (N.redLap r).det =
      ∑ T : SimpleGraph V with T.IsTree, ∏ e ∈ T.edgeFinset, Sym2.lift ⟨N.c, N.symm⟩ e := by
  rw [redLap_eq, ← MatrixTree.matrix_tree (Sym2.lift ⟨N.c, N.symm⟩) r]
  rfl

end MathlibExt.Electrical.RNetwork
