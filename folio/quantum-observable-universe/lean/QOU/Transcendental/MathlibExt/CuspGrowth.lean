import QOU.Transcendental.MathlibExt.CuspGrowth.NormLeRectangle
import QOU.Transcendental.MathlibExt.CuspGrowth.NormLeQuadrant

/-!
# Growth at a cusp that touches the real axis

A holomorphic function near `0` in the closed first quadrant is known to be bounded on the two axes. In
the interior only the bound `e^{C/Im z}` is known, which is infinite at the real axis. This is the
situation of a `q`-series, `|q| = e^{−2π Im z}`, whose combination continues across the real axis. Then the
function is bounded near `0`.

* `NormLeRectangle`: the bound `e^{C/Im z}` and a bound on the real axis give `e^{C'/|z|}`.
* `ReCubeGe`, `NormLeQuadrant`: the theorem of Phragmén and Lindelöf in a punctured quarter disc.
* This file puts them together.

Archimedean step: T3 norm_le_of_axes
-/

set_option autoImplicit false

namespace Complex.CuspGrowth

open Set Filter Topology Metric

/-- **Bounded on the axes and at most `e^{C/Im z}` inside implies bounded near the cusp.** -/
theorem norm_le_of_axes {f : ℂ → ℂ} {R C M : ℝ} (hR : 0 < R) (hC : 0 < C)
    (df : ∀ z : ℂ, z ≠ 0 → 0 ≤ z.re → 0 ≤ z.im → ‖z‖ ≤ R → DifferentiableAt ℂ f z)
    (h0 : ∀ t : ℝ, 0 < t → t ≤ R → ‖f t‖ ≤ M) (hI : ∀ t : ℝ, 0 < t → t ≤ R → ‖f (t * I)‖ ≤ M)
    (h1 : ∀ z : ℂ, 0 ≤ z.re → 0 < z.im → ‖z‖ ≤ R → ‖f z‖ ≤ Real.exp (C / z.im)) :
    ∃ M', ∀ z : ℂ, z ≠ 0 → 0 ≤ z.re → 0 ≤ z.im → ‖z‖ ≤ R / 4 → ‖f z‖ ≤ M' := by
  obtain ⟨N, hN⟩ : ∃ N, N = max M 1 := ⟨_, rfl⟩
  have N1 : 1 ≤ N := hN ▸ le_max_right _ _
  have NM : M ≤ N := hN ▸ le_max_left _ _
  have real : ∀ z : ℂ, 0 < z.re → z.im = 0 → z.re ≤ R → ‖f z‖ ≤ N := by
    intro z a b c
    have : z = (z.re : ℂ) := Complex.ext (by simp) (by simpa using b)
    rw [this]; exact (h0 _ a c).trans NM
  have nle : ∀ z : ℂ, 0 ≤ z.re → 0 ≤ z.im → ‖z‖ ≤ z.re + z.im := fun z a b => by
    have := norm_le_abs_re_add_abs_im z
    rwa [abs_of_nonneg a, abs_of_nonneg b] at this
  have crude : ∀ z : ℂ, z ≠ 0 → 0 ≤ z.re → 0 ≤ z.im → ‖z‖ ≤ R / 4 →
      ‖f z‖ ≤ Real.exp ((18 * C + N * R) / ‖z‖) := by
    intro z hz a b c
    have n0 : 0 < ‖z‖ := norm_pos_iff.2 hz
    have n1 := nle z a b
    rcases le_total z.re z.im with h | h
    · have i0 : 0 < z.im := by linarith
      refine (h1 z a i0 (by linarith)).trans (Real.exp_le_exp.2 ?_)
      rw [div_le_div_iff₀ i0 n0]
      have : 0 ≤ N * R * z.im := by positivity
      nlinarith
    · have x0 : 0 < z.re := by linarith
      have x1 : z.re ≤ R / 4 := (re_le_norm z).trans c
      have k := norm_le_rectangle (f := f) (x := z.re) (l := z.re / 2) (h := z.re) (C := C)
        (M := N * Real.exp (C / z.re)) (y := z.im) (by linarith) x0 hC
        (fun w w1 w2 w3 w4 => df w (fun e => by rw [e] at w1; simp at w1; linarith) (by linarith) w3
          ((nle w (by linarith) w3).trans (by linarith)))
        (fun w w1 w2 w3 => (real w (by linarith) w3 (by linarith)).trans
          (le_mul_of_one_le_right (by linarith) (Real.one_le_exp (by positivity))))
        (fun w w1 w2 w3 w4 => h1 w (by linarith) w3 ((nle w (by linarith) w3.le).trans (by linarith)))
        (le_mul_of_one_le_left (Real.exp_pos _).le N1)
        (one_le_mul_of_one_le_of_one_le N1 (Real.one_le_exp (by positivity))) b h
      rw [re_add_im] at k
      refine k.trans ?_
      have k1 : N ≤ Real.exp (N * R / ‖z‖) := by
        have : N * 1 ≤ N * R / ‖z‖ := by
          rw [mul_div_assoc]; gcongr; rw [one_le_div n0]; linarith
        linarith [Real.add_one_le_exp (N * R / ‖z‖)]
      have k2 : C / z.re + 4 * C / (z.re / 2) ≤ 18 * C / ‖z‖ := by
        rw [show C / z.re + 4 * C / (z.re / 2) = 9 * C / z.re by field_simp; ring, div_le_div_iff₀ x0 n0]
        nlinarith
      calc _ = N * Real.exp (C / z.re + 4 * C / (z.re / 2)) := by rw [mul_assoc, ← Real.exp_add]
        _ ≤ Real.exp (N * R / ‖z‖) * Real.exp (18 * C / ‖z‖) := by gcongr
        _ = _ := by rw [← Real.exp_add]; ring_nf
  refine ⟨N + Real.exp ((18 * C + N * R) / (R / 4)), fun z hz a b c => ?_⟩
  refine norm_le_quadrant (r := R / 4) (C := 18 * C + N * R) (by positivity)
    (fun w a b c d => df w a b c (by linarith)) (fun w w0 w1 w2 w3 w4 => ?_) crude hz a b c
  have e0 := Real.exp_pos ((18 * C + N * R) / (R / 4))
  rcases w4 with e | e | e
  · have ew : w = (w.im : ℂ) * I := Complex.ext (by simpa using e) (by simp)
    have i0 : 0 < w.im := lt_of_le_of_ne w2 fun h => w0 (Complex.ext e h.symm)
    have := hI w.im i0 ((im_le_norm w).trans (by linarith))
    rw [← ew] at this; linarith
  · have := real w (lt_of_le_of_ne w1 fun h => w0 (Complex.ext h.symm e)) e ((re_le_norm w).trans (by linarith))
    linarith
  · have := crude w w0 w1 w2 w3
    rw [e] at this; linarith

end Complex.CuspGrowth
