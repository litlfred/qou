import Mathlib.Tactic

/-!
# M_tower F14d: the indefinite (non-PSD) glue escape — decisive identities

Probe-side Lean for `computations/probes/mtower/f14d_indefinite_glue_probe.py` (bean `qou-5a9z`, register
`briefs/f14d_indefinite_glue_register.md`), written before the numerics (owner rule #10604).

* I1 `det_T`, `det_T_pp_neg`, `det_T_nn_neg`, `det_T_mix_neg`: the corpus knot-pair transfer matrix
  `T(c, d) = [[c h + d, c], [c, d]]` has determinant `d² + c d h − c²`, negative for the three nuclear classes
  (pp: `(1, 0)`, nn: `(1, −h)`, pn: `(1, −h/2)`). So each corpus glue is indefinite and the PSD hypothesis of
  F15c's `sub_pairwise` / F15d's `resolvent_convex` does not hold.
* I2 `det_K3`, `det_K4`: the uniform single-contact hop on `K_A` (`A = 3, 4`) has contact-block determinant
  `(1 + (A−1)x)(1 − x)^(A−1)`; `pairwise_gap_3`, `pairwise_gap_4` give the exact gap to the pairwise product
  `(1 − x²)^(A choose 2)`; `superpairwise_3`, `superpairwise_4`: for `x < 0` (small) the gap is positive, i.e. the
  vacuum-orientation binding `−ln det` is super-pairwise; `subpairwise_3`: for `0 < x < 1` it is sub-pairwise.
* I3 `pair_hop_stretch_nonpos`: a pure off-diagonal pair hop gives `ln (1 − x²) ≤ 0`, so its stretch-orientation
  pair binding is `≤ 0`.
-/

namespace QOU.MTowerF14d

open Matrix

/-- The corpus transfer matrix `T(c, d)`. -/
def T (h c d : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![c * h + d, c; c, d]

theorem det_T (h c d : ℝ) : (T h c d).det = d ^ 2 + c * d * h - c ^ 2 := by
  simp [T, Matrix.det_fin_two_of]; ring

theorem det_T_pp_neg (h : ℝ) : (T h 1 0).det < 0 := by
  rw [det_T]; norm_num

theorem det_T_nn_neg (h : ℝ) : (T h 1 (-h)).det < 0 := by
  rw [det_T]; nlinarith [sq_nonneg h]

theorem det_T_mix_neg (h : ℝ) : (T h 1 (-h / 2)).det < 0 := by
  rw [det_T]; nlinarith [sq_nonneg h]

/-- `I + x (J − I)` on three contact sites. -/
def K3 (x : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![1, x, x; x, 1, x; x, x, 1]

theorem det_K3 (x : ℝ) : (K3 x).det = (1 + 2 * x) * (1 - x) ^ 2 := by
  simp [K3, Matrix.det_fin_three]; ring

/-- `I + x (J − I)` on four contact sites. -/
def K4 (x : ℝ) : Matrix (Fin 4) (Fin 4) ℝ := !![1, x, x, x; x, 1, x, x; x, x, 1, x; x, x, x, 1]

theorem det_K4 (x : ℝ) : (K4 x).det = (1 + 3 * x) * (1 - x) ^ 3 := by
  rw [Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, Matrix.det_fin_three]
  simp [K4, Fin.succAbove, Fin.lt_def]
  ring

theorem pairwise_gap_3 (x : ℝ) :
    (1 - x ^ 2) ^ 3 - (1 + 2 * x) * (1 - x) ^ 2 = -x ^ 3 * (x - 1) ^ 2 * (x + 2) := by ring

theorem pairwise_gap_4 (x : ℝ) :
    (1 - x ^ 2) ^ 6 - (1 + 3 * x) * (1 - x) ^ 3 =
      x ^ 3 * (x - 1) ^ 3 * (x ^ 6 + 3 * x ^ 5 - 8 * x ^ 3 - 6 * x ^ 2 + 6 * x + 8) := by ring

/-- `x < 0` (the `R⁻¹`-sign hop), `x > −1/2` (contact block positive definite): the triple determinant is below
the pairwise product, so `−ln det` (vacuum orientation) is super-pairwise. -/
theorem superpairwise_3 {x : ℝ} (hx : x < 0) (hx' : -1 / 2 < x) :
    (1 + 2 * x) * (1 - x) ^ 2 < (1 - x ^ 2) ^ 3 := by
  have h := pairwise_gap_3 x
  have : 0 < -x ^ 3 * (x - 1) ^ 2 * (x + 2) := by
    have h1 : 0 < -x ^ 3 := by nlinarith [pow_pos (neg_pos.mpr hx) 3]
    have h2 : 0 < (x - 1) ^ 2 := by nlinarith
    have h3 : 0 < x + 2 := by linarith
    positivity
  linarith

theorem subpairwise_3 {x : ℝ} (hx : 0 < x) (hx' : x < 1) :
    (1 - x ^ 2) ^ 3 < (1 + 2 * x) * (1 - x) ^ 2 := by
  have h := pairwise_gap_3 x
  have : -x ^ 3 * (x - 1) ^ 2 * (x + 2) < 0 := by
    have h1 : 0 < x ^ 3 := pow_pos hx 3
    have h2 : 0 < (x - 1) ^ 2 := by nlinarith
    have h3 : 0 < x + 2 := by linarith
    nlinarith [mul_pos (mul_pos h1 h2) h3]
  linarith

theorem superpairwise_4 {x : ℝ} (hx : x < 0) (hx' : -1 / 3 < x) :
    (1 + 3 * x) * (1 - x) ^ 3 < (1 - x ^ 2) ^ 6 := by
  have h := pairwise_gap_4 x
  have hP : 0 < x ^ 6 + 3 * x ^ 5 - 8 * x ^ 3 - 6 * x ^ 2 + 6 * x + 8 := by
    nlinarith [sq_nonneg x, sq_nonneg (x ^ 2), sq_nonneg (x ^ 3), mul_pos (neg_pos.mpr hx) (neg_pos.mpr hx)]
  have h1 : 0 < x ^ 3 * (x - 1) ^ 3 := by
    have : x ^ 3 * (x - 1) ^ 3 = (x * (x - 1)) ^ 3 := by ring
    rw [this]
    have : 0 < x * (x - 1) := by nlinarith
    positivity
  nlinarith [mul_pos h1 hP]

/-- I3: a pure off-diagonal pair hop lowers the determinant, `ln (1 − x²) ≤ 0`. -/
theorem pair_hop_stretch_nonpos {x : ℝ} (hx : x ^ 2 < 1) : Real.log (1 - x ^ 2) ≤ 0 :=
  Real.log_nonpos (by linarith) (by nlinarith [sq_nonneg x])

end QOU.MTowerF14d
