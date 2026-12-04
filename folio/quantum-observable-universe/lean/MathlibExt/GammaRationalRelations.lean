import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Data.Finsupp.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The lattice of Γ-monomials and its standard relations (algebraic part)

A *Γ-monomial* at rational arguments is `π^{b/2} ∏_a Γ(a)^{m_a}`, recorded by its exponent data
`(m, b) ∈ (ℚ →₀ ℤ) × ℤ`. This file is the algebra of that lattice; evaluation in `ℂ` and the
Rohrlich–Lang conjecture live in `QOU/Transcendental/Zeta/GammaStandardRelations.lean` and
`QOU/Transcendental/Zeta/GammaRohrlichLang.lean`.

The *standard relations* (Lang, "Relations de distributions et exemples classiques",
Sém. Delange–Pisot–Poitou 19 (1977/78), no. 2) are the exponent vectors of

* translation `Γ(a+1)/Γ(a) = a`,
* reflection `π^{−1} Γ(a) Γ(1−a) = 1/sin(πa)`,
* Gauss multiplication `π^{−(n−1)/2} ∏_{k<n} Γ(a + k/n) / Γ(na) = 2^{(n−1)/2} n^{1/2 − na}`,
* integers `Γ(n+1) = n!`,

each of which evaluates to an algebraic number. `standardRelations` is the subgroup they
generate, and `saturation` its saturation (`v` with `k • v` a relation for some `k ≥ 1`).

Sorry-free, axiom-free, no analysis.
-/

namespace QOU.MathlibExt.GammaRational

noncomputable section

open Finset

/-- Exponent data of `π^{b/2} ∏ Γ(a)^{m a}`: `(m, b)`. -/
abbrev GammaMonomial := (ℚ →₀ ℤ) × ℤ

/-- `a` is not a pole of `Γ`. -/
def Admissible (a : ℚ) : Prop := ∀ n : ℕ, a ≠ -n

/-- Every argument in the support is admissible. -/
def IsAdmissible (v : GammaMonomial) : Prop := ∀ a ∈ v.1.support, Admissible a

/-- Translation: `Γ(a+1) Γ(a)^{−1}`. -/
def translationRel (a : ℚ) : GammaMonomial :=
  (Finsupp.single (a + 1) 1 + Finsupp.single a (-1), 0)

/-- Reflection: `π^{−1} Γ(a) Γ(1−a)`. -/
def reflectionRel (a : ℚ) : GammaMonomial :=
  (Finsupp.single a 1 + Finsupp.single (1 - a) 1, -2)

/-- Gauss multiplication: `π^{−(n−1)/2} ∏_{k<n} Γ(a + k/n) Γ(na)^{−1}`. -/
def multiplicationRel (n : ℕ) (a : ℚ) : GammaMonomial :=
  ((∑ k ∈ range n, Finsupp.single (a + k / n) 1) + Finsupp.single (n * a) (-1), -((n : ℤ) - 1))

/-- Integers: `Γ(n+1)`. -/
def integerRel (n : ℕ) : GammaMonomial := (Finsupp.single ((n : ℚ) + 1) 1, 0)

/-- The generators of the standard relations. -/
inductive StandardGen : GammaMonomial → Prop
  | translation (a : ℚ) (ha : Admissible a) : StandardGen (translationRel a)
  | reflection (a : ℚ) (ha : Admissible a) (h1 : Admissible (1 - a)) :
      StandardGen (reflectionRel a)
  | multiplication (n : ℕ) (hn : 1 ≤ n) (a : ℚ) (ha : Admissible (n * a))
      (hk : ∀ k < n, Admissible (a + k / n)) : StandardGen (multiplicationRel n a)
  | integer (n : ℕ) : StandardGen (integerRel n)

/-- The subgroup of standard relations. -/
def standardRelations : AddSubgroup GammaMonomial := AddSubgroup.closure {v | StandardGen v}

/-- Its saturation: `v` such that some positive multiple is a standard relation. -/
def saturation : Set GammaMonomial := {v | ∃ k : ℕ, 1 ≤ k ∧ k • v ∈ standardRelations}

theorem standardRelations_le_saturation (v : GammaMonomial) (hv : v ∈ standardRelations) :
    v ∈ saturation := ⟨1, le_rfl, by simpa using hv⟩

/-- Reflection is symmetric under `a ↦ 1 − a`. -/
theorem reflectionRel_one_sub (a : ℚ) : reflectionRel (1 - a) = reflectionRel a := by
  simp [reflectionRel, add_comm]

/-- Multiplication with `n = 1` is the trivial relation. -/
theorem multiplicationRel_one (a : ℚ) : multiplicationRel 1 a = 0 := by
  simp [multiplicationRel]

/-- Positive integers are admissible. -/
theorem admissible_natCast_add_one (n : ℕ) : Admissible ((n : ℚ) + 1) := by
  intro m h
  have : ((n : ℚ) + 1) + m = 0 := by rw [h]; ring
  have : (0 : ℚ) < (n : ℚ) + 1 + m := by positivity
  linarith

/-- A non-integer rational is admissible. -/
theorem admissible_of_not_int (a : ℚ) (h : ∀ z : ℤ, a ≠ z) : Admissible a := by
  intro n hn; exact h (-n) (by rw [hn]; push_cast; ring)

end

end QOU.MathlibExt.GammaRational
