import QOU.Transcendental.Zeta.HaberlandPairing.PeterssonConjSymm
import QOU.Transcendental.Zeta.HaberlandPairing
import MathlibExt.PeriodPolynomialPairing
import QOU.Core.ConjPoly
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Calculus.FDeriv.Basic

/-!
# `HaberlandPairing`, step 3 of 4: `haberland_constant_re_eq_zero`

Split from `QOU.Transcendental.Zeta.HaberlandPairing` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HaberlandPairing.lean`, which holds step 1.

Archimedean step: T3 haberland_constant_re_eq_zero
-/

namespace QOU.Transcendental.Zeta.Haberland
open Complex ComplexConjugate MeasureTheory Polynomial PeriodPolynomial

/-- **The Haberland constant is purely imaginary** (even weight), as soon as one Petersson
product is nonzero. Proof: `(f, g)` is Hermitian, `H` is antisymmetric for even `w`, and `H`
commutes with conjugation. -/
theorem haberland_constant_re_eq_zero {k : ℕ} (hk : Even k) {c : ℂ}
    (hc : ∀ f g : ℂ → ℂ, IsLevelOneCuspForm k f → IsLevelOneCuspForm k g →
      c * petersson k f g =
        haberlandForm (k - 2) (periodPolynomial k f) (conjPoly (periodPolynomial k g)))
    {f g : ℂ → ℂ} (hf : IsLevelOneCuspForm k f) (hg : IsLevelOneCuspForm k g)
    (hne : petersson k f g ≠ 0) : c.re = 0 := by
  have hw : Even (k - 2) := by
    rcases hk with ⟨m, rfl⟩
    exact ⟨m - 1, by omega⟩
  have h1 := hc f g hf hg
  have h2 := hc g f hg hf
  -- conjugate h1: conj c · conj (f,g) = conj H(r_f, conj r_g) = H(conj r_f, r_g)
  have h1c := congrArg conj h1
  rw [map_mul, ← petersson_conj_symm] at h1c
  rw [← haberlandForm_map (starRingEnd ℂ)] at h1c
  change conj c * petersson k g f =
    haberlandForm (k - 2) (conjPoly (periodPolynomial k f))
      (conjPoly (conjPoly (periodPolynomial k g))) at h1c
  rw [conjPoly_conjPoly] at h1c
  -- antisymmetry: H(conj r_f, r_g) = -H(r_g, conj r_f)
  rw [haberlandForm_swap (natDegree_periodPolynomial_le k g)
      (natDegree_conjPoly_le (natDegree_periodPolynomial_le k f)), hw.neg_one_pow,
      one_mul] at h1c
  rw [← h2] at h1c
  have hgf : petersson k g f ≠ 0 := by
    rw [petersson_conj_symm]; exact (map_ne_zero _).mpr hne
  have : (conj c + c) * petersson k g f = 0 := by rw [add_mul, h1c]; ring
  have hsum : conj c + c = 0 := (mul_eq_zero.mp this).resolve_right hgf
  have := congrArg Complex.re hsum
  simp at this
  linarith

end QOU.Transcendental.Zeta.Haberland
