import QOU.Transcendental.MathlibExt.StateHeight.HeightDeriv
import QOU.Transcendental.MathlibExt.StateHeight.ReTanNeg

/-!
# The critical point is a maximum on the diagonal

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 strip_max
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.StateHeight in
/-- **On the diagonal `z₀ + s(−1 + i)` through a point `z₀`** with `−1 < Re z₀ < 0` the function `Re(−i action)` is at most its value
at `z₀`, on each side on which its slope at `z₀` has the right sign, as long as `−1 < Re z ≤ 0`. At a critical point this holds on
both sides. The second derivative is `(3π/2) Re tan(πz/2) < 0`. -/
theorem strip_max {A D : ℕ} (hAD : A + D = 3) {m : ℝ} {z₀ : ℂ} (h1 : -1 < z₀.re) (h2 : z₀.re < 0)
    {s : ℝ} (s1 : z₀.re ≤ s) (s2 : s < 1 + z₀.re) (c1 : 0 ≤ s → ((1 + I) * actionDer A D m z₀).re ≤ 0)
    (c2 : s ≤ 0 → 0 ≤ ((1 + I) * actionDer A D m z₀).re) :
    (-I * action A D m (z₀ + s * (-1 + I))).re ≤ (-I * action A D m z₀).re := by
  have pi := Real.pi_pos
  have hs3 : (A : ℂ) + D = 3 := by exact_mod_cast hAD
  obtain ⟨f, hf⟩ : ∃ f : ℝ → ℝ, f = fun s : ℝ => (-I * action A D m (z₀ + s * (-1 + I))).re := ⟨_, rfl⟩
  obtain ⟨f', hf'⟩ : ∃ f' : ℝ → ℝ, f' = fun s : ℝ => ((1 + I) * actionDer A D m (z₀ + s * (-1 + I))).re := ⟨_, rfl⟩
  have re : ∀ s : ℝ, (z₀ + s * (-1 + I)).re = z₀.re - s := fun s => by simp; ring
  have l : ∀ s : ℝ, HasDerivAt (fun s : ℂ => z₀ + s * (-1 + I)) (-1 + I) (s : ℂ) := fun s => by
    simpa using ((hasDerivAt_id (s : ℂ)).mul_const (-1 + I)).const_add z₀
  have st : ∀ s : ℝ, z₀.re ≤ s → s < 1 + z₀.re → |(z₀ + s * (-1 + I)).re| < 1 := fun s s1 s2 => by
    rw [re, abs_lt]; constructor <;> linarith
  have d1 : ∀ s : ℝ, z₀.re ≤ s → s < 1 + z₀.re → HasDerivAt f (f' s) s := fun s s1 s2 => by
    have a : HasDerivAt (action A D m) (actionDer A D m (z₀ + s * (-1 + I))) (z₀ + s * (-1 + I)) := by
      refine ((((hasDerivAt_height (st s s1 s2)).2.1.const_mul _).sub ((hasDerivAt_pow 2 _).const_mul _)).add
        ((hasDerivAt_id _).const_mul _)).congr_deriv ?_
      rw [actionDer]; push_cast; ring
    rw [hf, hf']
    refine ((HasDerivAt.comp (h₂ := fun z => -I * action A D m z) (h := fun s : ℂ => z₀ + s * (-1 + I)) (s : ℂ)
      (a.const_mul _) (l s)).real_of_complex).congr_deriv ?_
    congr 1
    linear_combination (-actionDer A D m (z₀ + s * (-1 + I))) * I_sq
  have d2 : ∀ s : ℝ, z₀.re ≤ s → s < 1 + z₀.re →
      HasDerivAt f' (3 * Real.pi / 2 * (tan (Real.pi * (z₀ + s * (-1 + I)) / 2)).re) s := fun s s1 s2 => by
    have a : HasDerivAt (actionDer A D m) ((A + D) / 2 * (-(Real.pi / 2 * tan (Real.pi * (z₀ + s * (-1 + I)) / 2))) -
        Real.pi * I * (A - D) / 4) (z₀ + s * (-1 + I)) := by
      refine ((((hasDerivAt_height (st s s1 s2)).2.2.const_mul _).sub ((hasDerivAt_id _).const_mul _)).add_const _).congr_deriv ?_
      rw [mul_one]
    rw [hf']
    refine ((HasDerivAt.comp (h₂ := fun z => (1 + I) * actionDer A D m z) (h := fun s : ℂ => z₀ + s * (-1 + I)) (s : ℂ)
      (a.const_mul _) (l s)).real_of_complex).congr_deriv ?_
    rw [hs3]
    generalize tan (Real.pi * (z₀ + s * (-1 + I)) / 2) = T
    rw [show (1 + I) * (3 / 2 * -(Real.pi / 2 * T) - Real.pi * I * (A - D) / 4) * (-1 + I) =
      ((3 * Real.pi / 2 : ℝ) : ℂ) * T + ((Real.pi * (A - D) / 2 : ℝ) : ℂ) * I by
        push_cast; linear_combination (-(3 * Real.pi / 4 * T) - Real.pi * I * (A - D) / 4) * I_sq, add_re, re_ofReal_mul,
      re_ofReal_mul, I_re, mul_zero, add_zero]
  have z' : f' 0 = ((1 + I) * actionDer A D m z₀).re := by rw [hf']; simp
  have f0 : f 0 = (-I * action A D m z₀).re := by rw [hf]; simp
  have anti : ∀ x y : ℝ, z₀.re ≤ x → x ≤ y → y < 1 + z₀.re → f' y ≤ f' x := fun x y hx hxy hy => by
    refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc x y)
      (fun t ht => (d2 t (hx.trans ht.1) (ht.2.trans_lt hy)).continuousAt.continuousWithinAt)
      (fun t ht => (d2 t (hx.trans (interior_subset ht).1) ((interior_subset ht).2.trans_lt hy)).hasDerivWithinAt)
      (fun t ht => ?_) ⟨le_rfl, hxy⟩ ⟨hxy, le_rfl⟩ hxy
    rw [interior_Icc] at ht
    have := re_tan_neg (z := z₀ + t * (-1 + I)) (by rw [re]; linarith [ht.2]) (by rw [re]; linarith [ht.1])
    nlinarith
  suffices f s ≤ f 0 by rw [f0, hf] at this; exact this
  rcases le_total 0 s with h | h
  · refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc 0 s)
      (fun t ht => (d1 t (by linarith [ht.1]) (ht.2.trans_lt s2)).continuousAt.continuousWithinAt)
      (fun t ht => (d1 t (by linarith [(interior_subset ht).1]) ((interior_subset ht).2.trans_lt s2)).hasDerivWithinAt)
      (fun t ht => ?_) ⟨le_rfl, h⟩ ⟨h, le_rfl⟩ h
    have ht := interior_subset ht
    exact (anti 0 t h2.le ht.1 (ht.2.trans_lt s2)).trans (z' ▸ c1 h)
  · refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc s 0)
      (fun t ht => (d1 t (s1.trans ht.1) (by linarith [ht.2])).continuousAt.continuousWithinAt)
      (fun t ht => (d1 t (s1.trans (interior_subset ht).1) (by linarith [(interior_subset ht).2])).hasDerivWithinAt)
      (fun t ht => ?_) ⟨le_rfl, h⟩ ⟨h, le_rfl⟩ h
    have ht := interior_subset ht
    exact (z' ▸ c2 h).trans (anti t 0 (s1.trans ht.1) ht.2 (by linarith))

end Complex.StateAxis
