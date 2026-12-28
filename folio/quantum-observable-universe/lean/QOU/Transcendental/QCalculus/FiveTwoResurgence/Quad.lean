import QOU.Transcendental.QCalculus.FiveTwoResurgence.StCrude
import QOU.Transcendental.QCalculus.FiveTwoResurgence.StConj
import QOU.Transcendental.QCalculus.FigureEightResurgence.CsqSpec
import QOU.Transcendental.MathlibExt.CuspGrowth

/-!
# From the axes to the quadrant

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 quad
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FigureEightResurgence (csq csq_spec) in
/-- **From the axes to the quadrant.** If `st G m b e^{w/b²}` is at most a power of `1/|b²|` for `b² ∈ ℝ₊` and `b² ∈ iℝ₊`,
then also for `b²` in the closed first quadrant, by the maximum principle and the crude bound. -/
theorem quad {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {G G' : ℂ → ℂ → ℂ} (hG : IsPower A D G)
    (hG' : IsPower D A G') {m : ℤ} (hm : |m| ≤ 1) (w : ℂ) {r C : ℝ} {N : ℕ} (r0 : 0 < r) (r1 : r < 1)
    (hR : ∀ t : ℝ, 0 < t → t ≤ r → t ^ N * (‖st G m (√t : ℝ)‖ * Real.exp (w.re / t)) ≤ C)
    (hI : ∀ (t : ℝ) (b : ℂ), 0 < t → t ≤ r → 0 < b.re → b ^ 2 = t * I → t ^ N * (‖st G m b‖ * Real.exp (w.im / t)) ≤ C) :
    ∃ C', ∀ σ : ℂ, σ ≠ 0 → 0 ≤ σ.re → 0 ≤ σ.im → ‖σ‖ ≤ r / 4 → ‖σ ^ N * (st G m (csq σ) * exp (w / σ))‖ ≤ C' := by
  obtain ⟨C₁, C₁0, hc⟩ := st_crude
  have sm : ∀ {σ : ℂ}, ‖σ‖ ≤ r → σ ≠ 0 → 0 ≤ σ.re → ‖csq σ‖ < 1 := fun {σ} h h0 hr => by
    obtain ⟨-, s, -⟩ := csq_spec h0 hr
    have : ‖csq σ‖ ^ 2 = ‖σ‖ := by rw [← norm_pow, s]
    nlinarith [norm_nonneg (csq σ)]
  refine Complex.CuspGrowth.norm_le_of_axes (f := fun σ => σ ^ N * (st G m (csq σ) * exp (w / σ))) (R := r)
    (C := C₁ + ‖w‖) (M := C) r0 (by positivity) ?_ ?_ ?_ ?_
  · intro σ s0 sr _ sn
    obtain ⟨-, -, p, -, -, an, -⟩ := csq_spec s0 sr
    have h1 : DifferentiableAt ℂ (fun σ => st G m (csq σ)) σ :=
      ((st_conj hAD hA hD hG hG' m p (sm sn s0 sr)).1.comp' an).differentiableAt
    have h2 : DifferentiableAt ℂ (fun σ : ℂ => w / σ) σ := (differentiableAt_const _).div differentiableAt_id s0
    exact (differentiableAt_id.pow N).mul (h1.mul h2.cexp)
  · intro t t0 t1
    have tc : (t : ℂ) ≠ 0 := by exact_mod_cast t0.ne'
    obtain ⟨-, -, -, -, -, -, -, -, u⟩ := csq_spec tc (by simpa using t0.le)
    beta_reduce
    rw [u (√t : ℝ) (by simpa using Real.sqrt_pos.2 t0) (by exact_mod_cast Real.sq_sqrt t0.le), norm_mul, norm_mul, norm_pow,
      norm_real, Real.norm_of_nonneg t0.le, norm_exp, div_ofReal_re]
    exact hR t t0 t1
  · intro t t0 t1
    have tc : (t * I : ℂ) ≠ 0 := mul_ne_zero (by exact_mod_cast t0.ne') I_ne_zero
    obtain ⟨-, sq', p, -⟩ := csq_spec tc (by simp)
    have e : (w / (t * I)).re = w.im / t := by
      rw [show w / (t * I) = (-(I * w)) / (t : ℂ) by
        have : (t : ℂ) ≠ 0 := by exact_mod_cast t0.ne'
        field_simp; linear_combination w * I_sq, div_ofReal_re]
      simp
    beta_reduce
    rw [norm_mul, norm_mul, norm_pow, norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg t0.le, norm_exp, e]
    exact hI t _ t0 t1 p sq'
  · intro σ sr si sn
    have s0 : σ ≠ 0 := fun h => by rw [h] at si; simp at si
    obtain ⟨-, sq', p, -, q, -⟩ := csq_spec s0 sr
    have k := hc hAD hA hD hG m hm (csq σ) p (q si) (sm sn s0 sr)
    rw [sq'] at k
    have k2 : ‖exp (w / σ)‖ ≤ Real.exp (‖w‖ / σ.im) := by
      rw [norm_exp]
      refine Real.exp_le_exp.2 ((re_le_norm _).trans ?_)
      rw [norm_div]
      exact div_le_div_of_nonneg_left (norm_nonneg _) si (im_le_norm σ)
    have k3 : ‖σ ^ N‖ ≤ 1 := by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) (sn.trans r1.le)
    simp only
    rw [norm_mul, norm_mul, add_div, Real.exp_add]
    calc _ ≤ 1 * (Real.exp (C₁ / σ.im) * Real.exp (‖w‖ / σ.im)) := by gcongr
      _ = _ := one_mul _

end QOU.QCalculus.FiveTwoResurgence
