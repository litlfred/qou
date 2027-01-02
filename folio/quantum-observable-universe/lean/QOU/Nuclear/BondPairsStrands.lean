import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.End
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The ruled bond, with a cost for each bond, pairs every strand once (bean qou-6ldx)

Two-state strands `s : S` at `q = 1`. A state is a function of the configurations `S → Bool`. The ruled bond on two
strands is `e = 1 - (exchange)`; its value is `2` on the pair of lowest spin. A bond graph is given by the finite set
`G s` of strands bonded to `s`. Each bond gains `g` times the value of `e` and costs `k`.

* `star_identity`: for a strand `o` bonded to `n` strands, with `J` the sum of the `n` exchanges,
  `2 (n + 1) ⟨ψ, (J + 1) ψ⟩ = 2 |(J + 1) ψ|² + ∑ᵢⱼ ⟨ψ, (1 - Pᵢⱼ) ψ⟩`.
* `star_le`: so `n` bonds on one strand have total value at most `n + 1`, and not `2 n`.
* `energy_ge`: for `g ≤ k ≤ 2 g` the energy of every bond graph in every state is at least that of full pairs.
* `one_bond_each`: for `g < k < 2 g` a state that reaches the bound has exactly one bond on each strand.
* `pairs_reach`: a pairing of all strands into pairs of lowest spin reaches it, so the total spin is zero.
* `ring_lt`: for `k < g` a ring of four strands with two bonds on each does better, so the lower end is sharp.

The bound of `star_le` is known (Lieb and Mattis; "star bound" in Parekh and Thompson, arXiv:2105.05698, Theorem 8).
The proof here uses only ring identities. No measured value is used. That a bond has this energy and this cost is a
premise.
-/

namespace QOU.Nuclear.BondPairsStrands

open Equiv Finset

variable {S R : Type*} [Fintype S] [DecidableEq S]

section Ring

variable [CommRing R]

/-- The strands rearranged by `p`. -/
def act (p : Perm S) (f : (S → Bool) → R) : (S → Bool) → R := fun c => f (c ∘ p)

/-- The pairing of two states. -/
def ip (f g : (S → Bool) → R) : R := ∑ c, f c * g c

theorem sum_act (p : Perm S) (f : (S → Bool) → R) : ∑ c, f (c ∘ p) = ∑ c, f c :=
  Equiv.sum_comp (Equiv.arrowCongr p.symm (Equiv.refl Bool)) f

/-- The mean value of the exchange of `s` and `t`. -/
def ex (f : (S → Bool) → R) (s t : S) : R := ip f (act (swap s t) f)

/-- The value of the bond `1 - exchange`. -/
def bond (f : (S → Bool) → R) (s t : S) : R := ip f f - ex f s t

omit [Fintype S] in
theorem comp_swap_of_eq {c : S → Bool} {a b : S} (h : c a = c b) : c ∘ swap a b = c := by
  funext x
  simp only [Function.comp_apply]
  by_cases hxa : x = a
  · subst hxa; rw [swap_apply_left, h]
  · by_cases hxb : x = b
    · subst hxb; rw [swap_apply_right, h]
    · rw [swap_apply_of_ne_of_ne hxa hxb]

omit [Fintype S] in
/-- On three two-state strands the alternating sum over the six rearrangements is zero. -/
theorem three_alternating (f : (S → Bool) → R) (c : S → Bool) {o i j : S} (hi : i ≠ o) (hj : j ≠ o) (hij : i ≠ j) :
    f (c ∘ (swap o i * swap o j)) + f (c ∘ (swap o j * swap o i)) + f c =
      f (c ∘ swap o i) + f (c ∘ swap o j) + f (c ∘ swap i j) := by
  have e1 : swap o i * swap o j = swap i j * swap o i := by
    ext x; simp only [Perm.mul_apply, swap_apply_def]; split_ifs <;> simp_all
  have e2 : swap o j * swap o i = swap o i * swap i j := by
    ext x; simp only [Perm.mul_apply, swap_apply_def]; split_ifs <;> simp_all
  have e3 : swap o j * swap o i = swap i j * swap o j := by
    ext x; simp only [Perm.mul_apply, swap_apply_def]; split_ifs <;> simp_all
  have hc : ∀ p r : Perm S, c ∘ (p * r) = (c ∘ p) ∘ r := fun _ _ => rfl
  by_cases h1 : c o = c i
  · rw [hc, e2, hc, comp_swap_of_eq h1]; ring
  · by_cases h2 : c o = c j
    · rw [hc (swap o j), comp_swap_of_eq h2, e1, hc]
      have e4 : swap i j * swap o i = swap o j * swap i j := by
        ext x; simp only [Perm.mul_apply, swap_apply_def]; split_ifs <;> simp_all
      rw [← hc, e4, hc, comp_swap_of_eq h2]; ring
    · have h3 : c i = c j := by
        cases ho : c o <;> cases hi' : c i <;> cases hj' : c j <;> simp_all
      rw [e1, e3, hc, hc, comp_swap_of_eq h3]

theorem cross_term (f : (S → Bool) → R) {o i j : S} (hi : i ≠ o) (hj : j ≠ o) (hij : i ≠ j) :
    2 * ip (act (swap o i) f) (act (swap o j) f) = ex f o i + ex f o j + ex f i j - ip f f := by
  have a1 : ip (act (swap o i) f) (act (swap o j) f) = ∑ c, f c * f (c ∘ (swap o i * swap o j)) := by
    unfold ip act
    rw [← sum_act (swap o i) (fun c => f c * f (c ∘ (swap o i * swap o j)))]
    refine sum_congr rfl fun c _ => ?_
    congr 2; funext x; simp
  have a2 : ip (act (swap o i) f) (act (swap o j) f) = ∑ c, f c * f (c ∘ (swap o j * swap o i)) := by
    unfold ip act
    rw [← sum_act (swap o j) (fun c => f c * f (c ∘ (swap o j * swap o i)))]
    refine sum_congr rfl fun c _ => ?_
    rw [mul_comm]
    congr 2; funext x; simp
  have a3 : 2 * ip (act (swap o i) f) (act (swap o j) f) + ip f f = ex f o i + ex f o j + ex f i j := by
    rw [two_mul]; nth_rw 1 [a1]; rw [a2]
    unfold ex ip act
    simp only [← sum_add_distrib]
    refine sum_congr rfl fun c _ => ?_
    linear_combination f c * three_alternating f c hi hj hij
  linear_combination a3

theorem ex_self (f : (S → Bool) → R) (i : S) : ex f i i = ip f f := by
  unfold ex act; rw [swap_self]; rfl

theorem ip_act_act (f : (S → Bool) → R) (p : Perm S) : ip (act p f) (act p f) = ip f f :=
  sum_act p fun c => f c * f c

/-- The sum of the exchanges of `o` with the strands of `T`. -/
def star (T : Finset S) (o : S) (f : (S → Bool) → R) : (S → Bool) → R := fun c => ∑ t ∈ T, act (swap o t) f c

theorem ip_star (T : Finset S) (o : S) (f : (S → Bool) → R) : ip f (star T o f) = ∑ t ∈ T, ex f o t := by
  unfold ip star ex ip
  simp only [mul_sum]
  rw [sum_comm]

theorem star_star (T : Finset S) (o : S) (f : (S → Bool) → R) :
    ip (star T o f) (star T o f) = ∑ i ∈ T, ∑ j ∈ T, ip (act (swap o i) f) (act (swap o j) f) := by
  unfold ip star
  simp only [sum_mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_comm

theorem two_star_star (T : Finset S) (o : S) (ho : o ∉ T) (f : (S → Bool) → R) :
    2 * ip (star T o f) (star T o f) =
      ∑ i ∈ T, ∑ j ∈ T, (ex f o i + ex f o j + ex f i j - ip f f + if i = j then 2 * bond f o i else 0) := by
  rw [star_star, mul_sum]
  refine sum_congr rfl fun i hi => ?_
  rw [mul_sum]
  refine sum_congr rfl fun j hj => ?_
  have hio : i ≠ o := fun h => ho (h ▸ hi)
  have hjo : j ≠ o := fun h => ho (h ▸ hj)
  by_cases hij : i = j
  · subst hij
    rw [ite_eq_left rfl, ip_act_act, ex_self]; unfold bond; ring
  · rw [ite_eq_right hij, cross_term f hio hjo hij]; ring

/-- **The star identity.** -/
theorem star_identity (T : Finset S) (o : S) (ho : o ∉ T) (f : (S → Bool) → R) :
    2 * ((T.card : R) + 1) * (∑ t ∈ T, ex f o t + ip f f) =
      2 * ip (fun c => star T o f c + f c) (fun c => star T o f c + f c) + ∑ i ∈ T, ∑ j ∈ T, bond f i j := by
  have h1 : ip (fun c => star T o f c + f c) (fun c => star T o f c + f c) =
      ip (star T o f) (star T o f) + 2 * ip f (star T o f) + ip f f := by
    unfold ip
    rw [mul_sum, ← sum_add_distrib, ← sum_add_distrib]
    exact sum_congr rfl fun c _ => by ring
  have h2 := two_star_star T o ho f
  simp only [sum_add_distrib, sum_sub_distrib, sum_const, nsmul_eq_mul, sum_ite_eq, sum_ite_mem, inter_self] at h2
  rw [h1, ip_star]
  unfold bond at h2 ⊢
  simp only [sum_sub_distrib, sum_const, nsmul_eq_mul, ← mul_sum] at h2 ⊢
  linear_combination -h2

theorem two_bond (f : (S → Bool) → R) (s t : S) :
    2 * bond f s t = ∑ c, (f c - f (c ∘ swap s t)) ^ 2 := by
  have h := sum_act (swap s t) fun c => f c * f c
  have : ∑ c, (f c - f (c ∘ swap s t)) ^ 2 =
      ∑ c, f c * f c - 2 * ∑ c, f c * f (c ∘ swap s t) + ∑ c, f (c ∘ swap s t) * f (c ∘ swap s t) := by
    rw [mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
    exact sum_congr rfl fun c _ => by ring
  rw [this, h]; unfold bond ex ip act; ring

end Ring

section Order

variable [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem ip_self_nonneg (f : (S → Bool) → R) : 0 ≤ ip f f := sum_nonneg fun c _ => mul_self_nonneg (f c)

theorem bond_nonneg (f : (S → Bool) → R) (s t : S) : 0 ≤ bond f s t := by
  have h : 0 ≤ 2 * bond f s t := by rw [two_bond]; exact sum_nonneg fun c _ => sq_nonneg _
  linarith

/-- **`n` bonds that share one strand have total value at most `n + 1`.** One bond alone reaches `2`. -/
theorem star_le (T : Finset S) (o : S) (ho : o ∉ T) (f : (S → Bool) → R) :
    ∑ t ∈ T, bond f o t ≤ ((T.card : R) + 1) * ip f f := by
  have h := star_identity T o ho f
  have h1 := ip_self_nonneg fun c => star T o f c + f c
  have h2 : 0 ≤ ∑ i ∈ T, ∑ j ∈ T, bond f i j := sum_nonneg fun i _ => sum_nonneg fun j _ => bond_nonneg f i j
  have hp : (0 : R) < 2 * ((T.card : R) + 1) := by positivity
  have h3 : 0 ≤ ∑ t ∈ T, ex f o t + ip f f := by
    by_contra hn
    have := mul_neg_of_pos_of_neg hp (not_le.mp hn)
    linarith
  unfold bond
  rw [sum_sub_distrib, sum_const, nsmul_eq_mul]
  linarith

/-- Twice the energy: each bond is counted from both ends. `G s` is the set of strands bonded to `s`. -/
def energy (g k : R) (G : S → Finset S) (f : (S → Bool) → R) : R :=
  ∑ s, (k * (G s).card * ip f f - g * ∑ t ∈ G s, bond f s t)

/-- What one strand adds is at least `k - 2 g`, and more unless it has exactly one bond. -/
theorem strand_ge {g k : R} (h0 : 0 ≤ g) (h1 : g ≤ k) (h2 : k ≤ 2 * g) (G : S → Finset S) (hG : ∀ s, s ∉ G s)
    (f : (S → Bool) → R) (s : S) :
    (k - 2 * g) * ip f f ≤ k * (G s).card * ip f f - g * ∑ t ∈ G s, bond f s t := by
  have hN := ip_self_nonneg f
  rcases Nat.eq_zero_or_pos (G s).card with h | h
  · rw [card_eq_zero.mp h]; simp only [card_empty, Nat.cast_zero, sum_empty]
    nlinarith
  · have hs := mul_le_mul_of_nonneg_left (star_le (G s) s (hG s) f) h0
    have hc : (1 : R) ≤ (G s).card := by exact_mod_cast h
    nlinarith [mul_nonneg (mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr hc)) hN]

/-- **No bond graph in any state does better than full pairs.** -/
theorem energy_ge {g k : R} (h0 : 0 ≤ g) (h1 : g ≤ k) (h2 : k ≤ 2 * g) (G : S → Finset S) (hG : ∀ s, s ∉ G s)
    (f : (S → Bool) → R) : Fintype.card S * ((k - 2 * g) * ip f f) ≤ energy g k G f := by
  have := sum_le_sum fun s (_ : s ∈ univ) => strand_ge h0 h1 h2 G hG f s
  simpa [energy] using this

/-- **Exactly one bond on each strand.** -/
theorem one_bond_each {g k : R} (h1 : g < k) (h2 : k < 2 * g) (G : S → Finset S) (hG : ∀ s, s ∉ G s)
    (f : (S → Bool) → R) (hf : 0 < ip f f) (he : energy g k G f = Fintype.card S * ((k - 2 * g) * ip f f)) (s : S) :
    (G s).card = 1 := by
  have h0 : 0 < g := by linarith
  have hs : (k - 2 * g) * ip f f = k * (G s).card * ip f f - g * ∑ t ∈ G s, bond f s t := by
    have h := (sum_eq_sum_iff_of_le fun s (_ : s ∈ univ) => strand_ge h0.le h1.le h2.le G hG f s).mp
      (by rw [← energy, he]; simp)
    exact h s (mem_univ s)
  by_contra hne
  rcases Nat.lt_or_gt_of_ne hne with h | h
  · rw [card_eq_zero.mp (Nat.lt_one_iff.mp h)] at hs
    simp only [card_empty, Nat.cast_zero, sum_empty] at hs
    nlinarith
  · have hm := mul_le_mul_of_nonneg_left (star_le (G s) s (hG s) f) h0.le
    have hc : (1 : R) < (G s).card := by exact_mod_cast h
    nlinarith [mul_pos (mul_pos (sub_pos.mpr h1) (sub_pos.mpr hc)) hf]

end Order

section Pairs

variable [CommRing R]

/-- The product of the pairs of lowest spin; `A` has one strand of each pair, `m` gives the partner. -/
def pairs (A : Finset S) (m : S → S) : (S → Bool) → R := fun c =>
  ∏ a ∈ A, ((if c a then 1 else 0) - (if c (m a) then 1 else 0))

omit [Fintype S] in
theorem pairs_swap (A : Finset S) (m : S → S) (hinv : ∀ s, m (m s) = s) (hA : ∀ a ∈ A, m a ∉ A) {a : S} (ha : a ∈ A)
    (c : S → Bool) : pairs (R := R) A m (c ∘ swap a (m a)) = -pairs A m c := by
  unfold pairs
  rw [← mul_prod_erase A _ ha, ← mul_prod_erase A _ ha, ← neg_mul]
  congr 1
  · simp
  · refine prod_congr rfl fun b hb => ?_
    have hb1 := ne_of_mem_erase hb
    have hb2 := mem_of_mem_erase hb
    have n1 : b ≠ m a := fun h => hA a ha (h ▸ hb2)
    have n2 : m b ≠ a := fun h => hA b hb2 (h ▸ ha)
    have n3 : m b ≠ m a := fun h => hb1 (by rw [← hinv b, h, hinv])
    simp only [Function.comp_apply, swap_apply_of_ne_of_ne hb1 n1, swap_apply_of_ne_of_ne n2 n3]

theorem pairs_bond (A : Finset S) (m : S → S) (hinv : ∀ s, m (m s) = s) (hA : ∀ a ∈ A, m a ∉ A)
    (hc : ∀ s, s ∈ A ∨ m s ∈ A) (s : S) :
    bond (pairs (R := R) A m) s (m s) = 2 * ip (pairs (R := R) A m) (pairs A m) := by
  have key : ∀ c, pairs (R := R) A m (c ∘ swap s (m s)) = -pairs A m c := by
    intro c
    rcases hc s with h | h
    · exact pairs_swap A m hinv hA h c
    · have := pairs_swap (R := R) A m hinv hA h c
      rwa [hinv, swap_comm] at this
  unfold bond ex ip act
  simp only [key, mul_neg, sum_neg_distrib]
  ring

/-- **A pairing of the strands reaches the bound.** -/
theorem pairs_reach (g k : R) (A : Finset S) (m : S → S) (hinv : ∀ s, m (m s) = s) (hA : ∀ a ∈ A, m a ∉ A)
    (hc : ∀ s, s ∈ A ∨ m s ∈ A) :
    energy g k (fun s => {m s}) (pairs A m) =
      Fintype.card S * ((k - 2 * g) * ip (pairs (R := R) A m) (pairs A m)) := by
  unfold energy
  simp only [card_singleton, Nat.cast_one, sum_singleton, pairs_bond A m hinv hA hc, sum_const, card_univ, nsmul_eq_mul]
  ring

omit [Fintype S] in
/-- The state of pairs is not zero: it is `1` where the strands of `A` are up and the others down. -/
theorem pairs_ne_zero [Nontrivial R] (A : Finset S) (m : S → S) (hA : ∀ a ∈ A, m a ∉ A) :
    pairs (R := R) A m (fun s => decide (s ∈ A)) = 1 := by
  unfold pairs
  exact prod_eq_one fun a ha => by simp [ha, hA a ha]

end Pairs

section Ring4

/-- The ring of four strands. -/
def ring4 : Fin 4 → Finset (Fin 4) := ![{1, 3}, {0, 2}, {1, 3}, {2, 0}]

/-- The sum of the two ways to pair neighbours on the ring. -/
def ringState : (Fin 4 → Bool) → ℤ := fun c =>
  pairs {0, 2} ![1, 0, 3, 2] c + pairs {0, 2} ![3, 2, 1, 0] c

theorem ring_norm : ip ringState ringState = 12 := by decide +kernel

theorem ring_bonds : ∀ s, ∑ t ∈ ring4 s, bond ringState s t = 36 := by decide +kernel

/-- **The lower end of the window is sharp.** If a bond costs less than `g`, four strands in a ring, each with two
bonds, do better than full pairs. -/
theorem ring_lt {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {g k : R} (h : k < g) :
    energy g k ring4 (fun c => (ringState c : R)) <
      Fintype.card (Fin 4) * ((k - 2 * g) * ip (fun c => (ringState c : R)) (fun c => (ringState c : R))) := by
  have hi : ip (fun c => (ringState c : R)) (fun c => (ringState c : R)) = 12 := by
    have := congrArg (Int.cast : ℤ → R) ring_norm
    unfold ip at this ⊢; push_cast at this; exact this
  have hb : ∀ s, ∑ t ∈ ring4 s, bond (fun c => (ringState c : R)) s t = 36 := by
    intro s
    have := congrArg (Int.cast : ℤ → R) (ring_bonds s)
    unfold bond ex ip act at this ⊢; push_cast at this; exact this
  have hc : ∀ s, (ring4 s).card = 2 := by decide
  unfold energy
  simp only [hb, hc, hi, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  push_cast
  linarith

end Ring4

end QOU.Nuclear.BondPairsStrands
