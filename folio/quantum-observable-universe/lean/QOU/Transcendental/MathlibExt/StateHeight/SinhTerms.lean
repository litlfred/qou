import QOU.Transcendental.MathlibExt.StateHeight.NormSinhRatioLe
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.PSeries

/-!
# The integral of sinh(zs)/sinh(s) as a series

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 hasSum_sinh_terms
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- `∫₀^∞ sinh(zs)/sinh s ds = ∑ₖ (1/(2k+1−z) − 1/(2k+1+z))` for `|Re z| < 1`: expand `1/sinh s` in powers of
`e^{−2s}`. -/
theorem hasSum_sinh_terms {z : ℂ} (hz : |z.re| < 1) :
    IntegrableOn (fun s : ℝ => sinh (z * s) / Real.sinh s) (Ioi 0) ∧
      HasSum (fun k : ℕ => 1 / ((2 * k + 1 : ℂ) - z) - 1 / ((2 * k + 1 : ℂ) + z))
        (∫ s in Ioi (0 : ℝ), sinh (z * s) / Real.sinh s) := by
  obtain ⟨z1, z2⟩ := abs_lt.1 hz
  have hk : ∀ k : ℕ, (0 : ℝ) ≤ k := fun k => k.cast_nonneg
  obtain ⟨F, hF⟩ : ∃ F : ℕ → ℝ → ℂ, ∀ k s, F k s = exp ((z - (2 * k + 1)) * s) - exp (-(z + (2 * k + 1)) * s) :=
    ⟨_, fun _ _ => rfl⟩
  have F2 : ∀ k s, F k s = 2 * sinh (z * s) * Real.exp (-((2 * k + 1) * s)) := fun k s => by
    have e : (2 : ℂ) * sinh (z * s) = exp (z * s) - exp (-(z * s)) := by rw [sinh]; ring
    rw [hF, e, ofReal_exp, sub_mul (exp _), ← exp_add, ← exp_add]
    congr 2 <;> push_cast <;> ring
  have r1 : ∀ k : ℕ, (z - (2 * k + 1)).re < 0 := fun k => by
    have := hk k; simp; linarith
  have r2 : ∀ k : ℕ, (-(z + (2 * k + 1))).re < 0 := fun k => by
    have := hk k; simp; linarith
  have iF : ∀ k, IntegrableOn (F k) (Ioi 0) := fun k => by
    rw [funext (hF k)]
    exact (integrableOn_exp_mul_complex_Ioi (r1 k) 0).sub (integrableOn_exp_mul_complex_Ioi (r2 k) 0)
  have vF : ∀ k : ℕ, ∫ s in Ioi (0 : ℝ), F k s = 1 / ((2 * k + 1) - z) - 1 / ((2 * k + 1) + z) := fun k => by
    rw [funext (hF k), integral_sub (integrableOn_exp_mul_complex_Ioi (r1 k) 0)
      (integrableOn_exp_mul_complex_Ioi (r2 k) 0), integral_exp_mul_complex_Ioi (r1 k),
      integral_exp_mul_complex_Ioi (r2 k)]
    have n1 : z - (2 * k + 1) ≠ 0 := fun h => by have := r1 k; rw [h] at this; simp at this
    have n2 : (2 * k + 1) + z ≠ 0 := fun h => by
      have := r2 k; rw [add_comm z, h] at this; simp at this
    rw [ofReal_zero, mul_zero, mul_zero, exp_zero, ← neg_sub z, add_comm z]
    simp only [div_neg, neg_div, neg_neg]
  -- the norms
  obtain ⟨m, hm⟩ : ∃ m : ℝ, m = 1 - |z.re| := ⟨_, rfl⟩
  have m0 : 0 < m := by linarith
  have g2 : Real.Gamma 2 = 1 := by
    have h := Real.Gamma_nat_eq_factorial 1
    rwa [Nat.factorial_one, Nat.cast_one, one_add_one_eq_two] at h
  have nF : ∀ k : ℕ, ∫ s in Ioi (0 : ℝ), ‖F k s‖ ≤ 2 * ‖z‖ * (1 / (2 * k + m) ^ 2) := fun k => by
    have c0 : 0 < 2 * (k : ℝ) + m := by have := hk k; linarith
    have G := Real.integral_rpow_mul_exp_neg_mul_Ioi (a := 2) (r := 2 * k + m) two_pos c0
    have iG : IntegrableOn (fun t : ℝ => t ^ ((2 : ℝ) - 1) * Real.exp (-((2 * k + m) * t))) (Ioi 0) := by
      by_contra h
      rw [integral_undef h, g2, mul_one] at G
      exact (Real.rpow_pos_of_pos (by positivity : 0 < 1 / (2 * (k : ℝ) + m)) 2).ne G
    calc _ ≤ ∫ s in Ioi (0 : ℝ), 2 * ‖z‖ * (s ^ ((2 : ℝ) - 1) * Real.exp (-((2 * k + m) * s))) := by
          refine setIntegral_mono_on (iF k).norm (iG.const_mul _) measurableSet_Ioi fun s hs => ?_
          have s0 : 0 < s := hs
          have h := norm_sinh_le (z * s)
          rw [norm_mul z, norm_real, Real.norm_of_nonneg s0.le, re_mul_ofReal, abs_mul, abs_of_pos s0] at h
          rw [F2, norm_mul, norm_mul, norm_ofNat, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le,
            show (2 : ℝ) - 1 = 1 by norm_num, Real.rpow_one]
          calc _ ≤ 2 * (‖z‖ * s * Real.exp (|z.re| * s)) * Real.exp (-((2 * k + 1) * s)) := by gcongr
            _ = 2 * ‖z‖ * (s * (Real.exp (|z.re| * s) * Real.exp (-((2 * k + 1) * s)))) := by ring
            _ = _ := by rw [← Real.exp_add, hm]; congr 4; ring
      _ = _ := by
          rw [integral_const_mul, G, g2, mul_one, Real.rpow_two, div_pow, one_pow]
  have sN : Summable fun k : ℕ => 2 * ‖z‖ * (1 / (2 * k + m) ^ 2) := by
    refine Summable.mul_left _ ?_
    refine (((summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 one_lt_two)).mul_left (1 / m ^ 2)).of_nonneg_of_le
      (fun k => by positivity) fun k => ?_
    have h0 := hk k
    have m1 : m ≤ 1 := by have := abs_nonneg z.re; linarith
    rw [one_div_mul_one_div, ← mul_pow]
    refine one_div_le_one_div_of_le (by positivity) (pow_le_pow_left₀ (by positivity) ?_ 2)
    push_cast
    nlinarith
  have key := hasSum_integral_of_summable_integral_norm (F := F) (μ := volume.restrict (Ioi 0)) iF
    (sN.of_nonneg_of_le (fun k => integral_nonneg fun s => norm_nonneg _) nF)
  have pt : ∀ s ∈ Ioi (0 : ℝ), HasSum (fun k => F k s) (sinh (z * s) / Real.sinh s) := fun s hs => by
    have s0 : 0 < s := hs
    have g := hasSum_geometric_of_lt_one (Real.exp_pos (-(2 * s))).le (Real.exp_lt_one_iff.mpr (by linarith))
    have g' := (hasSum_ofReal.2 g).mul_left (2 * sinh (z * s) * Real.exp (-s))
    convert g' using 1
    · funext k
      rw [F2, mul_assoc _ (Real.exp (-s) : ℂ), ← ofReal_mul, ← Real.exp_nat_mul, ← Real.exp_add]
      congr 3; ring
    · have S : Real.sinh s ≠ 0 := (Real.sinh_pos_iff.2 s0).ne'
      have e : 2 * Real.exp (-s) * (1 - Real.exp (-(2 * s)))⁻¹ = (Real.sinh s)⁻¹ := by
        have h1 : 1 - Real.exp (-(2 * s)) = 2 * Real.exp (-s) * Real.sinh s := by
          rw [Real.sinh_eq, show -(2 * s) = -s + -s by ring, Real.exp_add]
          have : Real.exp (-s) * Real.exp s = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
          linear_combination -this
        rw [h1, mul_inv, ← mul_assoc, mul_inv_cancel₀ (by positivity), one_mul]
      symm
      rw [show 2 * sinh (z * s) * (Real.exp (-s) : ℂ) * (((1 - Real.exp (-(2 * s)))⁻¹ : ℝ) : ℂ) =
        sinh (z * s) * ((2 * Real.exp (-s) * (1 - Real.exp (-(2 * s)))⁻¹ : ℝ) : ℂ) by push_cast; ring, e,
        ofReal_inv, div_eq_mul_inv]
  have e0 : ∫ s in Ioi (0 : ℝ), ∑' k, F k s = ∫ s in Ioi (0 : ℝ), sinh (z * s) / Real.sinh s :=
    setIntegral_congr_fun measurableSet_Ioi fun s hs => (pt s hs).tsum_eq
  rw [e0] at key
  simp only [vF] at key
  refine ⟨?_, key⟩
  obtain ⟨i, h⟩ := norm_sinh_ratio_le m0
  refine (i.const_mul ‖z‖).mono' (by fun_prop : Measurable fun s : ℝ => sinh (z * s) / Real.sinh s).aestronglyMeasurable
    ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun s hs => h z (by linarith) s hs))

end Complex.StateHeight
