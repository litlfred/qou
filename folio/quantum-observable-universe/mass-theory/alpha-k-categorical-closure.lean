import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.BraidKnot.AlphaKClosure — the two closed-form candidates for the α_k resummation

`conj:alpha-k-categorical-closure` asks whether the categorical resummation
`𝓕(x) = ∑_k α_k x^k` (`x = ℏ_q²`) of the stratum prefactors `α_k` has one of
two closed forms:

1. geometric, `𝓕(x) = 1/(1 - x) = ∑_k x^k`;
2. symmetric `q`-dilogarithm, `𝓕(x) = 1 - Li₂^q(-x)`, with
   `Li₂^q(z) = ∑_{k ≥ 1} z^k / (k [k]_q)`.

Both are read coefficientwise, ring-first (no division): the geometric form is
`α_k = 1` for every `k`; the `q`-dilogarithm form is `α_0 = 1` and
`k · [k]_q · α_k = (-1)^(k+1)` for `k ≥ 1`. The prefactors `α_k` are not yet
constructed (their derivation is `conj:alpha-k-derivation-procedure`), so the
conjecture is the named proposition `AlphaKCategoricalClosure qInt α` on a given
coefficient sequence; nothing here asserts it. No measured value enters.

`closures_exclusive` shows the two candidates are genuinely different: they
cannot both hold unless `2 · [2]_q = -1`.

LaTeX label: `conj:alpha-k-categorical-closure`

## References

- [wenzl1988] https://doi.org/10.1007/BF01239013
- [kashaev1997] symmetric q-dilogarithm coefficients `1/(n [n]_q)`
-/

namespace QOU.BraidKnot.AlphaKClosure

variable {R : Type*} [CommRing R]

/-- Geometric closure: `∑_k α_k x^k = 1/(1 - x)`, i.e. `α_k = 1` for all `k`. -/
def GeometricClosure (α : ℕ → R) : Prop :=
  ∀ k, α k = 1

/-- Symmetric `q`-dilogarithm closure: `∑_k α_k x^k = 1 - Li₂^q(-x)`, read with
    cleared denominators, `α_0 = 1` and `k · [k]_q · α_k = (-1)^(k+1)` for `k ≥ 1`.
    `qInt k` is the symmetric `q`-integer `[k]_q`. -/
def SymmetricLi2qClosure (qInt : ℕ → R) (α : ℕ → R) : Prop :=
  α 0 = 1 ∧ ∀ k : ℕ, 1 ≤ k → (k : R) * qInt k * α k = (-1) ^ (k + 1)

/-- **`conj:alpha-k-categorical-closure`**, as a proposition on the coefficient
    sequence `α`: the resummation has one of the two closed forms. -/
def AlphaKCategoricalClosure (qInt : ℕ → R) (α : ℕ → R) : Prop :=
  GeometricClosure α ∨ SymmetricLi2qClosure qInt α

/-- The two candidates are different closed forms: if both held, the `k = 2`
    coefficient would force `2 · [2]_q = -1`. -/
-- Ref: [leitner2026] conj:alpha-k-categorical-closure
theorem closures_exclusive (qInt : ℕ → R) (α : ℕ → R)
    (hq : 2 * qInt 2 + 1 ≠ 0) :
    ¬ (GeometricClosure α ∧ SymmetricLi2qClosure qInt α) := by
  rintro ⟨hg, -, hs⟩
  have h2 := hs 2 (by norm_num)
  rw [hg 2] at h2
  apply hq
  have : ((2 : ℕ) : R) = 2 := by norm_num
  rw [this] at h2
  linear_combination h2

end QOU.BraidKnot.AlphaKClosure
