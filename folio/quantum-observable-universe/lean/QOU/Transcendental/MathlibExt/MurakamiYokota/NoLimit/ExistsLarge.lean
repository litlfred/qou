import QOU.Transcendental.MathlibExt.MurakamiYokota.NoLimit.ExistsClose

/-!
# A parameter for which the limit does not exist: `exists_large`

A step of `NoLimit`.

Archimedean step: T3 exists_large
-/

set_option autoImplicit false

open Filter Topology
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

theorem exists_large {x y : ℝ} (hx : 0 ≤ x) (hxy : x < y) (hy : y ≤ 1 / 1000) (n : ℕ) :
    ∃ t ∈ Set.Ioo x y, ∃ N ≥ n, Large t N := by
  obtain ⟨z, hz1, hz2⟩ := exists_between hxy
  have hz0 : 0 < z := hx.trans_lt hz1
  have hz3 : 0 < 1 - z := by linarith
  set c := z / (1 - z) with hc
  have hc0 : 0 ≤ c := by positivity
  have h1 : Tendsto (fun N : ℕ => ((⌊c * N⌋₊ : ℝ) + 1 / 2) / N) atTop (𝓝 c) := by
    have h2 := (tendsto_nat_floor_mul_div_atTop hc0).comp (tendsto_natCast_atTop_atTop (R := ℝ))
    have h3 := (tendsto_const_div_atTop_nhds_zero_nat (1 / 2 : ℝ))
    have h4 := h2.add h3
    rw [add_zero] at h4
    refine h4.congr fun N => ?_
    simp only [Function.comp]
    rw [add_div]
  have h2 : Tendsto (fun N : ℕ => ((⌊c * N⌋₊ : ℝ) + 1 / 2) / (N + ((⌊c * N⌋₊ : ℝ) + 1 / 2)))
      atTop (𝓝 z) := by
    have h3 := h1.div (h1.const_add 1) (by positivity)
    rw [show c / (1 + c) = z by rw [hc]; field_simp; ring] at h3
    refine h3.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with N hN
    have hN' : (0 : ℝ) < N := by exact_mod_cast hN
    simp only [Pi.div_apply]
    field_simp
  obtain ⟨N₀, hN₀⟩ := exists_growth
  obtain ⟨N, hN1, hN2, hN3⟩ := ((h2.eventually (Ioo_mem_nhds hz1 hz2)).and
    ((eventually_ge_atTop N₀).and (eventually_ge_atTop (max n 1)))).exists
  refine ⟨_, hN1, N, (le_max_left _ _).trans hN3, hN₀ N _ hN2 ?_⟩
  have hN' : (0 : ℝ) < N := by exact_mod_cast (le_max_right _ _).trans hN3
  have h5 := (hN1.2.le.trans hy)
  rw [div_le_iff₀ (by positivity)] at h5
  linarith

end MathlibExt.MurakamiYokota
