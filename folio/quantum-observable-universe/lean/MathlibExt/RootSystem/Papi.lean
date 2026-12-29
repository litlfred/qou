import Mathlib.Data.List.Infix
import Mathlib.Data.List.Nodup
import Mathlib.Data.List.Perm.Subperm
import Mathlib.Data.Fintype.EquivFin
import Mathlib.LinearAlgebra.RootSystem.Base
import Mathlib.LinearAlgebra.RootSystem.WeylGroup

/-!
# Papi's theorem: reduced words of the longest element and convex orders

Let `Φ` be a finite reduced crystallographic root system with a base, and `w₀` the longest element
of its Weyl group. A reduced word `w₀ = s_{i₁} ⋯ s_{i_N}` lists the positive roots as
`β_k = s_{i₁} ⋯ s_{i_{k-1}} α_{i_k}`. Papi's theorem says that this is a bijection from the reduced
words of `w₀` to the convex orders of `Φ⁺`: the total orders in which a root `β + β''` always lies
between `β` and `β''`.

* `elt b l`: the product of the simple reflections of a word `l`, in the Weyl group;
* `roots b l`: the list `β₁, …, β_N` of a word (`getElem_roots`);
* `len b w`: the length of `w`, the least length of a word;
* `IsLongest b w`: `w` has the greatest length in the Weyl group; it exists
  (`exists_isLongest`) and is unique (`IsLongest.eq`);
* `IsConvex b r`: `r` is a convex total order of the positive roots;
* `papi`: the theorem.

The root pairing is over a commutative domain `R` of characteristic zero, which is the generality
of Mathlib's positive roots; `R` need not be a field, and the roots need not span.

## Method

The word `l` is reduced exactly when all roots of `roots b l` are positive (`posWord_iff`), and then
the list contains exactly the positive roots that the inverse of `elt b l` makes negative. This
gives the order property at each initial part of the word. Conversely, the first root `α` of a
convex order is simple, and after the reflection `s_α` the order with `α` moved to the end is again
convex (`IsConvexList.rotate`), so the word can be read off one letter at a time.

## References

* P. Papi, *A characterization of a special ordering in a root system*, Proc. Amer. Math. Soc. 120
  (1994), 661–665.
* B. Salisbury, A. Schultze, P. Tingley, *Combinatorial descriptions of the crystal structure on
  certain PBW bases*, arXiv:1606.01978, Theorem 2.5. [salisbury-schultze-tingley2017]
-/

namespace MathlibExt.RootSystem.Papi

open RootPairing

/-! ## Total orders and lists -/

/-- `x` comes before `y` in `L` if `[x, y]` is a sublist of `L`. -/
theorem pair_cons {α : Type*} {a x y : α} {L : List α} :
    [x, y].Sublist (a :: L) ↔ (x = a ∧ y ∈ L) ∨ [x, y].Sublist L := by
  rw [List.sublist_cons_iff]
  constructor
  · rintro (h | ⟨r, h, h'⟩)
    · exact .inr h
    · simp only [List.cons.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      exact .inl ⟨rfl, List.singleton_sublist.1 h'⟩
  · rintro (⟨rfl, h⟩ | h)
    · exact .inr ⟨[y], rfl, List.singleton_sublist.2 h⟩
    · exact .inl h

theorem pair_append {α : Type*} {x y : α} {L L' : List α} (h : x ∈ L) (h' : y ∈ L') :
    [x, y].Sublist (L ++ L') :=
  (List.singleton_sublist.2 h).append (List.singleton_sublist.2 h')


theorem pair_total {α : Type*} {x y : α} {L : List α} (hx : x ∈ L) (hy : y ∈ L) :
    [x, y].Sublist L ∨ x = y ∨ [y, x].Sublist L := by
  induction L with
  | nil => simp at hx
  | cons a L ih =>
    rw [pair_cons, pair_cons]
    rcases List.mem_cons.1 hx with rfl | hx' <;> rcases List.mem_cons.1 hy with rfl | hy'
    · exact .inr (.inl rfl)
    · exact .inl (.inl ⟨rfl, hy'⟩)
    · exact .inr (.inr (.inl ⟨rfl, hx'⟩))
    · exact (ih hx' hy').imp .inr (Or.imp_right .inr)

theorem pair_trans {α : Type*} {x y z : α} {L : List α} (hL : L.Nodup) (h : [x, y].Sublist L)
    (h' : [y, z].Sublist L) : [x, z].Sublist L := by
  induction L with
  | nil => simp at h
  | cons a L ih =>
    obtain ⟨ha, hL⟩ := List.nodup_cons.1 hL
    have hy : y ∈ L := (pair_cons.1 h).elim And.right fun h => h.subset (by simp)
    rcases pair_cons.1 h' with ⟨rfl, -⟩ | h₂
    · exact absurd hy ha
    · rcases pair_cons.1 h with ⟨rfl, -⟩ | h
      · exact pair_cons.2 (.inl ⟨rfl, h₂.subset (List.mem_cons_of_mem _ List.mem_cons_self)⟩)
      · exact pair_cons.2 (.inr (ih hL h h₂))

/-- A list without repetitions is determined by its elements and their order. -/
theorem eq_of_pairs {α : Type*} {A B : List α} (hA : A.Nodup) (hB : B.Nodup)
    (hm : ∀ x, x ∈ A ↔ x ∈ B) (h : ∀ x y, [x, y].Sublist A → [x, y].Sublist B) : A = B := by
  induction A generalizing B with
  | nil => exact (List.eq_nil_iff_forall_not_mem.2 fun x hx => by simpa using (hm x).2 hx).symm
  | cons a A ih =>
    rcases B with - | ⟨c, B⟩
    · simpa using (hm a).1 List.mem_cons_self
    obtain ⟨ha, hA⟩ := List.nodup_cons.1 hA
    obtain ⟨hc, hB'⟩ := List.nodup_cons.1 hB
    obtain rfl : a = c := by
      rcases List.mem_cons.1 ((hm c).2 List.mem_cons_self) with e | e
      · exact e.symm
      · rcases pair_cons.1 (h a c (pair_cons.2 (.inl ⟨rfl, e⟩))) with ⟨e, -⟩ | h'
        · exact e
        · exact absurd (h'.subset (by simp)) hc
    refine congrArg (a :: ·) (ih hA hB' (fun x => ?_) fun x y hxy => ?_)
    · have := hm x
      rw [List.mem_cons, List.mem_cons] at this
      exact ⟨fun hx => (this.1 (.inr hx)).resolve_left fun e => ha (e ▸ hx),
        fun hx => (this.2 (.inr hx)).resolve_left fun e => hc (e ▸ hx)⟩
    · rcases pair_cons.1 (h x y (pair_cons.2 (.inr hxy))) with ⟨rfl, -⟩ | h'
      · exact absurd (hxy.subset (by simp)) ha
      · exact h'

theorem exists_insert {α : Type*} {r : α → α → Prop} [IsStrictTotalOrder α r] (a : α) (L : List α)
    (ha : a ∉ L) (hL : L.Pairwise r) :
    ∃ L' : List α, (∀ x, x ∈ L' ↔ x = a ∨ x ∈ L) ∧ L'.Pairwise r := by
  induction L with
  | nil => exact ⟨[a], by simp, List.pairwise_singleton r a⟩
  | cons c L ih =>
    obtain ⟨h1, h2⟩ := List.pairwise_cons.1 hL
    rcases trichotomous_of r a c with h | h | h
    · refine ⟨a :: c :: L, by simp, List.pairwise_cons.2 ⟨fun x hx => ?_, hL⟩⟩
      rcases List.mem_cons.1 hx with rfl | hx
      · exact h
      · exact _root_.trans h (h1 x hx)
    · exact absurd (h ▸ List.mem_cons_self) ha
    · obtain ⟨L', hm, hp⟩ := ih (fun h => ha (List.mem_cons_of_mem _ h)) h2
      refine ⟨c :: L', fun x => ?_, List.pairwise_cons.2 ⟨fun x hx => ?_, hp⟩⟩
      · rw [List.mem_cons, hm, List.mem_cons]; tauto
      · rcases (hm x).1 hx with rfl | hx
        · exact h
        · exact h1 x hx

/-- A total order of a finite set lists its elements. -/
theorem exists_sorted {α : Type*} [Finite α] (r : α → α → Prop) [IsStrictTotalOrder α r] :
    ∃ L : List α, (∀ x, x ∈ L) ∧ L.Pairwise r := by
  obtain ⟨U, hU, hm⟩ := Finite.exists_univ_list α
  suffices H : ∀ U : List α, U.Nodup → ∃ L : List α, (∀ x, x ∈ L ↔ x ∈ U) ∧ L.Pairwise r by
    obtain ⟨L, h1, h2⟩ := H U hU
    exact ⟨L, fun x => (h1 x).2 (hm x), h2⟩
  intro U hU
  induction U with
  | nil => exact ⟨[], by simp, List.Pairwise.nil⟩
  | cons a U ih =>
    obtain ⟨h1, h2⟩ := List.nodup_cons.1 hU
    obtain ⟨L, h3, h4⟩ := ih h2
    obtain ⟨L', h5, h6⟩ := exists_insert a L (fun h => h1 ((h3 a).1 h)) h4
    exact ⟨L', fun x => by rw [h5, h3, List.mem_cons], h6⟩

/-- For a list that is ordered by `r`, coming earlier in the list is `r`. -/
theorem pair_iff {α : Type*} {r : α → α → Prop} [IsStrictTotalOrder α r] {L : List α}
    (hL : L.Pairwise r) {x y : α} (hx : x ∈ L) (hy : y ∈ L) : [x, y].Sublist L ↔ r x y := by
  refine ⟨fun h => List.pairwise_iff_forall_sublist.1 hL h, fun h => ?_⟩
  induction L with
  | nil => simp at hx
  | cons a L ih =>
    obtain ⟨h1, h2⟩ := List.pairwise_cons.1 hL
    rcases List.mem_cons.1 hx with rfl | hx' <;> rcases List.mem_cons.1 hy with rfl | hy'
    · exact absurd h (irrefl _)
    · exact pair_cons.2 (.inl ⟨rfl, hy'⟩)
    · exact absurd h (asymm (h1 _ hx'))
    · exact pair_cons.2 (.inr (ih h2 hx' hy'))

variable {ι R M N : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
  {P : RootPairing ι R M N}

/-! ## The action of the Weyl group on the roots -/

theorem root_act (g : P.Aut) (x : ι) : P.root (g.indexEquiv x) = g • P.root x :=
  Equiv.root_indexEquiv_eq_smul P x g

theorem act_mul (g h : P.Aut) (x : ι) : (g * h).indexEquiv x = g.indexEquiv (h.indexEquiv x) :=
  P.root.injective <| by rw [root_act, root_act, root_act, mul_smul]

theorem act_one (x : ι) : (1 : P.Aut).indexEquiv x = x :=
  P.root.injective <| by rw [root_act, one_smul]

theorem act_inv_act (g : P.Aut) (x : ι) : g⁻¹.indexEquiv (g.indexEquiv x) = x := by
  rw [← act_mul, inv_mul_cancel, act_one]

theorem act_act_inv (g : P.Aut) (x : ι) : g.indexEquiv (g⁻¹.indexEquiv x) = x := by
  rw [← act_mul, mul_inv_cancel, act_one]

theorem root_neg (x : ι) : P.root (P.reflectionPerm x x) = -P.root x := by
  rw [root_reflectionPerm, reflection_apply_self]

/-- An automorphism commutes with the negation of roots. -/
theorem act_neg (g : P.Aut) (x : ι) :
    g.indexEquiv (P.reflectionPerm x x) = P.reflectionPerm (g.indexEquiv x) (g.indexEquiv x) :=
  P.root.injective <| by rw [root_act, root_neg, root_neg, root_act, smul_neg]

/-- The reflection at `g(α)` is `g s_α g⁻¹`. -/
theorem reflection_act_mul (g : P.Aut) (x : ι) :
    Equiv.reflection P (g.indexEquiv x) * g = g * Equiv.reflection P x := by
  apply Equiv.weightHom_injective P
  ext m
  change Equiv.reflection P (g.indexEquiv x) • g • m = g • Equiv.reflection P x • m
  rw [Equiv.reflection_smul, Equiv.reflection_smul, reflection_apply, reflection_apply, smul_sub,
    smul_comm g, root_act]
  congr 2
  have h1 : P.coroot x = g.coweightMap (P.coroot (g.indexEquiv x)) :=
    by
    rw [Hom.coroot_coweightMap_apply P P (g.indexEquiv x) g.toHom, _root_.Equiv.symm_apply_apply]
  have h2 := LinearMap.congr_fun (Hom.weight_coweight_transpose_apply (P := P) (Q := P)
    (P.coroot (g.indexEquiv x)) g.toHom) m
  rw [← h1] at h2
  exact h2

/-! ## Words -/

variable (b : P.Base)

/-- The element `s_{i₁} ⋯ s_{i_r}` of the word `i₁, …, i_r`. -/
noncomputable def elt (l : List b.support) : P.Aut :=
  (l.map fun i : b.support => Equiv.reflection P i).prod

/-- The roots `β_k = s_{i₁} ⋯ s_{i_{k-1}} α_{i_k}` of the word `i₁, …, i_r`; see `getElem_roots`. -/
def roots : List b.support → List ι
  | [] => []
  | i :: l => i :: (roots l).map (P.reflectionPerm i)

theorem elt_nil : elt b [] = 1 := rfl

theorem elt_cons (i : b.support) (l : List b.support) :
    elt b (i :: l) = Equiv.reflection P i * elt b l := by simp [elt]

theorem elt_append (l m : List b.support) : elt b (l ++ m) = elt b l * elt b m := by simp [elt]

theorem elt_cons_act (i : b.support) (l : List b.support) (x : ι) :
    (elt b (i :: l)).indexEquiv x = P.reflectionPerm i ((elt b l).indexEquiv x) := by
  rw [elt_cons, act_mul]; rfl

theorem elt_cons_inv (i : b.support) (l : List b.support) (x : ι) :
    (elt b (i :: l))⁻¹.indexEquiv x = (elt b l)⁻¹.indexEquiv (P.reflectionPerm i x) := by
  rw [elt_cons, mul_inv_rev, Equiv.reflection_inv, act_mul]; rfl

theorem roots_append (l m : List b.support) :
    roots b (l ++ m) = roots b l ++ (roots b m).map (elt b l).indexEquiv := by
  induction l with
  | nil =>
    have : ((elt b []).indexEquiv : ι → ι) = id := funext fun x => act_one x
    rw [this]; simp [roots]
  | cons i l ih =>
    have : ((elt b (i :: l)).indexEquiv : ι → ι) = P.reflectionPerm i ∘ (elt b l).indexEquiv :=
      funext fun x => elt_cons_act b i l x
    rw [this]
    simp [roots, ih]

theorem length_roots (l : List b.support) : (roots b l).length = l.length := by
  induction l with
  | nil => rfl
  | cons i l ih => simp [roots, ih]

theorem roots_split (l m : List b.support) (j : b.support) :
    roots b (l ++ j :: m) = roots b l ++ (elt b l).indexEquiv j ::
      ((roots b m).map (P.reflectionPerm j)).map (elt b l).indexEquiv := by
  rw [roots_append]; rfl

/-- `β_k = s_{i₁} ⋯ s_{i_{k-1}} α_{i_k}`. -/
theorem getElem_roots (l : List b.support) (k : ℕ) (hk : k < l.length) :
    (roots b l)[k]'(by rwa [length_roots]) = (elt b (l.take k)).indexEquiv l[k] := by
  have h := roots_split b (l.take k) (l.drop (k + 1)) (l[k] : b.support)
  have e : l.take k ++ (l[k] : b.support) :: l.drop (k + 1) = l := by simp
  rw [e] at h
  have hl : (roots b (l.take k)).length = k := by rw [length_roots, List.length_take]; omega
  simp only [h]
  rw [List.getElem_append_right (by omega)]
  simp [hl]

theorem mem_roots {l : List b.support} {x : ι} (h : x ∈ roots b l) :
    ∃ (l₁ : List b.support) (j : b.support) (l₂ : List b.support),
      l = l₁ ++ j :: l₂ ∧ x = (elt b l₁).indexEquiv j := by
  obtain ⟨k, hk, rfl⟩ := List.getElem_of_mem h
  have hk' : k < l.length := by rwa [length_roots] at hk
  exact ⟨l.take k, (l[k] : b.support), l.drop (k + 1), by simp, getElem_roots b l k hk'⟩

theorem roots_injective : Function.Injective (roots b) := by
  intro l
  induction l with
  | nil => intro m h; cases m with
    | nil => rfl
    | cons j m => simp [roots] at h
  | cons i l ih => intro m h; cases m with
    | nil => simp [roots] at h
    | cons j m =>
      simp only [roots, List.cons.injEq] at h
      obtain ⟨h1, h2⟩ := h
      obtain rfl : i = j := Subtype.ext h1
      rw [ih (List.map_injective_iff.2 (P.reflectionPerm i).injective h2)]

/-! ## Signs of roots -/

variable [CharZero R]

theorem pos_neg_iff (x : ι) : b.IsPos (P.reflectionPerm x x) ↔ ¬b.IsPos x :=
  Base.IsPos.neg_iff_not b x

variable {b}

theorem not_pos_add {x y z : ι} (hx : ¬b.IsPos x) (hy : ¬b.IsPos y)
    (h : P.root z = P.root x + P.root y) : ¬b.IsPos z := by
  rw [← pos_neg_iff] at hx hy ⊢
  exact hx.add hy (by rw [root_neg, root_neg, root_neg, h, neg_add])

theorem root_ne_zero (x : ι) : P.root x ≠ 0 := P.ne_zero x

/-- A simple root is not a sum of two positive roots. -/
theorem not_simple_of_add {x y z : ι} (hx : b.IsPos x) (hy : b.IsPos y)
    (h : P.root z = P.root x + P.root y) : z ∉ b.support := fun hz => by
  have := b.height_add h
  rw [Base.height_one_of_mem_support hz] at this
  rw [Base.isPos_iff] at hx hy
  omega

/-- A word is positive if all its roots are. -/
def PosWord (l : List b.support) : Prop := ∀ x ∈ roots b l, b.IsPos x

variable [Finite ι] [IsDomain R] [P.IsCrystallographic] [P.IsReduced]

theorem pos_reflection {i x : ι} (hi : i ∈ b.support) (hx : b.IsPos x) (h : x ≠ i) :
    b.IsPos (P.reflectionPerm i x) := hx.reflectionPerm hi h

/-- A positive root that the inverse of the word makes negative is one of its roots. -/
theorem mem_roots_of_neg (l : List b.support) {x : ι} (hx : b.IsPos x)
    (h : ¬b.IsPos ((elt b l)⁻¹.indexEquiv x)) : x ∈ roots b l := by
  induction l generalizing x with
  | nil => rw [elt_nil, inv_one, act_one] at h; exact absurd hx h
  | cons i l ih =>
    rw [elt_cons_inv] at h
    rcases eq_or_ne x i with rfl | hi
    · exact List.mem_cons_self
    · refine List.mem_cons_of_mem _ (List.mem_map.2 ⟨_, ih (pos_reflection i.2 hx hi) h, ?_⟩)
      exact P.reflectionPerm_self i x

/-- If a root of a word is negative, its opposite is a root of the word too. -/
theorem neg_mem_roots (l : List b.support) {x : ι} (hx : x ∈ roots b l) (h : ¬b.IsPos x) :
    P.reflectionPerm x x ∈ roots b l := by
  induction l generalizing x with
  | nil => simp [roots] at hx
  | cons i l ih =>
    rcases List.mem_cons.1 hx with rfl | hx
    · exact absurd (Base.isPos_of_mem_support i.2) h
    · obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
      have e := act_neg (Equiv.reflection P i) y
      by_cases hp : b.IsPos y
      · have : y = i := by
          by_contra hne
          exact h (pos_reflection i.2 hp hne)
        subst this
        rw [show P.reflectionPerm (P.reflectionPerm i i) (P.reflectionPerm i i) = (i : ι) from
          P.indexNeg.neg_neg i]
        exact List.mem_cons_self
      · exact List.mem_cons_of_mem _ (List.mem_map.2 ⟨_, ih hy hp, e⟩)

theorem PosWord.tail {i : b.support} {l : List b.support} (h : PosWord (i :: l)) : PosWord l := by
  intro y hy
  by_contra hp
  have h1 := h _ (List.mem_cons_of_mem _ (List.mem_map_of_mem hy))
  have h2 := h _ (List.mem_cons_of_mem _ (List.mem_map_of_mem (neg_mem_roots l hy hp)))
  rw [show P.reflectionPerm i (P.reflectionPerm y y) = _ from
    act_neg (Equiv.reflection P i) y] at h2
  exact (pos_neg_iff b _).1 h2 h1

theorem PosWord.neg_of_mem {l : List b.support} (h : PosWord l) {x : ι} (hx : x ∈ roots b l) :
    ¬b.IsPos ((elt b l)⁻¹.indexEquiv x) := by
  induction l generalizing x with
  | nil => simp [roots] at hx
  | cons i l ih =>
    rw [elt_cons_inv]
    rcases List.mem_cons.1 hx with rfl | hx
    · rw [act_neg, pos_neg_iff, not_not]
      by_contra hn
      have := h _ (List.mem_cons_of_mem _ (List.mem_map_of_mem
        (mem_roots_of_neg l (Base.isPos_of_mem_support i.2) hn)))
      exact (pos_neg_iff b _).1 this (Base.isPos_of_mem_support i.2)
    · obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
      rw [P.reflectionPerm_self]
      exact ih h.tail hy

theorem PosWord.nodup {l : List b.support} (h : PosWord l) : (roots b l).Nodup := by
  induction l with
  | nil => exact List.nodup_nil
  | cons i l ih =>
    refine List.nodup_cons.2 ⟨fun hi => ?_, (ih h.tail).map (P.reflectionPerm i).injective⟩
    obtain ⟨y, hy, e⟩ := List.mem_map.1 hi
    have : y = P.reflectionPerm i i := by rw [← P.reflectionPerm_self i y, e]
    have hp := h.tail y hy
    rw [this, pos_neg_iff] at hp
    exact hp (Base.isPos_of_mem_support i.2)

/-- A positive word has the least length among the words of its element. -/
theorem PosWord.length_le {l m : List b.support} (h : PosWord l) (e : elt b m = elt b l) :
    l.length ≤ m.length := by
  rw [← length_roots b l, ← length_roots b m]
  refine (List.subperm_of_subset h.nodup fun x hx => ?_).length_le
  exact mem_roots_of_neg m (h x hx) (by rw [e]; exact h.neg_of_mem hx)

/-- A word that is not positive can be made shorter by two letters. -/
theorem exists_shorter {l : List b.support} (h : ¬PosWord l) :
    ∃ m, elt b m = elt b l ∧ m.length < l.length := by
  induction l with
  | nil => exact absurd (fun x hx => by simp [roots] at hx) h
  | cons i l ih =>
    by_cases hl : PosWord l
    · have hi : (i : ι) ∈ roots b l := by
        by_contra hn
        refine h fun x hx => ?_
        rcases List.mem_cons.1 hx with rfl | hx
        · exact Base.isPos_of_mem_support i.2
        · obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
          exact pos_reflection i.2 (hl y hy) fun e => hn (e ▸ hy)
      obtain ⟨l₁, j, l₂, rfl, e⟩ := mem_roots b hi
      refine ⟨l₁ ++ l₂, ?_, by simp; (try omega)⟩
      have hc := reflection_act_mul (elt b l₁) j
      rw [← e] at hc
      have hs : Equiv.reflection P (j : ι) * Equiv.reflection P j = 1 := by
        rw [mul_eq_one_iff_inv_eq, Equiv.reflection_inv]
      rw [elt_cons, elt_append, elt_append, elt_cons, ← mul_assoc, ← mul_assoc, hc, mul_assoc _ _
        (Equiv.reflection P (j : ι)), hs, mul_one]
    · obtain ⟨m, hm, hlt⟩ := ih hl
      exact ⟨i :: m, by rw [elt_cons, elt_cons, hm], by simpa using hlt⟩

/-! ## The longest element -/

omit [CharZero R] [Finite ι] [IsDomain R] [P.IsCrystallographic] [P.IsReduced] in
theorem elt_mem (l : List b.support) : elt b l ∈ P.weylGroup := by
  refine Subgroup.list_prod_mem _ fun g hg => ?_
  obtain ⟨i, -, rfl⟩ := List.mem_map.1 hg
  exact P.reflection_mem_weylGroup i

omit [CharZero R] [Finite ι] [IsDomain R] [P.IsCrystallographic] [P.IsReduced] in
theorem elt_reverse (l : List b.support) : elt b l.reverse = (elt b l)⁻¹ := by
  induction l with
  | nil => simp [elt]
  | cons i l ih =>
    rw [List.reverse_cons, elt_append, ih, elt_cons, elt_cons, elt_nil, mul_one, mul_inv_rev,
      Equiv.reflection_inv]

/-- Every element of the Weyl group is a product of simple reflections. -/
theorem exists_word {w : P.Aut} (hw : w ∈ P.weylGroup) : ∃ l, elt b l = w := by
  have key : ∀ x : ι, ∃ l j, x = (elt b l).indexEquiv (j : b.support) := fun x =>
    b.induction_reflect x (p := fun x => ∃ l j, x = (elt b l).indexEquiv (j : b.support))
      (fun x ⟨l, j, h⟩ => ⟨l ++ [j], j, by
        rw [elt_append, act_mul]
        have : (elt b [j]).indexEquiv j = P.reflectionPerm j j := by
          rw [elt_cons_act, elt_nil, act_one]
        rw [this, act_neg, ← h]⟩)
      (fun i hi => ⟨[], ⟨i, hi⟩, (act_one i).symm⟩)
      (fun x i ⟨l, j, h⟩ hi => ⟨⟨i, hi⟩ :: l, j, by rw [elt_cons_act, ← h]⟩)
  induction hw using weylGroup.induction with
  | mem x =>
    obtain ⟨l, j, h⟩ := key x
    refine ⟨l ++ [j] ++ l.reverse, ?_⟩
    have := reflection_act_mul (elt b l) j
    rw [← h] at this
    rw [elt_append, elt_append, elt_cons, elt_nil, mul_one, ← this, elt_reverse,
      mul_inv_cancel_right]
  | one => exact ⟨[], rfl⟩
  | mul x y _ _ hx hy =>
    obtain ⟨l, rfl⟩ := hx
    obtain ⟨m, rfl⟩ := hy
    exact ⟨l ++ m, elt_append b l m⟩

variable (b) in
/-- The length of an element of the Weyl group: the least length of a word in the simple
reflections. -/
noncomputable def len (w : P.Aut) : ℕ := sInf {n | ∃ l, elt b l = w ∧ l.length = n}

variable (b) in
/-- The reduced words of `w`: the words of the least length. -/
def IsReducedWord (w : P.Aut) (l : List b.support) : Prop := elt b l = w ∧ l.length = len b w

variable (b) in
/-- `w` is an element of the greatest length in the Weyl group. -/
def IsLongest (w : P.Aut) : Prop := w ∈ P.weylGroup ∧ ∀ v ∈ P.weylGroup, len b v ≤ len b w

omit [CharZero R] [Finite ι] [IsDomain R] [P.IsCrystallographic] [P.IsReduced] in
theorem len_le (l : List b.support) : len b (elt b l) ≤ l.length := Nat.sInf_le ⟨l, rfl, rfl⟩

theorem exists_reducedWord {w : P.Aut} (hw : w ∈ P.weylGroup) : ∃ l, IsReducedWord b w l := by
  obtain ⟨l, hl⟩ := exists_word (b := b) hw
  exact Nat.sInf_mem (s := {n | ∃ l, elt b l = w ∧ l.length = n}) ⟨_, l, hl, rfl⟩

/-- A word is reduced exactly when all its roots are positive. -/
theorem posWord_iff {l : List b.support} : PosWord l ↔ IsReducedWord b (elt b l) l := by
  constructor
  · intro h
    obtain ⟨m, hm, e⟩ := exists_reducedWord (b := b) (elt_mem l)
    exact ⟨rfl, le_antisymm (e ▸ h.length_le hm) (len_le l)⟩
  · intro h
    by_contra hn
    obtain ⟨m, hm, hlt⟩ := exists_shorter hn
    have := len_le m
    rw [hm, ← h.2] at this
    omega

theorem IsReducedWord.pos {w : P.Aut} {l : List b.support} (h : IsReducedWord b w l) : PosWord l :=
  posWord_iff.2 (h.1.symm ▸ h)

variable (b) in
/-- The Weyl group has a longest element. -/
theorem exists_isLongest : ∃ w, IsLongest b w := by
  obtain ⟨L, -, hL⟩ := Finite.exists_univ_list ι
  have hb : BddAbove {n | ∃ w ∈ P.weylGroup, len b w = n} := ⟨L.length, by
    rintro n ⟨w, hw, rfl⟩
    obtain ⟨l, hl⟩ := exists_reducedWord (b := b) hw
    rw [← hl.2, ← length_roots b l]
    exact (List.subperm_of_subset hl.pos.nodup fun x _ => hL x).length_le⟩
  obtain ⟨w, hw, e⟩ := Nat.sSup_mem (s := {n | ∃ w ∈ P.weylGroup, len b w = n})
    ⟨_, 1, one_mem _, rfl⟩ hb
  exact ⟨w, hw, fun v hv => e ▸ le_csSup hb ⟨v, hv, rfl⟩⟩

/-- Every positive root is a root of a reduced word of the longest element. -/
theorem IsLongest.mem_roots {w : P.Aut} (hw : IsLongest b w) {l : List b.support}
    (hl : IsReducedWord b w l) {x : ι} (hx : b.IsPos x) : x ∈ roots b l := by
  have hs : ∀ i ∈ b.support, ¬b.IsPos (w.indexEquiv i) := fun i hi hp => by
    have : PosWord (l ++ [⟨i, hi⟩]) := fun y hy => by
      rw [roots_split] at hy
      rcases List.mem_append.1 hy with hy | hy
      · exact hl.pos y hy
      · simp only [roots, List.map_nil, List.mem_singleton] at hy
        rw [hy, hl.1]; exact hp
    have h1 := (posWord_iff.1 this).2
    have h2 := hw.2 _ (elt_mem (l ++ [⟨i, hi⟩]))
    rw [← h1, ← hl.2, List.length_append, List.length_singleton] at h2
    omega
  have hn : ∀ y, b.IsPos y → ¬b.IsPos (w.indexEquiv y) := fun y hy =>
    hy.induction_on_add hs fun i j k e h1 h2 =>
      not_pos_add h1 (hs j h2) (by rw [root_act, root_act, root_act, e, smul_add])
  refine mem_roots_of_neg l hx fun hp => ?_
  rw [hl.1] at hp
  exact hn _ hp (by rwa [act_act_inv])

/-- A positive word that contains every positive root is a reduced word of the longest element. -/
theorem IsLongest.of_forall_mem {w : P.Aut} (hw : IsLongest b w) {l : List b.support}
    (hl : PosWord l) (h : ∀ x, b.IsPos x → x ∈ roots b l) : IsReducedWord b w l := by
  obtain ⟨m, hm⟩ := exists_reducedWord (b := b) hw.1
  have hmem : (elt b l)⁻¹ * w ∈ P.weylGroup := mul_mem (inv_mem (elt_mem l)) hw.1
  obtain ⟨n, hn⟩ := exists_reducedWord (b := b) hmem
  have key : n = [] := by
    rcases n with - | ⟨i, n⟩
    · rfl
    · exfalso
      have hi : (i : ι) ∈ roots b (i :: n) := List.mem_cons_self
      have h1 := hn.pos.neg_of_mem hi
      rw [hn.1, mul_inv_rev, inv_inv, act_mul] at h1
      have h2 : ¬b.IsPos ((elt b l).indexEquiv i) := fun hp => by
        have := hl.neg_of_mem (h _ hp)
        rw [act_inv_act] at this
        exact this (Base.isPos_of_mem_support i.2)
      rw [← pos_neg_iff] at h2
      have h3 := hm.pos.neg_of_mem (hw.mem_roots hm h2)
      rw [hm.1, act_neg, pos_neg_iff, not_not] at h3
      exact h1 h3
  have e : elt b l = w := by
    have := hn.1
    rw [key, elt_nil, eq_comm, inv_mul_eq_one] at this
    exact this
  exact e ▸ posWord_iff.1 hl

/-- There is only one longest element. -/
theorem IsLongest.eq {v w : P.Aut} (hv : IsLongest b v) (hw : IsLongest b w) : v = w := by
  obtain ⟨l, hl⟩ := exists_reducedWord (b := b) hv.1
  exact hl.1.symm.trans (hw.of_forall_mem hl.pos fun _ hx => hv.mem_roots hl hx).1

/-! ## Convex orders as lists -/

variable (b) in
/-- The list `L` contains every positive root once, and `β + β''` lies between `β` and `β''`. -/
structure IsConvexList (L : List ι) : Prop where
  nodup : L.Nodup
  mem_iff : ∀ x, x ∈ L ↔ b.IsPos x
  between : ∀ x y z, b.IsPos x → b.IsPos y → b.IsPos z → P.root y = P.root x + P.root z →
    ([x, y].Sublist L ∧ [y, z].Sublist L) ∨ ([z, y].Sublist L ∧ [y, x].Sublist L)

omit [P.IsReduced] in
/-- The first root of a convex order is simple. -/
theorem IsConvexList.head_simple {a : ι} {T : List ι} (h : IsConvexList b (a :: T)) :
    a ∈ b.support := by
  have ha : b.IsPos a := (h.mem_iff a).1 List.mem_cons_self
  have key : b.IsPos a ∧ (a ∈ b.support ∨
      ∃ x z, b.IsPos x ∧ b.IsPos z ∧ P.root a = P.root x + P.root z) :=
    ha.induction_on_add (p := fun a => b.IsPos a ∧ (a ∈ b.support ∨
      ∃ x z, b.IsPos x ∧ b.IsPos z ∧ P.root a = P.root x + P.root z))
      (fun i hi => ⟨Base.isPos_of_mem_support hi, .inl hi⟩)
      fun x z k e hx hz => ⟨hx.1.add (Base.isPos_of_mem_support hz) e,
        .inr ⟨x, z, hx.1, Base.isPos_of_mem_support hz, e⟩⟩
  rcases key.2 with hs | ⟨x, z, hx, hz, e⟩
  · exact hs
  · have hn : ∀ x, ¬[x, a].Sublist (a :: T) := fun x hx => by
      have hT := (List.nodup_cons.1 h.nodup).1
      rcases pair_cons.1 hx with ⟨-, hm⟩ | hs
      · exact hT hm
      · exact hT (hs.subset (by simp))
    rcases h.between x a z hx ha hz e with h' | h'
    · exact absurd h'.1 (hn x)
    · exact absurd h'.1 (hn z)

/-- If `α, β₂, …, β_N` is a convex order, so is `s_α β₂, …, s_α β_N, α`. -/
theorem IsConvexList.rotate {a : ι} {T : List ι} (h : IsConvexList b (a :: T)) :
    IsConvexList b (T.map (P.reflectionPerm a) ++ [a]) := by
  have hs := h.head_simple
  have hp : b.IsPos a := Base.isPos_of_mem_support hs
  obtain ⟨haT, hT⟩ := List.nodup_cons.1 h.nodup
  have hneg : ¬b.IsPos (P.reflectionPerm a a) := by rw [pos_neg_iff, not_not]; exact hp
  have hmT : ∀ x, x ∈ T ↔ b.IsPos x ∧ x ≠ a := fun x => by
    rw [← h.mem_iff, List.mem_cons]
    exact ⟨fun hx => ⟨.inr hx, fun e => haT (e ▸ hx)⟩, fun ⟨h1, h2⟩ => h1.resolve_left h2⟩
  have hsT : ∀ x, b.IsPos x → x ≠ a → P.reflectionPerm a x ∈ T := fun x h1 h2 =>
    (hmT _).2 ⟨pos_reflection hs h1 h2, fun e => hneg (by
      have : x = P.reflectionPerm a a := by rw [← P.reflectionPerm_self a x, e]
      exact this ▸ h1)⟩
  have hmem : ∀ x, b.IsPos x → x ≠ a → x ∈ T.map (P.reflectionPerm a) := fun x h1 h2 =>
    List.mem_map.2 ⟨_, hsT x h1 h2, P.reflectionPerm_self a x⟩
  have back : ∀ x y, b.IsPos x → x ≠ a →
      [P.reflectionPerm a x, P.reflectionPerm a y].Sublist (a :: T) →
      [x, y].Sublist (T.map (P.reflectionPerm a) ++ [a]) := fun x y h1 h2 h3 => by
    rcases pair_cons.1 h3 with ⟨e, -⟩ | h3
    · exact absurd (e ▸ hsT x h1 h2) haT
    · have := h3.map (P.reflectionPerm a)
      simp only [List.map_cons, List.map_nil, P.reflectionPerm_self] at this
      exact this.trans (List.sublist_append_left _ _)
  -- the case in which `α` is one of the two summands
  have case : ∀ y z, b.IsPos y → b.IsPos z → P.root y = P.root a + P.root z →
      [z, y].Sublist (T.map (P.reflectionPerm a) ++ [a]) ∧
        [y, a].Sublist (T.map (P.reflectionPerm a) ++ [a]) := fun y z hy hz e => by
    have hya : y ≠ a := fun e' => not_simple_of_add hp hz e (e' ▸ hs)
    have e2 : P.root (P.reflectionPerm a z) = P.root a + P.root (P.reflectionPerm a y) := by
      rw [root_reflectionPerm, root_reflectionPerm, e, map_add, reflection_apply_self]; abel
    have hza : z ≠ a := fun e' => by
      have h1 := pos_reflection hs hy hya
      refine absurd h1 ?_
      have : P.reflectionPerm a y = P.reflectionPerm y y := P.root.injective <| by
        rw [root_neg, root_reflectionPerm, e, e', map_add, reflection_apply_self]; abel
      rw [this, pos_neg_iff, not_not]; exact hy
    refine ⟨back z y hz hza ?_, pair_append (hmem y hy hya) (by simp)⟩
    rcases h.between a _ _ hp (pos_reflection hs hz hza) (pos_reflection hs hy hya) e2 with h' | h'
    · exact h'.2
    · rcases pair_cons.1 h'.2 with ⟨-, h2⟩ | h2
      · exact absurd h2 haT
      · exact absurd (h2.subset (by simp)) haT
  refine ⟨?_, fun x => ?_, fun x y z hx hy hz e => ?_⟩
  · refine List.nodup_append.2 ⟨hT.map (P.reflectionPerm a).injective, List.nodup_singleton a, ?_⟩
    rintro x hx y hy rfl
    rw [List.mem_singleton] at hy
    obtain ⟨t, ht, e⟩ := List.mem_map.1 hx
    rw [hy] at e
    have : t = P.reflectionPerm a a := by rw [← P.reflectionPerm_self a t, e]
    exact hneg (this ▸ ((hmT t).1 ht).1)
  · rw [List.mem_append, List.mem_singleton]
    constructor
    · rintro (hx | rfl)
      · obtain ⟨t, ht, rfl⟩ := List.mem_map.1 hx
        exact pos_reflection hs ((hmT t).1 ht).1 ((hmT t).1 ht).2
      · exact hp
    · intro hx
      by_cases hxa : x = a
      · exact .inr hxa
      · exact .inl (hmem x hx hxa)
  · by_cases hxa : x = a
    · subst hxa; exact .inr (case y z hy hz e)
    by_cases hza : z = a
    · subst hza; exact .inl (case y x hy hx (by rw [e, add_comm]))
    have hya : y ≠ a := fun e' => not_simple_of_add hx hz e (e' ▸ hs)
    have e2 : P.root (P.reflectionPerm a y) =
        P.root (P.reflectionPerm a x) + P.root (P.reflectionPerm a z) := by
      rw [root_reflectionPerm, root_reflectionPerm, root_reflectionPerm, e, map_add]
    rcases h.between _ _ _ (pos_reflection hs hx hxa) (pos_reflection hs hy hya)
      (pos_reflection hs hz hza) e2 with h' | h'
    · exact .inl ⟨back _ _ hx hxa h'.1, back _ _ hy hya h'.2⟩
    · exact .inr ⟨back _ _ hz hza h'.1, back _ _ hy hya h'.2⟩

/-- Every convex order is the list of roots of a word. -/
theorem IsConvexList.exists_word {L : List ι} (h : IsConvexList b L) : ∃ l, roots b l = L := by
  suffices H : ∀ n (L : List ι), IsConvexList b L → n ≤ L.length → ∃ l, roots b l = L.take n by
    obtain ⟨l, hl⟩ := H L.length L h le_rfl
    exact ⟨l, by rw [hl, List.take_length]⟩
  intro n
  induction n with
  | zero => intro L _ _; exact ⟨[], rfl⟩
  | succ n ih =>
    intro L hL hn
    rcases L with - | ⟨a, T⟩
    · simp at hn
    · rw [List.length_cons] at hn
      obtain ⟨l, hl⟩ := ih _ hL.rotate (by simp; omega)
      refine ⟨⟨a, hL.head_simple⟩ :: l, ?_⟩
      rw [roots, hl, List.take_append_of_le_length (by simp; omega), List.take_succ_cons,
        ← List.map_take, List.map_map]
      congr 1
      refine (List.map_congr_left fun x _ => ?_).trans (List.map_id _)
      exact P.reflectionPerm_self a x

/-- The roots of a reduced word of the longest element are a convex order. -/
theorem isConvexList_roots {w : P.Aut} (hw : IsLongest b w) {l : List b.support}
    (hl : IsReducedWord b w l) : IsConvexList b (roots b l) := by
  refine ⟨hl.pos.nodup, fun x => ⟨hl.pos x, hw.mem_roots hl⟩, fun x y z hx hy hz e => ?_⟩
  obtain ⟨l₁, j, l₂, rfl, hj⟩ := Papi.mem_roots b (hw.mem_roots hl hy)
  have hsplit := roots_split b l₁ l₂ j
  have hsplit' := roots_split b l₁ [] j
  rw [← hj] at hsplit hsplit'
  simp only [roots, List.map_nil] at hsplit'
  have hpos := hl.pos
  have hnd := hl.pos.nodup
  rw [PosWord, hsplit] at hpos
  rw [hsplit] at hnd ⊢
  set A := roots b l₁
  set B := ((roots b l₂).map (P.reflectionPerm j)).map (elt b l₁).indexEquiv
  have p1 : PosWord l₁ := fun u hu => hpos u (by simp [A] at hu ⊢; exact .inl hu)
  have p2 : PosWord (l₁ ++ [j]) := fun u hu => by
    rw [hsplit'] at hu
    refine hpos u ?_
    rcases List.mem_append.1 hu with hu | hu
    · exact List.mem_append_left _ hu
    · exact List.mem_append_right _ (by rw [List.mem_singleton] at hu; simp [hu])
  have hyA : y ∉ A := fun hyA => (List.nodup_append.1 hnd).2.2 y hyA y List.mem_cons_self rfl
  have hxy : x ≠ y := fun e' => root_ne_zero z (by simpa [e'] using e)
  have hzy : z ≠ y := fun e' => root_ne_zero x (by simpa [e'] using e)
  -- not both summands come before the sum
  have h1 : ¬(x ∈ A ∧ z ∈ A) := fun ⟨hxA, hzA⟩ => hyA <| mem_roots_of_neg l₁ hy <|
    not_pos_add (p1.neg_of_mem hxA) (p1.neg_of_mem hzA)
    (by rw [root_act, root_act, root_act, e, smul_add])
  -- at least one does
  have h2 : x ∈ A ∨ z ∈ A := by
    by_contra hn
    have out : ∀ u, b.IsPos u → u ∉ A → u ≠ y → b.IsPos ((elt b (l₁ ++ [j]))⁻¹.indexEquiv u) := by
      intro u hu huA huy
      by_contra hc
      have := mem_roots_of_neg _ hu hc
      rw [hsplit'] at this
      rcases List.mem_append.1 this with h | h
      · exact huA h
      · exact huy (List.mem_singleton.1 h)
    have hyneg := p2.neg_of_mem (x := y) (by rw [hsplit']; simp)
    exact hyneg ((out x hx (fun h => hn (.inl h)) hxy).add (out z hz (fun h => hn (.inr h)) hzy)
      (by rw [root_act, root_act, root_act, e, smul_add]))
  have rest : ∀ u, b.IsPos u → u ∉ A → u ≠ y → u ∈ B := fun u hu huA huy => by
    have := hw.mem_roots hl hu
    rw [hsplit] at this
    rcases List.mem_append.1 this with h | h
    · exact absurd h huA
    · exact (List.mem_cons.1 h).resolve_left huy
  have before : ∀ u, u ∈ A → [u, y].Sublist (A ++ y :: B) := fun u hu =>
    pair_append hu List.mem_cons_self
  have after : ∀ u, u ∈ B → [y, u].Sublist (A ++ y :: B) := fun u hu =>
    (pair_cons.2 (.inl ⟨rfl, hu⟩)).trans (List.sublist_append_right _ _)
  rcases h2 with hxA | hzA
  · exact .inl ⟨before x hxA, after z (rest z hz (fun h => h1 ⟨hxA, h⟩) hzy)⟩
  · exact .inr ⟨before z hzA, after x (rest x hx (fun h => h1 ⟨h, hzA⟩) hxy)⟩

/-! ## The bijection -/

variable (b) in
/-- A convex order on the positive roots: a total order in which, for all positive roots with
`β' = β + β''`, either `β ≺ β' ≺ β''` or `β'' ≺ β' ≺ β`. -/
def IsConvex (r : {x // b.IsPos x} → {x // b.IsPos x} → Prop) : Prop :=
  IsStrictTotalOrder _ r ∧ ∀ β β' β'' : {x // b.IsPos x}, P.root β' = P.root β + P.root β'' →
    (r β β' ∧ r β' β'') ∨ (r β'' β' ∧ r β' β)

variable (b) in
/-- The order of the positive roots in the list `β₁, …, β_N` of a word: `β ≺ β'` if `β` comes
before `β'`. -/
def order (l : List b.support) (β β' : {x // b.IsPos x}) : Prop :=
  [(β : ι), (β' : ι)].Sublist (roots b l)

theorem isConvex_order {w : P.Aut} (hw : IsLongest b w) {l : List b.support}
    (hl : IsReducedWord b w l) : IsConvex b (order b l) := by
  have h := isConvexList_roots hw hl
  refine ⟨?_, fun β β' β'' e => h.between _ _ _ β.2 β'.2 β''.2 e⟩
  have hnd := h.nodup
  have hm : ∀ β : {x // b.IsPos x}, (β : ι) ∈ roots b l := fun β => (h.mem_iff _).2 β.2
  exact {
    trichotomous := fun x y h1 h2 =>
      (((pair_total (hm x) (hm y)).imp_right (Or.imp_left Subtype.ext)).resolve_left h1).resolve_right h2
    irrefl := fun x => List.nodup_iff_sublist.1 hnd x
    trans := fun x y z => pair_trans hnd }

/-- **Papi's theorem.** Let `w₀` be the longest element of the Weyl group of a finite reduced
crystallographic root system. For a reduced word `w₀ = s_{i₁} ⋯ s_{i_N}` the order
`α_{i₁} ≺ s_{i₁} α_{i₂} ≺ ⋯ ≺ s_{i₁} ⋯ s_{i_{N-1}} α_{i_N}` of the positive roots is convex, and
this is a bijection from the reduced words of `w₀` to the convex orders of the positive roots.
Ref: [salisbury-schultze-tingley2017] Theorem 2.5; Papi 1994.
Cited result: arxiv-1606.01978v2#theorem:2.5 -/
theorem papi {w₀ : P.Aut} (hw : IsLongest b w₀) :
    Set.BijOn (order b) {l | IsReducedWord b w₀ l} {r | IsConvex b r} := by
  refine ⟨fun l hl => isConvex_order hw hl, fun l hl m hm e => ?_, fun r ⟨hr, hc⟩ => ?_⟩
  · have hA := isConvexList_roots hw hl
    have hB := isConvexList_roots hw hm
    refine roots_injective b (eq_of_pairs hA.nodup hB.nodup
      (fun x => (hA.mem_iff x).trans (hB.mem_iff x).symm)
      fun x y h => ?_)
    have hx := (hA.mem_iff x).1 (h.subset (by simp))
    have hy := (hA.mem_iff y).1 (h.subset (by simp))
    exact (congrFun (congrFun e ⟨x, hx⟩) ⟨y, hy⟩).mp h
  · obtain ⟨L, hL, hs⟩ := exists_sorted r
    have iff : ∀ x y : {x // b.IsPos x}, [(x : ι), (y : ι)].Sublist (L.map Subtype.val) ↔ r x y :=
      fun x y => by
        rw [← pair_iff hs (hL x) (hL y)]
        refine ⟨fun h => ?_, fun h => h.map Subtype.val⟩
        obtain ⟨l', h1, h2⟩ := List.sublist_map_iff.1 h
        rw [← List.map_injective_iff.2 Subtype.val_injective (a₁ := [x, y]) h2] at h1
        exact h1
    have hcl : IsConvexList b (L.map Subtype.val) := by
      refine ⟨?_, fun x => ?_, fun x y z hx hy hz e => ?_⟩
      · exact List.Nodup.map Subtype.val_injective (hs.imp fun h => ne_of_irrefl h)
      · rw [List.mem_map]
        exact ⟨fun ⟨y, _, e⟩ => e ▸ y.2, fun hx => ⟨⟨x, hx⟩, hL _, rfl⟩⟩
      · rcases hc ⟨x, hx⟩ ⟨y, hy⟩ ⟨z, hz⟩ e with h | h
        · exact .inl ⟨(iff ⟨x, hx⟩ ⟨y, hy⟩).2 h.1, (iff ⟨y, hy⟩ ⟨z, hz⟩).2 h.2⟩
        · exact .inr ⟨(iff ⟨z, hz⟩ ⟨y, hy⟩).2 h.1, (iff ⟨y, hy⟩ ⟨x, hx⟩).2 h.2⟩
    obtain ⟨l, hl⟩ := hcl.exists_word
    refine ⟨l, hw.of_forall_mem (fun x hx => (hcl.mem_iff x).1 (hl ▸ hx))
      (fun x hx => hl ▸ (hcl.mem_iff x).2 hx), ?_⟩
    funext x y
    exact propext (by rw [order, hl]; exact iff x y)

end MathlibExt.RootSystem.Papi
