import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Logic.Equiv.Fintype

/-!
# The classical saturated bond network: an upper bound on its binding

At `q = 1` the trace of a network of cup–cap bonds, with at most three bonds at each nucleon, is a
sum over assignments of the six octahedron points `±e₁, ±e₂, ±e₃` to the nucleons; the bond between
`u` and `v` has weight `1 - t⟨f u, f v⟩`. The number `t` records the nucleon cell: `t = (α - β)/(α + β)`
when the cell acts by `α` on spin 3/2 and by `β` on spin 1/2 (`BondNetworkCellTrace.lean`). The
symmetriser has `t = 1`. For `-1 ≤ t ≤ 1`, that is `α, β ≥ 0`, we bound the sum from below. Binding is the
logarithm of its inverse, so this bounds the binding from above.

The bound holds over every ordered commutative ring.
-/

namespace QOU.Nuclear.BondNetwork

/-- The six points `±e₁, ±e₂, ±e₃` of the octahedron. -/
abbrev Oct := Fin 3 × Bool

/-- Inner product of two octahedron points. -/
def dot (x y : Oct) : ℤ := if x.1 = y.1 then (if x.2 = y.2 then 1 else -1) else 0

lemma dot_comm (x y : Oct) : dot x y = dot y x := by revert x y; decide

variable {R : Type*} [CommRing R]

/-- Weight of a bond between two octahedron points. -/
def bw (t : R) (x y : Oct) : R := 1 - t * (dot x y : R)

lemma bw_comm (t : R) (x y : Oct) : bw t x y = bw t y x := by rw [bw, dot_comm, bw]

lemma sum_dot (y : Oct) : ∑ x : Oct, dot x y = 0 := by revert y; decide

lemma sum_dot_two (y z : Oct) : ∑ x : Oct, dot x y * dot x z = 2 * dot y z := by
  revert y z; decide

lemma sum_dot_three (y z w : Oct) : ∑ x : Oct, dot x y * (dot x z * dot x w) = 0 := by
  revert y z w; decide

lemma sum_one (t : R) (y : Oct) : ∑ x : Oct, bw t x y = 6 := by
  have h : ∑ x : Oct, (dot x y : R) = 0 := by exact_mod_cast congrArg (Int.cast : ℤ → R) (sum_dot y)
  simp only [bw, Finset.sum_sub_distrib, ← Finset.mul_sum, h]
  simp

lemma sum_two_eq (t : R) (y z : Oct) :
    ∑ x : Oct, bw t x y * bw t x z = 6 + 2 * t ^ 2 * (dot y z : R) := by
  have h1 := sum_one t y
  have h2 := sum_one t z
  have h : ∑ x : Oct, (dot x y : R) * dot x z = 2 * dot y z := by
    exact_mod_cast congrArg (Int.cast : ℤ → R) (sum_dot_two y z)
  have e : ∀ x : Oct, bw t x y * bw t x z
      = bw t x y + bw t x z - 1 + t ^ 2 * ((dot x y : R) * dot x z) := by
    intro x; simp only [bw]; ring
  simp only [e, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, h, h1, h2]
  simp; ring

lemma sum_three_eq (t : R) (y z w : Oct) : ∑ x : Oct, bw t x y * (bw t x z * bw t x w)
    = 6 + 2 * t ^ 2 * ((dot y z + dot y w + dot z w : ℤ) : R) := by
  have h : ∑ x : Oct, (dot x y : R) * (dot x z * dot x w) = 0 := by
    exact_mod_cast congrArg (Int.cast : ℤ → R) (sum_dot_three y z w)
  have e : ∀ x : Oct, bw t x y * (bw t x z * bw t x w)
      = bw t x y * bw t x z + bw t x y * bw t x w + bw t x z * bw t x w
        - bw t x y - bw t x z - bw t x w + 1 - t ^ 3 * ((dot x y : R) * (dot x z * dot x w)) := by
    intro x; simp only [bw]; ring
  simp only [e, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, h, sum_one,
    sum_two_eq]
  push_cast
  simp; ring

section Local

variable [LinearOrder R] [IsStrictOrderedRing R] {t : R}

lemma dot_range : ∀ x y : Oct, dot x y = -1 ∨ dot x y = 0 ∨ dot x y = 1 := by decide

lemma bw_nonneg (ht : |t| ≤ 1) (x y : Oct) : 0 ≤ bw t x y := by
  obtain ⟨h1, h2⟩ := abs_le.1 ht
  unfold bw
  rcases dot_range x y with h | h | h <;> rw [h] <;> push_cast <;> linarith

lemma sq_le (ht : |t| ≤ 1) : t ^ 2 ≤ 1 := (sq_le_one_iff_abs_le_one t).2 ht

lemma sum_two (ht : |t| ≤ 1) (y z : Oct) : 4 ≤ ∑ x : Oct, bw t x y * bw t x z := by
  have h0 := sq_nonneg t
  have h1 := sq_le ht
  rw [sum_two_eq]
  rcases dot_range y z with h | h | h <;> rw [h] <;> push_cast <;> linarith

lemma sum_two_same (t : R) (y : Oct) : 6 ≤ ∑ x : Oct, bw t x y * bw t x y := by
  have h0 := sq_nonneg t
  have h : dot y y = 1 := by simp [dot]
  rw [sum_two_eq, h]; push_cast; linarith

lemma three_dots : ∀ y z w : Oct, -1 ≤ dot y z + dot y w + dot z w := by decide

lemma sum_three (ht : |t| ≤ 1) (y z w : Oct) :
    4 ≤ ∑ x : Oct, bw t x y * (bw t x z * bw t x w) := by
  have h0 := sq_nonneg t
  have h1 := sq_le ht
  have h2 : (-1 : R) ≤ ((dot y z + dot y w + dot z w : ℤ) : R) := by
    exact_mod_cast three_dots y z w
  rw [sum_three_eq]
  nlinarith

end Local

variable {V ι : Type*} [Fintype V] [DecidableEq V] [DecidableEq ι] (t : R) (a b : ι → V)

/-- Weight of an assignment of octahedron points to the nucleons. -/
def wt (S : Finset ι) (f : V → Oct) : R := ∏ i ∈ S, bw t (f (a i)) (f (b i))

/-- The point sum of the bond set `S`; bond `i` joins the nucleons `a i` and `b i`. -/
def N (S : Finset ι) : R := ∑ f : V → Oct, wt t a b S f

/-- The bonds of `S` at the nucleon `v`. -/
def inc (S : Finset ι) (v : V) : Finset ι := S.filter fun i => a i = v ∨ b i = v

/-- The far end of the bond `i`, seen from `v`. -/
def other (v : V) (i : ι) : V := if a i = v then b i else a i

omit [Fintype V] [DecidableEq V] [DecidableEq ι] in
lemma wt_nonneg [LinearOrder R] [IsStrictOrderedRing R] (ht : |t| ≤ 1) (S : Finset ι) (f : V → Oct) : 0 ≤ wt t a b S f :=
  Finset.prod_nonneg fun _ _ => bw_nonneg ht _ _

omit [DecidableEq ι] in
lemma N_empty : N t a b (∅ : Finset ι) = 6 ^ Fintype.card V := by
  simp [N, wt]

/-- Averaging over the point at `v` changes nothing. -/
lemma six_sum (v : V) (F : (V → Oct) → R) :
    6 * ∑ f, F f = ∑ f : V → Oct, ∑ x : Oct, F (Function.update f v x) := by
  have key : ∀ G : (V → Oct) → R, ∑ f, G f
      = ∑ g : {j // j ≠ v} → Oct, ∑ y : Oct, G ((Equiv.funSplitAt v Oct).symm (y, g)) := by
    intro G
    rw [← (Equiv.funSplitAt v Oct).symm.sum_comp, Fintype.sum_prod_type, Finset.sum_comm]
  have upd : ∀ (g : {j // j ≠ v} → Oct) (y x : Oct),
      Function.update ((Equiv.funSplitAt v Oct).symm (y, g)) v x
        = (Equiv.funSplitAt v Oct).symm (x, g) := by
    intro g y x
    ext1 j
    by_cases h : j = v
    · subst h; simp [Equiv.funSplitAt, Equiv.piSplitAt]
    · simp [Equiv.funSplitAt, Equiv.piSplitAt, h]
  rw [key F, key fun f => ∑ x, F (Function.update f v x), Finset.mul_sum]
  refine Finset.sum_congr rfl fun g _ => ?_
  simp only [upd, Finset.sum_const, Finset.card_univ]
  simp

/-- Summing out the nucleon `v`: a lower bound `c` on the local sum passes to the whole sum. -/
lemma sum_out [LinearOrder R] [IsStrictOrderedRing R] {S : Finset ι} (ht : |t| ≤ 1) (v : V) (c : R) (hloop : ∀ i ∈ S, a i ≠ b i)
    (hc : ∀ f : V → Oct, c ≤ ∑ x : Oct, ∏ i ∈ inc a b S v, bw t x (f (other a b v i))) :
    c * N t a b (S \ inc a b S v) ≤ 6 * N t a b S := by
  unfold N
  rw [six_sum v, Finset.mul_sum]
  refine Finset.sum_le_sum fun f _ => ?_
  have hsplit : ∀ x : Oct, wt t a b S (Function.update f v x)
      = wt t a b (S \ inc a b S v) f * ∏ i ∈ inc a b S v, bw t x (f (other a b v i)) := by
    intro x
    unfold wt
    rw [← Finset.prod_sdiff (Finset.filter_subset (fun i => a i = v ∨ b i = v) S)]
    refine congrArg₂ (· * ·) (Finset.prod_congr rfl fun i hi => ?_)
      (Finset.prod_congr rfl fun i hi => ?_)
    · simp only [inc, Finset.mem_sdiff, Finset.mem_filter, not_and, not_or] at hi
      have h := hi.2 hi.1
      rw [Function.update_of_ne h.1, Function.update_of_ne h.2]
    · simp only [inc, Finset.mem_filter] at hi
      have hne := hloop i hi.1
      by_cases h : a i = v
      · have hb : b i ≠ v := fun hb => hne (h.trans hb.symm)
        have e : Function.update f v x (a i) = x := by rw [h, Function.update_self]
        rw [e, Function.update_of_ne hb]; simp [other, h]
      · have hb : b i = v := hi.2.resolve_left h
        have e : Function.update f v x (b i) = x := by rw [hb, Function.update_self]
        rw [e, Function.update_of_ne h, bw_comm]; simp [other, h]
  simp only [hsplit, ← Finset.mul_sum]
  rw [mul_comm]
  exact mul_le_mul_of_nonneg_left (hc f) (wt_nonneg t a b ht _ f)

omit [Fintype V] [DecidableEq ι] in
lemma mem_inc {S : Finset ι} {v : V} {i : ι} :
    i ∈ inc a b S v ↔ i ∈ S ∧ (a i = v ∨ b i = v) := by simp [inc]

/-- A nucleon with one bond can be removed at no cost. -/
lemma remove_one [LinearOrder R] [IsStrictOrderedRing R] (ht : |t| ≤ 1) {S : Finset ι} (v : V) (hloop : ∀ i ∈ S, a i ≠ b i)
    (h : (inc a b S v).card = 1) : N t a b (S \ inc a b S v) ≤ N t a b S := by
  obtain ⟨i, hi⟩ := Finset.card_eq_one.1 h
  have := sum_out t a b ht v 6 hloop fun f => by
    rw [hi]; simp only [Finset.prod_singleton]; exact (sum_one t _).ge
  linarith

/-- A nucleon with two bonds to the same partner can be removed at no cost. -/
lemma remove_double [LinearOrder R] [IsStrictOrderedRing R] (ht : |t| ≤ 1) {S : Finset ι} (v : V) (hloop : ∀ i ∈ S, a i ≠ b i) {i j : ι} (hij : i ≠ j)
    (h : inc a b S v = {i, j}) (ho : other a b v i = other a b v j) :
    N t a b (S \ inc a b S v) ≤ N t a b S := by
  have := sum_out t a b ht v 6 hloop fun f => by
    rw [h]; simp only [Finset.prod_pair hij, ho]; exact sum_two_same t _
  linarith

/-- A nucleon with two bonds costs at most the factor `2/3`. -/
lemma remove_two [LinearOrder R] [IsStrictOrderedRing R] (ht : |t| ≤ 1) {S : Finset ι} (v : V) (hloop : ∀ i ∈ S, a i ≠ b i)
    (h : (inc a b S v).card = 2) : 2 * N t a b (S \ inc a b S v) ≤ 3 * N t a b S := by
  obtain ⟨i, j, hij, hi⟩ := Finset.card_eq_two.1 h
  have := sum_out t a b ht v 4 hloop fun f => by
    rw [hi]; simp only [Finset.prod_pair hij]; exact sum_two ht _ _
  linarith

/-- A nucleon with three bonds costs at most the factor `2/3`. -/
lemma remove_three [LinearOrder R] [IsStrictOrderedRing R] (ht : |t| ≤ 1) {S : Finset ι} (v : V) (hloop : ∀ i ∈ S, a i ≠ b i)
    (h : (inc a b S v).card = 3) : 2 * N t a b (S \ inc a b S v) ≤ 3 * N t a b S := by
  obtain ⟨i, j, k, hij, hik, hjk, hi⟩ := Finset.card_eq_three.1 h
  have := sum_out t a b ht v 4 hloop fun f => by
    rw [hi]
    have : ∀ x : Oct, ∏ l ∈ ({i, j, k} : Finset ι), bw t x (f (other a b v l))
        = bw t x (f (other a b v i)) * (bw t x (f (other a b v j))
          * bw t x (f (other a b v k))) := by
      intro x
      rw [Finset.prod_insert (by simp [hij, hik]), Finset.prod_pair hjk]
    simp only [this]; exact sum_three ht _ _ _
  linarith

/-- **Removing nucleons one at a time.** With at most three bonds at each nucleon, the point sum is
at least `(2/3)^k · 6^A` for some `k` with `3k ≤` the number of bonds. -/
theorem exists_removal [LinearOrder R] [IsStrictOrderedRing R] (ht : |t| ≤ 1) (S : Finset ι) (hloop : ∀ i ∈ S, a i ≠ b i)
    (hdeg : ∀ v, (inc a b S v).card ≤ 3) :
    ∃ k, 3 * k ≤ S.card ∧ 2 ^ k * 6 ^ Fintype.card V ≤ 3 ^ k * N t a b S := by
  induction hn : S.card using Nat.strong_induction_on generalizing S with
  | _ n ih =>
  subst hn
  have mono : ∀ {T : Finset ι}, T ⊆ S → (∀ i ∈ T, a i ≠ b i) ∧ ∀ v, (inc a b T v).card ≤ 3 :=
    fun hT => ⟨fun i hi => hloop i (hT hi), fun v =>
      (Finset.card_le_card (Finset.filter_subset_filter _ hT)).trans (hdeg v)⟩
  have hsub : ∀ (T : Finset ι) v, inc a b T v ⊆ T := fun T v => Finset.filter_subset _ _
  have hcard : ∀ (T : Finset ι) v, (T \ inc a b T v).card + (inc a b T v).card = T.card :=
    fun T v => Finset.card_sdiff_add_card_eq_card (hsub T v)
  -- a free step
  have free : ∀ v, 0 < (inc a b S v).card → N t a b (S \ inc a b S v) ≤ N t a b S →
      ∃ k, 3 * k ≤ S.card ∧ 2 ^ k * 6 ^ Fintype.card V ≤ 3 ^ k * N t a b S := by
    intro v hpos hle
    have hm := mono (Finset.sdiff_subset (s := S) (t := inc a b S v))
    have hc := hcard S v
    obtain ⟨k, hk, hb⟩ := ih _ (by omega) _ hm.1 hm.2 rfl
    exact ⟨k, by omega, hb.trans (mul_le_mul_of_nonneg_left hle (by positivity))⟩
  -- a step that costs `2/3` and removes three bonds
  have cost : ∀ T ⊆ S, T.card + 3 ≤ S.card → 2 * N t a b T ≤ 3 * N t a b S →
      ∃ k, 3 * k ≤ S.card ∧ 2 ^ k * 6 ^ Fintype.card V ≤ 3 ^ k * N t a b S := by
    intro T hT hc hle
    obtain ⟨k, hk, hb⟩ := ih _ (by omega) _ (mono hT).1 (mono hT).2 rfl
    refine ⟨k + 1, by omega, ?_⟩
    calc (2 : R) ^ (k + 1) * 6 ^ Fintype.card V = 2 * (2 ^ k * 6 ^ Fintype.card V) := by ring
      _ ≤ 2 * (3 ^ k * N t a b T) := by linarith
      _ = 3 ^ k * (2 * N t a b T) := by ring
      _ ≤ 3 ^ k * (3 * N t a b S) := mul_le_mul_of_nonneg_left hle (by positivity)
      _ = 3 ^ (k + 1) * N t a b S := by ring
  by_cases h1 : ∃ v, (inc a b S v).card = 1
  · obtain ⟨v, hv⟩ := h1
    exact free v (by omega) (remove_one t a b ht v hloop hv)
  by_cases h3 : ∃ v, (inc a b S v).card = 3
  · obtain ⟨v, hv⟩ := h3
    exact cost _ Finset.sdiff_subset (by have := hcard S v; omega) (remove_three t a b ht v hloop hv)
  push_neg at h1 h3
  rcases S.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
  · exact ⟨0, by simp, by simp [N_empty]⟩
  -- every nucleon now has no bond or two
  have two : ∀ v, 0 < (inc a b S v).card → (inc a b S v).card = 2 := by
    intro v hpos
    have := hdeg v; have := h1 v; have := h3 v; omega
  have hiv : i ∈ inc a b S (a i) := (mem_inc a b).2 ⟨hi, Or.inl rfl⟩
  have hv2 := two (a i) (Finset.card_pos.2 ⟨i, hiv⟩)
  obtain ⟨j, hj⟩ : ∃ j, (inc a b S (a i)).erase i = {j} :=
    Finset.card_eq_one.1 (by rw [Finset.card_erase_of_mem hiv, hv2])
  have hinc : inc a b S (a i) = {i, j} := by rw [← Finset.insert_erase hiv, hj]
  have hij : i ≠ j := by
    have : j ∈ (inc a b S (a i)).erase i := by simp [hj]
    exact (Finset.ne_of_mem_erase this).symm
  by_cases ho : other a b (a i) i = other a b (a i) j
  · exact free (a i) (by omega) (remove_double t a b ht (a i) hloop hij hinc ho)
  -- the far end of `i` has exactly one bond left once `a i` is gone
  have hoi : other a b (a i) i = b i := by simp [other]
  have hbi : i ∈ inc a b S (b i) := (mem_inc a b).2 ⟨hi, Or.inr rfl⟩
  have hu2 := two (b i) (Finset.card_pos.2 ⟨i, hbi⟩)
  have hjS := (mem_inc a b).1 (show j ∈ inc a b S (a i) by simp [hinc])
  have hju : j ∉ inc a b S (b i) := by
    intro h
    have h' := ((mem_inc a b).1 h).2
    apply ho
    rw [hoi]
    unfold other
    split_ifs with hja
    · rcases h' with h' | h'
      · exact absurd (hja.symm.trans h') (hloop i hi)
      · exact h'.symm
    · rcases h' with h' | h'
      · exact h'.symm
      · exact absurd ((hjS.2.resolve_left hja).symm.trans h') (hloop i hi)
  set T := S \ inc a b S (a i) with hTdef
  have hT : T ⊆ S := Finset.sdiff_subset
  have hTu : inc a b T (b i) = (inc a b S (b i)).erase i := by
    ext l
    simp only [hTdef, hinc, mem_inc, Finset.mem_sdiff, Finset.mem_insert, Finset.mem_singleton,
      Finset.mem_erase, not_or]
    constructor
    · rintro ⟨⟨hl, hli, _⟩, hlu⟩; exact ⟨hli, hl, hlu⟩
    · rintro ⟨hli, hl, hlu⟩
      exact ⟨⟨hl, hli, fun hlj => hju (hlj ▸ (mem_inc a b).2 ⟨hl, hlu⟩)⟩, hlu⟩
  have hTu1 : (inc a b T (b i)).card = 1 := by
    rw [hTu, Finset.card_erase_of_mem hbi, hu2]
  have hle1 := remove_two t a b ht (a i) hloop hv2
  have hle2 := remove_one t a b ht (b i) (mono hT).1 hTu1
  have c1 : T.card + (inc a b S (a i)).card = S.card := hcard S (a i)
  have c2 := hcard T (b i)
  refine cost (T \ inc a b T (b i)) (Finset.sdiff_subset.trans hT) (by omega) ?_
  linarith

/-- **Lower bound on the point sum.** `N ≥ (2/3)^{⌊E/3⌋} · 6^A`, with `E` bonds on `A` nucleons. -/
theorem point_sum_lower [LinearOrder R] [IsStrictOrderedRing R] (ht : |t| ≤ 1) (S : Finset ι) (hloop : ∀ i ∈ S, a i ≠ b i)
    (hdeg : ∀ v, (inc a b S v).card ≤ 3) :
    2 ^ (S.card / 3) * 6 ^ Fintype.card V ≤ 3 ^ (S.card / 3) * N t a b S := by
  obtain ⟨k, hk, hb⟩ := exists_removal t a b ht S hloop hdeg
  obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le (show k ≤ S.card / 3 by omega)
  have hN : 0 ≤ N t a b S := Finset.sum_nonneg fun f _ => wt_nonneg t a b ht S f
  rw [hm]
  calc (2 : R) ^ (k + m) * 6 ^ Fintype.card V = 2 ^ m * (2 ^ k * 6 ^ Fintype.card V) := by ring
    _ ≤ 2 ^ m * (3 ^ k * N t a b S) := mul_le_mul_of_nonneg_left hb (by positivity)
    _ ≤ 3 ^ m * (3 ^ k * N t a b S) :=
        mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) (by norm_num) m) (by positivity)
    _ = 3 ^ (k + m) * N t a b S := by ring

omit [DecidableEq ι] in
/-- **Separate networks multiply.** -/
theorem N_sum [Fintype ι] {V' ι' : Type*} [Fintype V'] [DecidableEq V'] [Fintype ι']
    (a' b' : ι' → V') :
    N t (Sum.map a a') (Sum.map b b') Finset.univ
      = N t a b Finset.univ * N t a' b' Finset.univ := by
  unfold N wt
  rw [← (Equiv.sumArrowEquivProdArrow V V' Oct).symm.sum_comp, Fintype.sum_prod_type,
    Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun f _ => Finset.sum_congr rfl fun g _ => ?_
  rw [Fintype.prod_sum_type]
  rfl

end QOU.Nuclear.BondNetwork
