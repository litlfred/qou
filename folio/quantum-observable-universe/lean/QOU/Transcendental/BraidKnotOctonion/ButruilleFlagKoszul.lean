import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagKoszul.ChartedSymmZero

/-!
# The Koszul formula for the flag manifold

`tensors` is the family of the invariant almost Hermitian structures of the flag manifold, with
three weights and three signs. `kosz_eq` gives the covariant derivative of the almost complex
structure at the base point for the whole family, in terms of the real cubic form `Im (ā b c̄)`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.kosz_eq`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

/-- **The invariant almost Hermitian structures of the flag manifold.** -/
noncomputable def tensors (hT : T.Good) : InvariantTensors charted where
  g := metE T
  J := cpxE T
  symm v w := by
    have h (a b : ℂ) : (a * star b).re = (b * star a).re := by
      change (a * (starRingEnd ℂ) b).re = (b * (starRingEnd ℂ) a).re
      simp only [Complex.mul_re, Complex.conj_re, Complex.conj_im]; ring
    rw [met_zero, met_zero, h (toC v 0), h (toC v 1), h (toC v 2)]
  pos v hv := by
    rw [met_zero, re_self, re_self, re_self]
    have n (i : Fin 3) := Complex.normSq_nonneg (toC v i)
    have h : ∃ i, toC v i ≠ 0 := by
      by_contra h
      push_neg at h
      exact hv (toC_inj (by rw [toC_zero]; exact funext h))
    have a0 := mul_nonneg hT.hx.le (n 0)
    have a1 := mul_nonneg hT.hy.le (n 1)
    have a2 := mul_nonneg hT.hz.le (n 2)
    obtain ⟨i, hi⟩ := h
    have hi := Complex.normSq_pos.mpr hi
    fin_cases i
    · have := mul_pos hT.hx hi; simp only [Fin.zero_eta] at this; linarith
    · have := mul_pos hT.hy hi; simp only [Fin.mk_one] at this; linarith
    · have := mul_pos hT.hz hi; simp only [Fin.reduceFinMk] at this; linarith
  sq v := toC_inj (by
    rw [cpx_zero, cpx_zero, toC_neg]
    refine funext3 ?_ ?_ ?_
    · change T.p * (T.p * toC v 0) = -toC v 0
      linear_combination toC v 0 * (sq_unit hT.hp).1
    · change T.q * (T.q * toC v 1) = -toC v 1
      linear_combination toC v 1 * (sq_unit hT.hq).1
    · change T.r * (T.r * toC v 2) = -toC v 2
      linear_combination toC v 2 * (sq_unit hT.hr).1)
  orth v w := by
    rw [met_zero, met_zero, cpx_zero, cpx_zero]
    change T.x * (T.p * _ * star (T.p * _)).re + T.y * (T.q * _ * star (T.q * _)).re +
      T.z * (T.r * _ * star (T.r * _)).re = _
    rw [re_factor, re_factor, re_factor, (sq_unit hT.hp).2, (sq_unit hT.hq).2,
      (sq_unit hT.hr).2, one_mul, one_mul, one_mul]
  g_move h u _ hu v w := met_move T h ((mem_source h u).mp hu).1 ((mem_source h u).mp hu).2 v w
  J_move h u _ hu v := cpx_move T h ((mem_source h u).mp hu).1 ((mem_source h u).mp hu).2 v
  g_smooth := (contDiff_metE T).contDiffAt
  J_smooth := (contDiff_cpxE T).contDiffAt

/-- The Koszul formula for the covariant derivative of the endomorphism at the base point. -/
noncomputable def kosz (X v w : E6) : ℝ :=
  metE T 0 (fderiv ℝ (cpxE T) 0 X v) w +
    (fderiv ℝ (metE T) 0 X (cpxE T 0 v) w + fderiv ℝ (metE T) 0 (cpxE T 0 v) X w -
      fderiv ℝ (metE T) 0 w X (cpxE T 0 v)) / 2 +
    (fderiv ℝ (metE T) 0 X v (cpxE T 0 w) + fderiv ℝ (metE T) 0 v X (cpxE T 0 w) -
      fderiv ℝ (metE T) 0 (cpxE T 0 w) X v) / 2

/-- The real cubic form `Im (ā b c̄)`. -/
noncomputable def cubE (a b c : ℂ) : ℝ := (star a * b * star c).im

/-- **The Koszul formula in coordinates.** -/
theorem kosz_eq {a b c : ℝ} (ha : T.p = a * Complex.I) (hb : T.q = b * Complex.I)
    (hc : T.r = c * Complex.I) (X v w : E6) : kosz T X v w =
      (b - c) * (T.x - T.y - T.z) / 2 *
        (cubE (toC X 0) (toC v 1) (toC w 2) - cubE (toC X 0) (toC w 1) (toC v 2)) -
      (a + c) * (T.x - T.y + T.z) / 2 *
        (cubE (toC v 0) (toC X 1) (toC w 2) - cubE (toC w 0) (toC X 1) (toC v 2)) +
      (a - b) * (T.x + T.y - T.z) / 2 *
        (cubE (toC v 0) (toC w 1) (toC X 2) - cubE (toC w 0) (toC v 1) (toC X 2)) := by
  simp only [kosz, met_zero, fderiv_metE, fderiv_cpxE, cpx_zero, ha, hb, hc, cubE]
  generalize toC X = X
  generalize toC v = v
  generalize toC w = w
  simp only [← starRingEnd_apply]
  simp
  ring

end QOU.Eightfold.ButruilleNK.Flag
