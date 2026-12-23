import Mathlib.Data.Sym.Sym2.Order
import Mathlib.Data.Fintype.CardEmbedding
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring

/-!
# Injections and the unordered pairs they mark

An injection `g : I ↪ ℕ` of a finite linear order sends each edge `a < b` of `I` to the unordered pair
`{g a, g b}`. This file counts the injections into `{0, …, N-1}`, shows that permutations of `ℕ` act
transitively on them, and bounds the number of pairs of injections that share an edge
(`card_sharedPairs`). These are the counting steps of the strong law in
`QOU.Transcendental.MathlibExt.InjectionStrongLaw`.

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

namespace InjectionPairs

variable {I : Type*} [Fintype I] [LinearOrder I]

/-- Unordered pairs of distinct natural numbers. -/
abbrev OffDiagPair := {s : Sym2 ℕ // ¬ s.IsDiag}

/-- Pairs `a < b` in `I`. -/
abbrev Edge (I : Type*) [LinearOrder I] := {e : I × I // e.1 < e.2}

omit [Fintype I] in
/-- The unordered pair of labels of an edge. -/
def edgeLabel (g : I ↪ ℕ) (e : Edge I) : OffDiagPair :=
  ⟨s(g e.1.1, g e.1.2), fun h => e.2.ne (g.injective (Sym2.mk_isDiag_iff.1 h))⟩

omit [Fintype I] in
/-- The edges of an injection carry different unordered pairs. -/
theorem edgeLabel_injective (g : I ↪ ℕ) : Function.Injective (edgeLabel g) := by
  rintro ⟨⟨a, b⟩, h⟩ ⟨⟨a', b'⟩, h'⟩ e
  have e := congrArg Subtype.val e
  simp only [edgeLabel, Sym2.eq_iff, g.injective.eq_iff] at e
  rcases e with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rfl
  · exact absurd h (lt_asymm h')

/-- A permutation of `ℕ` acts on unordered pairs. -/
def permPair (π : Equiv.Perm ℕ) : Equiv.Perm OffDiagPair where
  toFun s := ⟨Sym2.map π s.1, fun h => s.2 ((Sym2.isDiag_map π.injective).1 h)⟩
  invFun s := ⟨Sym2.map π.symm s.1, fun h => s.2 ((Sym2.isDiag_map π.symm.injective).1 h)⟩
  left_inv s := by ext1; simp [Sym2.map_map]
  right_inv s := by ext1; simp [Sym2.map_map]

omit [Fintype I] in
/-- Permuting the labels of an injection permutes its unordered pairs. -/
theorem permPair_edgeLabel (π : Equiv.Perm ℕ) (g : I ↪ ℕ) (e : Edge I) :
    permPair π (edgeLabel g e) = edgeLabel (g.trans π.toEmbedding) e := rfl

/-- The injections of `I` into `{0, …, N-1}`. -/
noncomputable def injections (I : Type*) [Fintype I] [LinearOrder I] (N : ℕ) : Finset (I ↪ ℕ) :=
  (Finset.univ : Finset (I ↪ Fin N)).map
    ⟨fun g => g.trans Fin.valEmbedding, fun g g' h => by
      ext i; exact DFunLike.congr_fun h i⟩

/-- Membership means that all labels are below `N`. -/
theorem mem_injections {N : ℕ} {g : I ↪ ℕ} : g ∈ injections I N ↔ ∀ i, g i < N := by
  constructor
  · intro h i
    obtain ⟨g', -, rfl⟩ := Finset.mem_map.1 h
    exact (g' i).2
  · intro h
    refine Finset.mem_map.2 ⟨⟨fun i => ⟨g i, h i⟩, fun i j e => ?_⟩, Finset.mem_univ _, ?_⟩
    · exact g.injective (congrArg Fin.val e)
    · ext i; rfl

/-- There are `N(N-1)⋯(N-|I|+1)` injections. -/
theorem card_injections (N : ℕ) : (injections I N).card = N.descFactorial (Fintype.card I) := by
  rw [injections, Finset.card_map, Finset.card_univ, Fintype.card_embedding_eq, Fintype.card_fin]

/-- Two injections into `{0, …, N-1}` differ by a permutation of `ℕ` that fixes everything from `N` on. -/
theorem exists_perm_injections {N : ℕ} {g g' : I ↪ ℕ} (hg : g ∈ injections I N) (hg' : g' ∈ injections I N) :
    ∃ π : Equiv.Perm ℕ, (∀ i, π (g i) = g' i) ∧ ∀ x, N ≤ x → π x = x := by
  rw [mem_injections] at hg hg'
  let h : I ↪ Fin N := ⟨fun i => ⟨g i, hg i⟩, fun i j e => g.injective (congrArg Fin.val e)⟩
  let h' : I ↪ Fin N := ⟨fun i => ⟨g' i, hg' i⟩, fun i j e => g'.injective (congrArg Fin.val e)⟩
  let e : {x // x ∈ Set.range h} ≃ {x // x ∈ Set.range h'} :=
    (Equiv.ofInjective h h.injective).symm.trans (Equiv.ofInjective h' h'.injective)
  let ρ : Equiv.Perm (Fin N) := e.extendSubtype
  have hρ (i : I) : ρ (h i) = h' i := by
    show e.extendSubtype (h i) = _
    rw [Equiv.extendSubtype_apply_of_mem e _ ⟨i, rfl⟩]
    show ((Equiv.ofInjective h' h'.injective) ((Equiv.ofInjective h h.injective).symm
      ⟨h i, _⟩)).1 = _
    rw [show (⟨h i, ⟨i, rfl⟩⟩ : Set.range h) = Equiv.ofInjective h h.injective i from rfl,
      Equiv.symm_apply_apply]
    rfl
  refine ⟨ρ.extendDomain Fin.equivSubtype, fun i => ?_, fun x hx => ?_⟩
  · have := Equiv.Perm.extendDomain_apply_image ρ (Fin.equivSubtype (n := N)) (h i)
    rw [hρ] at this
    exact this
  · exact Equiv.Perm.extendDomain_apply_not_subtype _ _ (not_lt.2 hx)

/-- The sum of `F` over all injections into `{0, …, N-1}`. -/
noncomputable def injSum {X M : Type*} [AddCommMonoid M] (F : (Edge I → X) → M) (N : ℕ) (y : OffDiagPair → X) : M :=
  ∑ g ∈ injections I N, F fun e => y (edgeLabel g e)

/-- The sum over injections does not change when the labels are permuted. -/
theorem injSum_perm {X M : Type*} [AddCommMonoid M] (F : (Edge I → X) → M) {N K : ℕ} (hK : N ≤ K) {π : Equiv.Perm ℕ} (hπ : ∀ x, N ≤ x → π x = x)
    (y : OffDiagPair → X) : injSum F K (fun s => y (permPair π s)) = injSum F K y := by
  have h1 (x : ℕ) (hx : x < K) : π x < K := by
    by_contra h
    have h2 := hπ (π x) (hK.trans (not_lt.1 h))
    exact h (by rw [π.injective h2]; exact hx)
  have h1' (x : ℕ) (hx : x < K) : π.symm x < K := by
    by_contra h
    have h2 := hπ (π.symm x) (hK.trans (not_lt.1 h))
    rw [Equiv.apply_symm_apply] at h2
    exact h (by rw [← h2]; exact hx)
  unfold injSum
  refine Finset.sum_bij' (fun g _ => g.trans π.toEmbedding) (fun g _ => g.trans π.symm.toEmbedding)
    ?_ ?_ ?_ ?_ ?_
  · intro g hg; exact mem_injections.2 fun i => h1 _ (mem_injections.1 hg i)
  · intro g hg; exact mem_injections.2 fun i => h1' _ (mem_injections.1 hg i)
  · intro g _; ext i; simp
  · intro g _; ext i; simp
  · intro g _; rfl

/-- Prescribing two labels costs a factor `N²`. -/
theorem card_injections_fixed (N : ℕ) {a b : I} (hab : a ≠ b) (p q : ℕ) :
    N ^ 2 * ((injections I N).filter fun g => g a = p ∧ g b = q).card ≤ N ^ Fintype.card I := by
  let c : I → Finset ℕ := fun k => if k = a then {p} else if k = b then {q} else Finset.range N
  have h1 : ((injections I N).filter fun g => g a = p ∧ g b = q).card ≤ (Fintype.piFinset c).card := by
    refine Finset.card_le_card_of_injOn (fun g => (g : I → ℕ)) (fun g hg => ?_)
      fun g _ g' _ h => DFunLike.coe_injective h
    have hg := Finset.mem_filter.1 hg
    refine Fintype.mem_piFinset.2 fun k => ?_
    simp only [c]
    split_ifs with h h'
    · subst h; exact Finset.mem_singleton.2 hg.2.1
    · subst h'; exact Finset.mem_singleton.2 hg.2.2
    · exact Finset.mem_range.2 (mem_injections.1 hg.1 k)
  refine (Nat.mul_le_mul_left _ h1).trans (le_of_eq ?_)
  rw [Fintype.card_piFinset]
  have h2 : ∏ k : I, ((c k).card * ((if k = a then N else 1) * if k = b then N else 1))
      = N ^ Fintype.card I := by
    rw [Finset.prod_congr rfl (g := fun _ => N), Finset.prod_const, Finset.card_univ]
    intro k _
    simp only [c]
    split_ifs with h h'
    · exact absurd (h.symm.trans h') hab
    · simp
    · simp
    · simp
  rw [← h2, Finset.prod_mul_distrib, Finset.prod_mul_distrib, Finset.prod_ite_eq',
    Finset.prod_ite_eq', if_pos (Finset.mem_univ _), if_pos (Finset.mem_univ _)]
  ring

/-- The pairs of injections with a common edge. -/
noncomputable def sharedPairs (I : Type*) [Fintype I] [LinearOrder I] (N : ℕ) :
    Finset ((I ↪ ℕ) × (I ↪ ℕ)) :=
  (injections I N ×ˢ injections I N).filter fun p => ∃ e e', edgeLabel p.1 e = edgeLabel p.2 e'

/-- There are at most `N^|I|` injections. -/
theorem card_injections_le (N : ℕ) : (injections I N).card ≤ N ^ Fintype.card I := by
  rw [card_injections]; exact Nat.descFactorial_le_pow _ _

/-- Pairs of injections with a common edge are rarer by a factor `N²`. -/
theorem card_sharedPairs (N : ℕ) :
    N ^ 2 * (sharedPairs I N).card
      ≤ 2 * Fintype.card (Edge I) ^ 2 * (N ^ Fintype.card I * N ^ Fintype.card I) := by
  let A (e e' : Edge I) (g : I ↪ ℕ) : Finset (I ↪ ℕ) :=
    ((injections I N).filter fun g' => g' e'.1.1 = g e.1.1 ∧ g' e'.1.2 = g e.1.2) ∪
      (injections I N).filter fun g' => g' e'.1.1 = g e.1.2 ∧ g' e'.1.2 = g e.1.1
  have hA (e e' g) : N ^ 2 * (A e e' g).card ≤ 2 * N ^ Fintype.card I := by
    refine (Nat.mul_le_mul_left _ (Finset.card_union_le _ _)).trans ?_
    rw [mul_add, two_mul]
    exact Nat.add_le_add (card_injections_fixed N e'.2.ne _ _) (card_injections_fixed N e'.2.ne _ _)
  have h1 : sharedPairs I N ⊆ (Finset.univ : Finset (Edge I × Edge I)).biUnion fun p =>
      (injections I N).sigma (A p.1 p.2) |>.map ⟨fun x => (x.1, x.2), fun x y h => by
        cases x; cases y; simp only [Prod.mk.injEq] at h; obtain ⟨rfl, rfl⟩ := h; rfl⟩ := by
    rintro ⟨g, g'⟩ h
    obtain ⟨h, e, e', he⟩ := Finset.mem_filter.1 h
    obtain ⟨hg, hg'⟩ := Finset.mem_product.1 h
    refine Finset.mem_biUnion.2 ⟨(e, e'), Finset.mem_univ _, ?_⟩
    refine Finset.mem_map.2 ⟨⟨g, g'⟩, Finset.mem_sigma.2 ⟨hg, ?_⟩, rfl⟩
    have he := congrArg Subtype.val he
    simp only [edgeLabel, Sym2.eq_iff] at he
    rcases he with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact Finset.mem_union_left _ (Finset.mem_filter.2 ⟨hg', h1.symm, h2.symm⟩)
    · exact Finset.mem_union_right _ (Finset.mem_filter.2 ⟨hg', h2.symm, h1.symm⟩)
  calc N ^ 2 * (sharedPairs I N).card
      ≤ N ^ 2 * ∑ p : Edge I × Edge I, ∑ g ∈ injections I N, (A p.1 p.2 g).card := by
        refine Nat.mul_le_mul_left _ ((Finset.card_le_card h1).trans ?_)
        refine Finset.card_biUnion_le.trans (Finset.sum_le_sum fun p _ => ?_)
        rw [Finset.card_map, Finset.card_sigma]
    _ = ∑ p : Edge I × Edge I, ∑ g ∈ injections I N, N ^ 2 * (A p.1 p.2 g).card := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun _ _ => Finset.mul_sum _ _ _
    _ ≤ ∑ _p : Edge I × Edge I, ∑ _g ∈ injections I N, 2 * N ^ Fintype.card I :=
        Finset.sum_le_sum fun p _ => Finset.sum_le_sum fun g _ => hA _ _ _
    _ = Fintype.card (Edge I) ^ 2 * ((injections I N).card * (2 * N ^ Fintype.card I)) := by
        rw [Finset.sum_const, Finset.sum_const, Finset.card_univ, Fintype.card_prod, smul_eq_mul,
          smul_eq_mul, pow_two]
    _ ≤ Fintype.card (Edge I) ^ 2 * (N ^ Fintype.card I * (2 * N ^ Fintype.card I)) := by
        gcongr; exact card_injections_le N
    _ = _ := by ring

/-- The smaller and the larger element of an unordered pair. -/
def orderedPair (s : OffDiagPair) : {p : ℕ × ℕ // p.1 < p.2} :=
  ⟨(s.1.inf, s.1.sup), by
    obtain ⟨s, hs⟩ := s
    induction s using Sym2.ind with
    | _ x y => exact min_lt_max.2 fun h => hs (Sym2.mk_isDiag_iff.2 h)⟩

/-- An unordered pair is determined by its smaller and larger element. -/
theorem orderedPair_injective : Function.Injective orderedPair := by
  rintro ⟨s, hs⟩ ⟨s', hs'⟩ h
  have h := congrArg Subtype.val h
  refine Subtype.ext ?_
  induction s using Sym2.ind with
  | _ x y =>
    induction s' using Sym2.ind with
    | _ x' y' =>
      simp only [orderedPair, Sym2.inf_mk, Sym2.sup_mk, Prod.mk.injEq] at h
      obtain ⟨h1, h2⟩ := h
      rw [Sym2.eq_iff]
      rcases le_total x y with a | a <;> rcases le_total x' y' with a' | a' <;>
        simp only [min_eq_left a, min_eq_right a, max_eq_left a, max_eq_right a, min_eq_left a',
          min_eq_right a', max_eq_left a', max_eq_right a'] at h1 h2 <;> simp [h1, h2]

end InjectionPairs
