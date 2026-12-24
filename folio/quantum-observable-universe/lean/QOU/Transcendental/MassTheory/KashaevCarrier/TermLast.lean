/-
# The last summand is exactly `N²`

Archimedean step: T3 `kashaevTerm_last`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs
import QOU.Transcendental.MassTheory.KashaevCarrier.SqNormOneSubExp
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.RingTheory.RootsOfUnity.Lemmas

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

/-- **The last summand is `N²`**: `|(q;q)_{N-1}|² = N²` (cyclotomic identity
`∏_{j=1}^{N-1} (1 - q^j) = N`). It is `(2π/ħ)²`, the order of `Vol/ħ²`, but carries no `Vol`:
the `N²` in `⟨4₁⟩_N / N²` is this term, not the volume. -/
theorem kashaevTerm_last (n : ℕ) : kashaevTerm (n + 1) n = ((n : ℝ) + 1) ^ 2 := by
  set μ : ℂ := Complex.exp (2 * Real.pi * Complex.I / ((n + 1 : ℕ) : ℂ)) with hμ
  have hprim : IsPrimitiveRoot μ (n + 1) := Complex.isPrimitiveRoot_exp (n + 1) (by omega)
  have hprod := hprim.prod_one_sub_pow_eq_order
  have hfac : ∀ j : ℕ, kashaevFactor (n + 1) j = ‖1 - μ ^ j‖ ^ 2 := by
    intro j
    have : μ ^ j = Complex.exp ((2 * Real.pi * j / ((n + 1 : ℕ) : ℝ) : ℝ) * Complex.I) := by
      rw [hμ, ← Complex.exp_nat_mul]
      congr 1
      push_cast
      ring
    rw [this, sq_norm_one_sub_exp]
    rfl
  unfold kashaevTerm
  rw [show Icc 1 n = Ico 1 (n + 1) from rfl, Finset.prod_Ico_eq_prod_range]
  simp only [Nat.add_sub_cancel, hfac, add_comm 1]
  have h2 : ‖∏ k ∈ range n, (1 - μ ^ (k + 1))‖ = (n : ℝ) + 1 := by
    rw [hprod]; norm_cast
  rw [norm_prod] at h2
  rw [Finset.prod_pow, h2]

end QOU.Transcendental.MassTheory.KashaevCarrier
