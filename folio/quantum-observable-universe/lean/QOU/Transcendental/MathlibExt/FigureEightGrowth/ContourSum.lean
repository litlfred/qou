import QOU.Transcendental.MathlibExt.FigureEightGrowth.ContourSum.PoleEq

/-!
# The sum as a contour integral

The partial products add up to an integral around the rectangle `[0, 2u] × [0, 2π]`.

Source: H. Murakami, *The colored Jones polynomial, the Chern–Simons invariant, and the Reidemeister
torsion of the figure-eight knot* [murakami-h2011]. The proof here is not the one of the source,
which uses an integral of the quantum dilogarithm.

Archimedean step: T3 sum_interp_eq
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf)

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- The partial sums as a contour integral. -/
theorem sum_interp_eq (hu : 0 < u) {N : ℕ} (hN : 0 < N) :
    ∑ k ∈ Finset.range N, interp u (xiOf u / N) (k * (xiOf u / N)) =
      -(N / xiOf u) * rectInt (sumKernel u N) 0 (2 * u) 0 (2 * Real.pi) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hpi := Real.pi_pos
  have hre := step_re u N
  have him := step_im u N
  have hx0 : xiOf u ≠ 0 := norm_pos_iff.1 (xiOf_norm_pos hu)
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have h0 : xiOf u / N ≠ 0 := div_ne_zero hx0 hNc
  set h := xiOf u / N with hhd
  have hpr : ∀ k : ℤ, (((k : ℂ) + 1 / 2) * h).re = (k + 1 / 2) * (u / N) ∧
      (((k : ℂ) + 1 / 2) * h).im = (k + 1 / 2) * (2 * Real.pi / N) := fun k => by
    have : ((k : ℂ) + 1 / 2) = (((k : ℝ) + 1 / 2 : ℝ) : ℂ) := by push_cast; rfl
    rw [this, Complex.re_ofReal_mul, Complex.im_ofReal_mul, hre, him]; exact ⟨rfl, rfl⟩
  set S : Finset ℂ := (Finset.range N).image fun k : ℕ => ((k : ℂ) + 1 / 2) * h with hS
  have hinj : InjOn (fun k : ℕ => ((k : ℂ) + 1 / 2) * h) (Finset.range N : Set ℕ) := by
    intro a _ b _ hab
    have := mul_right_cancel₀ h0 hab
    have := add_right_cancel this
    exact_mod_cast this
  set U : Set ℂ := {w | -(u / (2 * N)) < w.re ∧ w.im < 2 * Real.pi + Real.pi / N} with hUd
  have hU : IsOpen U := (isOpen_lt continuous_const Complex.continuous_re).inter
    (isOpen_lt Complex.continuous_im continuous_const)
  have hR : Icc 0 (2 * u) ×ℂ Icc 0 (2 * Real.pi) ⊆ U := by
    rintro w ⟨⟨h1, -⟩, -, h2⟩
    have a : 0 < u / (2 * N) := by positivity
    have b : 0 < Real.pi / N := by positivity
    exact ⟨by linarith, by linarith⟩
  have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have key := rectInt_eq_sum (a := 0) (b := 2 * u) (c := 0) (d := 2 * Real.pi) (by linarith)
      (by linarith)
    hU hR (fun s => interp u h (s - h / 2) * (-(h / (2 * Real.pi * I)))) S (fun s hs => by
      obtain ⟨k, hk, rfl⟩ := Finset.mem_image.1 hs
      have hk' : (k : ℝ) + 1 ≤ N := by exact_mod_cast Finset.mem_range.1 hk
      have p := hpr k
      simp only [Int.cast_natCast] at p
      have q0 : 0 < ((k : ℝ) + 1 / 2) / N := by positivity
      have q1 : ((k : ℝ) + 1 / 2) / N < 1 := by rw [div_lt_one hN']; linarith
      have r1 : ((k : ℝ) + 1 / 2) * (u / N) = ((k : ℝ) + 1 / 2) / N * u := by ring
      have r2 : ((k : ℝ) + 1 / 2) * (2 * Real.pi / N) = ((k : ℝ) + 1 / 2) / N * (2 * Real.pi) :=
          by ring
      refine ⟨?_, ?_⟩
      · rw [mem_preimage, p.1, r1]; exact ⟨by positivity, by nlinarith⟩
      · rw [mem_preimage, p.2, r2]; exact ⟨by positivity, by nlinarith⟩)
    (sumKernel u N) (fun w hw => by
      have hwu : -u ≤ w.re := by
        have : u / (2 * N) ≤ u := div_le_self hu.le (by linarith)
        linarith [hw.1.1]
      refine (DifferentiableAt.mul (differentiableAt_interp_half hu hN hwu)
        (DifferentiableAt.inv (by fun_prop) fun he => ?_)).differentiableWithinAt
      obtain ⟨k, hk⟩ := one_add_exp_eq_zero h0 he
      refine hw.2 ?_
      have p := hpr k
      rw [← hk] at p
      have q1 : 0 < u / N := by positivity
      have q2 : 0 < 2 * Real.pi / N := by positivity
      have k1 : (-1 : ℝ) < k := by
        have := hw.1.1
        rw [p.1, show u / (2 * N) = 1 / 2 * (u / N) by field_simp] at this
        by_contra hc
        have : ((k : ℝ) + 1 / 2) * (u / N) ≤ -(1 / 2) * (u / N) :=
          mul_le_mul_of_nonneg_right (by linarith) q1.le
        linarith
      have k2 : (k : ℝ) < N := by
        have := hw.1.2
        have e : 2 * Real.pi + Real.pi / N = (N + 1 / 2) * (2 * Real.pi / N) := by field_simp
        rw [p.2, e] at this
        have := lt_of_mul_lt_mul_right this q2.le
        linarith
      have k0 : (-1 : ℤ) < k := by exact_mod_cast k1
      have k1' : 0 ≤ k := by omega
      have k2' : k < N := by exact_mod_cast k2
      lift k to ℕ using k1'
      rw [hS, Finset.mem_coe, Finset.mem_image]
      have k3 : k < N := by exact_mod_cast k2'
      refine ⟨k, Finset.mem_range.2 k3, ?_⟩
      rw [hk]; push_cast; rfl)
    (fun s hs => by
      obtain ⟨k, hk, rfl⟩ := Finset.mem_image.1 hs
      set s := ((k : ℂ) + 1 / 2) * h with hsd
      have hd : HasDerivAt (fun w => 1 + exp (2 * Real.pi * I * w / h)) (-(2 * Real.pi * I / h))
          s := by
        have h1 : HasDerivAt (fun w => 2 * Real.pi * I * w / h) (2 * Real.pi * I / h) s := by
          simpa using ((hasDerivAt_id s).const_mul (2 * Real.pi * I)).div_const h
        have h2 := (h1.cexp).const_add 1
        rw [hsd, pole_eq h0 k, ← hsd] at h2
        simpa using h2
      have hs0 : 1 + exp (2 * Real.pi * I * s / h) = 0 := by rw [hsd, pole_eq h0 k]; ring
      have hp : (2 * Real.pi * I : ℂ) ≠ 0 := Complex.two_pi_I_ne_zero
      have h3 := (hasDerivAt_iff_tendsto_slope.1 hd).inv₀ (neg_ne_zero.2 (div_ne_zero hp h0))
      rw [inv_neg, inv_div] at h3
      have hsr : -u ≤ s.re := by
        have p := (hpr k).1
        simp only [Int.cast_natCast] at p
        rw [hsd, p]
        have : 0 ≤ ((k : ℝ) + 1 / 2) * (u / N) := by positivity
        linarith
      have h5 := (differentiableAt_interp_half hu hN hsr).continuousAt.tendsto.mono_left
        (nhdsWithin_le_nhds (s := {s}ᶜ))
      refine (h5.mul h3).congr fun w => ?_
      rw [slope_def_field, hs0, sub_zero, inv_div]
      unfold sumKernel
      rw [← hhd]; ring)
  rw [key, hS, Finset.sum_image hinj, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  have e : ((k : ℂ) + 1 / 2) * h - h / 2 = k * h := by ring
  rw [e]
  have hp : (2 * Real.pi * I : ℂ) ≠ 0 := Complex.two_pi_I_ne_zero
  have e2 : -(N / xiOf u) * (2 * Real.pi * I * (interp u h (k * h) * -(h / (2 * Real.pi * I)))) =
      interp u h (k * h) * (N / xiOf u * h) * ((2 * Real.pi * I) / (2 * Real.pi * I)) := by ring
  have e3 : N / xiOf u * h = 1 := by rw [hhd]; field_simp
  rw [e2, e3, div_self hp, mul_one, mul_one]

end MathlibExt.FigureEightGrowth
