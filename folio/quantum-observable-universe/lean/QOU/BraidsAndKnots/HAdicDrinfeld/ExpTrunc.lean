import Mathlib.RingTheory.DividedPowers.RatAlgebra
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Tactic.Ring

/-!
# The truncated exponential modulo `c^M`, from divided powers

Over a commutative ring `A` with a divided-power structure `hI` on an ideal `I`, the truncated
divided-power exponential is `dpExpTrunc hI M x = Σ_{r<M} x^[r]`, where `x^[r] = hI.dpow r x`.
Its addition law

  `dpExpTrunc hI M (a c) · dpExpTrunc hI M (b c) = dpExpTrunc hI M ((a + b) c)`

holds for any `a, b : A` and `c ∈ I` whose divided powers vanish from degree `M` on. No factorial
is inverted: the law is the divided-power binomial rule `(x + y)^[n] = Σ x^[i] y^[n−i]` and
`x^[i] x^[j] = C(i+j, i) x^[i+j]`.

`expTrunc M x` is the special case of the unit ideal of a `ℚ`-algebra, where Mathlib's unique
divided powers are `x^[r] = x^r / r!` (`DividedPowers.RatAlgebra.dpow_eq_inv_fact_smul`). There
`c ^ M = 0` forces `c^[r] = 0` for `r ≥ M`, because `r! · c^[r] = c^r`. Moved out of
`Sl2HeckeAndMassTrace` (names kept) so that lighter modules can use it.

Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open Finset DividedPowers

section DividedPowerExp

variable {A : Type*} [CommRing A] {I : Ideal A}

/-- Truncated divided-power exponential `Σ_{r < M} x^[r]`. -/
noncomputable def dpExpTrunc (hI : DividedPowers I) (M : ℕ) (x : A) : A :=
  ∑ r ∈ range M, hI.dpow r x

/-- A truncated Cauchy product: if `u i * v j = 0` whenever `M ≤ i + j`, then
`(Σ_{i<M} u i)(Σ_{j<M} v j) = Σ_{n<M} Σ_{i ≤ n} u i v (n − i)`. -/
theorem sum_range_mul_sum_range_of_vanish {M : ℕ} (u v : ℕ → A)
    (huv : ∀ i j, M ≤ i + j → u i * v j = 0) :
    (∑ i ∈ range M, u i) * (∑ j ∈ range M, v j) =
      ∑ n ∈ range M, ∑ i ∈ range (n + 1), u i * v (n - i) := by
  rw [sum_range_diag_flip M (fun i j => u i * v j), sum_mul]
  refine sum_congr rfl fun i hi => ?_
  rw [mul_sum]
  symm
  refine sum_subset (range_mono (Nat.sub_le M i)) fun j _ hj => huv i j ?_
  simp only [mem_range, not_lt] at hj
  omega

/-- **Divided-power exponential addition law modulo vanishing divided powers.** -/
theorem dpExpTrunc_mul (hI : DividedPowers I) (M : ℕ) {c : A} (hcI : c ∈ I)
    (hc : ∀ r, M ≤ r → hI.dpow r c = 0) (a b : A) :
    dpExpTrunc hI M (a * c) * dpExpTrunc hI M (b * c) = dpExpTrunc hI M ((a + b) * c) := by
  have hac : a * c ∈ I := I.mul_mem_left a hcI
  have hbc : b * c ∈ I := I.mul_mem_left b hcI
  unfold dpExpTrunc
  rw [sum_range_mul_sum_range_of_vanish (fun i => hI.dpow i (a * c))
    (fun j => hI.dpow j (b * c))]
  · refine sum_congr rfl fun n _ => ?_
    rw [add_mul, hI.dpow_add' hac hbc]
  · intro i j hij
    rw [hI.dpow_mul hcI, hI.dpow_mul hcI, mul_mul_mul_comm, hI.mul_dpow hcI, hc _ hij,
      mul_zero, mul_zero]

end DividedPowerExp

/-- Degree-`M` truncated exponential over any `[CommRing k] [Algebra ℚ k]`: the divided-power
exponential of the unit ideal, `Σ_{r < M} x^[r]` (Mathlib's `x^[r] = x^r / r!`). -/
noncomputable def expTrunc (M : ℕ) {k : Type*} [CommRing k] [Algebra ℚ k] (x : k) : k :=
  open Classical in dpExpTrunc (RatAlgebra.dividedPowers (⊤ : Ideal k)) M x

/-- The `ℚ`-algebra truncated exponential as a sum of `ℚ`-multiples of powers: the coefficient
of `x^r` is `Ring.inverse r!`, which Mathlib proves is forced by `r! · x^[r] = x^r`. -/
theorem expTrunc_eq_sum_smul (M : ℕ) {k : Type*} [CommRing k] [Algebra ℚ k] (x : k) :
    expTrunc M x = ∑ r ∈ range M, Ring.inverse (r.factorial : ℚ) • x ^ r := by
  classical
  unfold expTrunc dpExpTrunc
  exact sum_congr rfl fun r _ => RatAlgebra.dpow_eq_inv_fact_smul _ _ trivial

@[simp]
theorem expTrunc_zero_arg {M : ℕ} (hM : 1 ≤ M) {k : Type*} [CommRing k] [Algebra ℚ k] :
    expTrunc M (0 : k) = 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, M = m + 1 := ⟨M - 1, by omega⟩
  rw [expTrunc_eq_sum_smul, sum_range_succ', sum_eq_zero (fun i _ => by simp [pow_succ])]
  simp

/-- **Truncated Exponential Addition Law Modulo `c ^ M = 0`:**
    for any `c : k` with `c ^ M = 0` and any `a, b : ℚ`,
    `expTrunc M (a • c) * expTrunc M (b • c) = expTrunc M ((a + b) • c)`. -/
theorem expTrunc_mul_of_pow_eq_zero {M : ℕ} {k : Type*} [CommRing k] [Algebra ℚ k]
    {c : k} (hc : c ^ M = 0) (a b : ℚ) :
    expTrunc M (a • c) * expTrunc M (b • c) = expTrunc M ((a + b) • c) := by
  classical
  have hvan : ∀ r, M ≤ r → (RatAlgebra.dividedPowers (⊤ : Ideal k)).dpow r c = 0 := by
    intro r hr
    have hu : IsUnit (r.factorial : k) := IsUnit.natCast_factorial_of_algebra ℚ r
    have hcr : c ^ r = 0 := by
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hr
      rw [pow_add, hc, zero_mul]
    have h := (RatAlgebra.dividedPowers (⊤ : Ideal k)).factorial_mul_dpow_eq_pow
      (n := r) (show c ∈ (⊤ : Ideal _) from trivial)
    rw [hcr] at h
    exact (hu.mul_right_eq_zero).mp h
  simp only [Algebra.smul_def, map_add]
  exact dpExpTrunc_mul _ M (show c ∈ (⊤ : Ideal k) from trivial) hvan _ _

end QOU.BraidsAndKnots.HAdicDrinfeld
