import MathlibExt.GammaRationalRelations
import Mathlib.RingTheory.AlgebraicIndependent.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Abel
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# QOU.Core.GammaMonomialLattice — the exponent lattice of `Γ`-monomials

The algebraic half of `QOU.Transcendental.Zeta.GammaKnownCases` (Rohrlich–Lang for the
denominators `1, 2, 3, 4, 6`). A `Γ`-monomial `π^{b/2} ∏ Γ(a)^{m_a}` is recorded by its
exponents in `GammaRational.GammaMonomial = (ℚ →₀ ℤ) × ℤ`; nothing here evaluates it.

* `gammaBasis c`, `sqrtPiBasis`: the basis vectors `Γ(c)` and `π^{1/2}`.
* `isAdmissible_zero`, `IsAdmissible.add`, `IsAdmissible.neg`: admissible monomials (no
  argument a non-positive integer) are closed under the group operations.
* `admissible_of_pos`, `isAdmissible_gammaBasis`, `isAdmissible_sqrtPiBasis`.
* `translationRel_eq`, `reflectionRel_eq`, `integerRel_eq`, `multiplicationRel_two_one_sixth`:
  the standard relations written in the basis; `eq_sum_basis`: every monomial is a finite
  `ℤ`-combination of basis vectors.
* `not_int_one_div`: `1/n ∉ ℤ` for `n ≥ 2` (the reflection relation at `1/n` is non-trivial).
* `algebraicIndependent_pair_of_triple`: dropping the middle entry of an algebraically
  independent triple, over any commutative ring (used to read Chudnovsky's pairs off
  Nesterenko's triples).

No `ℝ`, no `ℂ`, no field binder. Sorry-free, axiom-free.
-/

namespace QOU.Core.GammaMonomialLattice

open GammaRational

/-- The basis vector `Γ(c)`. -/
noncomputable def gammaBasis (c : ℚ) : GammaMonomial := (Finsupp.single c 1, 0)

/-- The basis vector `π^{1/2}`. -/
def sqrtPiBasis : GammaMonomial := (0, 1)

theorem isAdmissible_zero : IsAdmissible 0 := by
  intro a ha; simp at ha

theorem IsAdmissible.add {v w : GammaMonomial} (hv : IsAdmissible v) (hw : IsAdmissible w) :
    IsAdmissible (v + w) := by
  intro a ha
  rcases Finset.mem_union.mp (Finsupp.support_add ha) with h | h
  · exact hv a h
  · exact hw a h

theorem IsAdmissible.neg {v : GammaMonomial} (hv : IsAdmissible v) : IsAdmissible (-v) := by
  intro a ha
  exact hv a (by simpa using ha)

theorem admissible_of_pos {a : ℚ} (ha : 0 < a) : Admissible a := by
  intro n h
  have : (0 : ℚ) ≤ n := Nat.cast_nonneg n
  linarith

theorem not_int_one_div {n : ℕ} (hn : 2 ≤ n) : ∀ z : ℤ, (1 / n : ℚ) ≠ z := by
  intro z h
  have hn0 : (n : ℚ) ≠ 0 := by positivity
  have h1 : (z : ℚ) * n = 1 := by rw [← h, one_div, inv_mul_cancel₀ hn0]
  have h2 : z * (n : ℤ) = 1 := by exact_mod_cast h1
  have h3 := Int.eq_one_of_mul_eq_one_left (by positivity) h2
  omega

theorem isAdmissible_gammaBasis {c : ℚ} (hc : Admissible c) : IsAdmissible (gammaBasis c) := by
  intro a ha
  have : a = c := by simpa [gammaBasis] using Finsupp.support_single_subset ha
  exact this ▸ hc

theorem isAdmissible_sqrtPiBasis : IsAdmissible sqrtPiBasis := by
  intro a ha; simp [sqrtPiBasis] at ha

/-- Drop the middle entry of an algebraically independent triple. -/
theorem algebraicIndependent_pair_of_triple {R K : Type*} [CommRing R] [CommRing K]
    [Algebra R K] {x y z : K} (h : AlgebraicIndependent R ![x, y, z]) :
    AlgebraicIndependent R ![x, z] := by
  have hinj : Function.Injective (![0, 2] : Fin 2 → Fin 3) := by
    intro i j hij; fin_cases i <;> fin_cases j <;> simp_all
  have := h.comp _ hinj
  convert this using 1
  funext i; fin_cases i <;> rfl

theorem translationRel_eq (a : ℚ) : translationRel a = gammaBasis (a + 1) - gammaBasis a := by
  ext x <;> simp [translationRel, gammaBasis, sub_eq_add_neg]

theorem reflectionRel_eq (a : ℚ) :
    reflectionRel a = gammaBasis a + gammaBasis (1 - a) - (2 : ℤ) • sqrtPiBasis := by
  ext x <;> simp [reflectionRel, gammaBasis, sqrtPiBasis]

theorem integerRel_eq (n : ℕ) : integerRel n = gammaBasis ((n : ℚ) + 1) := rfl

theorem multiplicationRel_two_one_sixth :
    multiplicationRel 2 (1 / 6) =
      gammaBasis (1 / 6) + gammaBasis (2 / 3) - gammaBasis (1 / 3) - sqrtPiBasis := by
  ext x
  · simp [multiplicationRel, gammaBasis, Finset.sum_range_succ]
    norm_num
    abel
  · simp [multiplicationRel, sqrtPiBasis, gammaBasis]

theorem eq_sum_basis (v : GammaMonomial) :
    v = (∑ a ∈ v.1.support, v.1 a • gammaBasis a) + v.2 • sqrtPiBasis := by
  ext x
  · simp [gammaBasis, sqrtPiBasis, Prod.fst_sum, Finsupp.finset_sum_apply, Finsupp.single_apply]
  · simp [gammaBasis, sqrtPiBasis, Prod.snd_sum]

end QOU.Core.GammaMonomialLattice
