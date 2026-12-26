import MathlibExt.Electrical.RingFoster
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

set_option autoImplicit false

/-!
# Kirchhoff's matrix-tree theorem over a commutative ring

`c x y` is a conductance from `x` to `y` in a commutative ring `R`, and `r` is a grounded vertex.
The grounded Laplacian `groundLap c r` acts on the free module on the vertices `x ≠ r` by
`e_x ↦ ∑ z, c x z • (e_x - e_z)`, with `e_r = 0`. For symmetric `c` this is the Laplacian of the
network on potentials that vanish at `r`.

* `det_groundLap` (Tutte's directed form, no symmetry needed): its determinant is the sum, over all
  maps `f` that send each vertex `x ≠ r` to a vertex `f x` and lead every vertex to `r`, of
  `∏ x ≠ r, c x (f x)`.
* `matrix_tree` (Kirchhoff): if `c` is symmetric, given by a weight `w` on unordered pairs, the
  determinant is the sum over spanning trees `T` of the product of `w` over the edges of `T`.
* `RNetwork.det_redLap_eq_trees`: the same for the reduced Laplacian of `RingFoster.lean`. Foster's
  theorem there assumes that this determinant is a unit.

The proof uses only that the determinant is multilinear and alternating. Multilinearity turns the
determinant into a sum over maps `f`, and the coefficient of `f` is the determinant of the family
`e_x - e_{f x}`. If `f` leads to `r`, expand again: a term in which some `e_x` are replaced by
`e_{f x}` has a zero or repeated entry at the replaced vertex nearest to `r`, so only `e` itself
contributes, and the coefficient is `1`. If `f` does not lead to `r` it has a cycle, the members of
the family along the cycle add up to `0`, and the coefficient is `0`.

-- Ref: [biggs1993] N. Biggs, Algebraic Graph Theory, 2nd ed. (1993), Ch. 6.
-/

namespace MathlibExt.Electrical.MatrixTree

open Finset

variable {V : Type*} [DecidableEq V] {R : Type*} [CommRing R]

/-- The basis vector of `z` in the free module on the vertices `≠ r`, with `e_r = 0`. -/
def vert (R : Type*) [CommRing R] (r z : V) : {x // x ≠ r} → R := fun y => if z = y then 1 else 0

theorem vert_root (r : V) : vert R r r = 0 := funext fun y => if_neg fun h => y.2 h.symm

theorem basis_apply [Fintype V] (r : V) (x : {x // x ≠ r}) :
    Pi.basisFun R {x // x ≠ r} x = vert R r x := by
  funext y
  simp [vert, Pi.single_apply, Subtype.ext_iff, eq_comm]

/-- The Laplacian of the conductances `c`, grounded at `r`: `e_x ↦ ∑ z, c x z • (e_x - e_z)`. -/
noncomputable def groundLap [Fintype V] (c : V → V → R) (r : V) :
    Module.End R ({x // x ≠ r} → R) :=
  (Pi.basisFun R {x // x ≠ r}).constr R fun x => ∑ z, c x z • (vert R r x - vert R r z)

/-- One step along `f`, with `r` fixed. -/
def step {r : V} (f : {x // x ≠ r} → V) (x : V) : V := if h : x = r then r else f ⟨x, h⟩

@[simp] theorem step_root {r : V} (f : {x // x ≠ r} → V) : step f r = r := by simp [step]

@[simp] theorem step_val {r : V} (f : {x // x ≠ r} → V) (x : {x // x ≠ r}) : step f x = f x := by
  simp [step, x.2]

/-- `f` leads every vertex to `r`. -/
def Leads {r : V} (f : {x // x ≠ r} → V) : Prop := ∀ x, ∃ n : ℕ, (step f)^[n] x = r

/-- A point that reaches `r` does so in fewer than `|V|` steps. -/
theorem reach_iff [Fintype V] (s : V → V) (x r : V) :
    (∃ n : ℕ, s^[n] x = r) ↔ ∃ n < Fintype.card V, s^[n] x = r := by
  refine ⟨fun h => ⟨Nat.find h, ?_, Nat.find_spec h⟩, fun ⟨n, _, h⟩ => ⟨n, h⟩⟩
  have hinj : Function.Injective fun i : Fin (Nat.find h + 1) => s^[i] x := by
    have key : ∀ i j : ℕ, i < j → j ≤ Nat.find h → s^[i] x ≠ s^[j] x := by
      intro i j hij hj e
      refine Nat.find_min h (m := Nat.find h - j + i) (by omega) ?_
      rw [Function.iterate_add_apply, e, ← Function.iterate_add_apply, Nat.sub_add_cancel hj]
      exact Nat.find_spec h
    intro i j e
    rcases lt_trichotomy (i : ℕ) j with h' | h' | h'
    · exact absurd e (key _ _ h' (Nat.lt_succ_iff.mp j.2))
    · exact Fin.ext h'
    · exact absurd e.symm (key _ _ h' (Nat.lt_succ_iff.mp i.2))
  have := Fintype.card_le_of_injective _ hinj
  rwa [Fintype.card_fin] at this

instance [Fintype V] {r : V} : DecidablePred (Leads (r := r)) := fun f =>
  decidable_of_iff (∀ x, ∃ n < Fintype.card V, (step f)^[n] x = r)
    (forall_congr' fun x => (reach_iff (step f) x r).symm)

theorem det_groundLap_expand [Fintype V] (c : V → V → R) (r : V) :
    LinearMap.det (groundLap c r) = ∑ f : {x // x ≠ r} → V, (∏ x : {x // x ≠ r}, c x (f x)) *
      (Pi.basisFun R {x // x ≠ r}).det fun x => vert R r x - vert R r (f x) := by
  set b := Pi.basisFun R {x // x ≠ r}
  have h : LinearMap.det (groundLap c r) =
      b.det fun x => ∑ z, c x z • (vert R r x - vert R r z) := by
    have := b.det_comp (groundLap c r) b
    rw [b.det_self, mul_one] at this
    rw [← this]
    congr 1
    funext x
    exact b.constr_basis R _ x
  rw [h]
  refine (b.det.toMultilinearMap.map_sum
    (fun (x : {x // x ≠ r}) (z : V) => c x z • (vert R r x - vert R r z))).trans
    (Finset.sum_congr rfl fun f _ => ?_)
  rw [MultilinearMap.map_smul_univ, smul_eq_mul]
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

theorem det_family_of_leads [Fintype V] (hf : Leads f) :
    (Pi.basisFun R {x // x ≠ r}).det (fun x => vert R r x - vert R r (f x)) = 1 := by
  set b := Pi.basisFun R {x // x ≠ r}
  have e : (fun x : {x // x ≠ r} => vert R r x - vert R r (f x)) =
      (fun x : {x // x ≠ r} => -vert R r (f x)) + fun x : {x // x ≠ r} => vert R r x := by
    funext x; simp only [Pi.add_apply]; abel
  rw [e]
  refine (b.det.toMultilinearMap.map_add_univ _ _).trans ?_
  rw [Finset.sum_eq_single ∅]
  · rw [Finset.piecewise_empty]
    have : (fun x : {x // x ≠ r} => vert R r x) = b := funext fun x => (basis_apply r x).symm
    rw [this]; exact b.det_self
  · intro S _ hS
    obtain ⟨x, hx, hmin⟩ := S.exists_min_image (fun x => depth hf x)
      (Finset.nonempty_iff_ne_empty.mpr hS)
    by_cases h : f x = r
    · refine b.det.toMultilinearMap.map_coord_zero x ?_
      rw [Finset.piecewise_eq_of_mem _ _ _ hx, h, vert_root, neg_zero]
    · have hy : (⟨f x, h⟩ : {x // x ≠ r}) ∉ S := fun hy =>
        absurd (hmin _ hy) (not_le.mpr (depth_lt hf x))
      have hne : x ≠ ⟨f x, h⟩ := fun h' => hy (h' ▸ hx)
      set m := S.piecewise (fun x : {x // x ≠ r} => -vert R r (f x)) fun x => vert R r x
      have hm : m = Function.update m x (-(m ⟨f x, h⟩)) := by
        rw [eq_comm, Function.update_eq_self_iff]
        simp only [m, Finset.piecewise_eq_of_mem _ _ _ hx, Finset.piecewise_eq_of_notMem _ _ _ hy]
      change b.det m = 0
      rw [hm, AlternatingMap.map_update_neg, AlternatingMap.map_update_self _ _ hne, neg_zero]
  · simp

end Leads

theorem det_family_of_not_leads [Fintype V] {r : V} {f : {x // x ≠ r} → V} (hf : ¬ Leads f) :
    (Pi.basisFun R {x // x ≠ r}).det (fun x => vert R r x - vert R r (f x)) = 0 := by
  obtain ⟨x₀, hx₀⟩ := not_forall.mp hf
  -- a periodic point `y` on the orbit of `x₀`
  obtain ⟨i, j, hij, he⟩ := Finite.exists_ne_map_eq_of_infinite fun n : ℕ => (step f)^[n] x₀
  wlog hlt : i < j generalizing i j
  · exact this j i hij.symm he.symm (lt_of_le_of_ne (not_lt.mp hlt) hij.symm)
  set y := (step f)^[i] x₀ with hy
  have hper : Function.IsPeriodicPt (step f) (j - i) y := by
    change (step f)^[j - i] y = y
    rw [hy, ← Function.iterate_add_apply, Nat.sub_add_cancel hlt.le]; exact he.symm
  have hpos : 0 < Function.minimalPeriod (step f) y :=
    hper.minimalPeriod_pos (Nat.sub_pos_of_lt hlt)
  have hne : ∀ k : ℕ, (step f)^[k] y ≠ r := fun k h =>
    hx₀ ⟨k + i, by rw [Function.iterate_add_apply]; exact h⟩
  set n := Function.minimalPeriod (step f) y with hn
  let p : ℕ → {x // x ≠ r} := fun k => ⟨(step f)^[k] y, hne k⟩
  set F : {x // x ≠ r} → {x // x ≠ r} → R := fun x => vert R r x - vert R r (f x)
  -- the family adds up to `0` along the cycle
  have hsum : ∑ k ∈ Finset.range n, F (p k) = 0 := by
    have : ∀ k, F (p k) = vert R r ((step f)^[k] y) - vert R r ((step f)^[k + 1] y) := fun k => by
      simp only [F, p]
      rw [Function.iterate_succ_apply', ← step_val f ⟨(step f)^[k] y, hne k⟩]
    rw [Finset.sum_congr rfl fun k _ => this k,
      Finset.sum_range_sub' fun k => vert R r ((step f)^[k] y)]
    rw [hn, Function.iterate_minimalPeriod, Function.iterate_zero, id, sub_self]
  obtain ⟨l, hl⟩ := Nat.exists_eq_succ_of_ne_zero hpos.ne'
  rw [hl, Finset.sum_range_succ'] at hsum
  have h0 : F = Function.update F (p 0) (-∑ k ∈ Finset.range l, F (p (k + 1))) := by
    rw [eq_comm, Function.update_eq_self_iff]
    exact (eq_neg_of_add_eq_zero_right hsum).symm
  rw [h0, AlternatingMap.map_update_neg, AlternatingMap.map_update_sum, neg_eq_zero]
  refine Finset.sum_eq_zero fun k hk => AlternatingMap.map_update_self _ _ fun h => ?_
  have hk' : k + 1 < n := by rw [hl]; exact Nat.succ_lt_succ (Finset.mem_range.mp hk)
  have := (Function.iterate_injOn_Iio_minimalPeriod (f := step f) (x := y)) (Set.mem_Iio.mpr hpos)
    (Set.mem_Iio.mpr hk') (congrArg Subtype.val h)
  exact absurd this (Nat.succ_ne_zero k).symm

/-- **Matrix-tree theorem, directed form** (Tutte). -/
theorem det_groundLap [Fintype V] (c : V → V → R) (r : V) :
    LinearMap.det (groundLap c r) =
      ∑ f : {x // x ≠ r} → V with Leads f, ∏ x : {x // x ≠ r}, c x (f x) := by
  rw [det_groundLap_expand, Finset.sum_filter]
  refine Finset.sum_congr rfl fun f _ => ?_
  split_ifs with h
  · rw [det_family_of_leads h, mul_one]
  · rw [det_family_of_not_leads h, mul_zero]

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
determinant of the Laplacian grounded at `r` is the sum over the spanning trees of the product of
the weights of their edges. A weight of `0` removes an edge, so this covers every graph on `V`. -/
theorem matrix_tree [Fintype V] (w : Sym2 V → R) (r : V)
    [DecidablePred (SimpleGraph.IsTree (V := V))] [∀ T : SimpleGraph V, Fintype T.edgeSet] :
    LinearMap.det (groundLap (fun x y => w s(x, y)) r) =
      ∑ T : SimpleGraph V with T.IsTree, ∏ e ∈ T.edgeFinset, w e := by
  rw [det_groundLap]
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

/-- **Matrix-tree theorem for a network over a commutative ring.** The determinant of the reduced
Laplacian is the sum over the spanning trees of the products of their conductances. -/
theorem det_redLap_eq_trees (N : RNetwork V R) (r : V)
    [DecidablePred (SimpleGraph.IsTree (V := V))] [∀ T : SimpleGraph V, Fintype T.edgeSet] :
    (N.redLap r).det =
      ∑ T : SimpleGraph V with T.IsTree, ∏ e ∈ T.edgeFinset, Sym2.lift ⟨N.c, N.symm⟩ e := by
  rw [← MatrixTree.matrix_tree (Sym2.lift ⟨N.c, N.symm⟩) r]
  set b := Pi.basisFun R {x // x ≠ r} with hb
  have := b.det_comp (MatrixTree.groundLap (fun x y => Sym2.lift ⟨N.c, N.symm⟩ s(x, y)) r) b
  rw [b.det_self, mul_one] at this
  rw [← this, hb, Pi.basisFun_det]
  change (N.redLap r).det = _
  congr 1
  funext x y
  have hc : (MatrixTree.groundLap (fun x y => Sym2.lift ⟨N.c, N.symm⟩ s(x, y)) r) (b x) =
      ∑ z, N.c x z • (MatrixTree.vert R r x - MatrixTree.vert R r z) := b.constr_basis R _ x
  refine Eq.trans ?_ (congrFun hc y).symm
  have hd := add_sum_erase univ (fun z => N.c x z) (mem_univ (x : V))
  simp only [Finset.sum_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, mul_sub,
    Finset.sum_sub_distrib, MatrixTree.vert, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq',
    Finset.mem_univ, if_true]
  by_cases h : (x : V) = y
  · simp only [redLap, lapOf, degree, h, if_true] at hd ⊢
    rw [← hd, add_sub_cancel_left]
  · simp [redLap, lapOf, h]

end MathlibExt.Electrical.RNetwork
