import QOU.GaussManin.TateCurveCusp
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# The Tate curve at its cusp: every item in one theorem

`tate_curve_every_item` states together: the coefficients of `a₄` and `a₆` are integers, `c₄ = E₄`
and `c₆ = -E₆`, the discriminant starts with `q`, the fibre at `q = 0` is the nodal cubic, and the
parametrization of the nodal cubic by the multiplicative group with its invariant differential.
-/

namespace QOU.GaussManin.TateCurveCusp

open PowerSeries

/-- **The Tate curve and its cusp.** -/
theorem tate_curve_every_item :
    ((∀ d : ℤ, (12 : ℤ) ∣ 5 * d ^ 3 + 7 * d ^ 5) ∧
      (∀ n : ℕ, 12 * coeff n tateCurve.a₆ =
        -(5 * ∑ d ∈ n.divisors, (d : ℤ) ^ 3 + 7 * ∑ d ∈ n.divisors, (d : ℤ) ^ 5)) ∧
      (∀ n : ℕ, coeff n tateCurve.a₄ = -5 * ∑ d ∈ n.divisors, (d : ℤ) ^ 3) ∧
      tateCurve.a₁ = 1 ∧ tateCurve.a₂ = 0 ∧ tateCurve.a₃ = 0) ∧
    (tateCurve.c₄ = PowerSeries.mk
        (fun n => if n = 0 then 1 else 240 * ∑ d ∈ n.divisors, (d : ℤ) ^ 3) ∧
      tateCurve.c₆ = -PowerSeries.mk
        (fun n => if n = 0 then 1 else -504 * ∑ d ∈ n.divisors, (d : ℤ) ^ 5)) ∧
    (coeff 0 tateCurve.Δ = 0 ∧ coeff 1 tateCurve.Δ = 1 ∧
      ∃ u : PowerSeries ℤ, IsUnit u ∧ tateCurve.Δ = X * u) ∧
    (tateCurve.map (constantCoeff (R := ℤ)) = ⟨1, 0, 0, 0, 0⟩ ∧
      (tateCurve.map (constantCoeff (R := ℤ))).Δ = 0) ∧
    (∀ {K : Type*} [CommRing K] (t i : K), (1 - t) * i = 1 →
      (t ^ 2 * i ^ 3) ^ 2 + (t * i ^ 2) * (t ^ 2 * i ^ 3) = (t * i ^ 2) ^ 3 ∧
      t * (((Polynomial.derivative (Polynomial.X : Polynomial K)).eval t * ((1 - t) ^ 2)
          - t * (Polynomial.derivative ((1 - Polynomial.X) ^ 2 : Polynomial K)).eval t) *
            (i ^ 2) ^ 2) = 2 * (t ^ 2 * i ^ 3) + t * i ^ 2) := by
  refine ⟨⟨twelve_dvd, fun n => ?_, fun n => ?_, rfl, rfl, rfl⟩, ⟨tate_c₄, tate_c₆⟩,
    ⟨tate_Δ_coeff_zero, tate_Δ_coeff_one, _, ?_, tate_Δ_factor⟩, ⟨?_, cusp_Δ⟩,
    fun {K} _ t i hi => ?_⟩
  · have : coeff n tateCurve.a₆ = c6coeff n := by
      change coeff n a6 = _
      rw [a6, coeff_mk]
    rw [this]
    exact twelve_mul_c6coeff n
  · change coeff n a4 = _
    rw [a4, coeff_mk]
    rfl
  · have h1 := tate_Δ_coeff_one
    rw [tate_Δ_factor, show (1 : ℕ) = 0 + 1 from rfl, coeff_succ_X_mul,
      coeff_zero_eq_constantCoeff_apply] at h1
    have h2 := mul_invOfUnit _ (1 : ℤˣ) h1
    exact ⟨⟨_, _, h2, by rw [mul_comm]; exact h2⟩, rfl⟩
  · obtain ⟨h1, h2, h3, h4, h6⟩ := cusp_fibre
    exact WeierstrassCurve.ext h1 h2 h3 h4 h6
  · have ht : IsUnit (1 - t) := ⟨⟨1 - t, i, hi, by rw [mul_comm, hi]⟩, rfl⟩
    have hinv : ∀ k : ℕ, Ring.inverse ((1 - t) ^ k) = i ^ k := fun k => by
      have h1 : (1 - t) ^ k * i ^ k = 1 := by rw [← mul_pow, hi, one_pow]
      have h2 := Ring.mul_inverse_cancel _ (ht.pow k)
      linear_combination i ^ k * h2 - Ring.inverse ((1 - t) ^ k) * h1
    have e2 : Ring.inverse (((1 - t) ^ 2) ^ 2) = (i ^ 2) ^ 2 := by
      rw [← pow_mul, ← pow_mul, hinv]
    have hp := cusp_param t ht
    have hd := cusp_invariant_differential t ht
    rw [cuspXDeriv, e2] at hd
    rw [cuspX, cuspY, hinv, hinv] at hp hd
    exact ⟨hp, hd⟩

end QOU.GaussManin.TateCurveCusp
