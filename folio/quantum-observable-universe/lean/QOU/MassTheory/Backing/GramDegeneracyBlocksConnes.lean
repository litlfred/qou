import Mathlib.Algebra.Order.AbsoluteValue.Basic
import Mathlib.Algebra.Module.LinearMap.Defs

/-!
# A seminorm kernel that separates two states makes the Connes supremum unbounded

Backs `prop:gram-degeneracy-blocks-connes`.  `E` is the algebra of observables, a module
over a commutative scalar ring `R` (`ℝ` or `ℂ` in the application) carrying an absolute
value `abv : R → K` into an ordered commutative ring `K` (the norm `‖·‖ : 𝕜 → ℝ`); `L` is
a seminorm on `E` with values in `K` (subadditive, `L (t • x) = abv t · L x`); the states
`φ`, `ψ` enter only as linear functionals.  If `L k = 0` and `φ k ≠ ψ k`, then for every
bound `M` some admissible `b` (`L b ≤ 1`) has `abv (φ b - ψ b) > M`.

Ring first (§7c): the two places the proof leaves ring arithmetic are named hypotheses,
both true for `R = 𝕜 ∈ {ℝ, ℂ}`, `K = ℝ`, `abv = ‖·‖`: positive elements of `K` are units
(`hunit`, one division by `abv (φ k - ψ k)`), and `abv` takes arbitrarily large values
(`hscale`, witnessed by the real scalars `(c : 𝕜)`).

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/gram-degeneracy-blocks-connes.md
-/

namespace QOU.MassTheory.Backing.GramDegeneracyBlocksConnes

variable {R K E : Type*} [CommRing R] [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
  [AddCommGroup E] [Module R E]

omit [IsStrictOrderedRing K] in
/-- The unit ball of a seminorm is invariant under translation along its kernel
(Step 1 of the proof). -/
theorem admissible_add_smul_kernel (abv : AbsoluteValue R K) (L : E → K)
    (hadd : ∀ x y, L (x + y) ≤ L x + L y) (hsmul : ∀ (t : R) x, L (t • x) = abv t * L x)
    {a k : E} (hk : L k = 0) (ha : L a ≤ 1) (t : R) : L (a + t • k) ≤ 1 := by
  calc L (a + t • k) ≤ L a + L (t • k) := hadd a (t • k)
    _ = L a := by rw [hsmul, hk, mul_zero, add_zero]
    _ ≤ 1 := ha

/-- **Proposition (`prop:gram-degeneracy-blocks-connes`).**  If `L k = 0` while
`φ k ≠ ψ k`, the Connes supremum `sup {abv (φ a - ψ a) : L a ≤ 1}` has no upper bound. -/
theorem connes_sup_unbounded (hunit : ∀ x : K, 0 < x → IsUnit x)
    (abv : AbsoluteValue R K) (hscale : ∀ c : K, ∃ t : R, c ≤ abv t) (L : E → K)
    (hadd : ∀ x y, L (x + y) ≤ L x + L y) (hsmul : ∀ (t : R) x, L (t • x) = abv t * L x)
    (φ ψ : E →ₗ[R] R) {k : E} (hk : L k = 0) (hsep : φ k ≠ ψ k) (M : K) :
    ∃ b : E, L b ≤ 1 ∧ M < abv (φ b - ψ b) := by
  have hδ : 0 < abv (φ k - ψ k) := abv.pos (sub_ne_zero.mpr hsep)
  obtain ⟨u, hu⟩ := hunit _ hδ
  obtain ⟨t, ht⟩ := hscale ((|M| + 1) * ↑u⁻¹)
  have hL0 : L 0 ≤ 1 := by
    have h := hsmul 0 0
    rw [zero_smul, map_zero, zero_mul] at h
    rw [h]; exact zero_le_one
  refine ⟨t • k, ?_, ?_⟩
  · simpa using admissible_add_smul_kernel abv L hadd hsmul hk hL0 t
  · have hval : abv (φ (t • k) - ψ (t • k)) = abv t * abv (φ k - ψ k) := by
      rw [map_smul, map_smul, smul_eq_mul, smul_eq_mul, ← mul_sub, map_mul]
    have hc : (|M| + 1) * ↑u⁻¹ * abv (φ k - ψ k) = |M| + 1 := by
      rw [← hu, mul_assoc, Units.inv_mul, mul_one]
    have hle : (|M| + 1) * ↑u⁻¹ * abv (φ k - ψ k) ≤ abv t * abv (φ k - ψ k) :=
      mul_le_mul_of_nonneg_right ht hδ.le
    rw [hval]
    calc M < |M| + 1 := lt_of_le_of_lt (le_abs_self M) (lt_add_one _)
      _ = (|M| + 1) * ↑u⁻¹ * abv (φ k - ψ k) := hc.symm
      _ ≤ abv t * abv (φ k - ψ k) := hle

end QOU.MassTheory.Backing.GramDegeneracyBlocksConnes
