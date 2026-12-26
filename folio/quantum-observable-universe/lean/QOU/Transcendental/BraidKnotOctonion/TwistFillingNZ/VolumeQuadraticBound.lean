import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.HasDerivAtVxRay
import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ
import QOU.Core.TwistFillingQr
import QOU.Core.ImaginaryUnitZpow
import QOU.Core.TwistFillingNZAlgebra
import QOU.Core.FillingContraction
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume.CurveVolumeEqTwistVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune.CrossingBoundOfVolLe
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `TwistFillingNZ`, step 7 of 14: `volume_quadratic_bound`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingNZ.lean`, which holds step 1.

Archimedean step: T3 volume_quadratic_bound
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-- **Quadratic volume law.** For `|x| ≤ 1/4`,
`|V(x) − V(0) + |x|²| ≤ 16|x|⁴`, where `V(0) = 2D(1 + i) + 2D(i) = 4·Cl₂(π/2)` (`Vx_zero`).
That this is the volume of the Whitehead link complement is Thurston's and Neumann–Zagier's
value; it is not proved here. -/
theorem volume_quadratic_bound {x : ℂ} (hx : ‖x‖ ≤ 1 / 4) :
    |Vx x - Vx 0 + ‖x‖ ^ 2| ≤ 16 * ‖x‖ ^ 4 := by
  set E : ℝ → ℝ := fun t => Vx ((t : ℂ) * x) + t ^ 2 * ‖x‖ ^ 2 with hE
  set E' : ℝ → ℝ := fun t =>
    2 * (x.im * (ell ((t : ℂ) * x)).re - t * x.re * (x * sch ((t : ℂ) * x)).re)
      + 2 * t * ‖x‖ ^ 2 with hE'
  have hderiv : ∀ t ∈ Set.Icc (0 : ℝ) 1, HasDerivWithinAt E (E' t) (Set.Icc 0 1) t := by
    intro t ht
    have h1 := hasDerivAt_Vx_ray hx ht
    have h2 : HasDerivAt (fun s : ℝ => s ^ 2 * ‖x‖ ^ 2) (2 * t * ‖x‖ ^ 2) t := by
      simpa using ((hasDerivAt_pow 2 t).mul_const (‖x‖ ^ 2))
    exact (h1.add h2).hasDerivWithinAt
  have hnx := norm_nonneg x
  have hbound : ∀ t ∈ Set.Ico (0 : ℝ) 1, ‖E' t‖ ≤ 16 * ‖x‖ ^ 4 := by
    intro t ht
    have htI := Set.Ico_subset_Icc_self ht
    set y : ℂ := (t : ℂ) * x with hy
    have hty : ‖y‖ ≤ ‖x‖ := norm_ofReal_mul_le htI x
    have hyq : ‖y‖ ≤ 1 / 4 := hty.trans hx
    have hℓ := norm_ell_sub_le hyq
    have hs := norm_sch_sub_one_le hyq
    -- the two error terms
    have hA : |(ell y).re + t * x.im| ≤ 4 * ‖x‖ ^ 3 := by
      have : (ell y).re + t * x.im = (ell y - I * (Real.pi / 2 : ℝ) - I * y).re := by
        simp [hy, Complex.mul_re]
      rw [this]
      refine (Complex.abs_re_le_norm _).trans (hℓ.trans ?_)
      have : ‖y‖ ^ 3 ≤ ‖x‖ ^ 3 := pow_le_pow_left₀ (norm_nonneg _) hty 3
      linarith
    have hB : |(x * sch y).re - x.re| ≤ 4 * ‖x‖ ^ 3 := by
      have : (x * sch y).re - x.re = (x * (sch y - 1)).re := by simp [Complex.mul_re]; ring
      rw [this]
      refine (Complex.abs_re_le_norm _).trans ?_
      rw [norm_mul]
      have : ‖y‖ ^ 2 ≤ ‖x‖ ^ 2 := pow_le_pow_left₀ (norm_nonneg _) hty 2
      nlinarith
    have hsq : ‖x‖ ^ 2 = x.re ^ 2 + x.im ^ 2 := by
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; ring
    have hrewrite : E' t = 2 * (x.im * ((ell y).re + t * x.im)
        - t * x.re * ((x * sch y).re - x.re)) := by
      simp only [hE', ← hy]; rw [hsq]; ring
    rw [Real.norm_eq_abs, hrewrite]
    have hre := Complex.abs_re_le_norm x
    have him := Complex.abs_im_le_norm x
    have ht0 := htI.1
    have ht1 := htI.2
    rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
    have h1 : |x.im * ((ell y).re + t * x.im)| ≤ ‖x‖ * (4 * ‖x‖ ^ 3) := by
      rw [abs_mul]; exact mul_le_mul him hA (abs_nonneg _) hnx
    have h2 : |t * x.re * ((x * sch y).re - x.re)| ≤ ‖x‖ * (4 * ‖x‖ ^ 3) := by
      rw [abs_mul, abs_mul, abs_of_nonneg ht0]
      have : t * |x.re| ≤ ‖x‖ := by nlinarith [abs_nonneg x.re]
      exact mul_le_mul this hB (abs_nonneg _) hnx
    have := abs_sub (x.im * ((ell y).re + t * x.im)) (t * x.re * ((x * sch y).re - x.re))
    nlinarith
  have := norm_image_sub_le_of_norm_deriv_le_segment' hderiv hbound 1 (by simp)
  simp only [hE, Complex.ofReal_one, one_mul, Complex.ofReal_zero, zero_mul, one_pow,
    ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sub_zero, Real.norm_eq_abs] at this
  have e : Vx x - Vx 0 + ‖x‖ ^ 2 = Vx x + ‖x‖ ^ 2 - Vx 0 := by ring
  rw [e]
  simpa using this

end QOU.Transcendental.TwistFillingNZ
