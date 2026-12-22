import QOU.Transcendental.BraidKnotOctonion.KummerRadial.HasDerivAtImCLiTwoExtRay
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.LogSinSubLogSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine

/-!
# `KummerRadial`, step 10 of 14: `hasDerivAt_lobSide`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerRadial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_lobSide
-/


namespace QOU.Knot.KummerRadial

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Knot.IdealTet
variable {φ r : ℝ}


/-- `d/dr (Λ(θ₁) + Λ(θ₂) + Λ(θ₃)) = −log r · θ₂′` — the law of sines is what
turns the two `Λ′` terms into `−log r`. -/
theorem hasDerivAt_lobSide (hφ0 : 0 < φ) (hφ1 : φ < π) (hr : 0 < r) :
    HasDerivAt (fun s : ℝ => BlochWigner_lob (ray φ s))
      (-Real.log r * ((1 - ray φ r)⁻¹ * Complex.exp ((φ : ℂ) * Complex.I)).im) r := by
  have hz := ray_im hφ0 hφ1 hr
  have h2 := tetAngle₂_mem hφ0 hφ1 hr
  have h3 := tetAngle₃_mem hφ0 hφ1 hr
  have hu := hasDerivAt_tetAngle₂_ray hφ0 hφ1 hr
  set u := ((1 - ray φ r)⁻¹ * Complex.exp ((φ : ℂ) * Complex.I)).im with hu_def
  -- `Λ(θ₁)` is constant, `Λ(θ₂)` and `Λ(θ₃)` move oppositely
  have hA : HasDerivAt (fun s : ℝ => Lob (tetAngle₁ (ray φ s))) 0 r := by
    have hev : (fun s : ℝ => Lob (tetAngle₁ (ray φ s))) =ᶠ[nhds r] fun _ : ℝ => Lob φ := by
      filter_upwards [Ioi_mem_nhds hr] with s hs
      rw [ray_arg hφ0 hφ1 hs]
    exact (hasDerivAt_const r (Lob φ)).congr_of_eventuallyEq hev
  -- `HasDerivAt.comp` yields `?f ∘ g`, which will not unify against a lambda:
  -- bind the composed form first, then coerce.
  have hB0 : HasDerivAt (Lob ∘ fun s : ℝ => tetAngle₂ (ray φ s))
      (-Real.log (2 * Real.sin (tetAngle₂ (ray φ r))) * u) r :=
    (QOU.Knot.Rivin.hasDerivAt_Lob h2.1 h2.2).comp r hu
  have hB : HasDerivAt (fun s : ℝ => Lob (tetAngle₂ (ray φ s)))
      (-Real.log (2 * Real.sin (tetAngle₂ (ray φ r))) * u) r := hB0
  have hC : HasDerivAt (fun s : ℝ => Lob (tetAngle₃ (ray φ s)))
      (-Real.log (2 * Real.sin (tetAngle₃ (ray φ r))) * -u) r := by
    have hev : (fun s : ℝ => tetAngle₃ (ray φ s))
        =ᶠ[nhds r] fun s : ℝ => π - φ - tetAngle₂ (ray φ s) := by
      filter_upwards [Ioi_mem_nhds hr] with s hs
      exact tetAngle₃_eq hφ0 hφ1 hs
    have hd : HasDerivAt (fun s : ℝ => tetAngle₃ (ray φ s)) (-u) r := by
      have := (hasDerivAt_const r (π - φ)).sub hu
      simpa using this.congr_of_eventuallyEq hev
    have hC0 : HasDerivAt (Lob ∘ fun s : ℝ => tetAngle₃ (ray φ s))
        (-Real.log (2 * Real.sin (tetAngle₃ (ray φ r))) * -u) r :=
      (QOU.Knot.Rivin.hasDerivAt_Lob h3.1 h3.2).comp r hd
    exact hC0
  have hsum := (hA.add hB).add hC
  -- the law of sines collapses the two `Λ′` terms
  have hlos := IdealTet.log_sin_sub_log_sin hz
  rw [ray_norm hr] at hlos
  have hval : (0 : ℝ) + -Real.log (2 * Real.sin (tetAngle₂ (ray φ r))) * u
      + -Real.log (2 * Real.sin (tetAngle₃ (ray φ r))) * -u
      = -Real.log r * u := by
    have hl : Real.log (2 * Real.sin (tetAngle₃ (ray φ r)))
        - Real.log (2 * Real.sin (tetAngle₂ (ray φ r))) = -Real.log r := hlos
    linear_combination u * hl
  rw [hval] at hsum
  exact hsum


end QOU.Knot.KummerRadial
