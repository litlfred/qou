import QOU.Transcendental.MassTheory.MTower.ContactSpectralFunctionalReal.TsumTriangleSubPairwise

/-!
# Construction B: `Real.log` & `tsum` Slot Spectral Bounds (`ℝ`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/ContactSpectralFunctional.lean`.

The per-level readings `2 ln(1+3z) < 3 ln(1+2z)`, `3 ln(1+4z) < 6 ln(1+2z)` and the
four-body positivity are stated on cuts in `QOU.Core.ContactSpectralLogCuts`
(`*_cutArg`, every real coupling as a located cut; strangler S2, 2026-12-05). This file
keeps the finite sums (named consumer `FaceTermsReal`) and the `tsum` over levels.

The earlier steps of this file are a chain of modules under `ContactSpectralFunctionalReal/`, one
archimedean step each (issue #12834).

Archimedean step: T2 tsum_tetra_sub_pairwise
-/
set_option autoImplicit false

namespace QOU.MassTheory.MTower.ContactSpectralFunctional

/-- **B3, infinite sum.** `Σ'_m 3 ln(1 + 4z_m) < 6 Σ'_m ln(1 + 2z_m)`: `B(K₄) < 6 B(K₂)`. -/
theorem tsum_tetra_sub_pairwise {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) :
    ∑' m, 3 * Real.log (1 + 4 * slotZ q s c m) <
      6 * ∑' m, Real.log (1 + 2 * slotZ q s c m) := by
  have tet : ∀ z : ℝ, 0 < z → 3 * Real.log (1 + 4 * z) < 6 * Real.log (1 + 2 * z) := by
    intro z hz
    have e2 := Real.log_pow (1 + 2 * z) 2
    push_cast at e2
    have h : Real.log (1 + 4 * z) < 2 * Real.log (1 + 2 * z) := by
      rw [← e2]
      exact Real.log_lt_log (by positivity) (tetra_poly_sub_pairwise hz)
    linarith
  rw [← tsum_mul_left]
  exact Summable.tsum_lt_tsum (i := 0)
    (fun m => (tet _ (slotZ_pos_real hq hs hc m)).le)
    (tet _ (slotZ_pos_real hq hs hc 0))
    ((summable_log_level hq hs hc (by norm_num)).mul_left 3)
    ((summable_log_level hq hs hc (by norm_num)).mul_left 6)

end QOU.MassTheory.MTower.ContactSpectralFunctional
