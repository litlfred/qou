import QOU.Transcendental.MathlibExt.StateHeight.SinhTerms
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Cotangent

/-!
# The integral of sinh(zs)/sinh(s)

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 integral_sinh_ratio
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- `∫₀^∞ sinh(zs)/sinh s ds = (π/2) tan(πz/2)` for `|Re z| < 1`. -/
theorem integral_sinh_ratio {z : ℂ} (hz : |z.re| < 1) :
    IntegrableOn (fun s : ℝ => sinh (z * s) / Real.sinh s) (Ioi 0) ∧
      ∫ s in Ioi (0 : ℝ), sinh (z * s) / Real.sinh s = Real.pi / 2 * tan (Real.pi * z / 2) := by
  obtain ⟨z1, z2⟩ := abs_lt.1 hz
  have hk : ∀ k : ℕ, (0 : ℝ) ≤ k := fun k => k.cast_nonneg
  obtain ⟨i, key⟩ := hasSum_sinh_terms hz
  refine ⟨i, ?_⟩
  obtain ⟨x, hx⟩ : ∃ x : ℂ, x = (z + 1) / 2 := ⟨_, rfl⟩
  have xr : x.re = (z.re + 1) / 2 := by rw [hx]; simp
  have xZ : x ∈ integerComplement := by
    rintro ⟨n, hn⟩
    have h := congrArg re hn
    rw [intCast_re, xr] at h
    have h1 : (0 : ℝ) < n := by linarith
    have h2 : (n : ℝ) < 1 := by linarith
    have h3 : 0 < n := by exact_mod_cast h1
    have h4 : n < 1 := by exact_mod_cast h2
    omega
  have T1 := tendsto_logDeriv_euler_cot_sub xZ
  have T2 := key.tendsto_sum_nat
  have c0 : Tendsto (fun N : ℕ => 1 / ((2 * N + 1 : ℂ) + z)) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ (tendsto_const_nhds.div_atTop
      (tendsto_natCast_atTop_atTop (R := ℝ)) : Tendsto (fun N : ℕ => (1 : ℝ) / N) atTop (𝓝 0))
    filter_upwards [eventually_gt_atTop 0] with N hN
    have N0 : (0 : ℝ) < N := by exact_mod_cast hN
    rw [norm_div, norm_one]
    refine one_div_le_one_div_of_le N0 (le_trans ?_ (re_le_norm _))
    simp; linarith
  have T3 := (((T2.const_mul (-2)).add_const (-2 * (1 / (1 + z)))).add (c0.const_mul 2)).congr
    (f₂ := fun N => ∑ j ∈ Finset.range N, cotTerm x j) fun N => ?_
  · have h := tendsto_nhds_unique T1 T3
    have x0 : x ≠ 0 := fun h => by rw [h, zero_re] at xr; linarith
    have hc : cot (Real.pi * x) = -tan (Real.pi * z / 2) := by
      rw [show (Real.pi * x : ℂ) = Real.pi * z / 2 + Real.pi / 2 by rw [hx]; ring, cot, tan, sin_add_pi_div_two,
        cos_add_pi_div_two, neg_div]
    have hx' : 1 / x = 2 * (1 / (1 + z)) := by rw [hx, add_comm z]; field_simp
    rw [hc, hx'] at h
    linear_combination (1 / 2) * h
  · induction N with
    | zero => simp
    | succ N ih =>
      simp only at ih ⊢
      rw [Finset.sum_range_succ, Finset.sum_range_succ, ← ih, cotTerm, hx]
      have n1 : (2 * N + 1 : ℂ) - z ≠ 0 := fun h => by
        have h1 := congrArg re h; have := hk N; simp at h1; linarith
      have n2 : ∀ a : ℝ, 0 ≤ a → (a + 1 : ℂ) + z ≠ 0 := fun a ha h => by
        have h1 := congrArg re h; simp at h1; linarith
      have n3 := n2 (2 * N) (by positivity)
      have n4 := n2 (2 * (N + 1)) (by positivity)
      push_cast at n3 n4 ⊢
      rw [show (z + 1) / 2 - (N + 1 : ℂ) = -((2 * N + 1 : ℂ) - z) / 2 by ring,
        show (z + 1) / 2 + (N + 1 : ℂ) = ((2 * (N + 1) + 1 : ℂ) + z) / 2 by ring]
      generalize (2 * N + 1 : ℂ) - z = u at *
      generalize (2 * N + 1 : ℂ) + z = v at *
      generalize (2 * (N + 1) + 1 : ℂ) + z = w at *
      field_simp; ring

end Complex.StateHeight
