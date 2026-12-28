import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Interpolation.DifferentiableAtInterpCHalf

/-!
# The sum as a contour integral: `sum_interpC_eq`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `sum_interpC_eq`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

/-- A part of the sum as a contour integral. -/
theorem sum_interpC_eq {u : ℂ} (hu : 0 < u.re) (hθ : 0 < (xiC u).im) {K N : ℕ} (hKN : K < N)
    {x₀ : ℝ} (h1 : -u.re < x₀) (h2 : x₀ < (K + 1 / 2) * (u.re / N)) :
    ∑ k ∈ Finset.Ico K N, interpC u (xiC u / N) (k * (xiC u / N)) =
      -(N / xiC u) * rectInt (kernelC u N) x₀ u.re (K * ((xiC u).im / N)) (xiC u).im := by
  have hN : 0 < N := by omega
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hre : (xiC u / N).re = u.re / N := (xiC_div u N).1
  have him : (xiC u / N).im = (xiC u).im / N := by rw [(xiC_div u N).2, xiC_im]
  have hx0 : xiC u ≠ 0 := fun h => by rw [h] at hθ; simp at hθ
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have h0 : xiC u / N ≠ 0 := div_ne_zero hx0 hNc
  set h := xiC u / N with hhd
  set θ := (xiC u).im with hθd
  have hpr : ∀ k : ℤ, (((k : ℂ) + 1 / 2) * h).re = (k + 1 / 2) * (u.re / N) ∧
      (((k : ℂ) + 1 / 2) * h).im = (k + 1 / 2) * (θ / N) := fun k => by
    have : ((k : ℂ) + 1 / 2) = (((k : ℝ) + 1 / 2 : ℝ) : ℂ) := by push_cast; rfl
    rw [this, Complex.re_ofReal_mul, Complex.im_ofReal_mul, hre, him]; exact ⟨rfl, rfl⟩
  have q1 : 0 < u.re / N := by positivity
  have q2 : 0 < θ / N := by positivity
  have eN1 : (N : ℝ) * (u.re / N) = u.re := by field_simp
  have eN2 : (N : ℝ) * (θ / N) = θ := by field_simp
  have hKN' : (K : ℝ) + 1 ≤ N := by exact_mod_cast hKN
  set S : Finset ℂ := (Finset.Ico K N).image fun k : ℕ => ((k : ℂ) + 1 / 2) * h with hS
  have hinj : InjOn (fun k : ℕ => ((k : ℂ) + 1 / 2) * h) (Finset.Ico K N : Set ℕ) := by
    intro a _ b _ hab
    have := mul_right_cancel₀ h0 hab
    have := add_right_cancel this
    exact_mod_cast this
  set U : Set ℂ := {w | -u.re < w.re ∧ (K - 1 / 2) * (θ / N) < w.im ∧
    w.im < (N + 1 / 2) * (θ / N)} with hUd
  have hU : IsOpen U := (isOpen_lt continuous_const Complex.continuous_re).inter
    ((isOpen_lt continuous_const Complex.continuous_im).inter
      (isOpen_lt Complex.continuous_im continuous_const))
  have hR : Icc x₀ u.re ×ℂ Icc (K * (θ / N)) θ ⊆ U := by
    rintro w ⟨⟨a1, -⟩, a3, a4⟩
    exact ⟨h1.trans_le a1, by nlinarith, by nlinarith⟩
  have key := rectInt_eq_sum (a := x₀) (b := u.re) (c := K * (θ / N)) (d := θ)
    (h2.trans (by nlinarith)) (by nlinarith)
    hU hR (fun s => interpC u h (s - h / 2) * (-(h / (2 * Real.pi * I)))) S (fun s hs => by
      obtain ⟨k, hk, rfl⟩ := Finset.mem_image.1 hs
      have hk1 : (K : ℝ) ≤ k := by exact_mod_cast (Finset.mem_Ico.1 hk).1
      have hk' : (k : ℝ) + 1 ≤ N := by exact_mod_cast (Finset.mem_Ico.1 hk).2
      have p := hpr k
      simp only [Int.cast_natCast] at p
      refine ⟨?_, ?_⟩
      · rw [mem_preimage, p.1]; exact ⟨h2.trans_le (by nlinarith), by nlinarith⟩
      · rw [mem_preimage, p.2]; exact ⟨by nlinarith, by nlinarith⟩)
    (kernelC u N) (fun w hw => by
      refine (DifferentiableAt.mul (differentiableAt_interpC_half hu hN hw.1.1.le)
        (DifferentiableAt.inv (by fun_prop) fun he => ?_)).differentiableWithinAt
      obtain ⟨k, hk⟩ := one_add_exp_eq_zero h0 he
      refine hw.2 ?_
      have p := hpr k
      rw [← hk] at p
      have hw2 := hw.1.2
      rw [p.2] at hw2
      have k1 := lt_of_mul_lt_mul_right hw2.1 q2.le
      have k2 := lt_of_mul_lt_mul_right hw2.2 q2.le
      have k3 : ((K : ℤ) - 1 : ℝ) < (k : ℝ) := by push_cast; linarith
      have k4 : (k : ℝ) < ((N : ℤ) : ℝ) := by push_cast; linarith
      have k3' : (K : ℤ) - 1 < k := by exact_mod_cast k3
      have k4' : k < (N : ℤ) := by exact_mod_cast k4
      lift k to ℕ using by omega
      rw [hS, Finset.mem_coe, Finset.mem_image]
      refine ⟨k, Finset.mem_Ico.2 ⟨by omega, by omega⟩, ?_⟩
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
      have hsr : -u.re ≤ s.re := by
        have p := (hpr k).1
        simp only [Int.cast_natCast] at p
        rw [hsd, p]
        have : 0 ≤ ((k : ℝ) + 1 / 2) * (u.re / N) := by positivity
        linarith
      have h5 := (differentiableAt_interpC_half hu hN hsr).continuousAt.tendsto.mono_left
        (nhdsWithin_le_nhds (s := {s}ᶜ))
      refine (h5.mul h3).congr fun w => ?_
      rw [slope_def_field, hs0, sub_zero, inv_div]
      unfold kernelC
      rw [← hhd]; ring)
  rw [key, hS, Finset.sum_image hinj, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  have e : ((k : ℂ) + 1 / 2) * h - h / 2 = k * h := by ring
  rw [e]
  have hp : (2 * Real.pi * I : ℂ) ≠ 0 := Complex.two_pi_I_ne_zero
  have e2 : -(N / xiC u) * (2 * Real.pi * I * (interpC u h (k * h) * -(h / (2 * Real.pi * I)))) =
      interpC u h (k * h) * (N / xiC u * h) * ((2 * Real.pi * I) / (2 * Real.pi * I)) := by ring
  have e3 : N / xiC u * h = 1 := by rw [hhd]; field_simp
  rw [e2, e3, div_self hp, mul_one, mul_one]

end MathlibExt.MurakamiYokota
