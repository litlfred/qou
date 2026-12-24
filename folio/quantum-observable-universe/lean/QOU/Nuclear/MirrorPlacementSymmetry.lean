/-
Mirror-symmetric placement of the strong binding part (bean qou-ymc9, PR #11776).

The production strong part `S z n` (z protons, n neutrons, fixed A = z + n) puts protons on a
preferred sublattice first, so `S z n ≠ S n z` in general (measured: ⁴⁰Ar / ⁴⁰Ti strong parts
320.08 / 289.99 MeV). The edge rule is already charge symmetric (#10965). This file states the
Conditional premise used to wire the mirror rule, and proves that the rule is the unique
charge-symmetric extension of the neutron-rich side.

Conditional premise (a named class, not a theorem): the strong part is charge symmetric,
`StrongChargeSymmetric`. What is proved, for any value type: `mirrorSym S` satisfies the class,
agrees with `S` whenever `z ≤ n`, and is the only function with both properties.

No measured value enters. Core Lean only.
-/

namespace QOU.Nuclear.MirrorPlacement

/-- The Conditional premise: a strong-binding function of (protons, neutrons) at fixed mass
number is unchanged by swapping protons and neutrons. -/
class StrongChargeSymmetric {α : Type _} (T : Nat → Nat → α) : Prop where
  symm : ∀ z n, T z n = T n z

/-- Mirror rule: evaluate the placement with the smaller of `z, n` as the proton count. -/
def mirrorSym {α : Type _} (S : Nat → Nat → α) (z n : Nat) : α :=
  if z ≤ n then S z n else S n z

theorem mirrorSym_of_le {α : Type _} (S : Nat → Nat → α) {z n : Nat} (h : z ≤ n) :
    mirrorSym S z n = S z n := by
  simp [mirrorSym, h]

theorem mirrorSym_of_not_le {α : Type _} (S : Nat → Nat → α) {z n : Nat} (h : ¬ z ≤ n) :
    mirrorSym S z n = S n z := by
  simp [mirrorSym, h]

theorem mirrorSym_comm {α : Type _} (S : Nat → Nat → α) (z n : Nat) :
    mirrorSym S z n = mirrorSym S n z := by
  by_cases hz : z ≤ n
  · by_cases hn : n ≤ z
    · have : z = n := Nat.le_antisymm hz hn
      subst this
      rfl
    · rw [mirrorSym_of_le S hz, mirrorSym_of_not_le S hn]
  · have hn : n ≤ z := Nat.le_of_lt (Nat.lt_of_not_le hz)
    rw [mirrorSym_of_not_le S hz, mirrorSym_of_le S hn]

instance mirrorSym_strongChargeSymmetric {α : Type _} (S : Nat → Nat → α) :
    StrongChargeSymmetric (mirrorSym S) :=
  ⟨mirrorSym_comm S⟩

/-- Uniqueness: a charge-symmetric strong part that agrees with the production evaluator on the
neutron-rich side (`z ≤ n`) is the mirror rule everywhere. -/
theorem eq_mirrorSym_of_symm_of_agree {α : Type _} (T S : Nat → Nat → α)
    [hT : StrongChargeSymmetric T] (hagree : ∀ z n, z ≤ n → T z n = S z n) (z n : Nat) :
    T z n = mirrorSym S z n := by
  by_cases hz : z ≤ n
  · rw [mirrorSym_of_le S hz, hagree z n hz]
  · have hn : n ≤ z := Nat.le_of_lt (Nat.lt_of_not_le hz)
    rw [mirrorSym_of_not_le S hz, hT.symm z n, hagree n z hn]

/-- The production evaluator itself is not covered: a non-symmetric `S` differs from its mirror
rule at some proton-rich point. Stated so the premise cannot be read as already holding for `S`. -/
theorem mirrorSym_ne_of_not_symm {α : Type _} (S : Nat → Nat → α) {z n : Nat}
    (h : S z n ≠ S n z) : S z n ≠ mirrorSym S z n ∨ S n z ≠ mirrorSym S n z := by
  by_cases hz : z ≤ n
  · right
    by_cases hn : n ≤ z
    · exact absurd (by rw [Nat.le_antisymm hz hn]) h
    · rw [mirrorSym_of_not_le S hn]
      exact fun e => h e.symm
  · left
    rw [mirrorSym_of_not_le S hz]
    exact h

end QOU.Nuclear.MirrorPlacement
