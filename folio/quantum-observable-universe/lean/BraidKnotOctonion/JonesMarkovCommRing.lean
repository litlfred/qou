import BraidKnotOctonion.MarkovBlockWeights
import BraidKnotOctonion.JonesPolynomialClosure

/-!
# The Jones–Markov theorem over a commutative ring

`R` is a commutative ring in which `q` and `q + q⁻¹` are units, and `[k] = 1 + q² + ⋯ + q^{2(k-1)}`.
`jones_markov_trace_commRing` collects, for every number `n` of generators:

* the Markov trace at `z = q³/(q²+1)` exists and is unique, with no further condition;
* if `[2], …, [n+1]` are units, its weight on the block of shape `λ` is `s_λ(q, q⁻¹)/(q+q⁻¹)^{n+1}`.  The
  weight is `0` for three or more rows; for at most two rows it is a unit, or not a zero divisor, exactly
  when `[λ₁ - λ₂ + 1]` is one;
* `σ_i ↦ q - e_i` is a surjection to the Temperley–Lieb algebra, which is free of rank the Catalan
  number.  Its kernel is in the radical, and is the radical when `[3], …, [n+2]` are not zero divisors.
  If `[2], …, [n+1]` are also units, the radical is what acts as `0` on the blocks with at most two rows;
* the Jones polynomial exists, and if `q - q⁻¹` is not a zero divisor every function with its defining
  properties is `(q+q⁻¹)^m q^{-2w} tr(β)` on closed braids.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.JonesMarkovCommRing

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.UniformSplitting
open QOU.SchurWeyl.MarkovRadical QOU.SchurWeyl.MarkovWeights QOU.SchurWeyl.JonesPolynomialClosure
open QOU.SchurWeyl.TraceQuotGeneric (TwoRowIdx)
open QOU.Mathlib QOU.MathlibExt.TemperleyLieb QOU.PhotonInaudibleTL QOU.QBeta.TemperleyLiebTower
open PLDiagram HeckeInclusion
open QOU.Torsion.MassTraceMarkov (signedLength)
open scoped nonZeroDivisors

variable {R : Type*} [CommRing R] {q : Rˣ}

/-- For at most two rows `s_λ(q, q⁻¹) = q^{-d} [d + 1]`, `d = λ₁ - λ₂`. -/
theorem schurTwo_two_rows (μ : YoungDiagram) (h : μ.rowLen 2 = 0) :
    schurTwo (q : R) ((q⁻¹ : Rˣ) : R) μ = ((q⁻¹ : Rˣ) : R) ^ (μ.rowLen 0 - μ.rowLen 1)
      * ∑ i ∈ Finset.range (μ.rowLen 0 - μ.rowLen 1 + 1), ((q : R) ^ 2) ^ i := by
  have hq := q.mul_inv
  rw [schurTwo_of_two_rows _ _ μ h, hq, one_pow, one_mul, Finset.mul_sum, ← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' : i ≤ μ.rowLen 0 - μ.rowLen 1 := Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)
  obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le hi'
  rw [hj, show i + j + 1 - 1 - i = j by omega, show i + j - j = i by omega, pow_add, ← pow_mul,
    show 2 * i = i + i by ring, pow_add]
  have e : ((q⁻¹ : Rˣ) : R) ^ i * (q : R) ^ i = 1 := by rw [← mul_pow, mul_comm, hq, one_pow]
  linear_combination -((q : R) ^ i * ((q⁻¹ : Rˣ) : R) ^ j) * e

/-- **Jones (1987) over a commutative ring**, for every number of strands. -/
theorem jones_markov_trace_commRing (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) :
    ∃ T : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) ((q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1)),
      (∀ (S : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) ((q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1)))
        (n : ℕ) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n), S.tr n x = T.tr n x) ∧
      (∀ (n : ℕ) (h : QIntUnits q (n + 1)) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n),
        T.tr n x = ∑ lam : Nat.Partition (n + 1),
          schurTwo (q : R) ((q⁻¹ : Rˣ) : R) (partitionShape lam)
              * Ring.inverse (((q : R) + ((q⁻¹ : Rˣ) : R)) ^ (n + 1))
            * LinearMap.trace R _ (rep h (partitionShape lam) x)) ∧
      (∀ (n : ℕ) (μ : YoungDiagram),
        (0 < μ.rowLen 2 → schurTwo (q : R) ((q⁻¹ : Rˣ) : R) μ
            * Ring.inverse (((q : R) + ((q⁻¹ : Rˣ) : R)) ^ (n + 1)) = 0) ∧
        (μ.rowLen 2 = 0 →
          (∑ i ∈ Finset.range (μ.rowLen 0 - μ.rowLen 1 + 1), ((q : R) ^ 2) ^ i ∈ R⁰ ↔
            schurTwo (q : R) ((q⁻¹ : Rˣ) : R) μ
              * Ring.inverse (((q : R) + ((q⁻¹ : Rˣ) : R)) ^ (n + 1)) ∈ R⁰) ∧
          (IsUnit (∑ i ∈ Finset.range (μ.rowLen 0 - μ.rowLen 1 + 1), ((q : R) ^ 2) ^ i) ↔
            IsUnit (schurTwo (q : R) ((q⁻¹ : Rˣ) : R) μ
              * Ring.inverse (((q : R) + ((q⁻¹ : Rˣ) : R)) ^ (n + 1)))))) ∧
      (∀ (n : ℕ) (h : QIntUnits q (n + 1)), ∑ i ∈ Finset.range (n + 2), ((q : R) ^ 2) ^ i ∈ R⁰ →
        ∀ x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n, (∀ b, T.tr n (x * b) = 0) ↔
          ∀ lam : TwoRowIdx n, rep h (partitionShape lam.1) x = 0) ∧
      (∀ n : ℕ, ∃ Φ : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n →ₐ[R] TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) n,
        Function.Surjective Φ ∧
        (∀ i, Φ (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) n i)
          = algebraMap R _ (q : R) - e R ((q : R) + ((q⁻¹ : Rˣ) : R)) adjFin i) ∧
        (∀ x, Φ x = 0 → ∀ b, T.tr n (x * b) = 0) ∧
        ((∀ k : ℕ, 3 ≤ k → k ≤ n + 2 → ∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i ∈ R⁰) →
          ∀ x, (∀ b, T.tr n (x * b) = 0) → Φ x = 0)) ∧
      (∀ n : ℕ, Module.Free R (TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) n) ∧
        (Nontrivial R → Module.finrank R (TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) n) = catalan (n + 1))) ∧
      (∃ V : Bundled.{0} → R, IsJones q V) ∧
      ((q : R) - ((q⁻¹ : Rˣ) : R) ∈ R⁰ → ∀ V : Bundled.{0} → R, IsJones q V →
        ∀ (m : ℕ) (w : List (Fin m × Bool)),
          V (bc w) = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ m * ((q ^ (-(2 * signedLength w)) : Rˣ) : R)
            * T.tr m (heckeWord (q : R) ((q⁻¹ : Rˣ) : R) w)) := by
  have hz : (q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1) * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2 := by
    have e1 : (q : R) ^ 2 + 1 = (q : R) * ((q : R) + ((q⁻¹ : Rˣ) : R)) := by
      linear_combination -q.mul_inv
    have h3 : IsUnit ((q : R) ^ 2 + 1) := e1 ▸ q.isUnit.mul h2
    linear_combination (q : R) ^ 2 * Ring.mul_inverse_cancel _ h3
      - (q : R) ^ 2 * Ring.inverse ((q : R) ^ 2 + 1) * e1
  have hinv : ∀ n : ℕ, IsUnit (Ring.inverse (((q : R) + ((q⁻¹ : Rˣ) : R)) ^ (n + 1))) :=
    fun n => (h2.pow (n + 1)).ringInverse
  let T := OcneanuTraceAnyRing.ocneanuTraceFamily (q : R) ((q⁻¹ : Rˣ) : R)
    ((q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1))
  refine ⟨T, fun S n x => markovTrace_unique S T n x,
    fun n h x => MarkovBlockWeights.markov_trace_blocks h hz T x, fun n μ => ⟨fun h => ?_, fun h => ?_⟩,
    fun n h htop x => (rad_iff_of_units h htop hz T x).2,
    fun n => ⟨toTL n q.mul_inv, toTL_surjective n q.mul_inv, fun i => ?_,
      fun x hx => tr_eq_zero_of_toTL q.mul_inv hz T n hx, fun h x hx => (rad_iff_toTL h hz T x).1 hx⟩,
    fun n => ⟨Module.Free.of_basis (HeckeTemperleyLieb.TLRect.normalBasis _ n),
      fun _ => HeckeTemperleyLieb.TLRect.finrank_eq_catalan _ n⟩,
    ⟨stateSum q, isJones_stateSum q h2⟩, fun hu V hV m w => jones_eq_trace hV h2 hu T w⟩
  · rw [schurTwo_eq_zero_of_three_rows _ _ μ h, zero_mul]
  · rw [schurTwo_two_rows μ h]
    have hq := (q⁻¹).isUnit.pow (μ.rowLen 0 - μ.rowLen 1)
    exact ⟨⟨fun hs => mul_mem (mul_mem hq.mem_nonZeroDivisors hs) (hinv n).mem_nonZeroDivisors,
      fun hs => (mul_mem_nonZeroDivisors.1 (mul_mem_nonZeroDivisors.1 hs).1).2⟩,
      ⟨fun hs => (hq.mul hs).mul (hinv n),
        fun hs => isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_left hs)⟩⟩
  · rw [toTL_σ, Algebra.algebraMap_eq_smul_one]

end QOU.SchurWeyl.JonesMarkovCommRing
