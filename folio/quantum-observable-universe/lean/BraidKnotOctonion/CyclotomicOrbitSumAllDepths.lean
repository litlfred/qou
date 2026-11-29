import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# General orbit sum at every depth: parity case-split

Compiled formalisation of `prop:cyclotomic-orbit-sum-all-depths`.
Sibling docstub at `braids-and-knots/cyclotomic-orbit-sum-all-depths.lean`.
-/

namespace QOU.BraidKnot.CyclotomicOrbitSumAllDepths

open Real

/-- The Glaisher–Clausen function `Cl_n(θ)`: `Σ_{m ≥ 1} cos(mθ)/mⁿ` for odd `n`
    and `Σ_{m ≥ 1} sin(mθ)/mⁿ` for even `n` (the real, resp. imaginary, part of
    `Li_n(e^{iθ})`). -/
noncomputable def glaisherClausen (n : ℕ) (θ : ℝ) : ℝ :=
  if n % 2 = 1 then ∑' m : ℕ, Real.cos (((m : ℝ) + 1) * θ) / ((m : ℝ) + 1) ^ n
  else ∑' m : ℕ, Real.sin (((m : ℝ) + 1) * θ) / ((m : ℝ) + 1) ^ n

/-- `ζ(n) = Σ_{m ≥ 1} 1/mⁿ`. -/
noncomputable def zetaNat (n : ℕ) : ℝ := ∑' m : ℕ, 1 / ((m : ℝ) + 1) ^ n

/-- **Proposition (`prop:cyclotomic-orbit-sum-all-depths`).**
    For `n ≥ 2` and `N ≥ 2`,
    `Σ_{k=1}^{N-1} Cl_n(2πk/N) = (N^{1-n} - 1) ζ(n)` for odd `n`, and `0` for even `n`.
    Stated, not yet proved: the proof interchanges the finite and infinite sums and
    uses `Σ_{k=0}^{N-1} cos(2πkm/N) = N·[N ∣ m]` and the antisymmetry of `sin`. -/
theorem orbit_sum_all_depths
    (n N : ℕ) (_hn : 2 ≤ n) (_hN : 2 ≤ N) :
    ∑ k ∈ Finset.Ioo 0 N, glaisherClausen n (2 * π * (k : ℝ) / (N : ℝ)) =
      if n % 2 = 1 then ((N : ℝ) ^ (1 - (n : ℤ)) - 1) * zetaNat n else 0 := by
  -- Ref: [lewin1981] Lewin, Polylogarithms and Associated Functions, Ch. 4 (Clausen-function multiplication formulas)
  sorry

end QOU.BraidKnot.CyclotomicOrbitSumAllDepths
