import QOU.Transcendental.MathlibExt.MahlerJensen.RootMultisetNormEsymmLe
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLog
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

/-!
# `MahlerJensen`, step 6 of 12: `norm_coeff_le_choose_sub_mul_mahlerMeasure`

Split from `QOU.Transcendental.MathlibExt.MahlerJensen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_coeff_le_choose_sub_mul_mahlerMeasure

The name differs from Mathlib's `Polynomial.norm_coeff_le_choose_mul_mahlerMeasure` (new since Lean v4.35), which states the same bound
in another form.
-/


open Real Finset

namespace Polynomial


/-- **The binomial form of the reverse bridge:** `‖coeff k p‖ ≤ C(n, n−k) · M(p)`, `n = deg p`.

Vieta writes `coeff k p` as `lead p` times an elementary symmetric function of the roots; the
Jensen form writes `M(p)` as `‖lead p‖` times `∏ max(1,‖root‖)`.  The two share the factor
`‖lead p‖`, so what is left is exactly `Multiset.norm_esymm_le`. -/
theorem norm_coeff_le_choose_sub_mul_mahlerMeasure {p : ℂ[X]} {k : ℕ} (hk : k ≤ p.natDegree) :
    ‖p.coeff k‖ ≤ (p.natDegree.choose (p.natDegree - k) : ℝ) * p.mahlerMeasure := by
  have hroots : Multiset.card p.roots = p.natDegree :=
    splits_iff_card_roots.mp (IsAlgClosed.splits p)
  have hes := Multiset.norm_esymm_le p.roots (p.natDegree - k)
  rw [hroots] at hes
  rw [coeff_eq_esymm_roots_of_card hroots hk, mahlerMeasure_eq_leadingCoeff_mul_prod_roots,
    norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, mul_one]
  calc ‖p.leadingCoeff‖ * ‖p.roots.esymm (p.natDegree - k)‖
      ≤ ‖p.leadingCoeff‖ * ((p.natDegree.choose (p.natDegree - k) : ℝ)
          * (p.roots.map (fun a => max 1 ‖a‖)).prod) :=
        mul_le_mul_of_nonneg_left hes (norm_nonneg _)
    _ = (p.natDegree.choose (p.natDegree - k) : ℝ)
          * (‖p.leadingCoeff‖ * (p.roots.map (fun a => max 1 ‖a‖)).prod) := by ring


end Polynomial
