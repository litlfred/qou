import QOU.Transcendental.BringsSurface.MetallicHierarchyReal.SqrtMetallicGe
import QOU.Transcendental.BringsSurface.MetallicHierarchyReal

/-!
# `MetallicHierarchyReal`, step 4 of 10: `metallic_iff_hecke_scalar`

Split from `QOU.Transcendental.BringsSurface.MetallicHierarchyReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 metallic_iff_hecke_scalar
-/

namespace QOU.AlgebraicSubstrate

open Real

/-- **Metallic characterization.** For `q > 0`, the Hecke scalar `q − q⁻¹`
equals the integer `n` iff `q` is the `n`-th metallic ratio (the ℝ instance of
`metallicRoot_iff_hecke_scalar`). -/
theorem metallic_iff_hecke_scalar (n : ℕ) (q : ℝ) (hq : 0 < q) :
    q - q⁻¹ = (n : ℝ) ↔ q = metallic n := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  have hs2 := sqrt_sq_metallic n
  have hspos := sqrt_metallic_pos n
  have hsge := sqrt_metallic_ge n
  constructor
  · intro h
    have hquad : q ^ 2 - (n : ℝ) * q - 1 = 0 := by
      field_simp at h; nlinarith [h]
    have hkey : (2 * q - (n : ℝ)) ^ 2 = Real.sqrt ((n : ℝ) ^ 2 + 4) ^ 2 := by
      rw [hs2]; nlinarith [hquad]
    have hfac : (2 * q - (n : ℝ) - Real.sqrt ((n : ℝ) ^ 2 + 4)) *
        (2 * q - (n : ℝ) + Real.sqrt ((n : ℝ) ^ 2 + 4)) = 0 := by
      linear_combination hkey
    rcases mul_eq_zero.mp hfac with h1 | h2
    · unfold metallic; linarith [h1]
    · exfalso; nlinarith [h2, hspos, hq, hsge]
  · intro h
    have hq2 : q ^ 2 = (n : ℝ) * q + 1 := by
      rw [h]; unfold metallic; nlinarith [hs2]
    field_simp; nlinarith [hq2]

end QOU.AlgebraicSubstrate
