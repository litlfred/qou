import QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor.ChartedSymmZero

/-!
# The homogeneous nearly Kähler manifold `ℂP³ = Sp(2)/U(1)Sp(1)`, step 2 of 10: `kosz_eq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.kosz_eq`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  re_factor re_self sq_unit)

variable (T : Par)

/-- **The invariant almost Hermitian structures of the twistor space.** -/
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
    have a2 := mul_nonneg hT.hy.le (n 2)
    obtain ⟨i, hi⟩ := h
    have hi := Complex.normSq_pos.mpr hi
    fin_cases i
    · have := mul_pos hT.hx hi; simp only [Fin.zero_eta] at this; linarith
    · have := mul_pos hT.hy hi; simp only [Fin.mk_one] at this; linarith
    · have := mul_pos hT.hy hi; simp only [Fin.reduceFinMk] at this; linarith
  sq v := toC_inj (by
    rw [cpx_zero, cpx_zero, toC_neg]
    refine funext3 ?_ ?_ ?_
    · change T.p * (T.p * toC v 0) = -toC v 0
      linear_combination toC v 0 * (sq_unit hT.hp).1
    · change T.q * (T.q * toC v 1) = -toC v 1
      linear_combination toC v 1 * (sq_unit hT.hq).1
    · change T.q * (T.q * toC v 2) = -toC v 2
      linear_combination toC v 2 * (sq_unit hT.hq).1)
  orth v w := by
    rw [met_zero, met_zero, cpx_zero, cpx_zero]
    change T.x * (T.p * _ * star (T.p * _)).re + T.y * ((T.q * _ * star (T.q * _)).re +
      (T.q * _ * star (T.q * _)).re) = _
    rw [re_factor, re_factor, re_factor, (sq_unit hT.hp).2, (sq_unit hT.hq).2, one_mul, one_mul,
      one_mul]
  g_move h u _ hu v w := met_move T h ((mem_source h u).mp hu) v w
  J_move h u _ hu v := cpx_move T h ((mem_source h u).mp hu) v
  g_smooth := (contDiff_metE T).contDiffAt
  J_smooth := (contDiff_cpxE T).contDiffAt

/-- The Koszul formula for the covariant derivative of the endomorphism at the base point. -/
noncomputable def kosz (X v w : E6) : ℝ :=
  metE T 0 (fderiv ℝ (cpxE T) 0 X v) w +
    (fderiv ℝ (metE T) 0 X (cpxE T 0 v) w + fderiv ℝ (metE T) 0 (cpxE T 0 v) X w -
      fderiv ℝ (metE T) 0 w X (cpxE T 0 v)) / 2 +
    (fderiv ℝ (metE T) 0 X v (cpxE T 0 w) + fderiv ℝ (metE T) 0 v X (cpxE T 0 w) -
      fderiv ℝ (metE T) 0 (cpxE T 0 w) X v) / 2

/-- **The Koszul formula in coordinates.** -/
theorem kosz_eq {a b : ℝ} (ha : T.p = a * Complex.I) (hb : T.q = b * Complex.I) (X v w : E6) :
    kosz T X v w = -(2 * b * (T.x - T.y)) * cubT (toC X) (toC v) (toC w) +
      T.x * (a - b) * (cubT (toC v) (toC X) (toC w) - cubT (toC w) (toC X) (toC v)) := by
  simp only [kosz, met_zero, fderiv_metE, fderiv_cpxE, cpx_zero, ha, hb, cubT]
  generalize toC X = X
  generalize toC v = v
  generalize toC w = w
  simp only [← starRingEnd_apply]
  simp
  ring

end QOU.Eightfold.ButruilleNK.Twistor
