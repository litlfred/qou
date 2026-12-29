import MathlibExt.Electrical.AllMinors
import Mathlib.Combinatorics.SimpleGraph.Walks.Counting
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite

/-!
# Groves and their node partitions

A *grove* of a network with nodes `ν : ι ↪ V` is a spanning forest in which every tree contains a
node. It partitions the nodes: `i ~ j` when `ν i` and `ν j` lie in the same tree.

* `grove N ν σ`: the sum, over the groves with node partition `σ`, of the product of the conductances
  of their edges.
* `minor_eq_sum_grove`: for a set `α` of nodes and a map `β` of nodes, the determinant of the rows of
  the Laplacian outside `α`, completed by the unit vectors at the nodes `β a`, is
  `∑ σ, sgn σ α β * grove N ν σ`. Here `sgn σ α β` is an integer that depends only on `σ, α, β`; it is
  `0` unless `α` meets every block of `σ` exactly once.

## References

* R. W. Kenyon, D. B. Wilson, *Boundary partitions in trees and dimers*, Trans. Amer. Math. Soc. 363
  (2011) 1325–1364. [kenyon-wilson2011]
-/

set_option autoImplicit false

namespace MathlibExt.Electrical.AllMinors

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V] {R : Type*} [CommRing R]

/-! ## The forest of a map that leads to `A` -/

/-- The graph with the edges `{x, f x}`, `x ∉ A`. -/
def forest (A : Finset V) (f : V → V) : SimpleGraph V :=
  SimpleGraph.fromEdgeSet {ed | ∃ x, x ∉ A ∧ s(x, f x) = ed}

variable {A : Finset V} {f g : V → V}

theorem Leads.ne_self (hf : Leads A f) {x : V} (hx : x ∉ A) : f x ≠ x := fun h =>
  absurd (depth_lt hf hx) (by rw [h]; exact lt_irrefl _)

theorem edgeSet_forest (hf : Leads A f) :
    (forest A f).edgeSet = {ed | ∃ x, x ∉ A ∧ s(x, f x) = ed} := by
  rw [forest, SimpleGraph.edgeSet_fromEdgeSet, sdiff_eq_left, Set.disjoint_left]
  rintro _ ⟨x, hx, rfl⟩ h
  exact hf.ne_self hx (Sym2.mk_isDiag_iff.mp h).symm

theorem forest_adj_step (hf : Leads A f) {x : V} (hx : x ∉ A) : (forest A f).Adj x (f x) := by
  rw [← SimpleGraph.mem_edgeSet, edgeSet_forest hf]; exact ⟨x, hx, rfl⟩

theorem edge_injOn (hf : Leads A f) {x y : V} (hx : x ∉ A) (hy : y ∉ A)
    (h : s(x, f x) = s(y, f y)) : x = y := by
  rcases Sym2.eq_iff.mp h with ⟨h, -⟩ | ⟨h₁, h₂⟩
  · exact h
  · have a := depth_lt hf hx
    have b := depth_lt hf hy
    rw [h₂] at a; rw [← h₁] at b
    exact absurd (a.trans b) (lt_irrefl _)

theorem forest_reachable_root (hf : Leads A f) (x : V) :
    (forest A f).Reachable x (root f x) := by
  refine hf.induction (P := fun x => (forest A f).Reachable x (root f x))
    (fun a ha => ?_) (fun x hx h => ?_) x
  · change (forest A f).Reachable a (root f a)
    rw [hf.root_of_mem ha]
  · change (forest A f).Reachable (f x) (root f (f x)) at h
    rw [hf.root_step] at h
    exact (forest_adj_step hf hx).reachable.trans h

/-- Two vertices are in the same tree when they have the same root. -/
theorem forest_reachable_iff (hf : Leads A f) (x y : V) :
    (forest A f).Reachable x y ↔ root f x = root f y := by
  constructor
  · rintro ⟨p⟩
    induction p with
    | nil => rfl
    | cons h _ ih =>
      refine Eq.trans ?_ ih
      rw [← SimpleGraph.mem_edgeSet, edgeSet_forest hf] at h
      obtain ⟨z, -, hz⟩ := h
      rcases Sym2.eq_iff.mp hz with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact (hf.root_step _).symm
      · exact hf.root_step _
  · intro h
    exact (forest_reachable_root hf x).trans (h ▸ (forest_reachable_root hf y).symm)

theorem forest_isAcyclic (hf : Leads A f) : (forest A f).IsAcyclic := by
  rcases A.eq_empty_or_nonempty with rfl | ⟨r, hr⟩
  · intro v; exact absurd (hf.2 v) (notMem_empty _)
  -- join all points of `A` to one of them: this gives a tree
  let F : {x // x ≠ r} → V := fun x => if (x : V) ∈ A then r else f x
  have hstep : ∀ x, ∃ n : ℕ, (MatrixTree.step F)^[n] x = r := by
    refine hf.induction (fun a ha => ⟨1, ?_⟩) (fun x hx ⟨n, hn⟩ => ⟨n + 1, ?_⟩)
    · by_cases h : a = r
      · simp [MatrixTree.step, h]
      · simp [MatrixTree.step, h, F, ha]
    · have hxr : x ≠ r := fun h => hx (h ▸ hr)
      rw [Function.iterate_succ_apply]
      simpa [MatrixTree.step, hxr, F, hx] using hn
  have hT := MatrixTree.isTree_graph (f := F) hstep
  refine hT.isAcyclic.anti ?_
  rw [← SimpleGraph.edgeSet_subset_edgeSet, edgeSet_forest hf, MatrixTree.edgeSet_graph hstep]
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨⟨x, fun h => hx (h ▸ hr)⟩, by simp [F, hx]⟩

theorem forest_injective (hf : Leads A f) (hg : Leads A g) (h : forest A f = forest A g) :
    f = g := by
  have key : ∀ (n : ℕ) (x : V), depth hf x = n → f x = g x := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro x hx
      by_cases hxA : x ∈ A
      · rw [hf.1 x hxA, hg.1 x hxA]
      have hm : s(x, f x) ∈ (forest A g).edgeSet := by
        rw [← h, edgeSet_forest hf]; exact ⟨x, hxA, rfl⟩
      rw [edgeSet_forest hg] at hm
      obtain ⟨y, hyA, hy⟩ := hm
      rcases Sym2.eq_iff.mp hy with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
      · rw [← h₂, h₁]
      · have lt : depth hf y < n := by rw [h₁, ← hx]; exact depth_lt hf hxA
        have e := ih _ lt y rfl
        have := depth_lt hf hyA
        rw [e, h₂, hx] at this
        exact absurd (this.trans lt) (lt_irrefl _)
  exact funext fun x => key _ x rfl

omit [Fintype V] [DecidableEq V] in
theorem exists_step {F : SimpleGraph V} {x z : V} (h : F.Reachable x z) (hne : x ≠ z) :
    ∃ y, F.Adj x y ∧ F.Reachable y z ∧ F.dist y z < F.dist x z := by
  obtain ⟨p, hp⟩ := h.exists_walk_length_eq_dist
  cases p with
  | nil => exact absurd rfl hne
  | cons hadj q =>
    refine ⟨_, hadj, ⟨q⟩, ?_⟩
    rw [← hp, SimpleGraph.Walk.length_cons]
    exact Nat.lt_succ_of_le (SimpleGraph.dist_le q)

/-- Every forest with exactly one point of `A` in each tree comes from a map that leads to `A`. -/
theorem exists_forest_eq {F : SimpleGraph V} (hF : F.IsAcyclic) {ρ : V → V}
    (hρA : ∀ x, ρ x ∈ A) (hρ : ∀ x, F.Reachable x (ρ x))
    (hu : ∀ x, ∀ a ∈ A, F.Reachable x a → a = ρ x) :
    ∃ f, Leads A f ∧ forest A f = F := by
  have hρa : ∀ a ∈ A, ρ a = a := fun a ha => (hu a a ha (SimpleGraph.Reachable.refl _)).symm
  have hnext : ∀ x, ∃ y, (x ∈ A → y = x) ∧
      (x ∉ A → F.Adj x y ∧ F.dist y (ρ y) < F.dist x (ρ x)) := by
    intro x
    by_cases hx : x ∈ A
    · exact ⟨x, fun _ => rfl, fun h => absurd hx h⟩
    · obtain ⟨y, hadj, hq, hlt⟩ := exists_step (hρ x) fun h => hx (h ▸ hρA x)
      refine ⟨y, fun h => absurd h hx, fun _ => ⟨hadj, ?_⟩⟩
      rwa [← hu y _ (hρA x) hq]
  choose f h1 h2 using hnext
  have hf : Leads A f := by
    refine leads_of_reach h1 ?_
    have : ∀ (n : ℕ) x, F.dist x (ρ x) = n → ∃ k : ℕ, f^[k] x ∈ A := by
      intro n
      induction n using Nat.strong_induction_on with
      | _ n ih =>
        intro x hx
        by_cases h : x ∈ A
        · exact ⟨0, h⟩
        · obtain ⟨k, hk⟩ := ih _ (hx ▸ (h2 x h).2) (f x) rfl
          exact ⟨k + 1, by rwa [Function.iterate_succ_apply]⟩
    exact fun x => this _ x rfl
  refine ⟨f, hf, ?_⟩
  have hle : forest A f ≤ F := by
    rw [← SimpleGraph.edgeSet_subset_edgeSet, edgeSet_forest hf]
    rintro _ ⟨x, hx, rfl⟩
    exact (h2 x hx).1
  refine le_antisymm hle fun x y hxy => ?_
  by_contra hn
  have hb := SimpleGraph.isAcyclic_iff_forall_adj_isBridge.1 hF hxy
  rw [SimpleGraph.isBridge_iff] at hb
  refine hb (SimpleGraph.Reachable.mono (G := forest A f) ?_ ?_)
  · intro p q hpq
    rw [SimpleGraph.deleteEdges_adj]
    refine ⟨hle hpq, fun h => hn ?_⟩
    rw [Set.mem_singleton_iff] at h
    rcases Sym2.eq_iff.1 h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact hpq
    · exact hpq.symm
  · rw [forest_reachable_iff hf]
    have hr : ∀ z, root f z = ρ z := fun z =>
      hu z _ (hf.root_mem z) ((forest_reachable_root hf z).mono hle)
    rw [hr, hr]
    exact (hu y _ (hρA x) (hxy.symm.reachable.trans (hρ x)))

/-! ## Groves -/

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Determinants commute with ring homomorphisms. -/
theorem D_map {S : Type*} [CommRing S] (φ : R →+* S) (m : ι → ι → R) :
    φ (D m) = D fun i j => φ (m i j) := by
  rw [D, D, Pi.basisFun_det_apply, Pi.basisFun_det_apply, RingHom.map_det]; rfl

/-- Every partition of `ι` is decidable. -/
class DecidablePartitions (ι : Type*) where
  /-- Whether `i` and `j` are in the same block. -/
  rel : ∀ σ : Setoid ι, DecidableRel σ

instance [h : DecidablePartitions ι] (σ : Setoid ι) (i j : ι) : Decidable (σ i j) := h.rel σ i j

instance [h : DecidablePartitions ι] : DecidableEq (Setoid ι) := fun σ τ =>
  haveI := h.rel σ
  haveI := h.rel τ
  decidable_of_iff (∀ i j, σ i j ↔ τ i j) ⟨fun h => Setoid.ext h, fun h _ _ => h ▸ Iff.rfl⟩

instance : DecidablePred fun r : ι → ι → Bool => Equivalence fun i j => r i j = true := fun r =>
  decidable_of_iff ((∀ i, r i i = true) ∧ (∀ i j, r i j = true → r j i = true) ∧
      ∀ i j k, r i j = true → r j k = true → r i k = true)
    ⟨fun h => ⟨h.1, fun {i j} => h.2.1 i j, fun {i j k} => h.2.2 i j k⟩,
      fun h => ⟨h.refl, fun _ _ => h.symm, fun _ _ _ => h.trans⟩⟩

instance [h : DecidablePartitions ι] (σ : Setoid ι) : Fintype (Quotient σ) :=
  haveI : DecidableRel ((· ≈ ·) : ι → ι → Prop) := h.rel σ
  Quotient.fintype σ

/-- The partitions of a finite set, when each of them is decidable. -/
instance [DecidablePartitions ι] : Fintype (Setoid ι) :=
  Fintype.ofSurjective
    (fun r : {r : ι → ι → Bool // Equivalence fun i j => r i j = true} => (⟨_, r.2⟩ : Setoid ι))
    fun σ => ⟨⟨fun i j => decide (σ i j), by simpa using σ.iseqv⟩, Setoid.ext fun i j =>
      show decide (σ i j) = true ↔ σ i j from decide_eq_true_iff⟩

/-- The node partition of a graph. -/
def nodePart (ν : ι ↪ V) (F : SimpleGraph V) : Setoid ι := F.reachableSetoid.comap ν

/-- A grove: a forest in which every tree contains a node. -/
def IsGrove (ν : ι ↪ V) (F : SimpleGraph V) : Prop :=
  F.IsAcyclic ∧ ∀ x, ∃ i, F.Reachable x (ν i)

instance (ν : ι ↪ V) (F : SimpleGraph V) [DecidableRel F.Adj] [Decidable F.IsAcyclic] :
    Decidable (IsGrove ν F) := by unfold IsGrove; infer_instance

/-- The weight of a graph: the product of the conductances of its edges. -/
def weight (N : RNetwork V R) (F : SimpleGraph V) [DecidableRel F.Adj] : R :=
  ∏ ed ∈ F.edgeFinset, Sym2.lift ⟨N.c, N.symm⟩ ed

variable [∀ F : SimpleGraph V, DecidableRel F.Adj] [∀ F : SimpleGraph V, Decidable F.IsAcyclic]
  [DecidablePartitions ι]

/-- The weighted number of groves with node partition `σ`. -/
def grove (N : RNetwork V R) (ν : ι ↪ V) (σ : Setoid ι) : R :=
  ∑ F : SimpleGraph V with IsGrove ν F ∧ nodePart ν F = σ, weight N F

/-- `α` meets every block of `σ` exactly once. -/
def Transversal (σ : Setoid ι) (α : Finset ι) : Prop := ∀ i, ∃! a, a ∈ α ∧ σ i a

instance [h : DecidablePartitions ι] (σ : Setoid ι) (α : Finset ι) :
    Decidable (Transversal σ α) := by
  haveI := h.rel σ
  unfold Transversal ExistsUnique; infer_instance

/-- The partition of the nodes by their roots. -/
def rootPart (ν : ι ↪ V) (f : V → V) : Setoid ι := Setoid.ker fun i => root f (ν i)

omit [∀ F : SimpleGraph V, Decidable F.IsAcyclic] in
theorem weight_forest (N : RNetwork V R) (hf : Leads A f) :
    weight N (forest A f) = ∏ x ∈ univ.filter (· ∉ A), N.c x (f x) := by
  have : (forest A f).edgeFinset = (univ.filter (· ∉ A)).image fun x => s(x, f x) := by
    ext ed
    rw [SimpleGraph.mem_edgeFinset, edgeSet_forest hf]
    simp
  rw [weight, this, prod_image]
  · rfl
  · intro x hx y hy h
    exact edge_injOn hf (by simpa using hx) (by simpa using hy) h

omit [DecidableEq ι] in
/-- The groves with partition `σ`, counted by the maps that lead to a transversal of `σ`. -/
theorem sum_leads_eq_grove (N : RNetwork V R) (ν : ι ↪ V) (σ : Setoid ι) (α : Finset ι)
    (hα : Transversal σ α) :
    ∑ f : V → V with Leads (α.map ν) f ∧ rootPart ν f = σ,
      ∏ x ∈ univ.filter (· ∉ α.map ν), N.c x (f x) = grove N ν σ := by
  have hpart : ∀ f, Leads (α.map ν) f → nodePart ν (forest (α.map ν) f) = rootPart ν f := by
    intro f hf
    ext i j
    exact forest_reachable_iff hf _ _
  refine sum_bij (fun f _ => forest (α.map ν) f) (fun f hf => ?_) (fun f hf g hg h => ?_)
    (fun F hF => ?_) (fun f hf => ?_)
  · obtain ⟨hf, hσ⟩ := (mem_filter.1 hf).2
    refine mem_filter.2 ⟨mem_univ _, ⟨forest_isAcyclic hf, fun x => ?_⟩, (hpart f hf).trans hσ⟩
    obtain ⟨i, -, hi⟩ := mem_map.1 (hf.root_mem x)
    exact ⟨i, by rw [hi]; exact forest_reachable_root hf x⟩
  · exact forest_injective (mem_filter.1 hf).2.1 (mem_filter.1 hg).2.1 h
  · obtain ⟨⟨hac, hcov⟩, hσ⟩ := (mem_filter.1 hF).2
    have hr : ∀ i j, σ i j ↔ F.Reachable (ν i) (ν j) := by
      intro i j; rw [← hσ]; rfl
    choose n hn using hcov
    choose a ha hau using hα
    obtain ⟨f, hf, h⟩ := exists_forest_eq (A := α.map ν) hac (ρ := fun x => ν (a (n x)))
      (fun x => mem_map_of_mem _ (ha _).1) (fun x => (hn x).trans ((hr _ _).1 (ha _).2)) (by
        intro x v hv hxv
        obtain ⟨j, hj, rfl⟩ := mem_map.1 hv
        rw [hau (n x) j ⟨hj, (hr _ _).2 ((hn x).symm.trans hxv)⟩])
    exact ⟨f, mem_filter.2 ⟨mem_univ _, hf, by rw [← hpart f hf, h, hσ]⟩, h⟩
  · exact (weight_forest N (mem_filter.1 hf).2.1).symm

/-- The rows on `ι`: at `a ∈ α` the indicator of the point of `α` in the block of `β a`, elsewhere
the unit vector. -/
def sgnRow (σ : Setoid ι) (α : Finset ι) (β : ι → ι) (i : ι) : ι → ℤ :=
  if i ∈ α then fun j => if j ∈ α ∧ σ (β i) j then 1 else 0 else e ℤ i

/-- The sign with which the partition `σ` enters the minor of `α` and `β`: the sign of the
permutation `a ↦ (the point of α in the block of β a)` of `α`, and `0` if this is not a permutation
or if `α` does not meet every block of `σ` exactly once. -/
noncomputable def sgn (σ : Setoid ι) (α : Finset ι) (β : ι → ι) : ℤ :=
  if Transversal σ α then D (sgnRow σ α β) else 0

/-- The rows of the minor: the Laplacian outside `α`, the unit vector at `ν (β a)` at `a ∈ α`. -/
noncomputable def minorRow (N : RNetwork V R) (ν : ι ↪ V) (α : Finset ι) (β : ι → ι) : V → V → R :=
  fun x => if x ∈ α.map ν then e R (Function.extend ν (ν ∘ β) id x) else rowLap N.c x

omit [Fintype ι] [DecidableEq ι] [∀ F : SimpleGraph V, DecidableRel F.Adj]
  [∀ F : SimpleGraph V, Decidable F.IsAcyclic] [DecidablePartitions ι] in
theorem transversal_rootPart {ν : ι ↪ V} {α : Finset ι} (hf : Leads (α.map ν) f) :
    Transversal (rootPart ν f) α := by
  intro i
  obtain ⟨a, ha, hai⟩ := mem_map.1 (hf.root_mem (ν i))
  refine ⟨a, ⟨ha, ?_⟩, ?_⟩
  · change root f (ν i) = root f (ν a)
    rw [hf.root_of_mem (mem_map_of_mem ν ha)]; exact hai.symm
  · rintro b ⟨hb, hib⟩
    have hib' : root f (ν i) = root f (ν b) := hib
    rw [hf.root_of_mem (mem_map_of_mem ν hb), ← hai] at hib'
    exact ν.injective hib'.symm

/-- **Minors of the Laplacian as signed sums of groves.** -/
theorem minor_eq_sum_grove (N : RNetwork V R) (ν : ι ↪ V) (α : Finset ι) (β : ι → ι) :
    D (minorRow N ν α β) = ∑ σ : Setoid ι, (sgn σ α β : R) * grove N ν σ := by
  have hsum : D (minorRow N ν α β) = _ :=
    det_rows N.c (α.map ν) (Function.extend ν (ν ∘ β) id)
  have hroot := fun f (hf : Leads (α.map ν) f) => transversal_rootPart hf
  have hsgn : ∀ f, Leads (α.map ν) f →
      D (fun x => if x ∈ α.map ν then e R (root f (Function.extend ν (ν ∘ β) id x)) else e R x)
        = (sgn (rootPart ν f) α β : R) := by
    intro f hf
    rw [sgn, if_pos (hroot f hf)]
    have h1 := D_block (R := R) ν (fun i => if i ∈ α then e R (root f (ν (β i))) else e R (ν i))
    refine Eq.trans (congrArg D ?_) (h1.trans ?_)
    · funext x
      by_cases hx : ∃ i, ν i = x
      · obtain ⟨i, rfl⟩ := hx
        rw [ν.injective.extend_apply, ν.injective.extend_apply]
        simp
      · rw [if_neg, Function.extend_apply' _ _ _ hx]
        intro h
        obtain ⟨i, -, hi⟩ := mem_map.1 h
        exact hx ⟨i, hi⟩
    · rw [← eq_intCast (Int.castRingHom R), D_map]
      refine congrArg D ?_
      funext i j
      by_cases hi : i ∈ α
      · have hiff : root f (ν (β i)) = ν j ↔ (j ∈ α ∧ rootPart ν f (β i) j) := by
          constructor
          · intro h
            have hj : ν j ∈ α.map ν := h ▸ hf.root_mem _
            refine ⟨by simpa using hj, ?_⟩
            change root f _ = root f _
            rw [h, hf.root_of_mem hj]
          · rintro ⟨hj, h⟩
            have h' : root f (ν (β i)) = root f (ν j) := h
            rw [h', hf.root_of_mem (mem_map_of_mem ν hj)]
        simp only [sgnRow, if_pos hi, e, hiff]
        split_ifs <;> simp
      · simp only [sgnRow, if_neg hi, e, ν.injective.eq_iff]
        split_ifs <;> simp
  rw [hsum]
  have h2 : ∀ σ : Setoid ι, (sgn σ α β : R) * grove N ν σ
      = ∑ f : V → V with Leads (α.map ν) f ∧ rootPart ν f = σ,
        (∏ x ∈ univ.filter (· ∉ α.map ν), N.c x (f x)) * (sgn (rootPart ν f) α β : R) := by
    intro σ
    by_cases hσ : Transversal σ α
    · rw [← sum_leads_eq_grove N ν σ α hσ, mul_sum]
      refine sum_congr rfl fun f hf => ?_
      rw [(mem_filter.1 hf).2.2, mul_comm]
    · rw [sgn, if_neg hσ, Int.cast_zero, zero_mul, sum_eq_zero]
      intro f hf
      have hf' := (mem_filter.1 hf).2
      exact absurd (hf'.2 ▸ hroot f hf'.1) hσ
  rw [sum_congr rfl fun σ _ => h2 σ]
  refine (sum_congr rfl fun f hf => by rw [hsgn f (mem_filter.1 hf).2]).trans
    ((sum_fiberwise (univ.filter fun f : V → V => Leads (α.map ν) f) (rootPart ν) _).symm.trans
      (sum_congr rfl fun σ _ => sum_congr ?_ fun _ _ => rfl))
  ext f; simp

end MathlibExt.Electrical.AllMinors
