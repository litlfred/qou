import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy.IntegrableOfBdd

/-!
# Shortest geodesics have the smallest energy in a chart: `energy_of_length`

One step towards `geodesic_chart`; see `ShortestEnergy.lean`.

Archimedean step: T3 energy_of_length
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

/-- A comparison of energies from a comparison of lengths. -/
lemma energy_of_length {a b L : ℝ} (hab : a < b) (hL : 0 ≤ L) {v u : ℝ → ℝ}
    (hq : IntegrableOn u (Ioc a b)) (hq' : IntegrableOn (fun t => √(u t)) (Ioc a b))
    (hq0 : ∀ t, 0 ≤ u t) (hp : ∀ᵐ t : ℝ, t ∈ Ioc a b → v t = L ^ 2)
    (h : ENNReal.ofReal L * volume (Ioc a b) ≤ ∫⁻ t in Ioc a b, ENNReal.ofReal √(u t)) :
    ∫ t in a..b, v t ≤ ∫ t in a..b, u t := by
  have h1 : L * (b - a) ≤ ∫ t in Ioc a b, √(u t) := by
    rw [← ofReal_integral_eq_lintegral_ofReal hq'
        (Eventually.of_forall fun t => Real.sqrt_nonneg _),
      Real.volume_Ioc, ← ENNReal.ofReal_mul hL] at h
    exact (ENNReal.ofReal_le_ofReal_iff (integral_nonneg fun t => Real.sqrt_nonneg _)).1 h
  have hc : IntegrableOn (fun _ : ℝ => L ^ 2) (Ioc a b) := integrableOn_const measure_Ioc_lt_top.ne
  have h2 : ∫ t in Ioc a b, 2 * L * √(u t) ≤ ∫ t in Ioc a b, (L ^ 2 + u t) :=
    integral_mono (hq'.const_mul _) (hc.add hq) fun t => by
      have := Real.sq_sqrt (hq0 t)
      beta_reduce
      nlinarith [sq_nonneg (L - √(u t))]
  rw [integral_const_mul, integral_add hc hq] at h2
  have h3 : ∫ _ in Ioc a b, L ^ 2 = L ^ 2 * (b - a) := by
    rw [setIntegral_const, smul_eq_mul, measureReal_def, Real.volume_Ioc,
      ENNReal.toReal_ofReal (sub_nonneg.2 hab.le), mul_comm]
  have h4 : ∫ t in Ioc a b, v t = L ^ 2 * (b - a) := by
    rw [← h3]; exact integral_congr_ae ((ae_restrict_iff' measurableSet_Ioc).2 hp)
  rw [intervalIntegral.integral_of_le hab.le, intervalIntegral.integral_of_le hab.le, h4]
  rw [h3] at h2
  have := mul_le_mul_of_nonneg_left h1 (by positivity : 0 ≤ 2 * L)
  nlinarith

end

end MathlibExt.KhesinClosed
