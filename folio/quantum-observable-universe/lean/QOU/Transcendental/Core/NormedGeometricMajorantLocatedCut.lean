import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit

/-!
# A series in a Banach space with a geometric majorant: the error is a located cut

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
In a complete normed group, let `‖f k‖ ≤ C·x^k` with `0 ≤ x < 1`. Then the norm of the
error of the `n`-th partial sum is at most `C/(1−x)·x^n`. So the real error sequence
`‖S_n − ∑' f‖` is a located cut converging to `0` (`convergesTo_of_geometric`), and the
series is summable. This is the vector-valued companion of the complex tools, used for
the Fuchsian and KZ local series in a Banach algebra.

Archimedean step: T2 convergesTo_norm_sub_tsum_of_geometric_majorant

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.NormedGeometricMajorantLocatedCut

open QOU.Core.CutLimit

/-- **Geometric majorant ⇒ the partial-sum error is a located cut converging to `0`**,
at rate `x`, and the series is summable. -/
theorem convergesTo_norm_sub_tsum_of_geometric_majorant {E : Type*} [NormedAddCommGroup E]
    [CompleteSpace E] {f : ℕ → E} {C x : ℝ} (hx0 : 0 ≤ x) (hx : x < 1)
    (h : ∀ k, ‖f k‖ ≤ C * x ^ k) :
    ConvergesTo (fun n => ‖(∑ k ∈ Finset.range n, f k) - ∑' k, f k‖) 0 ∧ Summable f := by
  have hgs : Summable (fun k : ℕ => C * x ^ k) :=
    (summable_geometric_of_lt_one hx0 hx).mul_left _
  have hsn : Summable (fun k => ‖f k‖) :=
    Summable.of_nonneg_of_le (fun k => norm_nonneg _) h hgs
  have hsf : Summable f := hsn.of_norm
  refine ⟨convergesTo_of_geometric (K₀ := 0) (C := C / (1 - x)) hx0 hx fun n _ => ?_, hsf⟩
  rw [sub_zero, abs_norm, ← hsf.sum_add_tsum_nat_add n,
    show (∑ k ∈ Finset.range n, f k) - ((∑ k ∈ Finset.range n, f k) + ∑' k, f (k + n))
      = -∑' k, f (k + n) by abel, norm_neg, Nat.sub_zero]
  have h1 : Summable (fun k => ‖f (k + n)‖) := hsn.comp_injective (add_left_injective n)
  have h2 : Summable (fun k : ℕ => C * x ^ n * x ^ k) :=
    (summable_geometric_of_lt_one hx0 hx).mul_left _
  have h3 : ∀ k, ‖f (k + n)‖ ≤ C * x ^ n * x ^ k := fun k => by
    have := h (k + n); rw [pow_add] at this; linarith [this]
  calc ‖∑' k, f (k + n)‖ ≤ ∑' k, ‖f (k + n)‖ := norm_tsum_le_tsum_norm h1
    _ ≤ ∑' k : ℕ, C * x ^ n * x ^ k := h1.tsum_le_tsum h3 h2
    _ = C / (1 - x) * x ^ n := by
        rw [tsum_mul_left, tsum_geometric_of_lt_one hx0 hx]; field_simp

end QOU.Transcendental.NormedGeometricMajorantLocatedCut
