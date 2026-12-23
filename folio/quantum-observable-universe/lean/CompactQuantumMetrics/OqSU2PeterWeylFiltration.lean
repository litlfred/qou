/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import CompactQuantumMetrics.OqSU2PBW
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Int.Interval

/-!
# Quantum Peter–Weyl for `O_q(SU(2))`: the filtration statement

Typed form of `prop:quantum-peter-weyl` (carrier
`QOU.FluidDynamics.QuantumPeterWeylContext`, whose fields were free). This file
states the dimension half of the quantum Peter–Weyl theorem over the
corpus Hopf algebra `QOU.AlgebraicSubstrate.OqSU2.OqSU2 R q` and its proved
PBW basis (`OqSU2PBW.lean`): the span `F_n` of products of at most `n`
generators `α, β, γ, δ` is spanned by the ordered monomials `α^a β^b γ^c`,
`δ^a β^b γ^c` of degree `|a| + b + c ≤ n`. The degree-`n` monomials number
`(n + 1)² = (dim V_{n/2})²` (checked below for `n ≤ 3`), which is how
`dim V_j = 2j + 1` enters `F_n = ⊕_{k ≤ n} C(V_{k/2})`. The direct-sum
decomposition into matrix-coefficient coalgebras `C(V)` needs the
comodules `V_j` of `O_q(SU(2))`, which the corpus does not define yet; it is
not part of this statement. Over any commutative ring, `q` any unit. -/

namespace QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- PBW degree `|a| + b + c` of the ordered monomial with index `(a, b, c)`. -/
def pbwDeg (i : MonoIdx) : ℕ := i.1.natAbs + i.2.1 + i.2.2

/-- The four generators `α, β, γ, δ` of `O_q(SU(2))`. -/
def oqGenerators : Set (OqSU2 R q) := {α q, β q, γ q, δ q}

/-- The word filtration `F_n`: the span of products of at most `n` generators. -/
def wordFiltration (n : ℕ) : Submodule R (OqSU2 R q) :=
  Submodule.span R
    {x | ∃ l : List (OqSU2 R q), l.length ≤ n ∧ (∀ g ∈ l, g ∈ oqGenerators q) ∧ l.prod = x}

/-- The PBW filtration: the span of the ordered monomials of degree `≤ n`. -/
def pbwFiltration (n : ℕ) : Submodule R (OqSU2 R q) :=
  Submodule.span R (pbwMono q '' {i | pbwDeg i ≤ n})

/-- **Typed quantum Peter–Weyl statement (dimension form).** For every `n`,
    the word filtration of `O_q(SU(2))` equals its PBW filtration. Proved in
    `CompactQuantumMetrics/OqSU2PeterWeylPerfect.lean` (`quantumPeterWeylStatement`). -/
def QuantumPeterWeylStatement (R : Type*) [CommRing R] (q : Rˣ) : Prop :=
  ∀ n : ℕ, wordFiltration q n = pbwFiltration (R := R) q n

/-- The ordered monomials of degree exactly `n`, as a finite set. -/
def pbwLevel (n : ℕ) : Finset MonoIdx :=
  ((Finset.Icc (-(n : ℤ)) n) ×ˢ (Finset.range (n + 1) ×ˢ Finset.range (n + 1))).filter
    (fun i => pbwDeg i = n)

/-- The degree-`n` monomials number `(n + 1)²` for `n ≤ 3`. -/
theorem pbwLevel_card_small :
    (pbwLevel 0).card = 1 ∧ (pbwLevel 1).card = 4 ∧
      (pbwLevel 2).card = 9 ∧ (pbwLevel 3).card = 16 :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- **Holds at `n = 0`**: both filtrations are the scalars `R · 1`. -/
theorem wordFiltration_zero : wordFiltration q 0 = pbwFiltration (R := R) q 0 := by
  have hw : {x : OqSU2 R q | ∃ l : List (OqSU2 R q), l.length ≤ 0 ∧
      (∀ g ∈ l, g ∈ oqGenerators q) ∧ l.prod = x} = {1} := by
    ext x
    simp only [Set.mem_setOf_eq, Set.mem_singleton_iff, nonpos_iff_eq_zero,
      List.length_eq_zero_iff]
    constructor
    · rintro ⟨l, rfl, -, rfl⟩; rfl
    · rintro rfl; exact ⟨[], rfl, by simp, rfl⟩
  have hp : {i : MonoIdx | pbwDeg i ≤ 0} = {(0, 0, 0)} := by
    ext ⟨a, b, c⟩
    simp only [pbwDeg, Set.mem_setOf_eq, Set.mem_singleton_iff, nonpos_iff_eq_zero,
      Nat.add_eq_zero_iff, Int.natAbs_eq_zero, Prod.mk.injEq, and_assoc]
  rw [wordFiltration, pbwFiltration, hw, hp, Set.image_singleton, pbwMono_zero]

/-- **Non-vacuity.** The filtration grows: `F_1 ≠ F_0` over any nontrivial
    ring, since `α ∈ F_1` and `α` is not a scalar (PBW independence). So the
    statement is not met by a constant filtration. -/
theorem wordFiltration_one_ne_pbwFiltration_zero [Nontrivial R] :
    wordFiltration q 1 ≠ pbwFiltration (R := R) q 0 := by
  intro h
  have hα : α q ∈ wordFiltration (R := R) q 1 :=
    Submodule.subset_span ⟨[α q], by simp, by simp [oqGenerators], by simp⟩
  rw [h, pbwFiltration] at hα
  have hαm : pbwMono q ((1 : ℤ), 0, 0) = α (R := R) q := by
    rw [show ((1 : ℤ), 0, 0) = (((1 : ℕ) : ℤ), 0, 0) from rfl, pbwMono_nat]
    simp [monoA, monoY]
  rw [← hαm] at hα
  refine (pbwMono_linearIndependent (R := R) q).notMem_span_image ?_ hα
  simp [pbwDeg]

end QOU.AlgebraicSubstrate.OqSU2
