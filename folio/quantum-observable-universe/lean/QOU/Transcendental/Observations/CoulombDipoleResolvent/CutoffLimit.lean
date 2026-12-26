import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The Coulomb dipole resolvent: `cutoff_limit`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 cutoff_limit
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real Set Filter Topology

/-- The limit of a low-energy sum `Φ(K)` as the cutoff grows, read in the variable `ε = p/κ`, `K = p²(1/ε² − 1)`. -/
theorem cutoff_limit {p L : ℝ} (hp : 0 < p) {Φ G : ℝ → ℝ}
    (hG : ∀ ε, 0 < ε → ε < 1 → Φ (p ^ 2 * (1 / ε ^ 2 - 1)) = G ε)
    (h : Tendsto (fun ε => -G ε - 2 * log ε) (𝓝[>] 0) (𝓝 L)) :
    Tendsto (fun K => log (K / p ^ 2) - Φ K) atTop (𝓝 L) := by
  set e : ℝ → ℝ := fun K => 1 / √(1 + K / p ^ 2) with he
  have hs : Tendsto (fun K : ℝ => √(1 + K / p ^ 2)) atTop atTop :=
    ((tendsto_rpow_atTop (by norm_num : (0:ℝ) < 1 / 2)).congr
      fun x => (Real.sqrt_eq_rpow x).symm).comp
      (tendsto_atTop_add_const_left _ _ (tendsto_id.atTop_div_const (by positivity)))
  have he0 : Tendsto e atTop (𝓝[>] 0) := by
    simp only [he, one_div]; exact tendsto_inv_atTop_nhdsGT_zero.comp hs
  have h1 := h.comp he0
  have h2 : Tendsto (fun K => log (1 - e K ^ 2)) atTop (𝓝 0) := by
    have h : Tendsto (fun K => 1 - e K ^ 2) atTop (𝓝 (1 - 0 ^ 2)) :=
      ((he0.mono_right nhdsWithin_le_nhds).pow 2).const_sub 1
    have := h.log (by norm_num)
    simpa using this
  have h3 := h1.add h2
  rw [add_zero] at h3
  refine h3.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with K hK
  have hx : 0 < 1 + K / p ^ 2 := by positivity
  have hsq : e K ^ 2 = 1 / (1 + K / p ^ 2) := by
    simp only [he]; rw [div_pow, one_pow, Real.sq_sqrt hx.le]
  have he1 : 0 < e K := by simp only [he]; positivity
  have he2 : e K < 1 := by
    refine lt_of_pow_lt_pow_left₀ 2 zero_le_one ?_
    rw [hsq, one_pow, div_lt_one hx]
    have : 0 < K / p ^ 2 := by positivity
    linarith
  have hKe : p ^ 2 * (1 / e K ^ 2 - 1) = K := by rw [hsq]; field_simp; ring
  have hc := hG _ he1 he2
  rw [hKe] at hc
  have hlog : log (K / p ^ 2) = log (1 - e K ^ 2) - 2 * log (e K) := by
    have h : K / p ^ 2 = (1 - e K ^ 2) / e K ^ 2 := by rw [hsq]; field_simp; ring
    have hpos : 0 < 1 - e K ^ 2 := by nlinarith
    rw [h, Real.log_div hpos.ne' (by positivity), Real.log_pow]; push_cast; ring
  simp only [Function.comp]
  rw [hc, hlog]; ring

end QOU.Observations.CoulombDipoleResolvent
