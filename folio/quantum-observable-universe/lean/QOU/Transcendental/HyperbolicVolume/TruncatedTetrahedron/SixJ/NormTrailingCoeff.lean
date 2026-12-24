import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.AbsSixJNeZero
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExistsRegular
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExistsVanishing
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExpMemSlitPlane
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TrailingCoeffOfSimpleZero

/-!
# The evaluation of the 6j-symbol at a root of unity

Archimedean step: T3 norm_trailingCoeff

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset Filter Topology

/-- **The evaluation of the square of the `6j`-symbol** at `exp(2πi/n)`. -/
theorem norm_trailingCoeff {n : ℕ} (hn : 3 ≤ n) {c : Fin 6 → ℕ}
    (hc : ∀ i, Admissible (c ∘ triple i)) (h1 : ∀ i, n ≤ halfSum (c ∘ triple i) + 1)
    (h1' : ∀ i, halfSum (c ∘ triple i) + 1 < 2 * n)
    (h2 : ∀ i j, quadSum c j < halfSum (c ∘ triple i) + n)
    (h3 : ∀ i j, excess (c ∘ triple i) j < n) (hS : ∑ z ∈ racahRange c, absTerm n c z ≠ 0) :
    ‖meromorphicTrailingCoeffAt (fun q : ℂ => sixJSq (q ^ (1 / 2 : ℂ)) c)
      (Complex.exp (2 * Real.pi * Complex.I / n))‖ = absSixJ n c := by
  have hn0 : n ≠ 0 := by omega
  obtain ⟨hslit, hroot⟩ := exp_mem_slitPlane hn
  have hq1 : Complex.exp (2 * Real.pi * Complex.I / n) ^ n = 1 := by
    rw [← Complex.exp_nat_mul, mul_div_cancel₀ _ (by exact_mod_cast hn0), Complex.exp_two_pi_mul_I]
  have hqn : ‖Complex.exp (2 * Real.pi * Complex.I / n)‖ = 1 := by
    rw [show 2 * Real.pi * Complex.I / n = ((2 * Real.pi / n : ℝ) : ℂ) * Complex.I by
      push_cast; ring, Complex.norm_exp_ofReal_mul_I]
  obtain ⟨G, hG, hGn, hGu⟩ := exists_vanishing hslit hroot hq1 hqn
  obtain ⟨g, hg, hgn, hgu⟩ := exists_regular hn hc h1 h1' h2 h3 hslit hroot
  have hG0 : G (Complex.exp (2 * Real.pi * Complex.I / n)) ≠ 0 :=
    norm_ne_zero_iff.1 (by rw [hGn]; exact_mod_cast hn0)
  have hg0 : g (Complex.exp (2 * Real.pi * Complex.I / n)) ≠ 0 := by
    refine norm_ne_zero_iff.1 (left_ne_zero_of_mul (b := ((n : ℝ)⁻¹) ^ 2) ?_)
    rw [hgn]
    exact absSixJ_ne_zero hn h1' h3 hS
  rw [trailingCoeff_of_simple_zero hg hG hg0 hG0 hGu hgu, norm_mul, norm_pow, norm_inv, hGn, hgn]

end QOU.HyperbolicVolume.TruncatedTetrahedron
