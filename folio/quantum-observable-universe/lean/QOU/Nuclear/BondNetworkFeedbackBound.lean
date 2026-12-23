import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Logic.Equiv.Fintype

/-!
# The classical saturated bond network: an upper bound on its binding

At `q = 1` the trace of a network of cup–cap bonds, with at most three bonds at each nucleon, is a
sum over assignments of the six octahedron points `±e₁, ±e₂, ±e₃` to the nucleons; the bond between
`u` and `v` has weight `1 - ⟨f u, f v⟩` (`BondNetworkTrace.lean`). Here we bound that sum from below.
Binding is the logarithm of its inverse, so this bounds the binding from above.

All statements are about integers, so they hold in every ordered commutative ring.
-/

namespace QOU.Nuclear.BondNetwork

/-- The six points `±e₁, ±e₂, ±e₃` of the octahedron. -/
abbrev Oct := Fin 3 × Bool

/-- Inner product of two octahedron points. -/
def dot (x y : Oct) : ℤ := if x.1 = y.1 then (if x.2 = y.2 then 1 else -1) else 0

lemma dot_comm (x y : Oct) : dot x y = dot y x := by revert x y; decide

lemma one_sub_dot_nonneg (x y : Oct) : 0 ≤ 1 - dot x y := by revert x y; decide

lemma sum_one (y : Oct) : ∑ x : Oct, (1 - dot x y) = 6 := by revert y; decide

lemma sum_two (y z : Oct) : 4 ≤ ∑ x : Oct, (1 - dot x y) * (1 - dot x z) := by
  revert y z; decide

lemma sum_two_same (y : Oct) : 6 ≤ ∑ x : Oct, (1 - dot x y) * (1 - dot x y) := by
  revert y; decide

set_option maxRecDepth 4000 in
lemma sum_three (y z w : Oct) :
    4 ≤ ∑ x : Oct, (1 - dot x y) * ((1 - dot x z) * (1 - dot x w)) := by
  revert y z w; decide

variable {V ι : Type*} [Fintype V] [DecidableEq V] [DecidableEq ι] (a b : ι → V)

/-- Weight of an assignment of octahedron points to the nucleons. -/
def wt (S : Finset ι) (f : V → Oct) : ℤ := ∏ i ∈ S, (1 - dot (f (a i)) (f (b i)))

/-- The point sum of the bond set `S`; bond `i` joins the nucleons `a i` and `b i`. -/
def N (S : Finset ι) : ℤ := ∑ f : V → Oct, wt a b S f

/-- The bonds of `S` at the nucleon `v`. -/
def inc (S : Finset ι) (v : V) : Finset ι := S.filter fun i => a i = v ∨ b i = v

/-- The far end of the bond `i`, seen from `v`. -/
def other (v : V) (i : ι) : V := if a i = v then b i else a i

omit [Fintype V] [DecidableEq V] [DecidableEq ι] in
lemma wt_nonneg (S : Finset ι) (f : V → Oct) : 0 ≤ wt a b S f :=
  Finset.prod_nonneg fun _ _ => one_sub_dot_nonneg _ _

omit [DecidableEq ι] in
lemma N_empty : N a b (∅ : Finset ι) = 6 ^ Fintype.card V := by
  simp [N, wt]

/-- Averaging over the point at `v` changes nothing. -/
lemma six_sum (v : V) (F : (V → Oct) → ℤ) :
    6 * ∑ f, F f = ∑ f : V → Oct, ∑ x : Oct, F (Function.update f v x) := by
  have key : ∀ G : (V → Oct) → ℤ, ∑ f, G f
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
lemma sum_out {S : Finset ι} (v : V) (c : ℤ) (hloop : ∀ i ∈ S, a i ≠ b i)
    (hc : ∀ f : V → Oct, c ≤ ∑ x : Oct, ∏ i ∈ inc a b S v, (1 - dot x (f (other a b v i)))) :
    c * N a b (S \ inc a b S v) ≤ 6 * N a b S := by
  unfold N
  rw [six_sum v, Finset.mul_sum]
  refine Finset.sum_le_sum fun f _ => ?_
  have hsplit : ∀ x : Oct, wt a b S (Function.update f v x)
      = wt a b (S \ inc a b S v) f * ∏ i ∈ inc a b S v, (1 - dot x (f (other a b v i))) := by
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
        rw [e, Function.update_of_ne h, dot_comm]; simp [other, h]
  simp only [hsplit, ← Finset.mul_sum]
  rw [mul_comm]
  exact mul_le_mul_of_nonneg_left (hc f) (wt_nonneg a b _ f)

omit [Fintype V] [DecidableEq ι] in
lemma mem_inc {S : Finset ι} {v : V} {i : ι} :
    i ∈ inc a b S v ↔ i ∈ S ∧ (a i = v ∨ b i = v) := by simp [inc]

/-- A nucleon with one bond can be removed at no cost. -/
lemma remove_one {S : Finset ι} (v : V) (hloop : ∀ i ∈ S, a i ≠ b i)
    (h : (inc a b S v).card = 1) : N a b (S \ inc a b S v) ≤ N a b S := by
  obtain ⟨i, hi⟩ := Finset.card_eq_one.1 h
  have := sum_out a b v 6 hloop fun f => by
    rw [hi]; simp only [Finset.prod_singleton]; exact (sum_one _).ge
  linarith

/-- A nucleon with two bonds to the same partner can be removed at no cost. -/
lemma remove_double {S : Finset ι} (v : V) (hloop : ∀ i ∈ S, a i ≠ b i) {i j : ι} (hij : i ≠ j)
    (h : inc a b S v = {i, j}) (ho : other a b v i = other a b v j) :
    N a b (S \ inc a b S v) ≤ N a b S := by
  have := sum_out a b v 6 hloop fun f => by
    rw [h]; simp only [Finset.prod_pair hij, ho]; exact sum_two_same _
  linarith

/-- A nucleon with two bonds costs at most the factor `2/3`. -/
lemma remove_two {S : Finset ι} (v : V) (hloop : ∀ i ∈ S, a i ≠ b i)
    (h : (inc a b S v).card = 2) : 2 * N a b (S \ inc a b S v) ≤ 3 * N a b S := by
  obtain ⟨i, j, hij, hi⟩ := Finset.card_eq_two.1 h
  have := sum_out a b v 4 hloop fun f => by
    rw [hi]; simp only [Finset.prod_pair hij]; exact sum_two _ _
  linarith

/-- A nucleon with three bonds costs at most the factor `2/3`. -/
lemma remove_three {S : Finset ι} (v : V) (hloop : ∀ i ∈ S, a i ≠ b i)
    (h : (inc a b S v).card = 3) : 2 * N a b (S \ inc a b S v) ≤ 3 * N a b S := by
  obtain ⟨i, j, k, hij, hik, hjk, hi⟩ := Finset.card_eq_three.1 h
  have := sum_out a b v 4 hloop fun f => by
    rw [hi]
    have : ∀ x : Oct, ∏ l ∈ ({i, j, k} : Finset ι), (1 - dot x (f (other a b v l)))
        = (1 - dot x (f (other a b v i))) * ((1 - dot x (f (other a b v j)))
          * (1 - dot x (f (other a b v k)))) := by
      intro x
      rw [Finset.prod_insert (by simp [hij, hik]), Finset.prod_pair hjk]
    simp only [this]; exact sum_three _ _ _
  linarith

/-- **Removing nucleons one at a time.** With at most three bonds at each nucleon, the point sum is
at least `(2/3)^k · 6^A` for some `k` with `3k ≤` the number of bonds. -/
theorem exists_removal (S : Finset ι) (hloop : ∀ i ∈ S, a i ≠ b i)
    (hdeg : ∀ v, (inc a b S v).card ≤ 3) :
    ∃ k, 3 * k ≤ S.card ∧ 2 ^ k * 6 ^ Fintype.card V ≤ 3 ^ k * N a b S := by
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
  have free : ∀ v, 0 < (inc a b S v).card → N a b (S \ inc a b S v) ≤ N a b S →
      ∃ k, 3 * k ≤ S.card ∧ 2 ^ k * 6 ^ Fintype.card V ≤ 3 ^ k * N a b S := by
    intro v hpos hle
    have hm := mono (Finset.sdiff_subset (s := S) (t := inc a b S v))
    have hc := hcard S v
    obtain ⟨k, hk, hb⟩ := ih _ (by omega) _ hm.1 hm.2 rfl
    exact ⟨k, by omega, hb.trans (mul_le_mul_of_nonneg_left hle (by positivity))⟩
  -- a step that costs `2/3` and removes three bonds
  have cost : ∀ T ⊆ S, T.card + 3 ≤ S.card → 2 * N a b T ≤ 3 * N a b S →
      ∃ k, 3 * k ≤ S.card ∧ 2 ^ k * 6 ^ Fintype.card V ≤ 3 ^ k * N a b S := by
    intro T hT hc hle
    obtain ⟨k, hk, hb⟩ := ih _ (by omega) _ (mono hT).1 (mono hT).2 rfl
    refine ⟨k + 1, by omega, ?_⟩
    calc (2 : ℤ) ^ (k + 1) * 6 ^ Fintype.card V = 2 * (2 ^ k * 6 ^ Fintype.card V) := by ring
      _ ≤ 2 * (3 ^ k * N a b T) := by linarith
      _ = 3 ^ k * (2 * N a b T) := by ring
      _ ≤ 3 ^ k * (3 * N a b S) := mul_le_mul_of_nonneg_left hle (by positivity)
      _ = 3 ^ (k + 1) * N a b S := by ring
  by_cases h1 : ∃ v, (inc a b S v).card = 1
  · obtain ⟨v, hv⟩ := h1
    exact free v (by omega) (remove_one a b v hloop hv)
  by_cases h3 : ∃ v, (inc a b S v).card = 3
  · obtain ⟨v, hv⟩ := h3
    exact cost _ Finset.sdiff_subset (by have := hcard S v; omega) (remove_three a b v hloop hv)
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
  · exact free (a i) (by omega) (remove_double a b (a i) hloop hij hinc ho)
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
  have hle1 := remove_two a b (a i) hloop hv2
  have hle2 := remove_one a b (b i) (mono hT).1 hTu1
  have c1 : T.card + (inc a b S (a i)).card = S.card := hcard S (a i)
  have c2 := hcard T (b i)
  refine cost (T \ inc a b T (b i)) (Finset.sdiff_subset.trans hT) (by omega) ?_
  linarith

/-- **Lower bound on the point sum.** `N ≥ (2/3)^{⌊E/3⌋} · 6^A`, with `E` bonds on `A` nucleons. -/
theorem point_sum_lower (S : Finset ι) (hloop : ∀ i ∈ S, a i ≠ b i)
    (hdeg : ∀ v, (inc a b S v).card ≤ 3) :
    2 ^ (S.card / 3) * 6 ^ Fintype.card V ≤ 3 ^ (S.card / 3) * N a b S := by
  obtain ⟨k, hk, hb⟩ := exists_removal a b S hloop hdeg
  obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le (show k ≤ S.card / 3 by omega)
  have hN : 0 ≤ N a b S := Finset.sum_nonneg fun f _ => wt_nonneg a b S f
  rw [hm]
  calc (2 : ℤ) ^ (k + m) * 6 ^ Fintype.card V = 2 ^ m * (2 ^ k * 6 ^ Fintype.card V) := by ring
    _ ≤ 2 ^ m * (3 ^ k * N a b S) := mul_le_mul_of_nonneg_left hb (by positivity)
    _ ≤ 3 ^ m * (3 ^ k * N a b S) :=
        mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) (by norm_num) m) (by positivity)
    _ = 3 ^ (k + m) * N a b S := by ring

end QOU.Nuclear.BondNetwork
