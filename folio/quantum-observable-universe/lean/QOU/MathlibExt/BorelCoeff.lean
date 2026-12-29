import Mathlib.Basic.Real.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Borel coefficients, partial Borel transforms and Gevrey-1 bounds

**Algebraic part, moved out of `QOU.Transcendental.MathlibExt.BorelResummation`**
(per-theorem transcendental strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration
keeps its old name and namespace (`Borel`). What is here is finite: the coefficient `aₙ / n!`, the
partial sums `Σ_{n≤N} (aₙ/n!) tⁿ`, their linearity, and the term-wise bounds that a Gevrey-1
sequence `|aₙ| ≤ C·Aⁿ·n!` gives. The limit `N → ∞` (the class `BorelTransformConverges` and the
value `borelTransformValue`) is the archimedean step and stays in the transcendental module.

The same statements for any unit weight over a commutative ring are in
`QOU.Core.WeightedBorelCoeff`; here the weight is `n!` over `ℝ`, the carrier the downstream Laplace
and resurgence files use.

No `sorry`, no axiom, no empirical input.

-- Ref: [sokal1980] https://doi.org/10.1063/1.524408
-/

namespace Borel

open scoped Nat

/-- The Borel transform coefficient of a formal series `Σ aₙ zⁿ`: `aₙ / n!`. -/
noncomputable def borelCoeff (a : ℕ → ℝ) (n : ℕ) : ℝ := a n / (n ! : ℝ)

/-- The partial Borel transform `Σ_{n=0}^{N} (aₙ/n!) tⁿ`. -/
noncomputable def partialBorel (a : ℕ → ℝ) (N : ℕ) (t : ℝ) : ℝ :=
  ∑ n ∈ Finset.range (N + 1), borelCoeff a n * t ^ n

/-- **The Borel mechanism: division by n! tames factorial divergence.**
    The (everywhere-divergent) series `Σ n! zⁿ` has unit Borel coefficients —
    its Borel transform is the geometric series `Σ tⁿ = 1/(1−t)`. -/
theorem borel_tames_factorial (n : ℕ) :
    borelCoeff (fun k => (k ! : ℝ)) n = 1 := by
  unfold borelCoeff
  exact div_self (by positivity)

/-- Consequently the partial Borel transform of `Σ n! zⁿ` is the geometric
    partial sum `Σ_{n=0}^{N} tⁿ`. -/
theorem partialBorel_factorial (N : ℕ) (t : ℝ) :
    partialBorel (fun k => (k ! : ℝ)) N t = ∑ n ∈ Finset.range (N + 1), t ^ n := by
  unfold partialBorel
  refine Finset.sum_congr rfl (fun n _ => ?_)
  rw [borel_tames_factorial, one_mul]

/-- Borel coefficients are linear in the source sequence. -/
theorem borelCoeff_add (a b : ℕ → ℝ) (n : ℕ) :
    borelCoeff (fun k => a k + b k) n = borelCoeff a n + borelCoeff b n := by
  unfold borelCoeff; rw [add_div]

/-- The partial Borel transform is additive in the source sequence. -/
theorem partialBorel_add (a b : ℕ → ℝ) (N : ℕ) (t : ℝ) :
    partialBorel (fun k => a k + b k) N t = partialBorel a N t + partialBorel b N t := by
  unfold partialBorel
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun n _ => ?_)
  rw [borelCoeff_add, add_mul]

/-- Borel coefficients are homogeneous under scalar multiplication. -/
theorem borelCoeff_smul (c : ℝ) (a : ℕ → ℝ) (n : ℕ) :
    borelCoeff (fun k => c * a k) n = c * borelCoeff a n := by
  unfold borelCoeff; rw [mul_div_assoc]

/-- The partial Borel transform is homogeneous in the source sequence. -/
theorem partialBorel_smul (c : ℝ) (a : ℕ → ℝ) (N : ℕ) (t : ℝ) :
    partialBorel (fun k => c * a k) N t = c * partialBorel a N t := by
  unfold partialBorel
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun n _ => ?_)
  rw [borelCoeff_smul, mul_assoc]

/-- Gevrey-1 (factorial-type) bound: `|aₙ| ≤ C·Aⁿ·n!` — the hypothesis class
    of the Nevanlinna–Sokal theorem. -/
def Gevrey1 (a : ℕ → ℝ) (C A : ℝ) : Prop :=
  ∀ n, |a n| ≤ C * A ^ n * (n ! : ℝ)

/-- The factorial series is Gevrey-1 with `C = A = 1`. -/
theorem gevrey1_factorial : Gevrey1 (fun k => (k ! : ℝ)) 1 1 := by
  intro n
  simp [abs_of_nonneg (by positivity : (0 : ℝ) ≤ (n ! : ℝ))]

/-- **Borel division turns a Gevrey-1 bound into a geometric one**: the Borel
    coefficients of a Gevrey-1 sequence are bounded by `C·Aⁿ`. This is the
    general form of `borel_tames_factorial`. -/
theorem abs_borelCoeff_le_of_gevrey1 {a : ℕ → ℝ} {C A : ℝ}
    (h : Gevrey1 a C A) (n : ℕ) : |borelCoeff a n| ≤ C * A ^ n := by
  have hn : (0 : ℝ) < (n ! : ℝ) := by positivity
  unfold borelCoeff
  rw [abs_div, abs_of_pos hn, div_le_iff₀ hn]
  exact h n

/-- Term-wise geometric domination of the Borel-transformed series on the
    disc: `|(aₙ/n!)·zⁿ| ≤ C·(A·|z|)ⁿ`. -/
theorem abs_borelCoeff_mul_pow_le_of_gevrey1 {a : ℕ → ℝ} {C A : ℝ}
    (h : Gevrey1 a C A) (z : ℝ) (n : ℕ) :
    |borelCoeff a n * z ^ n| ≤ C * (A * |z|) ^ n := by
  calc |borelCoeff a n * z ^ n| = |borelCoeff a n| * |z| ^ n := by
        rw [abs_mul, abs_pow]
    _ ≤ C * A ^ n * |z| ^ n :=
        mul_le_mul_of_nonneg_right (abs_borelCoeff_le_of_gevrey1 h n)
          (pow_nonneg (abs_nonneg z) n)
    _ = C * (A * |z|) ^ n := by rw [mul_pow]; ring

end Borel
