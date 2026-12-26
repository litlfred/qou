import MathlibExt.Electrical.NoncrossingMinors
import MathlibExt.Electrical.Kron
import Mathlib.RingTheory.MvPolynomial.Homogeneous

/-!
# Grove probabilities are integer polynomials in the response matrix and in the resistances

Let `N` be a network with nodes `1, …, n`, and assume that no two disjoint paths join `a` to `c` and
`b` to `d` when `a < b < c < d` (`NodesPlanar`). A network in a disc with its nodes in cyclic order on
the boundary circle has this property. Then, for every noncrossing partition `σ` of the nodes:

* `grove_response`: `grove σ = grove (1|2|⋯|n) * P_σ(L)`, where `P_σ` is a homogeneous polynomial with
  integer coefficients, of degree `n - #blocks of σ`, that does not depend on the network, and
  `L i j`, for `i ≠ j`, is the current that leaves the network at `j` when node `i` has potential `1`
  and all other nodes have potential `0`.
* `grove_resistance`: `grove σ = grove (12⋯n) * Q_σ(r)`, where `Q_σ` is a homogeneous polynomial with
  integer coefficients, of degree `#blocks of σ - 1`, that does not depend on the network, and
  `r i j` is half the effective resistance between the nodes `i` and `j`.

Both hold over a commutative ring, without order or positivity; the second needs that `2` is not a
zero divisor. `kenyon_wilson_response` and `kenyon_wilson_resistance` are the case of a connected
network over an ordered field, where `L` is the Kron-reduced conductance, `r` is `effRes / 2`, and the
normalising sums are positive; there the quotient of grove sums is the quotient of probabilities.

The proof is not the one of the source. A minor of the Laplacian is a signed sum of groves
(`minor_eq_sum_grove`), an integer combination of minors isolates `σ` (`exists_separating`), and each
minor is a determinant in `L`, or in `r`.

## References

* R. W. Kenyon, D. B. Wilson, *Boundary partitions in trees and dimers*, Trans. Amer. Math. Soc. 363
  (2011) 1325–1364, Theorem 1.1. [kenyon-wilson2011]
-/

set_option autoImplicit false

namespace MathlibExt.Electrical.AllMinors

open Finset

section General

variable {V : Type*} [Fintype V] [DecidableEq V] {R : Type*} [CommRing R]

/-! ## Rows of the Laplacian and potentials -/

/-- The combination of the Laplacian rows with coefficients `φ` is the divergence of `φ`. -/
theorem sum_smul_rowLap (N : RNetwork V R) (φ : V → R) :
    ∑ x, φ x • rowLap N.c x = N.lap φ := by
  funext y
  have h1 : ∀ x, N.lap (e R y) x = rowLap N.c x y := by
    intro x
    simp only [RNetwork.lap, rowLap, Finset.sum_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, e,
      eq_comm]
  have h2 := N.green_symm (e R y) φ
  simp only [h1] at h2
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  rw [h2]; simp [e]

omit [DecidableEq V] in
theorem lap_const (N : RNetwork V R) (a : R) : N.lap (fun _ => a) = 0 := by
  funext x; simp [RNetwork.lap]

omit [DecidableEq V] in
theorem lap_sub_const (N : RNetwork V R) (φ : V → R) (a : R) :
    N.lap (fun x => φ x - a) = N.lap φ := by
  funext x; simp [RNetwork.lap]

section Nodes

variable {ι : Type*} [Fintype ι] [DecidableEq ι] (N : RNetwork V R) (ν : ι ↪ V)

omit [DecidableEq ι] in
theorem transversal_univ {σ : Setoid ι} : Transversal σ univ ↔ σ = ⊥ := by
  constructor
  · intro h
    refine Setoid.ext fun i j => ⟨fun hij => ?_, fun hij => hij ▸ σ.refl i⟩
    obtain ⟨a, -, ha⟩ := h i
    exact (ha i ⟨mem_univ _, σ.refl i⟩).trans (ha j ⟨mem_univ _, hij⟩).symm
  · rintro rfl i
    exact ⟨i, ⟨mem_univ _, rfl⟩, fun j hj => (show i = j from hj.2).symm⟩

omit [Fintype ι] [DecidableEq ι] in
theorem transversal_singleton {σ : Setoid ι} {a : ι} : Transversal σ {a} ↔ σ = ⊤ := by
  constructor
  · intro h
    have h' : ∀ i, σ i a := fun i => by
      obtain ⟨b, ⟨hb, hib⟩, -⟩ := h i
      rwa [mem_singleton.1 hb] at hib
    exact Setoid.ext fun i j => ⟨fun _ => trivial, fun _ => σ.trans (h' i) (σ.symm (h' j))⟩
  · rintro rfl i
    exact ⟨a, ⟨mem_singleton_self a, trivial⟩, fun j hj => mem_singleton.1 hj.1⟩

variable [∀ F : SimpleGraph V, DecidableRel F.Adj] [∀ F : SimpleGraph V, Decidable F.IsAcyclic]
  [DecidablePartitions ι]

theorem minor_univ : D (minorRow N ν univ id) = grove N ν ⊥ := by
  rw [minor_eq_sum_grove, sum_eq_single ⊥]
  · have : sgn (⊥ : Setoid ι) univ id = 1 := by
      rw [sgn, if_pos (transversal_univ.2 rfl), ← D_e (V := ι) (R := ℤ)]
      refine congrArg D (funext fun i => funext fun j => ?_)
      simp only [sgnRow, mem_univ, if_true, true_and, id, e]
      exact if_congr Iff.rfl rfl rfl
    rw [this, Int.cast_one, one_mul]
  · intro σ _ hσ
    rw [sgn, if_neg (fun h => hσ (transversal_univ.1 h)), Int.cast_zero, zero_mul]
  · simp

theorem minor_singleton (a : ι) (β : ι → ι) : D (minorRow N ν {a} β) = grove N ν ⊤ := by
  rw [minor_eq_sum_grove, sum_eq_single ⊤]
  · have : sgn (⊤ : Setoid ι) {a} β = 1 := by
      rw [sgn, if_pos (transversal_singleton.2 rfl), ← D_e (V := ι) (R := ℤ)]
      refine congrArg D (funext fun i => funext fun j => ?_)
      by_cases hi : i = a
      · subst hi
        have ht : ∀ k l : ι, (⊤ : Setoid ι) k l := fun _ _ => trivial
        by_cases hj : j = i
        · simp [sgnRow, e, hj, ht]
        · simp [sgnRow, e, hj, Ne.symm hj]
      · simp only [sgnRow, mem_singleton, if_neg hi]
    rw [this, Int.cast_one, one_mul]
  · intro σ _ hσ
    rw [sgn, if_neg (fun h => hσ (transversal_singleton.1 h)), Int.cast_zero, zero_mul]
  · simp

/-- The rows of a minor in terms of the response entries. -/
def respRow (α : Finset ι) (β : ι → ι) (L : ι → ι → R) (i : ι) : ι → R :=
  if i ∈ α then e R (β i) else
    fun j => if i = j then ∑ k ∈ univ.erase i, L i k else - L i j

/-- **A minor of the Laplacian through the response entries.** -/
theorem minor_response (h : ι → V → R) (h1 : ∀ i j, h i (ν j) = if i = j then 1 else 0)
    (h0 : ∀ i x, (∀ j, ν j ≠ x) → N.lap (h i) x = 0) (α : Finset ι) (β : ι → ι) :
    D (minorRow N ν α β)
      = grove N ν ⊥ * D (respRow α β fun i j => - N.lap (h i) (ν j)) := by
  set S : Finset V := univ.map ν with hS
  have hSm : ∀ x, x ∈ S ↔ ∃ i, ν i = x := by simp [hS]
  -- the entries of `respRow` are the currents at the nodes
  have hw : ∀ i, i ∉ α → respRow α β (fun i j => - N.lap (h i) (ν j)) i
      = fun j => N.lap (h i) (ν j) := by
    intro i hi
    funext j
    simp only [respRow, if_neg hi, neg_neg]
    split_ifs with hij
    · subst hij
      have hs := N.sum_lap (h i)
      have hs' : ∑ k, N.lap (h i) (ν k) = 0 := by
        rw [← hs, ← sum_map univ ν (N.lap (h i))]
        refine sum_subset (subset_univ _) fun x _ hx => h0 i x fun j hj => hx ?_
        exact mem_map.2 ⟨j, mem_univ _, hj⟩
      rw [← add_sum_erase univ _ (mem_univ i)] at hs'
      rw [sum_neg_distrib]
      exact (eq_neg_of_add_eq_zero_left hs').symm
    · rfl
  -- row operations with the interior rows
  have hadd := D_addRows S (minorRow N ν α β)
    (Function.extend ν (fun i => if i ∈ α then 0 else h i) 0)
  have hbl := blockD_eq (R := R) ν (respRow α β fun i j => - N.lap (h i) (ν j))
  rw [← hadd, ← minor_univ, ← hbl]
  refine Eq.trans (congrArg D ?_) (D_mul (minorRow N ν univ id) _)
  have hint : ∀ x, x ∉ S → minorRow N ν univ id x = rowLap N.c x := fun x hx => by
    rw [minorRow, if_neg hx]
  have hnode : ∀ i, minorRow N ν univ id (ν i) = e R (ν i) := fun i => by
    rw [minorRow, if_pos (mem_map_of_mem _ (mem_univ _)), ν.injective.extend_apply]; rfl
  -- a pushed row, multiplied out
  have hpush : ∀ w : ι → R, ∑ y, push ν w y • minorRow N ν univ id y = push ν w := by
    intro w
    have : ∀ y, push ν w y • minorRow N ν univ id y = ∑ i, w i • (e R (ν i) y • e R (ν i)) := by
      intro y
      rw [push, Finset.sum_apply, sum_smul]
      refine sum_congr rfl fun i _ => ?_
      rw [Pi.smul_apply, smul_assoc]
      by_cases hy : ν i = y
      · subst hy; rw [hnode]
      · simp [e, hy]
    simp_rw [this]
    rw [sum_comm]
    refine sum_congr rfl fun i _ => ?_
    rw [← smul_sum]
    simp only [e, ite_smul, one_smul, zero_smul, sum_ite_eq, mem_univ, if_true]
  funext x
  by_cases hx : ∃ i, ν i = x
  · obtain ⟨i, rfl⟩ := hx
    rw [if_pos ((hSm _).2 ⟨i, rfl⟩), ν.injective.extend_apply, ν.injective.extend_apply, hpush]
    by_cases hi : i ∈ α
    · have hm : ν i ∈ α.map ν := mem_map_of_mem _ hi
      simp only [if_pos hi, Pi.zero_apply, zero_smul, sum_const_zero, add_zero, minorRow, if_pos hm,
        ν.injective.extend_apply, respRow]
      simp [push, e, ite_smul]
    · have hm : ν i ∉ α.map ν := by simpa using hi
      rw [hw i hi]
      have hrow : minorRow N ν α β (ν i) = rowLap N.c (ν i) := by rw [minorRow, if_neg hm]
      have hrest : ∀ y ∈ univ.filter (· ∉ S), minorRow N ν α β y = rowLap N.c y := by
        intro y hy
        have hy' : y ∉ S := by simpa using hy
        rw [minorRow, if_neg fun h => hy' ((map_subset_map.2 (subset_univ α)) h)]
      rw [hrow, sum_congr rfl fun y hy => by rw [hrest y hy], if_neg hi]
      have hsum : ∑ y, h i y • rowLap N.c y = rowLap N.c (ν i)
          + ∑ y ∈ univ.filter (· ∉ S), h i y • rowLap N.c y := by
        rw [← sum_filter_add_sum_filter_not univ (· ∈ S)]
        congr 1
        rw [filter_mem_eq_inter, univ_inter, hS, sum_map]
        simp [h1, ite_smul]
      rw [← hsum, sum_smul_rowLap]
      funext y
      by_cases hy : ∃ j, ν j = y
      · obtain ⟨j, rfl⟩ := hy; rw [push_apply]
      · rw [h0 i y fun j hj => hy ⟨j, hj⟩, push, Finset.sum_apply]
        refine (sum_eq_zero fun j _ => ?_).symm
        simp [e, show ν j ≠ y from fun h => hy ⟨j, h⟩]
  · have hxS : x ∉ S := fun h => hx ((hSm x).1 h)
    have hxα : x ∉ α.map ν := fun h => hxS ((map_subset_map.2 (subset_univ α)) h)
    rw [if_neg hxS, Function.extend_apply' _ _ _ hx, minorRow, if_neg hxα]
    simp only [e, ite_smul, one_smul, zero_smul, sum_ite_eq, mem_univ, if_true, hint x hxS]

/-! ### Resistances -/

/-- The rows of a minor in terms of the half resistances. -/
def resRow (α : Finset ι) (a₀ : ι) (β : ι → ι) (r : ι → ι → R) (i : ι) : ι → R :=
  if i ∈ α.erase a₀ then
    fun j => r (β i) a₀ + r (β a₀) j - r (β i) j - r (β a₀) a₀
  else e R i

omit [Fintype ι] [DecidableEq ι] [∀ F : SimpleGraph V, DecidableRel F.Adj]
  [∀ F : SimpleGraph V, Decidable F.IsAcyclic] [DecidablePartitions ι] in
/-- Potentials of unit currents between nodes, through the half resistances. -/
theorem potential_eq_resistance (h2 : ∀ x : R, 2 * x = 0 → x = 0) (u : ι → ι → V → R)
    (hu : ∀ i j, N.lap (u i j) = e R (ν i) - e R (ν j)) (r : ι → ι → R)
    (hr : ∀ i j, 2 * r i j = u i j (ν i) - u i j (ν j)) (p q b d : ι) :
    u p q (ν b) - u p q (ν d) = r p d + r q b - r p b - r q d := by
  have pair : ∀ (φ : V → R) i j, ∑ x, φ x * N.lap (u i j) x = φ (ν i) - φ (ν j) := by
    intro φ i j; simp [hu, e, mul_sub, sum_sub_distrib]
  have sym : ∀ i j k l, u i j (ν k) - u i j (ν l) = u k l (ν i) - u k l (ν j) := by
    intro i j k l
    rw [← pair, ← pair, N.green_symm]
  have key : 2 * ((u p q (ν b) - u p q (ν d)) - (r p d + r q b - r p b - r q d)) = 0 := by
    linear_combination -(hr p d) - hr q b + hr p b + hr q d + 2 * sym p q b d - sym q b q d
      + sym q b b d + sym p b p d - sym p b b d - sym p d b d + sym q d b d
  exact sub_eq_zero.1 (h2 _ key)

/-- **A minor of the Laplacian through the half resistances.** -/
theorem minor_resistance (h2 : ∀ x : R, 2 * x = 0 → x = 0) (u : ι → ι → V → R)
    (hu : ∀ i j, N.lap (u i j) = e R (ν i) - e R (ν j)) (r : ι → ι → R)
    (hr : ∀ i j, 2 * r i j = u i j (ν i) - u i j (ν j)) (α : Finset ι) (a₀ : ι) (ha₀ : a₀ ∈ α)
    (β : ι → ι) :
    D (minorRow N ν α β) = grove N ν ⊤ * D (resRow α a₀ β r) := by
  -- the coefficients of the rows of the minor in the rows of the tree minor
  set φ : ι → V → R := fun i => u (β i) (β a₀) with hφ
  set m : ι → V → R := fun i => if i ∈ α.erase a₀ then
    e R (ν a₀) + (fun x => φ i x - φ i (ν a₀)) else e R (ν i) with hm
  have hmem : ∀ i, ν i ∈ α.map ν ↔ i ∈ α := fun i => by simp
  have hsplit : D (minorRow N ν α β)
      = D (minorRow N ν {a₀} β) * D (Function.extend ν m (e R)) := by
    refine Eq.trans (congrArg D ?_) (D_mul (minorRow N ν {a₀} β) _)
    have hrow : ∀ y, y ≠ ν a₀ → minorRow N ν {a₀} β y = rowLap N.c y := fun y hy => by
      rw [minorRow, if_neg (by simpa using hy)]
    have hrow0 : minorRow N ν {a₀} β (ν a₀) = e R (ν (β a₀)) := by
      rw [minorRow, if_pos (by simp), ν.injective.extend_apply]; rfl
    have he : ∀ x, ∑ y, e R x y • minorRow N ν {a₀} β y = minorRow N ν {a₀} β x := by
      intro x; simp only [e, ite_smul, one_smul, zero_smul, sum_ite_eq, mem_univ, if_true]
    funext x
    by_cases hx : ∃ i, ν i = x
    · obtain ⟨i, rfl⟩ := hx
      rw [ν.injective.extend_apply]
      by_cases hi : i ∈ α.erase a₀
      · obtain ⟨hia, hiα⟩ := mem_erase.1 hi
        simp only [hm, if_pos hi, Pi.add_apply, add_smul, sum_add_distrib, he, hrow0]
        have : ∑ y, (φ i y - φ i (ν a₀)) • minorRow N ν {a₀} β y
            = ∑ y, (φ i y - φ i (ν a₀)) • rowLap N.c y := by
          refine sum_congr rfl fun y _ => ?_
          by_cases hy : y = ν a₀
          · rw [hy, sub_self, zero_smul, zero_smul]
          · rw [hrow y hy]
        rw [this, sum_smul_rowLap N fun y => φ i y - φ i (ν a₀), lap_sub_const, hφ, hu, minorRow,
          if_pos ((hmem i).2 hiα), ν.injective.extend_apply]
        simp
      · simp only [hm, if_neg hi, he]
        by_cases hia : i = a₀
        · subst hia
          rw [hrow0, minorRow, if_pos ((hmem i).2 ha₀), ν.injective.extend_apply]; rfl
        · have hiα : i ∉ α := fun h => hi (mem_erase.2 ⟨hia, h⟩)
          rw [hrow _ (ν.injective.ne hia), minorRow, if_neg fun h => hiα ((hmem i).1 h)]
    · have hxα : x ∉ α.map ν := fun h => by
        obtain ⟨i, -, hi⟩ := mem_map.1 h; exact hx ⟨i, hi⟩
      rw [Function.extend_apply' _ _ _ hx, he, hrow x fun h => hx ⟨a₀, h.symm⟩, minorRow, if_neg hxα]
  rw [hsplit, minor_singleton, D_block]
  congr 1
  rw [← D_addRows (α.erase a₀) (resRow α a₀ β r) fun _ y => if y = a₀ then 1 else 0]
  refine congrArg D (funext fun i => ?_)
  have ha' : a₀ ∉ α.erase a₀ := notMem_erase _ _
  by_cases hi : i ∈ α.erase a₀
  · have hs : ∑ y ∈ univ.filter (· ∉ α.erase a₀), (if y = a₀ then (1 : R) else 0) • resRow α a₀ β r y
        = e R a₀ := by
      rw [sum_eq_single a₀]
      · rw [if_pos rfl, one_smul, resRow, if_neg ha']
      · intro y _ hy; rw [if_neg hy, zero_smul]
      · intro h; exact absurd (by simp) h
    rw [if_pos hi, hs]
    funext j
    simp only [hm, if_pos hi, resRow, Pi.add_apply, hφ]
    rw [potential_eq_resistance N ν h2 u hu r hr]
    simp only [e, ν.injective.eq_iff]
    ring
  · funext j
    simp only [hm, if_neg hi, resRow, e, ν.injective.eq_iff]

end Nodes

/-! ## Planarity -/

variable {n : ℕ}

/-- The graph of the edges with nonzero conductance. -/
def support (N : RNetwork V R) : SimpleGraph V where
  Adj x y := x ≠ y ∧ N.c x y ≠ 0
  symm := ⟨fun x y h => ⟨h.1.symm, by rw [N.symm]; exact h.2⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- Two paths that join interlaced pairs of nodes meet. A network drawn in a disc, with its nodes in
order on the boundary circle, has this property. -/
def NodesPlanar (N : RNetwork V R) (ν : Fin n ↪ V) : Prop :=
  ∀ a b c d, a < b → b < c → c < d → ∀ (p : (support N).Walk (ν a) (ν c))
    (q : (support N).Walk (ν b) (ν d)), ∃ x, x ∈ p.support ∧ x ∈ q.support

variable [DecidablePartitions (Fin n)]

section

variable [∀ F : SimpleGraph V, DecidableRel F.Adj] [∀ F : SimpleGraph V, Decidable F.IsAcyclic]

/-- Groves with crossing partitions have weight `0`. -/
theorem grove_eq_zero (N : RNetwork V R) (ν : Fin n ↪ V) (hp : NodesPlanar N ν)
    {σ : Setoid (Fin n)} (hσ : ¬ Noncrossing σ) : grove N ν σ = 0 := by
  refine sum_eq_zero fun F hF => ?_
  by_contra hw
  obtain ⟨-, hFσ⟩ := (mem_filter.1 hF).2
  have hle : F ≤ support N := by
    intro x y hxy
    refine ⟨hxy.ne, fun h0 => hw ?_⟩
    rw [weight]
    exact prod_eq_zero (i := s(x, y)) (by simpa using hxy) h0
  refine hσ fun a b c d hab hbc hcd hac hbd => ?_
  have hr : ∀ i j, σ i j ↔ F.Reachable (ν i) (ν j) := by
    intro i j; rw [← hFσ]; rfl
  obtain ⟨p⟩ := (hr a c).1 hac
  obtain ⟨q⟩ := (hr b d).1 hbd
  obtain ⟨x, hx, hx'⟩ := hp a b c d hab hbc hcd (p.mapLe hle) (q.mapLe hle)
  simp only [SimpleGraph.Walk.mapLe, SimpleGraph.Walk.support_map, SimpleGraph.Hom.coe_ofLE,
    List.map_id] at hx hx'
  exact (hr a b).2 ((p.takeUntil x hx).reachable.trans (q.takeUntil x hx').reachable.symm)

end

/-- An integer combination of minors is the grove sum of `σ`. -/
theorem grove_eq_sum_minor {σ : Setoid (Fin n)} (hσ : Noncrossing σ) :
    ∃ k : Finset (Fin n) × (Fin n → Fin n) → ℤ, (∀ p, k p ≠ 0 → #p.1 = parts σ) ∧
      ∀ {V : Type*} [Fintype V] [DecidableEq V] [∀ F : SimpleGraph V, DecidableRel F.Adj]
        [∀ F : SimpleGraph V, Decidable F.IsAcyclic] {R : Type*} [CommRing R] (N : RNetwork V R)
        (ν : Fin n ↪ V), NodesPlanar N ν →
        grove N ν σ = ∑ p, (k p : R) * D (minorRow N ν p.1 p.2) := by
  obtain ⟨k, hk, hk'⟩ := exists_separating hσ
  refine ⟨k, hk, ?_⟩
  intro V _ _ _ _ R _ N ν hN
  simp_rw [minor_eq_sum_grove, mul_sum]
  rw [sum_comm, sum_eq_single σ]
  · have h := hk' σ hσ
    rw [if_pos rfl] at h
    simp_rw [← mul_assoc]
    rw [← sum_mul]
    have h' : ∑ p, (k p : R) * (sgn σ p.1 p.2 : R) = 1 := by
      rw [← Int.cast_one, ← h, Int.cast_sum]; simp only [Int.cast_mul]
    rw [h', one_mul]
  · intro τ _ hτ
    by_cases hnc : Noncrossing τ
    · have h := hk' τ hnc
      rw [if_neg hτ] at h
      simp_rw [← mul_assoc]
      rw [← sum_mul]
      have h' : ∑ p, (k p : R) * (sgn τ p.1 p.2 : R) = 0 := by
        rw [← Int.cast_zero, ← h, Int.cast_sum]; simp only [Int.cast_mul]
      rw [h', zero_mul]
    · simp [grove_eq_zero N ν hN hnc]
  · simp

/-! ## The polynomials -/

open MvPolynomial

/-- A determinant whose `i`-th row is homogeneous of degree `d i` is homogeneous. -/
theorem D_isHomogeneous {ι τ : Type*} [Fintype ι] [DecidableEq ι] (m : ι → ι → MvPolynomial τ ℤ)
    (d : ι → ℕ) (hm : ∀ i j, (m i j).IsHomogeneous (d i)) : (D m).IsHomogeneous (∑ i, d i) := by
  have h : m = fun i => ∑ j, m i j • e (MvPolynomial τ ℤ) j := funext fun i => expand (m i)
  rw [h]
  have h' : D (fun i => ∑ j, m i j • e (MvPolynomial τ ℤ) j) = _ :=
    (D (V := ι) (R := MvPolynomial τ ℤ)).toMultilinearMap.map_sum
      fun i j => m i j • e (MvPolynomial τ ℤ) j
  rw [h']
  refine IsHomogeneous.sum _ _ _ fun f _ => ?_
  rw [MultilinearMap.map_smul_univ, smul_eq_mul, ← add_zero (∑ i, d i)]
  refine (IsHomogeneous.prod _ _ _ fun i _ => hm i (f i)).mul ?_
  have hc : D (fun i => e (MvPolynomial τ ℤ) (f i)) = C (D fun i => e ℤ (f i)) := by
    rw [D_map]
    refine congrArg D (funext fun i => funext fun j => ?_)
    simp only [e]; split_ifs <;> simp
  exact hc ▸ isHomogeneous_C _ _

/-- The variables: one for every ordered pair of nodes. -/
noncomputable abbrev var (i j : Fin n) : MvPolynomial (Fin n × Fin n) ℤ := X (i, j)

/-- **Kenyon–Wilson, Theorem 1.1, response half, over a commutative ring.** -/
theorem grove_response {σ : Setoid (Fin n)} (hσ : Noncrossing σ) :
    ∃ P : MvPolynomial (Fin n × Fin n) ℤ, P.IsHomogeneous (n - parts σ) ∧
      ∀ {V : Type*} [Fintype V] [DecidableEq V] [∀ F : SimpleGraph V, DecidableRel F.Adj]
        [∀ F : SimpleGraph V, Decidable F.IsAcyclic] {R : Type*} [CommRing R] (N : RNetwork V R)
        (ν : Fin n ↪ V), NodesPlanar N ν →
        ∀ h : Fin n → V → R, (∀ i j, h i (ν j) = if i = j then 1 else 0) →
          (∀ i x, (∀ j, ν j ≠ x) → N.lap (h i) x = 0) →
          ∀ L : Fin n → Fin n → R, (∀ i j, i ≠ j → L i j = - N.lap (h i) (ν j)) →
          grove N ν σ = grove N ν ⊥ * aeval (fun p => L p.1 p.2) P := by
  obtain ⟨k, hk, hk'⟩ := grove_eq_sum_minor hσ
  refine ⟨∑ p, C (k p) * D (respRow p.1 p.2 var), IsHomogeneous.sum _ _ _ fun p _ => ?_, ?_⟩
  · by_cases h0 : k p = 0
    · rw [h0, C_0, zero_mul]; exact isHomogeneous_zero _ _ _
    · have hcard : n - parts σ = 0 + ∑ i : Fin n, if i ∈ p.1 then 0 else 1 := by
        rw [← hk p h0, zero_add]
        have : ∑ i : Fin n, (if i ∈ p.1 then 0 else 1) = #(p.1ᶜ) := by
          rw [card_eq_sum_ones, ← sum_filter_not_add_sum_filter univ (· ∈ p.1)]
          rw [sum_congr rfl (fun i hi => if_neg (mem_filter.1 hi).2),
            sum_congr (s₁ := univ.filter (· ∈ p.1)) rfl (fun i hi => if_pos (mem_filter.1 hi).2),
            sum_const_zero, add_zero]
          congr 1; ext i; simp
        rw [this, card_compl, Fintype.card_fin]
      rw [hcard]
      refine (isHomogeneous_C _ _).mul (D_isHomogeneous _ _ fun i j => ?_)
      by_cases hi : i ∈ p.1
      · simp only [respRow, if_pos hi, e]
        split_ifs
        · exact isHomogeneous_one _ _
        · exact isHomogeneous_zero _ _ _
      · simp only [respRow, if_neg hi]
        split_ifs
        · exact IsHomogeneous.sum _ _ _ fun j _ => isHomogeneous_X _ _
        · exact (isHomogeneous_X _ _).neg
  · intro V _ _ _ _ R _ N ν hN h h1 h0 L hL
    rw [hk' N ν hN, map_sum, mul_sum]
    refine sum_congr rfl fun p _ => ?_
    have hresp : respRow p.1 p.2 (fun i j => - N.lap (h i) (ν j)) = respRow p.1 p.2 L := by
      funext i
      by_cases hi : i ∈ p.1
      · simp only [respRow, if_pos hi]
      · funext j
        simp only [respRow, if_neg hi]
        split_ifs with hij
        · exact sum_congr rfl fun k hk => (hL i k (mem_erase.1 hk).1.symm).symm
        · rw [hL i j hij]
    rw [minor_response N ν h h1 h0, hresp, map_mul, aeval_C]
    have hD : aeval (fun p : Fin n × Fin n => L p.1 p.2) (D (respRow p.1 p.2 var))
        = D (respRow p.1 p.2 L) := by
      refine (D_map ((aeval fun p : Fin n × Fin n => L p.1 p.2) :
        MvPolynomial (Fin n × Fin n) ℤ →ₐ[ℤ] R).toRingHom _).trans ?_
      refine congrArg D (funext fun i => funext fun j => ?_)
      by_cases hi : i ∈ p.1
      · simp only [respRow, if_pos hi, e, AlgHom.toRingHom_eq_coe, RingHom.coe_coe]
        split_ifs <;> simp
      · simp only [respRow, if_neg hi, AlgHom.toRingHom_eq_coe, RingHom.coe_coe]
        split_ifs <;> simp [var]
    rw [hD, algebraMap_int_eq, eq_intCast]
    ring

/-- **Kenyon–Wilson, Theorem 1.1, resistance half, over a commutative ring in which `2` is not a zero
divisor.** -/
theorem grove_resistance (hn : 0 < n) {σ : Setoid (Fin n)} (hσ : Noncrossing σ) :
    ∃ Q : MvPolynomial (Fin n × Fin n) ℤ, Q.IsHomogeneous (parts σ - 1) ∧
      ∀ {V : Type*} [Fintype V] [DecidableEq V] [∀ F : SimpleGraph V, DecidableRel F.Adj]
        [∀ F : SimpleGraph V, Decidable F.IsAcyclic] {R : Type*} [CommRing R] (N : RNetwork V R)
        (ν : Fin n ↪ V), NodesPlanar N ν → (∀ x : R, 2 * x = 0 → x = 0) →
        ∀ (u : Fin n → Fin n → V → R) (r : Fin n → Fin n → R),
          (∀ i j, N.lap (u i j) = e R (ν i) - e R (ν j)) →
          (∀ i j, 2 * r i j = u i j (ν i) - u i j (ν j)) →
          grove N ν σ = grove N ν ⊤ * aeval (fun p => r p.1 p.2) Q := by
  obtain ⟨k, hk, hk'⟩ := grove_eq_sum_minor hσ
  have hparts : 0 < parts σ := by
    haveI : Nonempty (Quotient σ) := ⟨Quotient.mk σ ⟨0, hn⟩⟩
    exact Nat.card_pos
  have hne : ∀ p, k p ≠ 0 → p.1.Nonempty := fun p hp => by
    rw [← card_pos, hk p hp]; exact hparts
  -- a point of `α`
  set a : Finset (Fin n) → Fin n := fun α => if h : α.Nonempty then α.min' h else ⟨0, hn⟩ with ha
  have ham : ∀ α, α.Nonempty → a α ∈ α := fun α h => by
    simp only [ha, dif_pos h]; exact min'_mem _ _
  refine ⟨∑ p, C (k p) * D (resRow p.1 (a p.1) p.2 var), IsHomogeneous.sum _ _ _ fun p _ => ?_, ?_⟩
  · by_cases h0 : k p = 0
    · rw [h0, C_0, zero_mul]; exact isHomogeneous_zero _ _ _
    · have hcard : parts σ - 1 = 0 + ∑ i : Fin n, if i ∈ p.1.erase (a p.1) then 1 else 0 := by
        rw [← hk p h0, zero_add, ← card_erase_of_mem (ham _ (hne p h0)), ← sum_filter,
          card_eq_sum_ones]
        congr 1; ext i; simp
      rw [hcard]
      refine (isHomogeneous_C _ _).mul (D_isHomogeneous _ _ fun i j => ?_)
      by_cases hi : i ∈ p.1.erase (a p.1)
      · simp only [resRow, if_pos hi]
        exact (((isHomogeneous_X _ _).add (isHomogeneous_X _ _)).sub (isHomogeneous_X _ _)).sub
          (isHomogeneous_X _ _)
      · simp only [resRow, if_neg hi, e]
        split_ifs
        · exact isHomogeneous_one _ _
        · exact isHomogeneous_zero _ _ _
  · intro V _ _ _ _ R _ N ν hN h2 u r hu hr
    rw [hk' N ν hN, map_sum, mul_sum]
    refine sum_congr rfl fun p _ => ?_
    by_cases h0 : k p = 0
    · simp [h0]
    rw [minor_resistance N ν h2 u hu r hr p.1 (a p.1) (ham _ (hne p h0)) p.2, map_mul, aeval_C]
    have hD : aeval (fun p : Fin n × Fin n => r p.1 p.2) (D (resRow p.1 (a p.1) p.2 var))
        = D (resRow p.1 (a p.1) p.2 r) := by
      refine (D_map ((aeval fun p : Fin n × Fin n => r p.1 p.2) :
        MvPolynomial (Fin n × Fin n) ℤ →ₐ[ℤ] R).toRingHom _).trans ?_
      refine congrArg D (funext fun i => funext fun j => ?_)
      by_cases hi : i ∈ p.1.erase (a p.1)
      · simp only [resRow, if_pos hi, AlgHom.toRingHom_eq_coe, RingHom.coe_coe]
        simp [var]
      · simp only [resRow, if_neg hi, e, AlgHom.toRingHom_eq_coe, RingHom.coe_coe]
        split_ifs <;> simp
    rw [hD, algebraMap_int_eq, eq_intCast]
    ring

end General

/-! ## Connected networks over an ordered field -/

section Ordered

variable {V : Type*} [Fintype V] [DecidableEq V] {K : Type*} [Field K] [LinearOrder K]
  [IsStrictOrderedRing K]

omit [DecidableEq V] in
theorem weight_nonneg (N : Network V K) (F : SimpleGraph V) [DecidableRel F.Adj] :
    0 ≤ weight (Network.ofNetwork N) F :=
  prod_nonneg fun ed _ => by
    induction ed using Sym2.ind with
    | _ x y => exact N.nonneg x y

/-- In a connected network some map leads to a given nonempty set along edges of positive
conductance. -/
theorem exists_leads_pos (N : Network V K) (hN : N.Connected) {A : Finset V} (hA : A.Nonempty) :
    ∃ f, Leads A f ∧ ∀ x, x ∉ A → 0 < N.c x (f x) := by
  obtain ⟨r, hr⟩ := hA
  let G : SimpleGraph V := SimpleGraph.fromRel N.Adj
  have hG : ∀ x, G.Reachable x r := by
    intro x
    induction hN x r using Relation.ReflTransGen.head_induction_on with
    | refl => exact SimpleGraph.Reachable.refl _
    | @head a b hab _ ih =>
      by_cases h : a = b
      · exact h ▸ ih
      · exact (SimpleGraph.Adj.reachable ((SimpleGraph.fromRel_adj _ _ _).2 ⟨h, .inl hab⟩)).trans ih
  have hnext : ∀ x, ∃ y, (x ∈ A → y = x) ∧ (x ∉ A → 0 < N.c x y ∧ G.dist y r < G.dist x r) := by
    intro x
    by_cases hx : x ∈ A
    · exact ⟨x, fun _ => rfl, fun h => absurd hx h⟩
    · obtain ⟨y, hadj, -, hlt⟩ := exists_step (hG x) fun h => hx (h ▸ hr)
      refine ⟨y, fun h => absurd h hx, fun _ => ⟨?_, hlt⟩⟩
      rcases ((SimpleGraph.fromRel_adj _ _ _).1 hadj).2 with h | h
      · exact h
      · rw [N.symm]; exact h
  choose f h1 h2 using hnext
  refine ⟨f, leads_of_reach h1 ?_, fun x hx => (h2 x hx).1⟩
  have : ∀ (m : ℕ) x, G.dist x r = m → ∃ k : ℕ, f^[k] x ∈ A := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ih =>
      intro x hx
      by_cases h : x ∈ A
      · exact ⟨0, h⟩
      · obtain ⟨k, hk⟩ := ih _ (hx ▸ (h2 x h).2) (f x) rfl
        exact ⟨k + 1, by rwa [Function.iterate_succ_apply]⟩
  exact fun x => this _ x rfl

variable {n : ℕ} [DecidablePartitions (Fin n)]

/-- The two normalising sums of a connected network are positive. -/
theorem grove_pos [∀ F : SimpleGraph V, DecidableRel F.Adj]
    [∀ F : SimpleGraph V, Decidable F.IsAcyclic] (N : Network V K) (hN : N.Connected) (ν : Fin n ↪ V) (hn : 0 < n)
    {σ : Setoid (Fin n)} (hσ : σ = ⊥ ∨ σ = ⊤) : 0 < grove (Network.ofNetwork N) ν σ := by
  obtain ⟨α, hα, hT, huniq⟩ : ∃ α : Finset (Fin n), α.Nonempty ∧ Transversal σ α ∧
      ∀ τ, Transversal τ α → τ = σ := by
    rcases hσ with rfl | rfl
    · exact ⟨univ, ⟨⟨0, hn⟩, mem_univ _⟩, transversal_univ.2 rfl, fun τ h => transversal_univ.1 h⟩
    · exact ⟨{⟨0, hn⟩}, singleton_nonempty _, transversal_singleton.2 rfl,
        fun τ h => transversal_singleton.1 h⟩
  obtain ⟨f, hf, hpos⟩ := exists_leads_pos N hN (hα.map (f := ν))
  rw [← sum_leads_eq_grove _ ν σ α hT]
  refine sum_pos' (fun g _ => prod_nonneg fun x _ => N.nonneg _ _) ⟨f, ?_, ?_⟩
  · exact mem_filter.2 ⟨mem_univ _, hf, huniq _ (transversal_rootPart hf)⟩
  · exact prod_pos fun x hx => hpos x (by simpa using hx)

/-- **Kenyon–Wilson, Theorem 1.1, response half.** For a connected network with `n` nodes, in which
paths between interlaced pairs of nodes meet, the grove sum of a noncrossing partition `σ` divided by
the grove sum of `1|2|⋯|n` is a homogeneous polynomial with integer coefficients, of degree
`n - #blocks of σ`, in the conductances of the network reduced to its nodes. The polynomial depends
only on `σ`. Cited result: kenyon-wilson2011#theorem:1.1 -/
theorem kenyon_wilson_response (hn : 0 < n) {σ : Setoid (Fin n)} (hσ : Noncrossing σ) :
    ∃ P : MvPolynomial (Fin n × Fin n) ℤ, P.IsHomogeneous (n - parts σ) ∧
      ∀ {V : Type*} [Fintype V] [DecidableEq V] [∀ F : SimpleGraph V, DecidableRel F.Adj]
        [∀ F : SimpleGraph V, Decidable F.IsAcyclic] {K : Type*} [Field K] [LinearOrder K]
        [IsStrictOrderedRing K] (N : Network V K) (hN : N.Connected) (ν : Fin n ↪ V)
        (hS : (univ.map ν).Nonempty), NodesPlanar (Network.ofNetwork N) ν →
        grove (Network.ofNetwork N) ν σ / grove (Network.ofNetwork N) ν ⊥
          = MvPolynomial.aeval (fun p : Fin n × Fin n =>
              (N.kron (N.liouville_of_connected hN) hS hN).c
                ⟨ν p.1, mem_map_of_mem ν (mem_univ _)⟩ ⟨ν p.2, mem_map_of_mem ν (mem_univ _)⟩) P := by
  obtain ⟨P, hP, hP'⟩ := grove_response hσ
  refine ⟨P, hP, ?_⟩
  intro V _ _ _ _ K _ _ _ N hN ν hS hpl
  have hL := N.liouville_of_connected hN
  have hmem : ∀ i, ν i ∈ univ.map ν := fun i => mem_map_of_mem ν (mem_univ i)
  rw [div_eq_iff (grove_pos N hN ν hn (.inl rfl)).ne', mul_comm]
  refine hP' (Network.ofNetwork N) ν hpl (fun i => N.ebasis hL hS ⟨ν i, hmem i⟩) (fun i j => ?_)
    (fun i x hx => ?_) (fun i j => (N.kron hL hS hN).c ⟨ν i, hmem i⟩ ⟨ν j, hmem j⟩) fun i j hij => ?_
  · change N.hext hL hS _ (ν j) = _
    rw [N.hext_eq hL hS _ _ (hmem j)]
    simp [Network.delta, ν.injective.eq_iff, eq_comm]
  · rw [Network.ofNetwork_lap]
    refine N.hext_harm hL hS _ x fun h => ?_
    obtain ⟨j, -, hj⟩ := mem_map.1 h
    exact hx j hj
  · change (N.kron hL hS hN).c ⟨ν i, hmem i⟩ ⟨ν j, hmem j⟩ = _
    rw [(N.kron hL hS hN).symm]
    change N.kronC hL hS _ _ = _
    rw [Network.kronC, if_neg fun h => hij (ν.injective (congrArg Subtype.val h)).symm]
    rfl

/-- **Kenyon–Wilson, Theorem 1.1, resistance half.** Under the same hypotheses the grove sum of `σ`
divided by the grove sum of the one-block partition, the sum over spanning trees, is a homogeneous
polynomial with integer coefficients, of degree `#blocks of σ - 1`, in the half effective
resistances between the nodes. The polynomial depends only on `σ`.
Cited result: kenyon-wilson2011#theorem:1.1 -/
theorem kenyon_wilson_resistance (hn : 0 < n) {σ : Setoid (Fin n)} (hσ : Noncrossing σ) :
    ∃ Q : MvPolynomial (Fin n × Fin n) ℤ, Q.IsHomogeneous (parts σ - 1) ∧
      ∀ {V : Type*} [Fintype V] [DecidableEq V] [∀ F : SimpleGraph V, DecidableRel F.Adj]
        [∀ F : SimpleGraph V, Decidable F.IsAcyclic] {K : Type*} [Field K] [LinearOrder K]
        [IsStrictOrderedRing K] (N : Network V K), N.Connected → ∀ ν : Fin n ↪ V,
        NodesPlanar (Network.ofNetwork N) ν →
        grove (Network.ofNetwork N) ν σ / grove (Network.ofNetwork N) ν ⊤
          = MvPolynomial.aeval (fun p : Fin n × Fin n => N.effRes (ν p.1) (ν p.2) / 2) Q := by
  obtain ⟨Q, hQ, hQ'⟩ := grove_resistance hn hσ
  refine ⟨Q, hQ, ?_⟩
  intro V _ _ _ _ K _ _ _ N hN ν hpl
  have hL := N.liouville_of_connected hN
  haveI : Nonempty V := ⟨ν ⟨0, hn⟩⟩
  choose u hu using fun i j : Fin n => N.exists_unit_potential hL (ν i) (ν j)
  rw [div_eq_iff (grove_pos N hN ν hn (.inr rfl)).ne', mul_comm]
  refine hQ' (Network.ofNetwork N) ν hpl (fun x hx => (mul_eq_zero.1 hx).resolve_left two_ne_zero) u
    (fun i j => N.effRes (ν i) (ν j) / 2) (fun i j => ?_) fun i j => ?_
  · rw [Network.ofNetwork_lap, hu]
    funext x; simp [unitSrc, e, eq_comm]
  · rw [mul_div_cancel₀ _ two_ne_zero, N.effRes_eq hL (hu i j)]

end Ordered

end MathlibExt.Electrical.AllMinors
