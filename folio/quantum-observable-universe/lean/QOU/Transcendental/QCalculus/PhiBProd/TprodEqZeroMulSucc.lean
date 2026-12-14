import QOU.Transcendental.QCalculus.ModularDoubleShiftCocycle
import QOU.Transcendental.QCalculus.FaddeevPhiStripGrowth
import QOU.Transcendental.QCalculus.FaddeevStripGrowthConstructor
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import QOU.Transcendental.QCalculus.FaddeevQuantumDilogarithm

/-!
# `PhiBProd`, step 1 of 22: `tprod_eq_zero_mul_succ`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T2 tprod_eq_zero_mul_succ
-/

namespace QOU.MathlibExt.PhiBProd

open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm

noncomputable section

/-- Numerator (compact-half) factor `1 + q^{2k+1}·e^{2πbz}`, `q = e^{iπb²}`,
written additively in the exponent. -/
def numFactor (b z : ℂ) (k : ℕ) : ℂ :=
  1 + Complex.exp ((Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1)
        + 2 * (Real.pi : ℂ) * b * z)

/-- Even-exponent variant `1 + q^{2k}·e^{2πbz}` — the numerator family after a
`−ib/2` shift of `z`; its `k = 0` term is the shift prefactor `1 + e^{2πbz}`. -/
def numEven (b z : ℂ) (k : ℕ) : ℂ :=
  1 + Complex.exp ((Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ))
        + 2 * (Real.pi : ℂ) * b * z)

/-- Denominator (modular-dual-half) factor `1 + q̃^{2k+1}·e^{2πz/b}`,
`q̃ = e^{-iπ/b²}`. -/
def denFactor (b z : ℂ) (k : ℕ) : ℂ :=
  1 + Complex.exp (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1)
        + 2 * (Real.pi : ℂ) * z / b)

/-- Even-exponent dual variant `1 + q̃^{2k}·e^{2πz/b}`; its `k = 0` term is the
dual shift prefactor `1 + e^{2πz/b}`. -/
def denEven (b z : ℂ) (k : ℕ) : ℂ :=
  1 + Complex.exp (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ))
        + 2 * (Real.pi : ℂ) * z / b)

/-- **The modular-double product.**  On `Im b² > 0` both halves converge
geometrically and this equals the Faddeev contour integral (battery S5). -/
def phiBProd (b z : ℂ) : ℂ :=
  (∏' k, numFactor b z k) / (∏' k, denFactor b z k)

end

/-! ## Index shift: `∏' f = f 0 · ∏' f ∘ succ` at monoid level

Mathlib's `Multipliable.tprod_eq_zero_mul` needs `CommGroup`; `ℂ` under `·` is
only a monoid (zero).  The split-off-one-factor identity is rebuilt here from
the `CommMonoid`-level pieces (`tprod_mul_tprod_compl`, `tprod_singleton`,
`Equiv.tprod_eq`). -/

/-- `ℕ ≃ ({0}ᶜ : Set ℕ)` by `k ↦ k + 1` (re-exported from `ModularDoubleShiftCocycle`). -/
abbrev succEquivCompl : ℕ ≃ ({0}ᶜ : Set ℕ) :=
  QOU.MathlibExt.ModularDoubleShiftCocycle.succEquivCompl

/-- Split off the `k = 0` factor of a `tprod` over `ℕ` (re-exported from
`ModularDoubleShiftCocycle.tprod_eq_zero_mul_succ`). -/
theorem tprod_eq_zero_mul_succ {f : ℕ → ℂ} (hf : Multipliable fun k => f (k + 1)) :
    ∏' k, f k = f 0 * ∏' k, f (k + 1) :=
  QOU.MathlibExt.ModularDoubleShiftCocycle.tprod_eq_zero_mul_succ hf

end QOU.MathlibExt.PhiBProd
