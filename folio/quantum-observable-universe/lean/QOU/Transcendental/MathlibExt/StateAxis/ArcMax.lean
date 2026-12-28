import QOU.Transcendental.MathlibExt.StateAxis.HasDerivUpper

/-!
# Concavity of the exponent along the two diagonals

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 arc_max
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **Concavity along a diagonal** above the real axis. If `V² = ±2i` and `Im V² · sin(π Re z) ≥ 0` on the segment
`z₀ + sV`, `0 ≤ s ≤ L`, and if the slope of `upper` at `z₀` is not positive, then the slope is not positive on the segment, and
`upper` is at most its value at `z₀`. -/
theorem arc_max (A : ℕ) (m : ℝ) {z₀ V : ℂ} {L : ℝ} (hV : (V ^ 2).re = 0) (h0 : (V * upperDer A m z₀).re ≤ 0)
    (h : ∀ s : ℝ, 0 ≤ s → s ≤ L → 0 < (z₀ + s * V).im ∧ 0 ≤ (V ^ 2).im * Real.sin (Real.pi * (z₀ + s * V).re)) {s : ℝ}
    (s0 : 0 ≤ s) (s1 : s ≤ L) :
    (V * upperDer A m (z₀ + s * V)).re ≤ 0 ∧ upper A m (z₀ + s * V) ≤ upper A m z₀ := by
  have pi := Real.pi_pos
  obtain ⟨f', hf'⟩ : ∃ f' : ℝ → ℝ, f' = fun s : ℝ => (V * upperDer A m (z₀ + s * V)).re := ⟨_, rfl⟩
  have l : ∀ s : ℝ, HasDerivAt (fun s : ℂ => z₀ + s * V) V (s : ℂ) := fun s => by
    simpa using ((hasDerivAt_id (s : ℂ)).mul_const V).const_add z₀
  have d2 : ∀ s : ℝ, 0 ≤ s → s ≤ L → ∃ c ≤ 0, HasDerivAt f' c s := fun s s0 s1 => by
    obtain ⟨y, x⟩ := h s s0 s1
    obtain ⟨z, hz⟩ : ∃ z, z = z₀ + s * V := ⟨_, rfl⟩
    rw [← hz] at x y
    obtain ⟨E, hE⟩ : ∃ E, E = exp (Real.pi * I * z) := ⟨_, rfl⟩
    have ez : (Real.pi * I * z : ℂ) = ((-(Real.pi * z.im) : ℝ) : ℂ) + ((Real.pi * z.re : ℝ) : ℂ) * I := by
      conv_lhs => rw [← re_add_im z]
      push_cast; linear_combination Real.pi * z.im * I_sq
    have nE : ‖E‖ < 1 := by
      rw [hE, norm_exp, ez, add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero, Real.exp_lt_one_iff]
      nlinarith
    have iE : E.im = Real.exp (-(Real.pi * z.im)) * Real.sin (Real.pi * z.re) := by
      rw [hE, ez, exp_add, ← ofReal_exp, im_ofReal_mul, exp_ofReal_mul_I_im]
    have sl : 1 + E ∈ slitPlane := mem_slitPlane_of_norm_lt_one nE
    have ne : 1 + E ≠ 0 := slitPlane_ne_zero sl
    have dE : HasDerivAt (fun z : ℂ => log (1 + exp (Real.pi * I * z))) (Real.pi * I * (E / (1 + E))) z := by
      have e : HasDerivAt (fun z : ℂ => 1 + exp (Real.pi * I * z)) (E * (Real.pi * I)) z := by
        rw [hE]; simpa using (((hasDerivAt_id z).const_mul (Real.pi * I : ℂ)).cexp).const_add 1
      refine (e.clog (by rw [← hE]; exact sl)).congr_deriv ?_
      rw [← hE]; ring
    have dU : HasDerivAt (upperDer A m) (3 * Real.pi / 2 * (E / (1 + E)) - A * Real.pi / 2) z := by
      refine (((dE.const_mul (3 / 2 * I : ℂ)).neg.sub ((hasDerivAt_id z).const_mul (A * Real.pi / 2 : ℂ))).add_const _).congr_deriv ?_
      linear_combination (-(3 / 2 * Real.pi * (E / (1 + E)))) * I_sq
    refine ⟨(V ^ 2 * (3 * Real.pi / 2 * (E / (1 + E)) - A * Real.pi / 2)).re, ?_, ?_⟩
    · have im : (E / (1 + E)).im = E.im / normSq (1 + E) := by
        rw [div_im, add_im, add_re, one_im, one_re]; ring
      have V2 : V ^ 2 = ((V ^ 2).im : ℂ) * I := by
        conv_lhs => rw [← re_add_im (V ^ 2), hV]
        simp
      rw [V2, show ((V ^ 2).im : ℂ) * I * (3 * Real.pi / 2 * (E / (1 + E)) - A * Real.pi / 2) =
        (((V ^ 2).im * (3 * Real.pi / 2) : ℝ) : ℂ) * (I * (E / (1 + E))) + ((-((V ^ 2).im * (A * Real.pi / 2)) : ℝ) : ℂ) * I by
          push_cast; ring, add_re, re_ofReal_mul, re_ofReal_mul, I_re, mul_zero, add_zero, I_mul_re, im, iE]
      have p := mul_nonneg x (div_nonneg (Real.exp_pos (-(Real.pi * z.im))).le (normSq_nonneg (1 + E)))
      have : (V ^ 2).im * (3 * Real.pi / 2) * -(Real.exp (-(Real.pi * z.im)) * Real.sin (Real.pi * z.re) / normSq (1 + E)) =
          -(3 * Real.pi / 2) * ((V ^ 2).im * Real.sin (Real.pi * z.re) * (Real.exp (-(Real.pi * z.im)) / normSq (1 + E))) := by
        ring
      rw [this]
      nlinarith
    · have dV : HasDerivAt (fun z => V * upperDer A m z) (V * (3 * Real.pi / 2 * (E / (1 + E)) - A * Real.pi / 2))
          (z₀ + s * V) := by
        rw [← hz]; exact dU.const_mul V
      rw [hf']
      refine ((HasDerivAt.comp (h₂ := fun z => V * upperDer A m z) (h := fun s : ℂ => z₀ + s * V) (s : ℂ)
        dV (l s)).real_of_complex).congr_deriv ?_
      congr 1; ring
  have slope : ∀ t : ℝ, 0 ≤ t → t ≤ L → f' t ≤ 0 := fun t t0 t1 => by
    choose! c hc using d2
    have a := antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc 0 t)
      (fun x hx => (hc x hx.1 (hx.2.trans t1)).2.continuousAt.continuousWithinAt)
      (fun x hx => (hc x (interior_subset hx).1 ((interior_subset hx).2.trans t1)).2.hasDerivWithinAt)
      (fun x hx => (hc x (interior_subset hx).1 ((interior_subset hx).2.trans t1)).1) ⟨le_rfl, t0⟩ ⟨t0, le_rfl⟩ t0
    refine a.trans ?_
    rw [hf']; simpa using h0
  refine ⟨by have := slope s s0 s1; rwa [hf'] at this, ?_⟩
  have a := antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc 0 s) (f := fun s : ℝ => upper A m (z₀ + s * V)) (f' := f')
    (fun x hx => ((hasDerivAt_upper A m).1 (h x hx.1 (hx.2.trans s1)).1).continuousAt.continuousWithinAt)
    (fun x hx => by
      rw [hf']
      exact ((hasDerivAt_upper A m).1 (h x (interior_subset hx).1 ((interior_subset hx).2.trans s1)).1).hasDerivWithinAt)
    (fun x hx => slope x (interior_subset hx).1 ((interior_subset hx).2.trans s1)) ⟨le_rfl, s0⟩ ⟨s0, le_rfl⟩ s0
  simpa using a

end Complex.StateAxis
