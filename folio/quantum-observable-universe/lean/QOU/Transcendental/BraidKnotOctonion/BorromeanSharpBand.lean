/-
  THE SHARP LEVEL BAND for the Borromean Kashaev sum.

  `h = π/N`, `⟨B⟩_N = Σ_{l=⌊N/2⌋}^{N−1} T_l`, `T_l = g_l³ / D(N,l)`
  (`BorromeanVolume`).  `BorromeanLevelCut` gives a cut for `8G` (two regular
  ideal octahedra) of width `O(log N / N)`.  This file pins `log ⟨B⟩_N`:

      log ⟨B⟩_N = 4NG/π + (3/2) log N − 2 log 2 + O(N^{−1/2}),

  every constant explicit, so `8G` has a cut of width `O(N^{−3/2})`.

  THE STEPS.
  1. Exact term identity (`log_borromeanTerm_eq_kashaev`):
     `log T_l = 4 log g_l − log g_{2l+1−N} − 2 log N`
     (the full product `∏_{j<N} 2 sin(jπ/N) = N`).
  2. Exact step (`log_borromeanTerm_succ_sub`): with `u = (2l+2−N)h`,
     `log T_{l+1} − log T_l = 2φ(u)`,
     `φ(u) = 4 log(2cos(u/2)) − log(2 sin u) − log(2 sin(u+h))`.
  3. `−φ′(u) = 1/sin u + cos(u/2+h)/(cos(u/2) sin(u+h))` (`borPhi_deriv`): two
     cotangent-sum identities.  Hence `−φ′ ≥ 1` everywhere, `−φ′ ≥ 2 − 3h` on
     `u ≤ 2π/3`, and `−φ′ ≤ 2/(1 − (τ+h)²/2)` on `|u − π/2| ≤ τ`;
     `φ(π/2) = −log cos h ∈ [0, 1/cos h − 1]`.
  4. Gaussian sums on both sides of `l₀ = ⌊(3N−1)/4⌋` (`u_{l₀} − π/2 ∈ [0, 3h/2]`).
  5. Peak value (`abs_log_borromeanPeak_sub_le`): pins at `l₀` and `2l₀+1−N`,
     Taylor of `Λ` at `3π/4` and `π/2`:
     `log T_{l₀} = 4NG/π + log N − log 2 + c_N ± O(1/N²)`.

  Archimedean (ℝ).  Lives under `QOU/Transcendental/`.
-/
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume
import Mathlib.Analysis.Real.Pi.Bounds

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean

/-! ## Part 1 — exact identities -/

/-- `Σ_{j=1}^{N−1} log(2 sin(jπ/N)) = log N`. -/
theorem sum_log_two_sin_full {N : ℕ} (hN : 2 ≤ N) :
    ∑ j ∈ Finset.Icc 1 (N - 1), Real.log (2 * Real.sin ((j : ℝ) * (π / N)))
      = Real.log N := by
  have hfull := QOU.MathlibExt.prod_two_sin_pi_div N (by omega)
  rw [← Real.log_prod]
  · congr 1
    refine Eq.trans ?_ hfull
    rw [show Finset.Icc 1 (N - 1) = Finset.Ico 1 N by
      ext j; simp only [Finset.mem_Icc, Finset.mem_Ico]; omega]
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [mul_div_assoc]
  · intro j hj
    obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hj
    exact (mul_pos two_pos (sin_grid_pos (N := N) (j := j) hj1 hj2)).ne'

/-- **Exact term identity.**  `log T_l = 4 log g_l − log g_{2l+1−N} − 2 log N`. -/
theorem log_borromeanTerm_eq_kashaev {N l : ℕ} (hN : 2 ≤ N) (hsurv : N ≤ 2 * l + 1)
    (hlN : l < N) :
    Real.log (borromeanTerm N l)
      = 4 * Real.log (kashaevProd N l) - Real.log (kashaevProd N (2 * l + 1 - N))
        - 2 * Real.log N := by
  rw [log_borromeanTerm (by omega) hsurv hlN (by omega), sum_log_two_sin_full hN,
    log_kashaevProd hlN, log_kashaevProd (by omega)]
  ring

/-- `log g_{k+1} − log g_k = 2 log(2 sin((k+1)h))`. -/
theorem log_kashaevProd_succ_sub {N k : ℕ} (hk : k + 1 < N) :
    Real.log (kashaevProd N (k + 1)) - Real.log (kashaevProd N k)
      = 2 * Real.log (2 * Real.sin (((k + 1 : ℕ) : ℝ) * (π / N))) := by
  rw [log_kashaevProd hk, log_kashaevProd (by omega),
    Finset.sum_Icc_succ_top (by omega)]
  ring

/-- The Borromean step function `φ_h(u) = 4 log(2cos(u/2)) − log(2 sin u) − log(2 sin(u+h))`. -/
noncomputable def borPhi (h u : ℝ) : ℝ :=
  4 * Real.log (2 * Real.cos (u / 2)) - Real.log (2 * Real.sin u)
    - Real.log (2 * Real.sin (u + h))

/-- The step angle `u_l = (2l+2−N)·h`. -/
noncomputable def borU (N l : ℕ) : ℝ := (((2 * l + 2 - N : ℕ) : ℝ)) * (π / N)

/-- **Exact step.**  `log T_{l+1} − log T_l = 2·φ_h(u_l)`. -/
theorem log_borromeanTerm_succ_sub {N l : ℕ} (hN : 2 ≤ N) (hsurv : N ≤ 2 * l + 1)
    (hl : l + 2 ≤ N) :
    Real.log (borromeanTerm N (l + 1)) - Real.log (borromeanTerm N l)
      = 2 * borPhi (π / N) (borU N l) := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  rw [log_borromeanTerm_eq_kashaev hN (by omega) (by omega),
    log_borromeanTerm_eq_kashaev hN hsurv (by omega)]
  set i := 2 * l + 1 - N with hi
  have hi2 : 2 * (l + 1) + 1 - N = i + 1 + 1 := by omega
  rw [hi2]
  have h1 := log_kashaevProd_succ_sub (N := N) (k := l) (by omega)
  have h2 := log_kashaevProd_succ_sub (N := N) (k := i) (by omega)
  have h3 := log_kashaevProd_succ_sub (N := N) (k := i + 1) (by omega)
  -- angles
  have hu : ((i + 1 : ℕ) : ℝ) * (π / N) = borU N l := by
    unfold borU; congr 2; omega
  have hu2 : ((i + 1 + 1 : ℕ) : ℝ) * (π / N) = borU N l + π / N := by
    rw [← hu]; push_cast; ring
  have hx : Real.sin (((l + 1 : ℕ) : ℝ) * (π / N)) = Real.cos (borU N l / 2) := by
    have : ((l + 1 : ℕ) : ℝ) * (π / N) = π / 2 + borU N l / 2 := by
      rw [← hu]
      have hc : ((i + 1 : ℕ) : ℝ) = 2 * ((l : ℝ) + 1) - N := by
        rw [show i + 1 = 2 * l + 2 - N by omega, Nat.cast_sub (by omega)]; push_cast; ring
      rw [hc]; field_simp; push_cast; ring
    rw [this, Real.sin_add, Real.sin_pi_div_two, Real.cos_pi_div_two]; ring
  rw [hx] at h1
  rw [hu] at h2
  rw [hu2] at h3
  unfold borPhi
  linarith [h1, h2, h3]

/-! ## Part 2 — the derivative of `φ` and its bounds -/

/-- `tan(u/2) + cot u = 1/sin u`. -/
private theorem tan_half_add_cot {u : ℝ} (hc : Real.cos (u / 2) ≠ 0) (hs : Real.sin u ≠ 0) :
    Real.sin (u / 2) / Real.cos (u / 2) + Real.cos u / Real.sin u = 1 / Real.sin u := by
  have hu : u = 2 * (u / 2) := by ring
  have hsu : Real.sin u = 2 * Real.sin (u / 2) * Real.cos (u / 2) := by
    conv_lhs => rw [hu]
    exact Real.sin_two_mul _
  have hcu : Real.cos u = Real.cos (u / 2) ^ 2 - Real.sin (u / 2) ^ 2 := by
    conv_lhs => rw [hu]
    rw [Real.cos_two_mul, ← Real.sin_sq_add_cos_sq (u / 2)]; ring
  rw [div_add_div _ _ hc hs, div_eq_div_iff (mul_ne_zero hc hs) hs]
  rw [hcu]
  have := Real.sin_sq_add_cos_sq (u / 2)
  rw [hsu]
  linear_combination (2 * Real.sin (u / 2) * Real.cos (u / 2) * Real.cos (u / 2)) * this

/-- `tan(u/2) + cot(u+h) = cos(u/2+h)/(cos(u/2)·sin(u+h))`. -/
private theorem tan_half_add_cot_shift {u h : ℝ} (hc : Real.cos (u / 2) ≠ 0)
    (hs : Real.sin (u + h) ≠ 0) :
    Real.sin (u / 2) / Real.cos (u / 2) + Real.cos (u + h) / Real.sin (u + h)
      = Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h)) := by
  rw [div_add_div _ _ hc hs]
  congr 1
  have : u / 2 + h = (u + h) - u / 2 := by ring
  rw [this, Real.cos_sub]; ring

/-- `−φ′(u) = 1/sin u + cos(u/2+h)/(cos(u/2) sin(u+h))` on `0 < u`, `u + h < π`. -/
theorem hasDerivAt_borPhi {h u : ℝ} (hh : 0 < h) (h0 : 0 < u) (h1 : u + h < π) :
    HasDerivAt (borPhi h)
      (-(1 / Real.sin u + Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h)))) u := by
  have hpi := Real.pi_pos
  have hs : 0 < Real.sin u := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have hs2 : 0 < Real.sin (u + h) := Real.sin_pos_of_pos_of_lt_pi (by linarith) h1
  have hc : 0 < Real.cos (u / 2) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have dA : HasDerivAt (fun x => 2 * Real.cos (x / 2)) (2 * (-Real.sin (u / 2) * (1 / 2))) u := by
    have := ((hasDerivAt_id' u).div_const 2).cos
    exact this.const_mul 2
  have dB : HasDerivAt (fun x => 2 * Real.sin x) (2 * Real.cos u) u :=
    (Real.hasDerivAt_sin u).const_mul 2
  have dC : HasDerivAt (fun x => 2 * Real.sin (x + h)) (2 * (Real.cos (u + h) * 1)) u :=
    (((hasDerivAt_id' u).add_const h).sin).const_mul 2
  have hA := (dA.log (by positivity)).const_mul 4
  have hB := dB.log (by positivity)
  have hC := dC.log (by positivity)
  have hD := (hA.sub hB).sub hC
  unfold borPhi
  convert hD using 1
  have i1 := tan_half_add_cot hc.ne' hs.ne'
  have i2 := tan_half_add_cot_shift (h := h) hc.ne' hs2.ne'
  rw [← i1, ← i2]
  field_simp
  ring

/-- `−φ′ ≥ 1 + cos(u/2+h)/cos(u/2)` when `u/2 + h ≤ π/2`. -/
theorem neg_deriv_borPhi_ge {h u : ℝ} (hh : 0 < h) (h0 : 0 < u) (h1 : u / 2 + h ≤ π / 2) :
    1 + Real.cos (u / 2 + h) / Real.cos (u / 2)
      ≤ 1 / Real.sin u + Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h)) := by
  have hpi := Real.pi_pos
  have hs : 0 < Real.sin u := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have hs2 : 0 < Real.sin (u + h) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hc : 0 < Real.cos (u / 2) := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hch : 0 ≤ Real.cos (u / 2 + h) :=
    Real.cos_nonneg_of_mem_Icc ⟨by linarith, h1⟩
  have e1 : 1 ≤ 1 / Real.sin u := by
    rw [le_div_iff₀ hs]; linarith [Real.sin_le_one u]
  have e2 : Real.cos (u / 2 + h) / Real.cos (u / 2)
      ≤ Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h)) := by
    apply div_le_div_of_nonneg_left hch (by positivity)
    nlinarith [Real.sin_le_one (u + h)]
  linarith

/-- `cos(u/2+h)/cos(u/2) ≥ 1 − 3h` for `u ≤ 2π/3`, `0 ≤ h ≤ 1`. -/
theorem cos_ratio_ge {h u : ℝ} (hh : 0 < h) (hh1 : h ≤ 1) (h0 : 0 < u) (h1 : u ≤ 2 * π / 3) :
    1 - 3 * h ≤ Real.cos (u / 2 + h) / Real.cos (u / 2) := by
  have hpi := Real.pi_pos
  have hpi3 := Real.pi_gt_three
  have hc : 1 / 2 ≤ Real.cos (u / 2) := by
    rw [← Real.cos_pi_div_three]
    exact Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) (by linarith) (by linarith)
  have hc0 : 0 < Real.cos (u / 2) := by linarith
  rw [le_div_iff₀ hc0, Real.cos_add]
  have hsh : Real.sin h ≤ h := Real.sin_le hh.le
  have hsh0 : 0 ≤ Real.sin h := Real.sin_nonneg_of_nonneg_of_le_pi hh.le (by linarith)
  have hch : 1 - h ^ 2 / 2 ≤ Real.cos h := Real.one_sub_sq_div_two_le_cos
  have hsu : Real.sin (u / 2) ≤ 1 := Real.sin_le_one _
  have hsu0 : 0 ≤ Real.sin (u / 2) := Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have hcu1 : Real.cos (u / 2) ≤ 1 := Real.cos_le_one _
  nlinarith [mul_le_mul_of_nonneg_left hsh hsu0, mul_nonneg hsu0 hsh0]

/-- `φ(π/2) = −log cos h`. -/
theorem borPhi_pi_div_two {h : ℝ} (hc : 0 < Real.cos h) :
    borPhi h (π / 2) = -Real.log (Real.cos h) := by
  unfold borPhi
  rw [show π / 2 / 2 = π / 4 by ring, Real.cos_pi_div_four, Real.sin_pi_div_two,
    Real.sin_add, Real.sin_pi_div_two, Real.cos_pi_div_two, log_two_mul_sqrt_two_div_two]
  rw [show (2:ℝ) * (1 * Real.cos h + 0 * Real.sin h) = 2 * Real.cos h by ring,
    Real.log_mul two_ne_zero hc.ne', mul_one]
  ring

theorem borPhi_pi_div_two_bounds {h : ℝ} (hh : 0 < h) (hh1 : h ≤ 1) :
    0 ≤ borPhi h (π / 2) ∧ borPhi h (π / 2) ≤ 1 / Real.cos h - 1 := by
  have hpi := Real.pi_pos
  have hpi3 := Real.pi_gt_three
  have hc : 0 < Real.cos h := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  rw [borPhi_pi_div_two hc]
  constructor
  · have := Real.log_nonpos hc.le (Real.cos_le_one h); linarith
  · have := Real.one_sub_inv_le_log_of_pos hc
    rw [one_div]; linarith

/-! ### Mean-value consequences -/

/-- Right of `π/2`, globally: `φ(u) ≤ φ(π/2) − (u − π/2)` for `π/2 ≤ u`, `u/2 + h ≤ π/2`. -/
theorem borPhi_le_global {h u : ℝ} (hh : 0 < h) (hu : π / 2 ≤ u) (h1 : u / 2 + h ≤ π / 2) :
    borPhi h u ≤ borPhi h (π / 2) - (u - π / 2) := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le hu with he | hlt
  · rw [← he]; simp
  obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope (borPhi h)
    (fun x => -(1 / Real.sin x + Real.cos (x / 2 + h) / (Real.cos (x / 2) * Real.sin (x + h))))
    hlt
    (fun x hx => (hasDerivAt_borPhi (u := x) hh (by linarith [hx.1]) (by linarith [hx.2])).continuousAt.continuousWithinAt)
    (fun x hx => hasDerivAt_borPhi (u := x) hh (by linarith [hx.1]) (by linarith [hx.2]))
  have hge := neg_deriv_borPhi_ge (u := c) hh (by linarith [hc.1]) (by linarith [hc.2])
  have hcr : 0 ≤ Real.cos (c / 2 + h) / Real.cos (c / 2) := by
    apply div_nonneg
    · exact Real.cos_nonneg_of_mem_Icc ⟨by linarith [hc.1], by linarith [hc.2]⟩
    · exact (Real.cos_pos_of_mem_Ioo ⟨by linarith [hc.1], by linarith [hc.2]⟩).le
  have hd : 0 < u - π / 2 := by linarith
  have hslope : borPhi h u - borPhi h (π / 2) = -(1 / Real.sin c + Real.cos (c / 2 + h)
      / (Real.cos (c / 2) * Real.sin (c + h))) * (u - π / 2) := by
    rw [hcd, div_mul_cancel₀ _ hd.ne']
  nlinarith

/-- Right of `π/2`, in the window `u ≤ 2π/3`: `φ(u) ≤ φ(π/2) − (2 − 3h)(u − π/2)`. -/
theorem borPhi_le_window {h u : ℝ} (hh : 0 < h) (hh1 : h ≤ 1) (hu : π / 2 ≤ u)
    (hu2 : u ≤ 2 * π / 3) (h1 : u / 2 + h ≤ π / 2) :
    borPhi h u ≤ borPhi h (π / 2) - (2 - 3 * h) * (u - π / 2) := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le hu with he | hlt
  · rw [← he]; simp
  obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope (borPhi h)
    (fun x => -(1 / Real.sin x + Real.cos (x / 2 + h) / (Real.cos (x / 2) * Real.sin (x + h))))
    hlt
    (fun x hx => (hasDerivAt_borPhi (u := x) hh (by linarith [hx.1]) (by linarith [hx.2])).continuousAt.continuousWithinAt)
    (fun x hx => hasDerivAt_borPhi (u := x) hh (by linarith [hx.1]) (by linarith [hx.2]))
  have hge := neg_deriv_borPhi_ge (u := c) hh (by linarith [hc.1]) (by linarith [hc.2])
  have hcr := cos_ratio_ge (u := c) hh hh1 (by linarith [hc.1]) (by linarith [hc.2])
  have hd : 0 < u - π / 2 := by linarith
  have hslope : borPhi h u - borPhi h (π / 2) = -(1 / Real.sin c + Real.cos (c / 2 + h)
      / (Real.cos (c / 2) * Real.sin (c + h))) * (u - π / 2) := by
    rw [hcd, div_mul_cancel₀ _ hd.ne']
  nlinarith

/-- Left of `π/2`: `φ(u) ≥ φ(π/2) + (2 − 3h)(π/2 − u)` for `0 < u ≤ π/2`. -/
theorem borPhi_ge_left {h u : ℝ} (hh : 0 < h) (hh1 : h ≤ 1) (h0 : 0 < u) (hu : u ≤ π / 2)
    (h1 : π / 4 + h ≤ π / 2) :
    borPhi h (π / 2) + (2 - 3 * h) * (π / 2 - u) ≤ borPhi h u := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le hu with he | hlt
  · rw [he]; simp
  obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope (borPhi h)
    (fun x => -(1 / Real.sin x + Real.cos (x / 2 + h) / (Real.cos (x / 2) * Real.sin (x + h))))
    hlt
    (fun x hx => (hasDerivAt_borPhi (u := x) hh (by linarith [hx.1]) (by linarith [hx.2])).continuousAt.continuousWithinAt)
    (fun x hx => hasDerivAt_borPhi (u := x) hh (by linarith [hx.1]) (by linarith [hx.2]))
  have hge := neg_deriv_borPhi_ge (u := c) hh (by linarith [hc.1]) (by linarith [hc.2])
  have hcr := cos_ratio_ge (u := c) hh hh1 (by linarith [hc.1]) (by linarith [hc.2])
  have hd : 0 < π / 2 - u := by linarith
  have hslope : borPhi h (π / 2) - borPhi h u = -(1 / Real.sin c + Real.cos (c / 2 + h)
      / (Real.cos (c / 2) * Real.sin (c + h))) * (π / 2 - u) := by
    rw [hcd, div_mul_cancel₀ _ hd.ne']
  nlinarith

/-- `−φ′ ≤ 2/(1 − (τ+h)²/2)` where `|u − π/2| ≤ τ`. -/
theorem neg_deriv_borPhi_le {h u τ : ℝ} (hh : 0 < h) (h0 : 0 < u) (h1 : u / 2 + h ≤ π / 2)
    (hτu : |u - π / 2| ≤ τ) (hτ : (τ + h) ^ 2 < 2) :
    1 / Real.sin u + Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h))
      ≤ 2 / (1 - (τ + h) ^ 2 / 2) := by
  have hpi := Real.pi_pos
  have hc : 0 < Real.cos (u / 2) := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hD : 0 < 1 - (τ + h) ^ 2 / 2 := by linarith
  have hτ0 : 0 ≤ τ := le_trans (abs_nonneg _) hτu
  -- `sin v = cos(v − π/2) ≥ 1 − (v−π/2)²/2`
  have hsinlow : ∀ v : ℝ, |v - π / 2| ≤ τ + h → 1 - (τ + h) ^ 2 / 2 ≤ Real.sin v := by
    intro v hv
    have : Real.sin v = Real.cos (v - π / 2) := by
      rw [Real.cos_sub, Real.cos_pi_div_two, Real.sin_pi_div_two]; ring
    rw [this]
    have hc2 := Real.one_sub_sq_div_two_le_cos (x := v - π / 2)
    have : (v - π / 2) ^ 2 ≤ (τ + h) ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hv 2
    linarith
  have hs1 := hsinlow u (by linarith)
  have hs2 := hsinlow (u + h) (by
    calc |u + h - π / 2| = |(u - π / 2) + h| := by ring_nf
      _ ≤ |u - π / 2| + |h| := abs_add_le _ _
      _ ≤ τ + h := by rw [show |h| = h from abs_of_pos hh]; linarith)
  have hratio : Real.cos (u / 2 + h) ≤ Real.cos (u / 2) :=
    Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) (by linarith) (by linarith)
  have hch : 0 ≤ Real.cos (u / 2 + h) := Real.cos_nonneg_of_mem_Icc ⟨by linarith, h1⟩
  have hsu : 0 < Real.sin u := by linarith
  have hsuh : 0 < Real.sin (u + h) := by linarith
  have e1 : 1 / Real.sin u ≤ 1 / (1 - (τ + h) ^ 2 / 2) := one_div_le_one_div_of_le hD hs1
  have e2 : Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h))
      ≤ 1 / (1 - (τ + h) ^ 2 / 2) := by
    calc Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h))
        ≤ Real.cos (u / 2) / (Real.cos (u / 2) * Real.sin (u + h)) :=
          div_le_div_of_nonneg_right hratio (by positivity)
      _ = 1 / Real.sin (u + h) := by field_simp
      _ ≤ 1 / (1 - (τ + h) ^ 2 / 2) := one_div_le_one_div_of_le hD hs2
  have : 2 / (1 - (τ + h) ^ 2 / 2) = 1 / (1 - (τ + h) ^ 2 / 2) + 1 / (1 - (τ + h) ^ 2 / 2) := by
    ring
  linarith

/-- Two-sided Lipschitz bound of `φ` near `π/2`. -/
theorem abs_borPhi_sub_le {h u τ : ℝ} (hh : 0 < h) (hτu : |u - π / 2| ≤ τ)
    (hτ : (τ + h) ^ 2 < 2) (hτπ : τ + 2 * h ≤ π / 2) :
    |borPhi h u - borPhi h (π / 2)| ≤ 2 / (1 - (τ + h) ^ 2 / 2) * |u - π / 2| := by
  have hpi := Real.pi_pos
  have hτ0 : 0 ≤ τ := le_trans (abs_nonneg _) hτu
  have hab := abs_le.mp hτu
  -- every point between u and π/2 is in the window
  have hwin : ∀ x ∈ Set.uIcc u (π / 2), 0 < x ∧ x / 2 + h ≤ π / 2 ∧ |x - π / 2| ≤ τ := by
    intro x hx
    rw [Set.mem_uIcc] at hx
    rcases hx with ⟨a, b⟩ | ⟨a, b⟩
    · refine ⟨by linarith, by linarith, ?_⟩
      rw [abs_le]; constructor <;> linarith
    · refine ⟨by linarith, by linarith, ?_⟩
      rw [abs_le]; constructor <;> linarith
  have hder : ∀ x ∈ Set.uIcc u (π / 2), HasDerivAt (borPhi h)
      (-(1 / Real.sin x + Real.cos (x / 2 + h) / (Real.cos (x / 2) * Real.sin (x + h)))) x := by
    intro x hx
    obtain ⟨a, b, _⟩ := hwin x hx
    exact hasDerivAt_borPhi hh a (by linarith)
  have hbd : ∀ x ∈ Set.uIcc u (π / 2),
      ‖-(1 / Real.sin x + Real.cos (x / 2 + h) / (Real.cos (x / 2) * Real.sin (x + h)))‖
        ≤ 2 / (1 - (τ + h) ^ 2 / 2) := by
    intro x hx
    obtain ⟨a, b, c⟩ := hwin x hx
    have hup := neg_deriv_borPhi_le hh a b c hτ
    have hlo := neg_deriv_borPhi_ge hh a b
    have hcr : 0 ≤ Real.cos (x / 2 + h) / Real.cos (x / 2) := by
      apply div_nonneg
      · exact Real.cos_nonneg_of_mem_Icc ⟨by linarith, b⟩
      · exact (Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩).le
    rw [Real.norm_eq_abs, abs_neg, abs_of_nonneg (by linarith)]
    exact hup
  have := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun x hx => (hder x hx).hasDerivWithinAt) hbd (convex_uIcc u (π / 2))
    Set.left_mem_uIcc Set.right_mem_uIcc
  rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_sub_comm] at this
  rw [abs_sub_comm (u) (π / 2)]
  exact this

/-! ## Part 3 — Gaussian bounds around the peak `l₀ = ⌊(3N−1)/4⌋` -/

/-- The peak index `l₀ = ⌊(3N−1)/4⌋`. -/
def borPeak (N : ℕ) : ℕ := (3 * N - 1) / 4

/-- `u_{l₀+j} = π/2 + (2j + ε)h` with `ε = (4l₀ + 4 − 3N)/2 ∈ [0, 3/2]`. -/
theorem borU_peak_add {N j : ℕ} (hN : 4 ≤ N) :
    borU N (borPeak N + j)
      = π / 2 + (2 * (j : ℝ) + (4 * (borPeak N : ℝ) + 4 - 3 * N) / 2) * (π / N) := by
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  unfold borU
  have h1 : N ≤ 2 * (borPeak N + j) + 2 := by unfold borPeak; omega
  rw [Nat.cast_sub h1]
  push_cast
  field_simp
  ring

theorem borPeak_eps {N : ℕ} (hN : 4 ≤ N) :
    0 ≤ (4 * (borPeak N : ℝ) + 4 - 3 * N) / 2 ∧ (4 * (borPeak N : ℝ) + 4 - 3 * N) / 2 ≤ 3 / 2 := by
  unfold borPeak
  have a : 3 * N - 4 ≤ 4 * ((3 * N - 1) / 4) := by omega
  have b : 4 * ((3 * N - 1) / 4) ≤ 3 * N - 1 := by omega
  have a' : (3 * (N : ℝ)) - 4 ≤ 4 * (((3 * N - 1) / 4 : ℕ) : ℝ) := by
    have : ((3 * N - 4 : ℕ) : ℝ) ≤ ((4 * ((3 * N - 1) / 4) : ℕ) : ℝ) := by exact_mod_cast a
    rw [Nat.cast_sub (by omega)] at this; push_cast at this; linarith
  have b' : 4 * (((3 * N - 1) / 4 : ℕ) : ℝ) ≤ 3 * (N : ℝ) - 1 := by
    have : ((4 * ((3 * N - 1) / 4) : ℕ) : ℝ) ≤ ((3 * N - 1 : ℕ) : ℝ) := by exact_mod_cast b
    rw [Nat.cast_sub (by omega)] at this; push_cast at this; linarith
  constructor <;> linarith

/-- `u_{l₀−j} = π/2 + (ε − 2j)h` for `j ≤ l₀`. -/
theorem borU_peak_sub {N j : ℕ} (hN : 4 ≤ N) (hj : 2 * j + N ≤ 2 * borPeak N + 2) :
    borU N (borPeak N - j)
      = π / 2 + ((4 * (borPeak N : ℝ) + 4 - 3 * N) / 2 - 2 * (j : ℝ)) * (π / N) := by
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  unfold borU
  have h1 : N ≤ 2 * (borPeak N - j) + 2 := by omega
  rw [Nat.cast_sub h1, Nat.cast_add, Nat.cast_mul, Nat.cast_sub (by omega : j ≤ borPeak N)]
  push_cast
  field_simp
  ring

/-! ### Shorthand facts at the peak -/

theorem borPeak_ge {N : ℕ} (hN : 4 ≤ N) : N ≤ 2 * borPeak N := by unfold borPeak; omega
theorem borPeak_lt {N : ℕ} (hN : 4 ≤ N) : borPeak N + 1 < N := by unfold borPeak; omega

/-- `η_N = 1/cos h − 1 ≥ φ(π/2) ≥ 0`. -/
noncomputable def borEta (N : ℕ) : ℝ := 1 / Real.cos (π / N) - 1

theorem borH_bounds {N : ℕ} (hN : 4 ≤ N) : 0 < π / N ∧ π / N ≤ π / 4 ∧ π / N < 1 := by
  have hpi := Real.pi_pos
  have hpi4 := Real.pi_lt_four
  have hN4 : (4:ℝ) ≤ N := by exact_mod_cast hN
  have hNpos : (0:ℝ) < N := by linarith
  refine ⟨by positivity, div_le_div_of_nonneg_left hpi.le (by norm_num) hN4, ?_⟩
  rw [div_lt_one hNpos]; linarith

/-- **Right side, global curvature 1.** For `l₀ + m ≤ N − 1`:
`log T_{l₀+m} ≤ log T_{l₀} + 2ηm − 2h·m(m−1)`. -/
theorem log_borTerm_peak_add_le_global {N m : ℕ} (hN : 4 ≤ N) (hm : borPeak N + m + 1 ≤ N) :
    Real.log (borromeanTerm N (borPeak N + m))
      ≤ Real.log (borromeanTerm N (borPeak N)) + 2 * borEta N * m
        - 2 * (π / N) * ((m : ℝ) * ((m : ℝ) - 1)) := by
  obtain ⟨hh0, hh4, hh1⟩ := borH_bounds hN
  have hpi := Real.pi_pos
  induction m with
  | zero => simp
  | succ m ih =>
    have ih' := ih (by omega)
    have hstep := log_borromeanTerm_succ_sub (N := N) (l := borPeak N + m) (by omega)
      (by have := borPeak_ge hN; omega) (by omega)
    obtain ⟨he0, he1⟩ := borPeak_eps hN
    have hu := borU_peak_add (N := N) (j := m) hN
    have hu1 : π / 2 ≤ borU N (borPeak N + m) := by rw [hu]; nlinarith
    have hu2 : borU N (borPeak N + m) / 2 + π / N ≤ π / 2 := by
      unfold borU
      have hle : ((2 * (borPeak N + m) + 2 - N : ℕ) : ℝ) ≤ (N : ℝ) - 2 := by
        have h' : ((2 * (borPeak N + m) + 2 - N : ℕ) : ℝ) + 2 ≤ (N : ℝ) := by
          exact_mod_cast (by omega : 2 * (borPeak N + m) + 2 - N + 2 ≤ N)
        linarith
      have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
      have := mul_le_mul_of_nonneg_right hle hh0.le
      have e : ((N : ℝ) - 2) * (π / N) = π - 2 * (π / N) := by field_simp
      linarith
    have hφ := borPhi_le_global hh0 hu1 hu2
    obtain ⟨hη0, hη1⟩ := borPhi_pi_div_two_bounds hh0 hh1.le
    have hlin : borU N (borPeak N + m) - π / 2 ≥ 2 * (m : ℝ) * (π / N) := by
      rw [hu]; nlinarith
    rw [show borPeak N + (m + 1) = borPeak N + m + 1 by omega,
      show ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 by push_cast; ring]
    unfold borEta at ih' ⊢
    nlinarith [hstep, hφ, hη1, hlin, ih']

/-- **Right side, window curvature `2 − 3h`.** For `12m ≤ N`:
`log T_{l₀+m} ≤ log T_{l₀} + 2ηm − 2(2−3h)h·m(m−1)`. -/
theorem log_borTerm_peak_add_le_window {N m : ℕ} (hN : 12 ≤ N) (hm : 12 * m ≤ N) :
    Real.log (borromeanTerm N (borPeak N + m))
      ≤ Real.log (borromeanTerm N (borPeak N)) + 2 * borEta N * m
        - 2 * (2 - 3 * (π / N)) * (π / N) * ((m : ℝ) * ((m : ℝ) - 1)) := by
  obtain ⟨hh0, hh4, hh1⟩ := borH_bounds (by omega : 4 ≤ N)
  have hpi := Real.pi_pos
  have hpi4 := Real.pi_lt_four
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hκ : 0 ≤ 2 - 3 * (π / N) := by
    have : π / N ≤ π / 12 := div_le_div_of_nonneg_left hpi.le (by norm_num) (by exact_mod_cast hN)
    linarith
  induction m with
  | zero => simp
  | succ m ih =>
    have ih' := ih (by omega)
    have hstep := log_borromeanTerm_succ_sub (N := N) (l := borPeak N + m) (by omega)
      (by have := borPeak_ge (by omega : 4 ≤ N); omega) (by unfold borPeak; omega)
    obtain ⟨he0, he1⟩ := borPeak_eps (by omega : 4 ≤ N)
    have hu := borU_peak_add (N := N) (j := m) (by omega)
    have hu1 : π / 2 ≤ borU N (borPeak N + m) := by rw [hu]; nlinarith
    have hmN : (12 : ℝ) * ((m : ℝ) + 1) ≤ N := by exact_mod_cast hm
    have hmh : (2 * (m : ℝ) + 3 / 2) * (π / N) ≤ π / 6 := by
      have : (2 * (m : ℝ) + 3 / 2) * (π / N) ≤ ((N : ℝ) / 6) * (π / N) :=
        mul_le_mul_of_nonneg_right (by linarith) hh0.le
      have e : ((N : ℝ) / 6) * (π / N) = π / 6 := by field_simp
      linarith
    have hu2 : borU N (borPeak N + m) ≤ 2 * π / 3 := by rw [hu]; nlinarith
    have hu3 : borU N (borPeak N + m) / 2 + π / N ≤ π / 2 := by
      have : π / N ≤ π / 12 := div_le_div_of_nonneg_left hpi.le (by norm_num) (by exact_mod_cast hN)
      linarith
    have hφ := borPhi_le_window hh0 hh1.le hu1 hu2 hu3
    obtain ⟨hη0, hη1⟩ := borPhi_pi_div_two_bounds hh0 hh1.le
    have hlin : borU N (borPeak N + m) - π / 2 ≥ 2 * (m : ℝ) * (π / N) := by
      rw [hu]; nlinarith
    have hlin2 : (2 - 3 * (π / N)) * (borU N (borPeak N + m) - π / 2)
        ≥ (2 - 3 * (π / N)) * (2 * (m : ℝ) * (π / N)) := mul_le_mul_of_nonneg_left hlin hκ
    rw [show borPeak N + (m + 1) = borPeak N + m + 1 by omega,
      show ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 by push_cast; ring]
    unfold borEta at ih' ⊢
    nlinarith [hstep, hφ, hη1, hlin2, ih']

/-- **Left side.** For `l₀ − m ≥ ⌈N/2⌉` (i.e. `N ≤ 2(l₀−m)`... in range):
`log T_{l₀−m} ≤ log T_{l₀} − 2(2−3h)h·m(m−1)`. -/
theorem log_borTerm_peak_sub_le {N m : ℕ} (hN12 : 12 ≤ N) (hm : N ≤ 2 * (borPeak N - m) + 1)
    (hmp : m ≤ borPeak N) :
    Real.log (borromeanTerm N (borPeak N - m))
      ≤ Real.log (borromeanTerm N (borPeak N))
        - 2 * (2 - 3 * (π / N)) * (π / N) * ((m : ℝ) * ((m : ℝ) - 1)) := by
  have hN : 4 ≤ N := by omega
  obtain ⟨hh0, hh4, hh1⟩ := borH_bounds hN
  have hpi := Real.pi_pos
  have hpi4 := Real.pi_lt_four
  have hκ : 0 ≤ 2 - 3 * (π / N) := by
    have : π / N ≤ π / 12 := div_le_div_of_nonneg_left hpi.le (by norm_num) (by exact_mod_cast hN12)
    linarith
  induction m with
  | zero => simp
  | succ m ih =>
    have ih' := ih (by omega) (by omega)
    -- step from l = l₀ − (m+1) to l + 1 = l₀ − m
    have hstep := log_borromeanTerm_succ_sub (N := N) (l := borPeak N - (m + 1)) (by omega)
      (by omega) (by have := borPeak_lt hN; omega)
    rw [show borPeak N - (m + 1) + 1 = borPeak N - m by omega] at hstep
    obtain ⟨he0, he1⟩ := borPeak_eps hN
    have hu := borU_peak_sub (N := N) (j := m + 1) hN (by omega)
    push_cast at hu
    have hu0 : 0 < borU N (borPeak N - (m + 1)) := by
      unfold borU
      have : 1 ≤ 2 * (borPeak N - (m + 1)) + 2 - N := by omega
      have h' : (1:ℝ) ≤ ((2 * (borPeak N - (m + 1)) + 2 - N : ℕ) : ℝ) := by exact_mod_cast this
      have := mul_le_mul_of_nonneg_right h' hh0.le
      linarith
    have hu1 : borU N (borPeak N - (m + 1)) ≤ π / 2 := by rw [hu]; nlinarith
    have hφ := borPhi_ge_left hh0 hh1.le hu0 hu1 (by linarith)
    obtain ⟨hη0, hη1⟩ := borPhi_pi_div_two_bounds hh0 hh1.le
    have hlin : π / 2 - borU N (borPeak N - (m + 1)) ≥ 2 * (m : ℝ) * (π / N) := by
      rw [hu]; nlinarith
    have hlin2 : (2 - 3 * (π / N)) * (π / 2 - borU N (borPeak N - (m + 1)))
        ≥ (2 - 3 * (π / N)) * (2 * (m : ℝ) * (π / N)) := mul_le_mul_of_nonneg_left hlin hκ
    rw [show ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 by push_cast; ring]
    nlinarith [hstep, hφ, hη0, hlin2, ih']

/-- The lower-band rate `λ_τ = 2/(1 − (τ+h)²/2)`, `τ = 2(W+1)h`. -/
noncomputable def borLam (N W : ℕ) : ℝ :=
  2 / (1 - (2 * ((W : ℝ) + 1) * (π / N) + π / N) ^ 2 / 2)

/-- **Right side, lower.** For `m ≤ W`:
`log T_{l₀+m} ≥ log T_{l₀} − 2λh(m² + m)`. -/
theorem le_log_borTerm_peak_add {N m W : ℕ} (hN : 4 ≤ N) (hm : m ≤ W)
    (hW : borPeak N + W + 1 ≤ N)
    (hτ : (2 * ((W : ℝ) + 1) * (π / N) + π / N) ^ 2 < 2)
    (hτπ : 2 * ((W : ℝ) + 1) * (π / N) + 2 * (π / N) ≤ π / 2) :
    Real.log (borromeanTerm N (borPeak N)) - 2 * borLam N W * (π / N) * ((m : ℝ) ^ 2 + m)
      ≤ Real.log (borromeanTerm N (borPeak N + m)) := by
  obtain ⟨hh0, hh4, hh1⟩ := borH_bounds hN
  have hpi := Real.pi_pos
  have hlam : 0 ≤ borLam N W := by
    unfold borLam; apply div_nonneg (by norm_num); linarith
  induction m with
  | zero => simp
  | succ m ih =>
    have ih' := ih (by omega)
    have hstep := log_borromeanTerm_succ_sub (N := N) (l := borPeak N + m) (by omega)
      (by have := borPeak_ge hN; omega) (by omega)
    obtain ⟨he0, he1⟩ := borPeak_eps hN
    have hu := borU_peak_add (N := N) (j := m) hN
    have hmW : (m : ℝ) + 1 ≤ W := by exact_mod_cast hm
    have hd0 : 0 ≤ borU N (borPeak N + m) - π / 2 := by rw [hu]; nlinarith
    have hd1 : borU N (borPeak N + m) - π / 2 ≤ (2 * (m : ℝ) + 2) * (π / N) := by
      rw [hu]; nlinarith
    have hwin : |borU N (borPeak N + m) - π / 2| ≤ 2 * ((W : ℝ) + 1) * (π / N) := by
      rw [abs_of_nonneg hd0]; nlinarith
    have hφ := abs_borPhi_sub_le hh0 hwin hτ hτπ
    rw [abs_of_nonneg hd0] at hφ
    obtain ⟨hη0, hη1⟩ := borPhi_pi_div_two_bounds hh0 hh1.le
    have hφ' := (abs_le.mp hφ).1
    have hprod : borLam N W * (borU N (borPeak N + m) - π / 2)
        ≤ borLam N W * ((2 * (m : ℝ) + 2) * (π / N)) := mul_le_mul_of_nonneg_left hd1 hlam
    unfold borLam at hprod ih' ⊢
    rw [show borPeak N + (m + 1) = borPeak N + m + 1 by omega,
      show ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 by push_cast; ring]
    nlinarith [hstep, hφ', hη0, hprod, ih']

/-- **Left side, lower.** For `1 ≤ m ≤ W` in range:
`log T_{l₀−m} ≥ log T_{l₀} − 2ηm − 2λh(m² + m)`. -/
theorem le_log_borTerm_peak_sub {N m W : ℕ} (hN : 4 ≤ N) (hm : m ≤ W)
    (hW : N ≤ 2 * (borPeak N - W) + 1) (hWp : W ≤ borPeak N)
    (hτ : (2 * ((W : ℝ) + 1) * (π / N) + π / N) ^ 2 < 2)
    (hτπ : 2 * ((W : ℝ) + 1) * (π / N) + 2 * (π / N) ≤ π / 2) :
    Real.log (borromeanTerm N (borPeak N)) - 2 * borEta N * m
        - 2 * borLam N W * (π / N) * ((m : ℝ) ^ 2 + m)
      ≤ Real.log (borromeanTerm N (borPeak N - m)) := by
  obtain ⟨hh0, hh4, hh1⟩ := borH_bounds hN
  have hpi := Real.pi_pos
  have hlam : 0 ≤ borLam N W := by
    unfold borLam; apply div_nonneg (by norm_num); linarith
  induction m with
  | zero => simp
  | succ m ih =>
    have ih' := ih (by omega)
    have hstep := log_borromeanTerm_succ_sub (N := N) (l := borPeak N - (m + 1)) (by omega)
      (by omega) (by have := borPeak_lt hN; omega)
    rw [show borPeak N - (m + 1) + 1 = borPeak N - m by omega] at hstep
    obtain ⟨he0, he1⟩ := borPeak_eps hN
    have hu := borU_peak_sub (N := N) (j := m + 1) hN (by omega)
    push_cast at hu
    have hmW : (m : ℝ) + 1 ≤ W := by exact_mod_cast hm
    have hd0 : borU N (borPeak N - (m + 1)) - π / 2 ≤ 0 := by rw [hu]; nlinarith
    have hd1 : π / 2 - borU N (borPeak N - (m + 1)) ≤ (2 * (m : ℝ) + 2) * (π / N) := by
      rw [hu]; nlinarith
    have hwin : |borU N (borPeak N - (m + 1)) - π / 2| ≤ 2 * ((W : ℝ) + 1) * (π / N) := by
      rw [abs_of_nonpos hd0]; nlinarith
    have hφ := abs_borPhi_sub_le hh0 hwin hτ hτπ
    rw [abs_of_nonpos hd0] at hφ
    obtain ⟨hη0, hη1⟩ := borPhi_pi_div_two_bounds hh0 hh1.le
    have hφ' := (abs_le.mp hφ).2
    have hprod : borLam N W * (-(borU N (borPeak N - (m + 1)) - π / 2))
        ≤ borLam N W * ((2 * (m : ℝ) + 2) * (π / N)) :=
      mul_le_mul_of_nonneg_left (by linarith) hlam
    unfold borLam at hprod ih' hφ' ⊢
    unfold borEta at ih' ⊢
    rw [show ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 by push_cast; ring]
    nlinarith [hstep, hφ', hη1, hprod, ih']

/-! ## Part 4 — the band for `⟨B⟩_N` -/

/-- `Σ_{m<n} e^{−a·m(m−1)} ≤ 2 + ½√(π/a)`. -/
theorem sum_exp_neg_mul_mul_pred_le {a : ℝ} (ha : 0 < a) (n : ℕ) :
    ∑ m ∈ Finset.range n, Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1)))
      ≤ 2 + Real.sqrt (π / a) / 2 := by
  have hmono : ∑ m ∈ Finset.range n, Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1)))
      ≤ ∑ m ∈ Finset.range (2 + n), Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
      (fun _ _ _ => (Real.exp_pos _).le)
  rw [Finset.sum_range_add] at hmono
  have h2 : ∑ m ∈ Finset.range 2, Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) = 2 := by
    simp [Finset.sum_range_succ]; norm_num
  have hshift : ∑ x ∈ Finset.range n,
        Real.exp (-a * (((2 + x : ℕ) : ℝ) * (((2 + x : ℕ) : ℝ) - 1)))
      ≤ ∑ x ∈ Finset.range n, Real.exp (-a * ((x : ℝ) + 1) ^ 2) := by
    refine Finset.sum_le_sum fun x _ => Real.exp_le_exp.mpr ?_
    push_cast
    have hx : (0:ℝ) ≤ x := by positivity
    nlinarith
  have hG := QOU.MathlibExt.sum_exp_neg_mul_succ_sq_le ha n
  linarith

/-- **The split at the peak.**  `⟨B⟩_N = Σ_{x<A} T_{l₀−(x+1)} + Σ_{m<N−l₀} T_{l₀+m}`,
`A = l₀ − ⌊N/2⌋`. -/
theorem borromeanKashaev_split {N : ℕ} (hN : 4 ≤ N) :
    borromeanKashaev N
      = ∑ x ∈ Finset.range (borPeak N - N / 2), borromeanTerm N (borPeak N - (x + 1))
        + ∑ m ∈ Finset.range (N - borPeak N), borromeanTerm N (borPeak N + m) := by
  have hge := borPeak_ge hN
  have hlt := borPeak_lt hN
  unfold borromeanKashaev
  rw [show Finset.Icc (N / 2) (N - 1) = Finset.Ico (N / 2) N by
    ext j; simp only [Finset.mem_Icc, Finset.mem_Ico]; omega, Finset.sum_Ico_eq_sum_range,
    show N - N / 2 = (borPeak N - N / 2) + (N - borPeak N) by omega, Finset.sum_range_add]
  congr 1
  · rw [← Finset.sum_range_reflect]
    refine Finset.sum_congr rfl fun x hx => ?_
    have := Finset.mem_range.mp hx
    congr 1; omega
  · refine Finset.sum_congr rfl fun x _ => ?_
    congr 1; omega

/-- The window width `W′ = ⌊N/12⌋` where the curvature is at least `2 − 3h`. -/
def borWin (N : ℕ) : ℕ := N / 12

/-- The upper Gaussian rate `a_N = 2(2 − 3h)h`. -/
noncomputable def borUpRate (N : ℕ) : ℝ := 2 * (2 - 3 * (π / N)) * (π / N)

/-- The upper factor `U_N = e^{2ηN}·(4 + √(π/a_N) + N e^{−2hW′(W′+1)})`. -/
noncomputable def borUpper (N : ℕ) : ℝ :=
  Real.exp (2 * borEta N * N)
    * (4 + Real.sqrt (π / borUpRate N)
       + N * Real.exp (-(2 * (π / N)) * ((borWin N : ℝ) * ((borWin N : ℝ) + 1))))

set_option maxHeartbeats 1000000 in
/-- **Upper band.**  For `N ≥ 48`: `⟨B⟩_N ≤ T_{l₀}·U_N`. -/
theorem borromeanKashaev_le_peak_mul {N : ℕ} (hN : 48 ≤ N) :
    borromeanKashaev N ≤ borromeanTerm N (borPeak N) * borUpper N := by
  have hN4 : 4 ≤ N := by omega
  obtain ⟨hh0, hh4, hh1⟩ := borH_bounds hN4
  have hpi := Real.pi_pos
  have hge := borPeak_ge hN4
  have hlt := borPeak_lt hN4
  set T0 := borromeanTerm N (borPeak N) with hT0
  have hT0 : 0 < T0 := borromeanTerm_pos (by omega) (by omega) (by omega)
  have hh12 : π / N ≤ π / 48 := div_le_div_of_nonneg_left hpi.le (by norm_num) (by exact_mod_cast hN)
  set a := borUpRate N with ha
  have hpi4 := Real.pi_lt_four
  have ha0 : 0 < a := by rw [ha]; unfold borUpRate; apply mul_pos _ hh0; nlinarith
  obtain ⟨hη0, _⟩ := borPhi_pi_div_two_bounds hh0 hh1.le
  have hη : 0 ≤ borEta N := by
    have := borPhi_pi_div_two_bounds hh0 hh1.le; unfold borEta; linarith [this.1, this.2]
  set E := Real.exp (2 * borEta N * N) with hE
  have hE1 : 1 ≤ E := by rw [hE]; apply Real.one_le_exp; positivity
  set c := Real.exp (-(2 * (π / N)) * ((borWin N : ℝ) * ((borWin N : ℝ) + 1))) with hc
  have hc0 : 0 ≤ c := (Real.exp_pos _).le
  -- right terms
  have hright : ∀ m ∈ Finset.range (N - borPeak N), borromeanTerm N (borPeak N + m)
      ≤ T0 * E * (Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) + c) := by
    intro m hm
    have hm' := Finset.mem_range.mp hm
    have hpos : 0 < borromeanTerm N (borPeak N + m) :=
      borromeanTerm_pos (by omega) (by omega) (by omega)
    have hmN : (m : ℝ) ≤ N := by exact_mod_cast (by omega : m ≤ N)
    have hηm : 2 * borEta N * m ≤ 2 * borEta N * N := by nlinarith
    rcases le_or_gt (12 * m) N with hw | hw
    · have hl := log_borTerm_peak_add_le_window (by omega : 12 ≤ N) hw
      have : borromeanTerm N (borPeak N + m) ≤ T0 * E * Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) := by
        rw [← Real.exp_log hpos, ← Real.exp_log hT0, hE, ← Real.exp_add, ← Real.exp_add]
        apply Real.exp_le_exp.mpr
        rw [ha]; unfold borUpRate; linarith
      nlinarith [mul_nonneg (mul_nonneg hT0.le (by linarith : (0:ℝ) ≤ E)) hc0]
    · have hl := log_borTerm_peak_add_le_global hN4 (m := m) (by omega)
      have hW1 : (borWin N : ℝ) + 1 ≤ m := by
        have : borWin N + 1 ≤ m := by unfold borWin; omega
        exact_mod_cast this
      have hW0 : (0:ℝ) ≤ borWin N := by positivity
      have hmm : (borWin N : ℝ) * ((borWin N : ℝ) + 1) ≤ (m : ℝ) * ((m : ℝ) - 1) := by nlinarith
      have : borromeanTerm N (borPeak N + m) ≤ T0 * E * c := by
        rw [← Real.exp_log hpos, ← Real.exp_log hT0, hE, hc, ← Real.exp_add, ← Real.exp_add]
        apply Real.exp_le_exp.mpr
        nlinarith
      nlinarith [mul_nonneg (mul_nonneg hT0.le (by linarith : (0:ℝ) ≤ E)) (Real.exp_pos (-a * ((m : ℝ) * ((m : ℝ) - 1)))).le]
  -- left terms
  have hleft : ∀ x ∈ Finset.range (borPeak N - N / 2), borromeanTerm N (borPeak N - (x + 1))
      ≤ T0 * Real.exp (-a * ((((x + 1 : ℕ) : ℝ)) * (((x + 1 : ℕ) : ℝ) - 1))) := by
    intro x hx
    have hx' := Finset.mem_range.mp hx
    have hpos : 0 < borromeanTerm N (borPeak N - (x + 1)) :=
      borromeanTerm_pos (by omega) (by omega) (by omega)
    have hl := log_borTerm_peak_sub_le (N := N) (m := x + 1) (by omega) (by omega) (by omega)
    rw [← Real.exp_log hpos, ← Real.exp_log hT0, ← Real.exp_add]
    apply Real.exp_le_exp.mpr
    rw [ha]; unfold borUpRate; linarith
  have hsumR : ∑ m ∈ Finset.range (N - borPeak N), borromeanTerm N (borPeak N + m)
      ≤ T0 * E * (2 + Real.sqrt (π / a) / 2 + N * c) := by
    calc _ ≤ ∑ m ∈ Finset.range (N - borPeak N),
            T0 * E * (Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) + c) := Finset.sum_le_sum hright
      _ = T0 * E * (∑ m ∈ Finset.range (N - borPeak N), Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1)))
            + ((N - borPeak N : ℕ) : ℝ) * c) := by
          rw [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_const, Finset.card_range,
            nsmul_eq_mul]
      _ ≤ T0 * E * (2 + Real.sqrt (π / a) / 2 + N * c) := by
          apply mul_le_mul_of_nonneg_left _ (mul_nonneg hT0.le (by linarith))
          have h1 := sum_exp_neg_mul_mul_pred_le ha0 (N - borPeak N)
          have h2 : ((N - borPeak N : ℕ) : ℝ) ≤ N := by exact_mod_cast (by omega : N - borPeak N ≤ N)
          nlinarith
  have hsumL : ∑ x ∈ Finset.range (borPeak N - N / 2), borromeanTerm N (borPeak N - (x + 1))
      ≤ T0 * (2 + Real.sqrt (π / a) / 2) := by
    calc _ ≤ ∑ x ∈ Finset.range (borPeak N - N / 2),
            T0 * Real.exp (-a * ((((x + 1 : ℕ) : ℝ)) * (((x + 1 : ℕ) : ℝ) - 1))) :=
          Finset.sum_le_sum hleft
      _ = T0 * ∑ x ∈ Finset.range (borPeak N - N / 2),
            Real.exp (-a * ((((x + 1 : ℕ) : ℝ)) * (((x + 1 : ℕ) : ℝ) - 1))) := by
          rw [Finset.mul_sum]
      _ ≤ T0 * (2 + Real.sqrt (π / a) / 2) := by
          apply mul_le_mul_of_nonneg_left _ hT0.le
          have h1 := sum_exp_neg_mul_mul_pred_le ha0 (borPeak N - N / 2 + 1)
          rw [Finset.sum_range_succ'] at h1
          have h0 : (0:ℝ) ≤ Real.exp (-a * (((0 : ℕ) : ℝ) * (((0 : ℕ) : ℝ) - 1))) :=
            (Real.exp_pos _).le
          exact le_trans (le_add_of_nonneg_right h0) h1
  rw [borromeanKashaev_split hN4]
  unfold borUpper
  rw [← hE, ← hc, ← ha]
  have hs0 : 0 ≤ Real.sqrt (π / a) := Real.sqrt_nonneg _
  have hNc : 0 ≤ (N : ℝ) * c := by positivity
  have key : T0 * (2 + Real.sqrt (π / a) / 2) ≤ T0 * E * (2 + Real.sqrt (π / a) / 2) := by
    have := mul_le_mul_of_nonneg_left hE1 (by positivity : (0:ℝ) ≤ T0 * (2 + Real.sqrt (π / a) / 2))
    nlinarith
  linarith [hsumR, hsumL, key]

/-- The lower Gaussian rate `b_W = 2λ_W h`. -/
noncomputable def borLowRate (N W : ℕ) : ℝ := 2 * borLam N W * (π / N)

/-- The lower factor `L_W = e^{−2ηW}(√(π/b_W) − 2T_W − 3)`,
`T_W = e^{−b(W+2)²}/(b(W+2))`. -/
noncomputable def borLower (N W : ℕ) : ℝ :=
  Real.exp (-(2 * borEta N * W))
    * (Real.sqrt (π / borLowRate N W)
       - 2 * (Real.exp (-borLowRate N W * ((W : ℝ) + 2) ^ 2)
              / (borLowRate N W * ((W : ℝ) + 2))) - 3)

set_option maxHeartbeats 1000000 in
/-- **Lower band.**  For a window `W` with `l₀ + W + 1 ≤ N`, `N ≤ 2(l₀ − W) + 1`
and `τ = 2(W+1)h` small: `T_{l₀}·L_W ≤ ⟨B⟩_N`. -/
theorem peak_mul_le_borromeanKashaev {N W : ℕ} (hN : 4 ≤ N) (hWr : borPeak N + W + 1 ≤ N)
    (hWl : N ≤ 2 * (borPeak N - W) + 1) (hWp : W ≤ borPeak N)
    (hτ : (2 * ((W : ℝ) + 1) * (π / N) + π / N) ^ 2 < 2)
    (hτπ : 2 * ((W : ℝ) + 1) * (π / N) + 2 * (π / N) ≤ π / 2) :
    borromeanTerm N (borPeak N) * borLower N W ≤ borromeanKashaev N := by
  obtain ⟨hh0, hh4, hh1⟩ := borH_bounds hN
  have hpi := Real.pi_pos
  have hge := borPeak_ge hN
  have hlt := borPeak_lt hN
  set T0 := borromeanTerm N (borPeak N) with hT0
  have hT0 : 0 < T0 := borromeanTerm_pos (by omega) (by omega) (by omega)
  have hlam : 0 < borLam N W := by unfold borLam; apply div_pos (by norm_num); linarith
  set b := borLowRate N W with hb
  have hb0 : 0 < b := by rw [hb]; unfold borLowRate; positivity
  have hη : 0 ≤ borEta N := by
    have := borPhi_pi_div_two_bounds hh0 hh1.le; unfold borEta; linarith [this.1, this.2]
  set D := Real.exp (-(2 * borEta N * W)) with hD
  have hD0 : 0 < D := Real.exp_pos _
  have hD1 : D ≤ 1 := by rw [hD]; apply Real.exp_le_one_iff.mpr; nlinarith [(Nat.cast_nonneg W : (0:ℝ) ≤ W)]
  set S := ∑ k ∈ Finset.range (W + 2), Real.exp (-b * (k : ℝ) ^ 2) with hS
  -- right window
  have hR : T0 * (S - 1) ≤ ∑ m ∈ Finset.range (N - borPeak N), borromeanTerm N (borPeak N + m) := by
    have hsub : ∑ m ∈ Finset.range (W + 1), borromeanTerm N (borPeak N + m)
        ≤ ∑ m ∈ Finset.range (N - borPeak N), borromeanTerm N (borPeak N + m) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
        (fun m hm _ => (borromeanTerm_pos (by omega) (by have := Finset.mem_range.mp hm; omega)
          (by have := Finset.mem_range.mp hm; omega)).le)
    have hterm : ∀ m ∈ Finset.range (W + 1),
        T0 * Real.exp (-b * (((m + 1 : ℕ) : ℝ)) ^ 2) ≤ borromeanTerm N (borPeak N + m) := by
      intro m hm
      have hm' := Finset.mem_range.mp hm
      have hpos : 0 < borromeanTerm N (borPeak N + m) :=
        borromeanTerm_pos (by omega) (by omega) (by omega)
      have hl := le_log_borTerm_peak_add (N := N) (m := m) (W := W) hN (by omega) hWr hτ hτπ
      rw [← Real.exp_log hpos, ← Real.exp_log hT0, ← Real.exp_add]
      apply Real.exp_le_exp.mpr
      have hm0 : (0:ℝ) ≤ m := by positivity
      have : b * (((m + 1 : ℕ) : ℝ)) ^ 2 ≥ 2 * borLam N W * (π / N) * ((m : ℝ) ^ 2 + m) := by
        rw [hb]; unfold borLowRate; push_cast
        have := mul_pos hlam hh0
        nlinarith
      linarith
    have hS' : S - 1 = ∑ m ∈ Finset.range (W + 1), Real.exp (-b * (((m + 1 : ℕ) : ℝ)) ^ 2) := by
      rw [hS, Finset.sum_range_succ']; simp
    calc T0 * (S - 1) = ∑ m ∈ Finset.range (W + 1), T0 * Real.exp (-b * (((m + 1 : ℕ) : ℝ)) ^ 2) := by
          rw [hS', Finset.mul_sum]
      _ ≤ _ := Finset.sum_le_sum hterm
      _ ≤ _ := hsub
  -- left window
  have hL : T0 * D * (S - 2) ≤ ∑ x ∈ Finset.range (borPeak N - N / 2),
      borromeanTerm N (borPeak N - (x + 1)) := by
    have hsub : ∑ x ∈ Finset.range W, borromeanTerm N (borPeak N - (x + 1))
        ≤ ∑ x ∈ Finset.range (borPeak N - N / 2), borromeanTerm N (borPeak N - (x + 1)) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
        (fun x hx _ => (borromeanTerm_pos (by omega) (by have := Finset.mem_range.mp hx; omega)
          (by have := Finset.mem_range.mp hx; omega)).le)
    have hterm : ∀ x ∈ Finset.range W,
        T0 * D * Real.exp (-b * (((x + 2 : ℕ) : ℝ)) ^ 2) ≤ borromeanTerm N (borPeak N - (x + 1)) := by
      intro x hx
      have hx' := Finset.mem_range.mp hx
      have hpos : 0 < borromeanTerm N (borPeak N - (x + 1)) :=
        borromeanTerm_pos (by omega) (by omega) (by omega)
      have hl := le_log_borTerm_peak_sub (N := N) (m := x + 1) (W := W) hN (by omega) hWl hWp hτ hτπ
      rw [← Real.exp_log hpos, ← Real.exp_log hT0, hD, ← Real.exp_add, ← Real.exp_add]
      apply Real.exp_le_exp.mpr
      have hxW : ((x + 1 : ℕ) : ℝ) ≤ W := by exact_mod_cast hx'
      have hηW : 2 * borEta N * ((x + 1 : ℕ) : ℝ) ≤ 2 * borEta N * W := by nlinarith
      have : b * (((x + 2 : ℕ) : ℝ)) ^ 2
          ≥ 2 * borLam N W * (π / N) * ((((x + 1 : ℕ) : ℝ)) ^ 2 + ((x + 1 : ℕ) : ℝ)) := by
        rw [hb]; unfold borLowRate; push_cast
        have := mul_pos hlam hh0
        have hx0 : (0:ℝ) ≤ x := by positivity
        nlinarith
      linarith
    have hS2 : S - 2 ≤ ∑ x ∈ Finset.range W, Real.exp (-b * (((x + 2 : ℕ) : ℝ)) ^ 2) := by
      rw [hS, Finset.sum_range_succ', Finset.sum_range_succ']
      have e1 : Real.exp (-b * ((0 : ℕ) : ℝ) ^ 2) = 1 := by norm_num
      have e2 : Real.exp (-b * (((0 + 1 : ℕ) : ℝ)) ^ 2) ≤ 1 := by
        apply Real.exp_le_one_iff.mpr; push_cast; nlinarith
      have e3 : ∑ x ∈ Finset.range W, Real.exp (-b * (((x + 1 + 1 : ℕ) : ℝ)) ^ 2)
          = ∑ x ∈ Finset.range W, Real.exp (-b * (((x + 2 : ℕ) : ℝ)) ^ 2) :=
        Finset.sum_congr rfl fun x _ => by rw [show x + 1 + 1 = x + 2 by ring]
      linarith
    have hTD : 0 ≤ T0 * D := by positivity
    calc T0 * D * (S - 2)
        ≤ T0 * D * ∑ x ∈ Finset.range W, Real.exp (-b * (((x + 2 : ℕ) : ℝ)) ^ 2) :=
          mul_le_mul_of_nonneg_left hS2 hTD
      _ = ∑ x ∈ Finset.range W, T0 * D * Real.exp (-b * (((x + 2 : ℕ) : ℝ)) ^ 2) := by
          rw [Finset.mul_sum]
      _ ≤ _ := Finset.sum_le_sum hterm
      _ ≤ _ := hsub
  have hG := QOU.MathlibExt.half_sqrt_sub_tail_le_sum_exp_neg_mul_sq hb0 (W + 1)
  push_cast at hG
  rw [show ((W : ℝ) + 1 + 1) = (W : ℝ) + 2 by ring] at hG
  have hS1 : 1 ≤ S := by
    rw [hS, Finset.sum_range_succ']
    have e0 : Real.exp (-b * ((0 : ℕ) : ℝ) ^ 2) = 1 := by norm_num
    have := Finset.sum_nonneg (s := Finset.range (W + 1))
      (f := fun i => Real.exp (-b * (((i + 1 : ℕ) : ℝ)) ^ 2)) fun _ _ => (Real.exp_pos _).le
    linarith
  rw [borromeanKashaev_split hN]
  unfold borLower
  rw [← hD, ← hb]
  have hR' : T0 * D * (S - 1) ≤ T0 * (S - 1) := by
    have := mul_le_mul_of_nonneg_left hD1 (by nlinarith : (0:ℝ) ≤ T0 * (S - 1)); nlinarith
  have hTD : 0 ≤ T0 * D := by positivity
  have hG2 : T0 * D * (Real.sqrt (π / b) - 2 * (Real.exp (-b * ((W : ℝ) + 2) ^ 2)
      / (b * ((W : ℝ) + 2))) - 3) ≤ T0 * D * (2 * S - 3) :=
    mul_le_mul_of_nonneg_left (by linarith) hTD
  have e : T0 * D * (2 * S - 3) = T0 * D * (S - 1) + T0 * D * (S - 2) := by ring
  have e2 : T0 * (D * (Real.sqrt (π / b) - 2 * (Real.exp (-b * ((W : ℝ) + 2) ^ 2)
      / (b * ((W : ℝ) + 2))) - 3)) = T0 * D * (Real.sqrt (π / b) - 2 * (Real.exp (-b * ((W : ℝ) + 2) ^ 2)
      / (b * ((W : ℝ) + 2))) - 3) := by ring
  rw [e2]
  linarith [hR, hL, hR', hG2, e]

/-! ## Part 5 — the peak value -/

theorem Lob_pi_div_two' : Lob (π / 2) = 0 := by
  unfold Lob; rw [show 2 * (π / 2) = π by ring, Cl_2_pi]; norm_num

/-- The peak angles `θ₀ = l₀π/N` and `θᵢ = i₀π/N`, `i₀ = 2l₀+1−N`. -/
noncomputable def borTheta (N : ℕ) : ℝ := ((borPeak N : ℕ) : ℝ) * π / N
noncomputable def borThetaI (N : ℕ) : ℝ := ((2 * borPeak N + 1 - N : ℕ) : ℝ) * π / N

/-- **The centre** `c_N`: the explicit `O(1/N)` part of `log T_{l₀}` beyond
`4NG/π + log N − log 2`. -/
noncomputable def borCentre (N : ℕ) : ℝ :=
  4 * Real.log (2 * N * Real.sin (borTheta N)) - Real.log (2 * N * Real.sin (borThetaI N))
    + (π / (6 * N)) * (4 * (Real.cos (borTheta N) / Real.sin (borTheta N))
        - Real.cos (borThetaI N) / Real.sin (borThetaI N))
    - 2 * (2 * N / π) * (borTheta N - 3 * π / 4) ^ 2
    - 3 * Real.log N - Real.log 2

/-- **The peak error** `e_N`, `O(1/N²)`. -/
noncomputable def borPeakErr (N : ℕ) : ℝ :=
  4 * kashaevTermErr N (borPeak N) + kashaevTermErr N (2 * borPeak N + 1 - N)
    + (2 * N / π) * (4 * (4 * |borTheta N - 3 * π / 4| ^ 3 / 6)
        + 4 * |borThetaI N - π / 2| ^ 3 / 6)

/-- Offsets: `θ₀ − 3π/4 ∈ [−h, −h/4]` and `θᵢ − π/2 = 2(θ₀ − 3π/4) + h`. -/
theorem borTheta_offsets {N : ℕ} (hN : 4 ≤ N) :
    -(π / N) ≤ borTheta N - 3 * π / 4 ∧ borTheta N - 3 * π / 4 ≤ -(π / N) / 4
      ∧ borThetaI N - π / 2 = 2 * (borTheta N - 3 * π / 4) + π / N := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  obtain ⟨he0, he1⟩ := borPeak_eps hN
  have hge := borPeak_ge hN
  have e1 : borTheta N - 3 * π / 4 = ((4 * (borPeak N : ℝ) - 3 * N) / 4) * (π / N) := by
    unfold borTheta; field_simp
  have e2 : borThetaI N - π / 2 = (2 * (borPeak N : ℝ) + 1 - 3 * N / 2) * (π / N) := by
    unfold borThetaI; rw [Nat.cast_sub (by omega)]; push_cast; field_simp; ring
  have hh : 0 < π / N := by positivity
  refine ⟨?_, ?_, ?_⟩
  · rw [e1]; nlinarith
  · rw [e1]; nlinarith
  · rw [e1, e2]; ring

set_option maxHeartbeats 1000000 in
/-- **The peak value.**  For `N ≥ 12`,
`|log T_{l₀} − (4NG/π + log N − log 2 + c_N)| ≤ e_N`. -/
theorem abs_log_borromeanPeak_sub_le {N : ℕ} (hN : 12 ≤ N) :
    |Real.log (borromeanTerm N (borPeak N))
        - (4 * N * Cl_2 (π / 2) / π + Real.log N - Real.log 2 + borCentre N)|
      ≤ borPeakErr N := by
  have hN4 : 4 ≤ N := by omega
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hge := borPeak_ge hN4
  have hlt := borPeak_lt hN4
  have hh12 : π / N ≤ π / 12 :=
    div_le_div_of_nonneg_left hpi.le (by norm_num) (by exact_mod_cast hN)
  have hh : 0 < π / N := by positivity
  obtain ⟨o1, o2, o3⟩ := borTheta_offsets hN4
  have heq := log_borromeanTerm_eq_kashaev (N := N) (l := borPeak N) (by omega) (by omega)
    (by omega)
  have hp1 := log_kashaevProd_asymptotic (N := N) (k := borPeak N) (by omega) (by omega) hN4
  have hp2 := log_kashaevProd_asymptotic (N := N) (k := 2 * borPeak N + 1 - N)
    (by omega) (by omega) hN4
  have hθ : ((borPeak N : ℕ) : ℝ) * π / N = borTheta N := rfl
  have hθi : ((2 * borPeak N + 1 - N : ℕ) : ℝ) * π / N = borThetaI N := rfl
  rw [hθ] at hp1
  rw [hθi] at hp2
  set θ := borTheta N with hθdef
  set θi := borThetaI N with hθidef
  have hb1 : 3 * π / 4 - π / N ≤ θ := by linarith
  have hb2 : θ ≤ 3 * π / 4 := by linarith
  have hb3 : π / 2 - π / N ≤ θi := by linarith
  have hb4 : θi ≤ π / 2 + π / N / 2 := by linarith
  -- Taylor of Λ at 3π/4 and π/2
  have hT1 := abs_Lob_taylor_two (θ := θ) (θ₀ := 3 * π / 4) (M := 4)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> constructor <;> linarith)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      apply one_div_sin_sq_le_four <;> rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> linarith)
  have hT2 := abs_Lob_taylor_two (θ := θi) (θ₀ := π / 2) (M := 4)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> constructor <;> linarith)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      apply one_div_sin_sq_le_four <;> rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> linarith)
  rw [Lob_three_pi_div_four, sin_three_pi_div_four, cos_three_pi_div_four,
    log_two_mul_sqrt_two_div_two] at hT1
  have hs2 : Real.sqrt 2 / 2 ≠ 0 := by positivity
  rw [neg_div (Real.sqrt 2 / 2) (Real.sqrt 2 / 2), div_self hs2] at hT1
  rw [Lob_pi_div_two', Real.sin_pi_div_two, Real.cos_pi_div_two, mul_one, zero_div] at hT2
  set e := θ - 3 * π / 4 with he
  set ei := θi - π / 2 with hei
  set X := 2 * (N : ℝ) / π with hX
  have hX0 : 0 < X := by positivity
  set R1 := Lob θ - (-Cl_2 (π / 2) / 2 - Real.log 2 / 2 * e - -1 * (e ^ 2 / 2)) with hR1
  set R2 := Lob θi - (0 - Real.log 2 * ei - 0 * (ei ^ 2 / 2)) with hR2
  have hXe : X * (Real.log 2 * (2 * e - ei)) = -(2 * Real.log 2) := by
    rw [o3, hX]; field_simp; ring
  set L1 := Real.log (kashaevProd N (borPeak N))
  set L2 := Real.log (kashaevProd N (2 * borPeak N + 1 - N))
  set m1 := -(2 * (N : ℝ) / π) * Lob θ + Real.log (2 * N * Real.sin θ)
      + (π / (6 * N)) * (Real.cos θ / Real.sin θ) with hm1
  set m2 := -(2 * (N : ℝ) / π) * Lob θi + Real.log (2 * N * Real.sin θi)
      + (π / (6 * N)) * (Real.cos θi / Real.sin θi) with hm2
  have key : Real.log (borromeanTerm N (borPeak N))
        - (4 * N * Cl_2 (π / 2) / π + Real.log N - Real.log 2 + borCentre N)
      = 4 * (L1 - m1) - (L2 - m2) - 4 * X * R1 + X * R2 := by
    rw [heq]
    unfold borCentre
    rw [← hθdef, ← hθidef, ← he]
    rw [hm1, hm2, hR1, hR2, ← hX]
    have hXG : 4 * (N : ℝ) * Cl_2 (π / 2) / π = 2 * X * Cl_2 (π / 2) := by rw [hX]; ring
    rw [hXG]
    linear_combination hXe
  have hR : |-4 * X * R1 + X * R2| ≤ X * (4 * (4 * |e| ^ 3 / 6) + 4 * |ei| ^ 3 / 6) := by
    calc |-4 * X * R1 + X * R2| ≤ |-4 * X * R1| + |X * R2| := abs_add_le _ _
      _ = X * (4 * |R1|) + X * |R2| := by
          rw [abs_mul, abs_mul, abs_mul, abs_of_pos hX0]; norm_num; ring
      _ ≤ X * (4 * (4 * |e| ^ 3 / 6)) + X * (4 * |ei| ^ 3 / 6) := by
          gcongr
      _ = _ := by ring
  unfold borPeakErr kashaevTermErr
  rw [← hθdef, ← hθidef, ← he, ← hei, ← hX, hθ, hθi]
  rw [key]
  have hp1' := abs_le.mp hp1
  have hp2' := abs_le.mp hp2
  have hR' := abs_le.mp hR
  rw [abs_le]
  constructor <;> linarith [hp1'.1, hp1'.2, hp2'.1, hp2'.2, hR'.1, hR'.2]

/-! ## Part 6 — the sharp band and the `8G` cut -/

/-- **The sharp Borromean band.**  For `N ≥ 48` and a lower window `W` as in
`peak_mul_le_borromeanKashaev` with `L_W > 0`,

    c_N − e_N + log(L_W/(√N/2)) ≤ log⟨B⟩_N − 4NG/π − (3/2) log N + 2 log 2
                                 ≤ c_N + e_N + log(U_N/(√N/2)).

`c_N, e_N → 0` and both Gaussian widths are `(√N/2)(1 + O(N^{−1/2}))`. -/
theorem borromeanKashaev_band {N W : ℕ} (hN : 48 ≤ N) (hWr : borPeak N + W + 1 ≤ N)
    (hWl : N ≤ 2 * (borPeak N - W) + 1) (hWp : W ≤ borPeak N)
    (hτ : (2 * ((W : ℝ) + 1) * (π / N) + π / N) ^ 2 < 2)
    (hτπ : 2 * ((W : ℝ) + 1) * (π / N) + 2 * (π / N) ≤ π / 2)
    (hlow : 0 < borLower N W) :
    borCentre N - borPeakErr N + Real.log (borLower N W / (Real.sqrt N / 2))
      ≤ Real.log (borromeanKashaev N) - 4 * N * Cl_2 (π / 2) / π
          - 3 / 2 * Real.log N + 2 * Real.log 2
    ∧ Real.log (borromeanKashaev N) - 4 * N * Cl_2 (π / 2) / π
          - 3 / 2 * Real.log N + 2 * Real.log 2
      ≤ borCentre N + borPeakErr N + Real.log (borUpper N / (Real.sqrt N / 2)) := by
  have hN4 : 4 ≤ N := by omega
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  set T0 := borromeanTerm N (borPeak N) with hT0
  have hT0pos : 0 < T0 := borromeanTerm_pos (by omega) (by have := borPeak_lt hN4; omega)
    (by have := borPeak_lt hN4; omega)
  have hpk := abs_le.mp (abs_log_borromeanPeak_sub_le (N := N) (by omega))
  rw [← hT0] at hpk
  have hup := borromeanKashaev_le_peak_mul hN
  have hlo := peak_mul_le_borromeanKashaev hN4 hWr hWl hWp hτ hτπ
  have hU0 : 0 < borUpper N := by unfold borUpper; positivity
  have hB0 : 0 < borromeanKashaev N := borromeanKashaev_pos N (by omega)
  have hsq : Real.log (Real.sqrt N / 2) = Real.log N / 2 - Real.log 2 := by
    rw [Real.log_div (Real.sqrt_pos.mpr hNpos).ne' (by norm_num), Real.log_sqrt hNpos.le]
  have hsqpos : 0 < Real.sqrt N / 2 := by positivity
  have hlogU : Real.log (borromeanKashaev N) ≤ Real.log T0 + Real.log (borUpper N) := by
    rw [← Real.log_mul hT0pos.ne' hU0.ne']; exact Real.log_le_log hB0 hup
  have hlogL : Real.log T0 + Real.log (borLower N W) ≤ Real.log (borromeanKashaev N) := by
    rw [← Real.log_mul hT0pos.ne' hlow.ne']; exact Real.log_le_log (by positivity) hlo
  rw [Real.log_div hU0.ne' hsqpos.ne', Real.log_div hlow.ne' hsqpos.ne', hsq]
  constructor <;> linarith [hpk.1, hpk.2]

/-- **Two regular ideal octahedra, `8G`, as a sharp level cut.**  Multiplying the
band by `2π/N`: `8G` lies in an interval of width `O(N^{−3/2})`. -/
theorem eightG_mem_borromean_sharp_cut {N W : ℕ} (hN : 48 ≤ N) (hWr : borPeak N + W + 1 ≤ N)
    (hWl : N ≤ 2 * (borPeak N - W) + 1) (hWp : W ≤ borPeak N)
    (hτ : (2 * ((W : ℝ) + 1) * (π / N) + π / N) ^ 2 < 2)
    (hτπ : 2 * ((W : ℝ) + 1) * (π / N) + 2 * (π / N) ≤ π / 2)
    (hlow : 0 < borLower N W) :
    (2 * π / N) * (Real.log (borromeanKashaev N) - 3 / 2 * Real.log N + 2 * Real.log 2
        - borCentre N - borPeakErr N - Real.log (borUpper N / (Real.sqrt N / 2)))
      ≤ 8 * Cl_2 (π / 2)
    ∧ 8 * Cl_2 (π / 2)
      ≤ (2 * π / N) * (Real.log (borromeanKashaev N) - 3 / 2 * Real.log N + 2 * Real.log 2
        - borCentre N + borPeakErr N - Real.log (borLower N W / (Real.sqrt N / 2))) := by
  obtain ⟨hl, hu⟩ := borromeanKashaev_band hN hWr hWl hWp hτ hτπ hlow
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hk : (2 * π / N) * (4 * N * Cl_2 (π / 2) / π) = 8 * Cl_2 (π / 2) := by
    field_simp; ring
  have h2 : (0 : ℝ) ≤ 2 * π / N := by positivity
  constructor
  · have := mul_le_mul_of_nonneg_left
      (show Real.log (borromeanKashaev N) - 3 / 2 * Real.log N + 2 * Real.log 2
          - borCentre N - borPeakErr N - Real.log (borUpper N / (Real.sqrt N / 2))
          ≤ 4 * N * Cl_2 (π / 2) / π by linarith) h2
    linarith
  · have := mul_le_mul_of_nonneg_left
      (show 4 * N * Cl_2 (π / 2) / π
          ≤ Real.log (borromeanKashaev N) - 3 / 2 * Real.log N + 2 * Real.log 2
            - borCentre N + borPeakErr N - Real.log (borLower N W / (Real.sqrt N / 2)) by
        linarith) h2
    linarith

end QOU.Knot.FigureEightVolume
