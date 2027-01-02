import QOU.Transcendental.Core.ComplexGeometricMajorantLocatedCut

/-!
# Power series are located cuts

One step of `PowerStateIntegral.lean`.

A power series that converges absolutely at `2 X` converges at `X` with the rate `2⁻ᴺ`.

Archimedean step: T3 convergesTo_power
-/

set_option autoImplicit false

namespace Complex.Faddeev

open QOU.Core.CutLimit in
/-- A power series that converges absolutely at `2 X` is a pair of located cuts at `X`, with the rate `2⁻ᴺ`. -/
theorem convergesTo_power {c : ℕ → ℂ} {X : ℂ} {u : ℕ → ℝ} (hu : Summable u)
    (h : ∀ m, ‖(2 * X) ^ m * c m‖ ≤ u m) :
    ConvergesTo (fun N => (∑ m ∈ Finset.range N, X ^ m * c m).re) (∑' m, X ^ m * c m).re ∧
      ConvergesTo (fun N => (∑ m ∈ Finset.range N, X ^ m * c m).im) (∑' m, X ^ m * c m).im := by
  have u0 : ∀ m, 0 ≤ u m := fun m => (norm_nonneg _).trans (h m)
  have key := QOU.Transcendental.ComplexGeometricMajorantLocatedCut.convergesTo_re_im_tsum_of_geometric_majorant
    (f := fun m => X ^ m * c m) (C := ∑' m, u m) (b := 2⁻¹) (by norm_num) (by norm_num) fun m => ?_
  · exact ⟨key.1, key.2.1⟩
  · have h1 := (h m).trans (hu.le_tsum m fun j _ => u0 j)
    rw [mul_pow, mul_assoc, norm_mul, norm_pow, Complex.norm_ofNat] at h1
    rw [inv_pow, ← div_eq_mul_inv, le_div_iff₀ (by positivity), mul_comm]
    exact h1

end Complex.Faddeev
