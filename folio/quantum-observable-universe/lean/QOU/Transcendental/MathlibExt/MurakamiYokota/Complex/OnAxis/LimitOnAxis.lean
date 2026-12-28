import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OnAxis.TopOfGrowth

/-!
# The limit on the imaginary axis: `limit_on_axis`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `limit_on_axis`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt)
open BlochWignerLobachevsky (Cl_2_neg)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

open MathlibExt.NearestInteger

namespace MathlibExt.MurakamiYokota

/-- **The limit for small imaginary `u = ib`**, `b/π` irrational: it exists exactly when the
distance of `N · 2π/(2π + b)` to the integers is not exponentially small, that is, when its
logarithm is `o(N)`. -/
theorem limit_on_axis : ∃ ε : ℝ, 0 < ε ∧ ∀ b : ℝ, b ≠ 0 → |b| < ε →
    Irrational (2 * Real.pi / (2 * Real.pi + b)) →
    let c : ℕ → ℝ := fun N => Real.log (distZ (N * (2 * Real.pi / (2 * Real.pi + b)))) / N
    let J : ℕ → ℝ := fun N =>
      Real.log ‖coloredJones41 (exp ((b * I + 2 * Real.pi * I) / N)) N‖ / N
    0 < (chernSimonsS (b * I) / (b * I + 2 * Real.pi * I)).re ∧
    (Tendsto c atTop (𝓝 0) →
      Tendsto J atTop (𝓝 (chernSimonsS (b * I) / (b * I + 2 * Real.pi * I)).re)) ∧
    ((∃ L : ℝ, Tendsto J atTop (𝓝 L)) → Tendsto c atTop (𝓝 0)) := by
  obtain ⟨ε, hε, -, h⟩ := exists_topAngle
  refine ⟨ε, hε, fun b hb0 hb hirr => ?_⟩
  obtain ⟨ht, hre, hpos⟩ := h b hb0 hb
  intro c J
  set y := (saddle (b * I)).im with hy
  have e : saddle (b * I) = (y : ℂ) * I := by apply Complex.ext <;> simp [hre, hy]
  rw [← rateC_imag_eq ht hre]
  set H := rateC (b * I) (saddle (b * I)) with hH
  obtain ⟨hne, hlog⟩ := log_topProd ht hirr
  rw [← rateC_imag, ← e, ← hH] at hlog
  have hJ : ∀ᶠ N : ℕ in atTop, Real.log |sumF b N| / N = J N := by
    filter_upwards [eventually_gt_atTop 0] with N hN
    simp only [J]
    rw [jones_eq_sumF b hN, Complex.norm_real, Real.norm_eq_abs]
  have hbd : ∀ᶠ N : ℕ in atTop, |topProd b y N| - N ≤ |sumF b N| ∧
      |sumF b N| ≤ N * (1 + |topProd b y N|) := by
    filter_upwards [eventually_ge_atTop 20] with N hN using sumF_bounds ht hN
  have hA0 : ∀ᶠ N : ℕ in atTop, 0 < |topProd b y N| := hne.mono fun N h1 => abs_pos.2 h1
  have hc0 : ∀ N : ℕ, c N ≤ 0 := fun N =>
    div_nonpos_of_nonpos_of_nonneg (Real.log_nonpos (abs_nonneg _)
      (by linarith [two_mul_distZ_le (N * (2 * Real.pi / (2 * Real.pi + b)))])) (Nat.cast_nonneg _)
  have along : ∀ l : Filter ℕ, l ≤ atTop → Tendsto c l (𝓝 0) → Tendsto J l (𝓝 H) :=
    fun l hl hc => by
      have h1 := (hlog.mono_left hl).add hc
      rw [add_zero] at h1
      refine (growth_of_top hpos hl (hl hbd) (hl hA0) (h1.congr fun N => ?_)).congr' (hl hJ)
      simp only [c]; ring
  refine ⟨hpos, along atTop le_rfl, fun ⟨L, hL⟩ => ?_⟩
  -- the limit is `H`, along the `N` with `N · 2π/(2π + b)` not near an integer
  set γ := 2 * Real.pi / (2 * Real.pi + b) with hγ
  set d := distZ γ with hd
  have hd0 : 0 < d := distZ_pos hirr.ne_int
  have hfreq : ∃ᶠ N : ℕ in atTop, d / 2 ≤ distZ (N * γ) := by
    rw [frequently_atTop]
    intro a
    by_contra hcon
    push_neg at hcon
    have h1 := hcon a le_rfl
    have h2 := hcon (a + 1) (by omega)
    have h3 := distZ_sub_le (((a + 1 : ℕ) : ℝ) * γ) (a * γ)
    rw [show ((a + 1 : ℕ) : ℝ) * γ - a * γ = γ by push_cast; ring] at h3
    linarith
  set l : Filter ℕ := atTop ⊓ 𝓟 {N | d / 2 ≤ distZ (N * γ)} with hl
  haveI : l.NeBot := frequently_mem_iff_neBot.1 hfreq
  have hcl : Tendsto c l (𝓝 0) := by
    have h1 : Tendsto (fun N : ℕ => Real.log (d / 2) / N) l (𝓝 0) :=
      (tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop).mono_left inf_le_left
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' h1 tendsto_const_nhds ?_
      (Eventually.of_forall hc0)
    have : ∀ᶠ N : ℕ in l, d / 2 ≤ distZ (N * γ) := mem_inf_of_right (mem_principal_self _)
    filter_upwards [this] with N h2
    exact div_le_div_of_nonneg_right (Real.log_le_log (by positivity) h2) (Nat.cast_nonneg _)
  have hLH : L = H := tendsto_nhds_unique (hL.mono_left inf_le_left) (along l inf_le_left hcl)
  rw [hLH] at hL
  exact top_of_growth hpos (hbd.mono fun N h1 => h1.2) (Eventually.of_forall fun N => abs_nonneg _)
    hA0 (Eventually.of_forall hc0) hlog (hL.congr' (hJ.mono fun N h1 => h1.symm))

end MathlibExt.MurakamiYokota
