/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.PlacedTetSides

/-!
# QOU.Core.PoincareHeight — the height of a moved point

For `g = [[a, b], [c, d]] ∈ SL(2, ℂ)` and `p = z + t j` in `ℍ³`, the Poincaré extension moves
`p` to a point of height

  `(g p)₂ · (|c z + d|² + |c|² t²) = t`.

The denominator is `|c w + d|²` for the quaternion `w = z + t j`, and the `j`-component of
`(a w + b) · conj (c w + d)` is `t (a d − b c) = t`. So the height in the frame `g` is large
exactly near the point `−d/c` of the boundary that `g` sends to `∞`: this is how a cusp
neighbourhood of an ideal vertex, a horoball, looks in a frame where that vertex is finite.

Ring arithmetic in the quaternions, written without division.

-- Ref: [beardon1983] §4.1 (the Poincaré extension); [ratcliffe] §4.4
-/

namespace QOU.Core.PoincareHeight

open QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing QOU.Core.PlacedTetSides Quaternion

/-- **The height of a moved point**: `(g p)₂ · (|c z + d|² + |c|² t²) = t`. -/
theorem poincareExt_height (g : SL2C) {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    poincareExt g p 2 * (Complex.normSq (g 1 0 * ⟨p 0, p 1⟩ + g 1 1) +
      Complex.normSq (g 1 0) * p 2 ^ 2) = p 2 := by
  have hdet := linSL_det g
  set w : ℍ[ℝ] := emb p with hw
  have hws := emb_mem_slice (R := ℝ) hp
  set a : ℍ[ℝ] := cq (g 0 0)
  set b : ℍ[ℝ] := cq (g 0 1)
  set c : ℍ[ℝ] := cq (g 1 0)
  set d : ℍ[ℝ] := cq (g 1 1)
  have hD : c * w + d ≠ 0 := cqEmb.den_ne_zero g.2 hws
  have hN : IsUnit (normSq (c * w + d)) :=
    real_pos_isUnit _ (lt_of_le_of_ne normSq_nonneg (Ne.symm (mt normSq_eq_zero.mp hD)))
  have hinv : Ring.inverse (normSq (c * w + d)) * normSq (c * w + d) = 1 :=
    Ring.inverse_mul_cancel _ hN
  have hm : poincareExt g p 2 = ((a * w + b) * Ring.inverse (c * w + d)).imJ := rfl
  have hJ : ((a * w + b) * star (c * w + d)).imJ = p 2 := by
    have h1 := congrArg Complex.re hdet
    have h2 := congrArg Complex.im hdet
    simp only [Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im, Complex.one_re,
      Complex.one_im] at h1 h2
    simp only [hw, emb, a, b, c, d, Quaternion.re_add, Quaternion.imI_add, Quaternion.imJ_add,
      Quaternion.imK_add, Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul,
      Quaternion.imK_mul, Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star,
      Quaternion.imK_star, cq_re, cq_imI, cq_imJ, cq_imK]
    linear_combination p 2 * h1
  have hNe : normSq (c * w + d) =
      Complex.normSq (g 1 0 * ⟨p 0, p 1⟩ + g 1 1) + Complex.normSq (g 1 0) * p 2 ^ 2 := by
    simp only [normSq_def', hw, emb, c, d, Quaternion.re_add, Quaternion.imI_add,
      Quaternion.imJ_add, Quaternion.imK_add, Quaternion.re_mul, Quaternion.imI_mul,
      Quaternion.imJ_mul, Quaternion.imK_mul, cq_re, cq_imI, cq_imJ, cq_imK,
      Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im]
    ring
  have hsm : ∀ (r : ℝ) (x y : ℍ[ℝ]), (x * (r • y)).imJ = r * (x * y).imJ := by
    intro r x y
    simp only [Quaternion.imJ_mul, Quaternion.re_smul, Quaternion.imI_smul, Quaternion.imJ_smul,
      Quaternion.imK_smul, smul_eq_mul]
    ring
  rw [hm, ← hNe, ring_inverse_eq hN, hsm, hJ]
  linear_combination p 2 * hinv

end QOU.Core.PoincareHeight
