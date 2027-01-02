import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Hund's filling rule from a positive repulsion

Electrons in the orbitals `O` of one level repel: two electrons in orbitals `a, b` cost `J a b`, with
`J a b = J b a`. The repulsion is *positive* when a charge moved from one orbital to another has positive
self-energy: `J a a − 2 J a b + J b b > 0` for `a ≠ b`. Orbitals are *equivalent* when `J a a` is the same
for all of them.

* `cross_lt_self`: for a positive repulsion and equivalent orbitals, `J a b < J a a`: two electrons cost
  less in two orbitals than in one. Conversely that inequality gives positivity (`positive_iff_cross_lt`).
* `energy_eq_paired`: if every two different orbitals repel equally, by `J'`, then the energy of an
  occupation by `0, 1, 2` electrons is a constant of the electron count plus `(J − J')` times the number of
  paired orbitals.
* `hund_of_positive`: so at every electron count the occupations of least energy are those with the
  fewest paired orbitals, and no orbital is paired while another is empty.
* `unequal_pairs`: if the cross-repulsions differ, positivity is not enough; three orbitals are a counterexample.

Bean qou-vs2i.
-/

namespace QOU.Molecular.HundFromPositiveRepulsion

variable {O R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Equivalent orbitals with a positive repulsion: a shared orbital costs more than two orbitals. -/
theorem cross_lt_self {J : O → O → R} {a b : O} (he : J b b = J a a)
    (hp : 0 < J a a - 2 * J a b + J b b) : J a b < J a a := by
  linarith

/-- For equivalent orbitals, positivity of the repulsion is the same as `J a b < J a a`. -/
theorem positive_iff_cross_lt {J : O → O → R} {a b : O} (he : J b b = J a a) :
    0 < J a a - 2 * J a b + J b b ↔ J a b < J a a := by
  constructor <;> intro h <;> linarith

/-- The number of paired orbitals of an occupation. -/
def paired [Fintype O] (n : O → ℕ) : ℕ := (Finset.univ.filter fun a => n a = 2).card

/-- Twice the energy of an occupation `n`: `ε` per electron, `J` for each paired orbital, and `J'` for each
pair of electrons in different orbitals. -/
def twiceEnergy [Fintype O] [DecidableEq O] (ε J J' : R) (n : O → ℕ) : R :=
  2 * ε * ∑ a, (n a : R) + 2 * J * (paired n : R) +
    J' * ∑ a, ∑ b ∈ Finset.univ.erase a, (n a : R) * (n b : R)

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **The energy counts the paired orbitals.** With `Z = ∑ n`, twice the energy is
`2 ε Z + J' Z (Z − 1) + 2 (J − J') · #paired`. -/
theorem energy_eq_paired [Fintype O] [DecidableEq O] (ε J J' : R) (n : O → ℕ) (hn : ∀ a, n a ≤ 2) :
    twiceEnergy ε J J' n = 2 * ε * (∑ a, n a : ℕ) + J' * (∑ a, n a : ℕ) * ((∑ a, n a : ℕ) - 1)
      + 2 * (J - J') * (paired n : R) := by
  have h1 : ∀ a, ∑ b ∈ Finset.univ.erase a, (n a : R) * (n b : R) =
      (n a : R) * (∑ b, (n b : R)) - (n a : R) * (n a : R) := by
    intro a
    rw [← Finset.mul_sum, ← Finset.add_sum_erase Finset.univ (fun b => (n b : R)) (Finset.mem_univ a)]
    ring
  have h2 : ∑ a, (n a : R) * (n a : R) = ∑ a, (n a : R) + 2 * (paired n : R) := by
    rw [paired, Finset.card_filter, Nat.cast_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    have := hn a
    interval_cases h : n a <;> norm_num
  unfold twiceEnergy
  rw [Finset.sum_congr rfl fun a _ => h1 a, Finset.sum_sub_distrib, ← Finset.sum_mul, h2]
  push_cast
  ring

/-- **Hund's rule at every electron count.** Let all orbitals have self-repulsion `J` and any two different
ones repel by `J'`, and let the repulsion be positive, `0 < J − 2 J' + J`. Among occupations with the same
number of electrons, one has less energy than another exactly when it has fewer paired orbitals; and an
occupation with a paired orbital `a` and an empty orbital `b` is not optimal: one electron moved from `a` to
`b` lowers the energy. -/
theorem hund_of_positive [Fintype O] [DecidableEq O] {ε J J' : R} (hp : 0 < J - 2 * J' + J) :
    (∀ n m : O → ℕ, (∀ a, n a ≤ 2) → (∀ a, m a ≤ 2) → ∑ a, n a = ∑ a, m a →
      (twiceEnergy ε J J' n < twiceEnergy ε J J' m ↔ paired n < paired m)) ∧
    ∀ (n : O → ℕ) (a b : O), (∀ c, n c ≤ 2) → n a = 2 → n b = 0 →
      ∃ m : O → ℕ, (∀ c, m c ≤ 2) ∧ ∑ c, m c = ∑ c, n c ∧
        twiceEnergy ε J J' m < twiceEnergy ε J J' n := by
  have key : ∀ n m : O → ℕ, (∀ a, n a ≤ 2) → (∀ a, m a ≤ 2) → ∑ a, n a = ∑ a, m a →
      (twiceEnergy ε J J' n < twiceEnergy ε J J' m ↔ paired n < paired m) := by
    intro n m hn hm h
    rw [energy_eq_paired ε J J' n hn, energy_eq_paired ε J J' m hm, h, add_lt_add_iff_left,
      mul_lt_mul_iff_right₀ (by linarith), Nat.cast_lt]
  refine ⟨key, fun n a b hn ha hb => ?_⟩
  have hab : a ≠ b := by rintro rfl; omega
  let m : O → ℕ := fun c => if c = a ∨ c = b then 1 else n c
  have hm : ∀ c, m c ≤ 2 := by
    intro c; simp only [m]; split_ifs; exacts [by omega, hn c]
  have hs : ∑ c, m c = ∑ c, n c := by
    rw [← Finset.add_sum_erase _ m (Finset.mem_univ a), ← Finset.add_sum_erase _ n (Finset.mem_univ a),
      ← Finset.add_sum_erase _ m (Finset.mem_erase.2 ⟨hab.symm, Finset.mem_univ b⟩),
      ← Finset.add_sum_erase _ n (Finset.mem_erase.2 ⟨hab.symm, Finset.mem_univ b⟩),
      Finset.sum_congr rfl fun c hc => show m c = n c by
        have h1 := Finset.ne_of_mem_erase hc
        have h2 := Finset.ne_of_mem_erase (Finset.mem_of_mem_erase hc)
        simp [m, h1, h2]]
    simp only [m, ha, hb, true_or, or_true, ite_true]
    ring
  refine ⟨m, hm, hs, (key m n hm hn hs).2 (Finset.card_lt_card ?_)⟩
  refine (Finset.ssubset_iff_of_subset ?_).2 ⟨a, by simp [ha], by simp [m]⟩
  intro c
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, m]
  split_ifs <;> simp

/-- Self-repulsion 10, and cross-repulsions 0 between orbitals 0 and 1 and 7 between either and orbital 2. -/
def unequal (a b : Fin 3) : ℤ := if a = b then 10 else if a = 2 ∨ b = 2 then 7 else 0

/-- Energy of an occupation for a general repulsion table, without the level energy: `J a a` for each paired
orbital, `J a b` for each pair of electrons in different orbitals. -/
def pairEnergy (J : Fin 3 → Fin 3 → ℤ) (n : Fin 3 → ℕ) : ℤ :=
  (∑ a, if n a = 2 then J a a else 0) + ∑ a, ∑ b ∈ Finset.univ.filter (a < ·), J a b * n a * n b

/-- **Equal cross-repulsions are needed.** The table `unequal` is symmetric and positive with equivalent orbitals,
but three electrons cost 14 in three orbitals and 10 when orbital 0 is paired and orbital 2 is empty. -/
theorem unequal_pairs :
    (∀ a b, unequal a b = unequal b a) ∧
    (∀ a b, a ≠ b → 0 < unequal a a - 2 * unequal a b + unequal b b) ∧
    pairEnergy unequal ![1, 1, 1] = 14 ∧ pairEnergy unequal ![2, 1, 0] = 10 := by
  decide

end QOU.Molecular.HundFromPositiveRepulsion
