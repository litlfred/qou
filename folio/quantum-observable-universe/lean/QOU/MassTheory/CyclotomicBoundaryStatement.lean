import QOU.MassTheory.CyclotomicBoundaryCertified
import Mathlib.FieldTheory.RatFunc.Basic

/-!
# `conj:cyclotomic-boundary-at-keystone` as one typed statement, for every `n`

`QOU.Mass.CyclotomicBoundaryCertified` derives the Habiro tail `D(n)` from the q-hook-length
definition (`S`, `D`, over any commutative ring with `q` and the hook brackets units) and proves
the boundary for `2 ≤ n ≤ 20` on the table `tailPoly`, which carries no meaning past `n = 20`.
The conjecture itself is about every `n`. Here it is one typed `Prop` on the corpus objects,
in the field `ℚ(q)` at `q = X`:

`CyclotomicBoundaryStatement`: for every `n ≥ 2` there are `m` and an integer polynomial `P`
with `q^m · D(n) = P(q)` and `IsCycloProduct P ↔ n ≤ 5`.

It is a conjecture: no proof is given. What is proved here:

* `cyclotomicBoundaryAt_of_le_nine`: the statement at each `n` with `2 ≤ n ≤ 9`, from
  `tailPoly_spec` and `cyclotomic_boundary` (the derivation is only on record through `n = 9`;
  `P₁₀ … P₂₀` are certified as polynomials but not yet tied to `D` in Lean).
* Non-vacuity of the predicate the statement turns on: `IsCycloProduct P₄` and
  `¬ IsCycloProduct P₆` (`isCycloProduct_nonvacuous`).

`IsCycloProduct` allows the constant `0` (so the zero tails `D(2) = D(3) = 0` count as
cyclotomic) and an integer constant (`P₅ = 2 Φ₁² Φ₂² Φ₃ Φ₆`), as on main. Owner card
2026-12-14, "Typed Prop + non-vacuity witness"; the block's kind and prose are unchanged.

-- Ref: [leitner2026] conj:cyclotomic-boundary-at-keystone
-/

namespace QOU.Mass.CyclotomicBoundaryCertified

open Polynomial

/-- The deformation parameter `q = X` in `ℚ(q)`. -/
noncomputable abbrev qQ : RatFunc ℚ := RatFunc.X

/-- The statement at one `n`: the cleared Habiro tail is a cyclotomic product iff `n ≤ 5`. -/
def CyclotomicBoundaryAt (n : ℕ) : Prop :=
  ∃ (m : ℕ) (P : ℤ[X]), qQ ^ m * D qQ n = (P.map (Int.castRingHom (RatFunc ℚ))).eval qQ ∧
    (IsCycloProduct P ↔ n ≤ 5)

/-- **`conj:cyclotomic-boundary-at-keystone`, every `n ≥ 2`.** -/
def CyclotomicBoundaryStatement : Prop :=
  ∀ n : ℕ, 2 ≤ n → CyclotomicBoundaryAt n

/-- The hook brackets `1 + q² + ⋯ + q^{2(k−1)}` are units in `ℚ(q)` for `k ≥ 1`. -/
theorem isUnit_qb2_qQ (k : ℕ) (hk : 1 ≤ k) : IsUnit (qb2 qQ k) := by
  rw [isUnit_iff_ne_zero]
  have hmap : qb2 qQ k = algebraMap ℚ[X] (RatFunc ℚ) (∑ i ∈ Finset.range k, X ^ (2 * i)) := by
    simp [qb2, map_sum, map_pow, RatFunc.algebraMap_X]
  rw [hmap]
  intro h
  have hp : (∑ i ∈ Finset.range k, (X : ℚ[X]) ^ (2 * i)) = 0 :=
    (RatFunc.algebraMap_injective ℚ) (h.trans (map_zero _).symm)
  have he := congrArg (Polynomial.eval 0) hp
  rw [Polynomial.eval_finset_sum, Finset.sum_eq_single 0] at he
  · simp at he
  · intro i _ hi
    simp [hi]
  · intro h0
    exact absurd (Finset.mem_range.mpr hk) h0

/-- The statement holds at each `n` with `2 ≤ n ≤ 9`. -/
theorem cyclotomicBoundaryAt_of_le_nine (n : ℕ) (h2 : 2 ≤ n) (hN : n ≤ 9) :
    CyclotomicBoundaryAt n := by
  have hq : IsUnit qQ := isUnit_iff_ne_zero.mpr RatFunc.X_ne_zero
  obtain ⟨m, hm⟩ := tailPoly_spec hq n h2 hN (fun k hk _ => isUnit_qb2_qQ k hk)
  exact ⟨m, tailPoly n, hm, cyclotomic_boundary n h2 (by omega)⟩

/-- **Non-vacuity**: the predicate holds for `P₄` and fails for `P₆`. -/
theorem isCycloProduct_nonvacuous : IsCycloProduct P4 ∧ ¬ IsCycloProduct P6 :=
  ⟨P4_cyclo, P6_not_cyclo⟩

end QOU.Mass.CyclotomicBoundaryCertified
