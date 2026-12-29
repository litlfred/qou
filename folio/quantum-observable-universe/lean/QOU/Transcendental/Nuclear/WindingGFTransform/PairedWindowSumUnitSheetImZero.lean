import QOU.Transcendental.Nuclear.WindingGFTransform.GfThreeTerm
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Field
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.ExistsCsVanishing

/-!
# `WindingGFTransform`, step 3 of 8: `pairedWindowSum_unit_sheet_im_zero`

Split from `QOU.Transcendental.Nuclear.WindingGFTransform` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 pairedWindowSum_unit_sheet_im_zero
-/

namespace QOU.QBeta.WindingGFTransform
open Complex

/-- **Unit-sheet bar-even lemma** (#4433 structural result, formalized): a
real winding family in paired form — `c₀ + Σ_{e=1}^{N} c_e·(wᵉ + w⁻ᵉ)` —
evaluated on the unit sheet `w = e^{iθ}` is real: its imaginary part
vanishes identically. Amphichirality therefore forbids any bar-odd part
of the winding-refined Stokes coefficient without RADIAL deformation
(`|w| ≠ 1`) — the corpus structure `𝔲 = ln q₀ + iϑ` needs both. -/
theorem pairedWindowSum_unit_sheet_im_zero (c : ℕ → ℝ) (N : ℕ) (θ : ℝ) :
    ((c 0 : ℂ) + ∑ e ∈ Finset.Icc 1 N,
        (c e : ℂ) * (Complex.exp (θ * Complex.I) ^ e
          + (Complex.exp (θ * Complex.I))⁻¹ ^ e)).im = 0 := by
  have hconj : (Complex.exp (θ * Complex.I))⁻¹
      = starRingEnd ℂ (Complex.exp (θ * Complex.I)) := by
    rw [← Complex.exp_conj]
    rw [← Complex.exp_neg]
    congr 1
    simp [Complex.conj_I]
  rw [Complex.add_im, Complex.ofReal_im, zero_add, Complex.im_sum]
  refine Finset.sum_eq_zero fun e _ => ?_
  have hz : (Complex.exp (θ * Complex.I) ^ e
      + (Complex.exp (θ * Complex.I))⁻¹ ^ e).im = 0 := by
    have hmp : ((starRingEnd ℂ) (Complex.exp (θ * Complex.I))) ^ e
        = (starRingEnd ℂ) ((Complex.exp (θ * Complex.I)) ^ e) :=
      (map_pow _ _ _).symm
    rw [hconj, hmp, Complex.add_im, Complex.conj_im]
    exact add_neg_cancel _
  rw [Complex.mul_im, hz, mul_zero, Complex.ofReal_im, zero_mul, add_zero]
end QOU.QBeta.WindingGFTransform
