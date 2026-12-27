import QOU.Core.GeodesicHermitianMobius

/-!
# The image of `(0, 0, 1)` under an element of `SL(2, ℂ)`

For `g` with the rows `a, b` and `c, d`, the image has the height `1 / (|c|² + |d|²)` and the horizontal coordinate
`(a c̄ + b d̄) / (|c|² + |d|²)`.
-/

set_option autoImplicit false

namespace QOU.Core.PoincareOrigin

open Quaternion QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianMobius
open QOU.Core.MobiusDivisionRing (sl_det)

/-- `|c|² + |d|²` for the second row of `g`. -/
def rowNorm (g : SL2C) : ℝ := (g 1 0).re ^ 2 + (g 1 0).im ^ 2 + (g 1 1).re ^ 2 + (g 1 1).im ^ 2

/-- The numbers `Re (a c̄ + b d̄)`, `Im (a c̄ + b d̄)`, `1`. -/
def originNum (g : SL2C) : Fin 3 → ℝ :=
  ![(g 0 0).re * (g 1 0).re + (g 0 0).im * (g 1 0).im + (g 0 1).re * (g 1 1).re + (g 0 1).im * (g 1 1).im,
    (g 0 0).im * (g 1 0).re - (g 0 0).re * (g 1 0).im + (g 0 1).im * (g 1 1).re - (g 0 1).re * (g 1 1).im, 1]

theorem rowNorm_pos (g : SL2C) : 0 < rowNorm g := by
  have h := (emb_poincareExt_mul_den g (p := ![0, 0, 1]) (by simp [upperHalf])).2
  refine h.trans_eq ?_
  rw [Quaternion.normSq_def']
  simp [rowNorm, emb, cq, Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul]
  ring

/-- **The image of `(0, 0, 1)`.** -/
theorem poincareExt_origin (g : SL2C) : poincareExt g ![0, 0, 1] = (rowNorm g)⁻¹ • originNum g := by
  have hN := rowNorm_pos g
  obtain ⟨h1, h2⟩ := emb_poincareExt_mul_den g (p := ![0, 0, 1]) (by simp [upperHalf])
  have hne : cq (g 1 0) * emb ![0, 0, 1] + cq (g 1 1) ≠ 0 := fun h0 => by rw [h0, map_zero] at h2; exact lt_irrefl _ h2
  have hd : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := sl_det g
  have hre := congrArg Complex.re hd
  have him := congrArg Complex.im hd
  simp only [Complex.sub_re, Complex.mul_re, Complex.sub_im, Complex.mul_im, Complex.one_re, Complex.one_im] at hre him
  have h3 : emb ((rowNorm g)⁻¹ • originNum g) * (cq (g 1 0) * emb ![0, 0, 1] + cq (g 1 1)) =
      cq (g 0 0) * emb ![0, 0, 1] + cq (g 0 1) := by
    have h4 : emb (originNum g) * (cq (g 1 0) * emb ![0, 0, 1] + cq (g 1 1)) =
        (rowNorm g) • (cq (g 0 0) * emb ![0, 0, 1] + cq (g 0 1)) := by
      ext
      · simp [emb, cq, originNum, rowNorm]; linear_combination (g 1 0).re * hre + (g 1 0).im * him
      · simp [emb, cq, originNum, rowNorm]; linear_combination (g 1 0).re * him - (g 1 0).im * hre
      · simp [emb, cq, originNum, rowNorm]; linear_combination -(g 1 1).re * hre - (g 1 1).im * him
      · simp [emb, cq, originNum, rowNorm]; linear_combination -(g 1 1).re * him + (g 1 1).im * hre
    have h5 : emb ((rowNorm g)⁻¹ • originNum g) = (rowNorm g)⁻¹ • emb (originNum g) := by ext <;> simp [emb]
    rw [h5, smul_mul_assoc, h4, inv_smul_smul₀ hN.ne']
  have h6 := mul_right_cancel₀ hne (h1.trans h3.symm)
  have h7 := congrArg coords h6
  rwa [coords_emb, coords_emb] at h7

end QOU.Core.PoincareOrigin
