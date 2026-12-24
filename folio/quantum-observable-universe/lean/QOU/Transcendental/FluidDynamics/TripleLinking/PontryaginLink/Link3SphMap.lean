import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.ContDiffChar
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.KnotClosedCurve
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.NrmChar
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.PerChar
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.SliceIntEq

/-!
# Pontryagin's invariant of three-component links: `sphMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink`.

Archimedean step: T2 `sphMap`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The characteristic map of a link as a map of the 3-torus to the 2-sphere with degrees `p`, `q`, `r`. -/
theorem Link3.sphMap {L : Link3} {p q r : ℤ} (h : L.HasLinking p q r) : SphMap (fun x => qI (L.char x)) ![p, q, r] := by
  obtain ⟨hp, hq, hr⟩ := h
  have cX := L.hX.closedCurve
  have cY := L.hY.closedCurve
  have cZ := L.hZ.closedCurve
  refine ⟨qI.contDiff.comp L.contDiff_char, fun x i => ?_, fun x => ?_, fun x => isIm_quatI _, fun i s => ?_⟩
  · have := L.per_char x i
    simp only [this]
  · rw [norm_qI, L.nrm_char]
  · fin_cases i
    · show sliceInt _ 0 s = 4 * π * (p : ℝ)
      rw [sliceInt_eq L.contDiff_char L.nrm_char 0 s (P := fun a b => ![s, a, b]) (Or.inl (by funext a b j; fin_cases j <;> rfl))
        (fun a b => hasDerivAt_pi.2 fun j => by fin_cases j <;> simp [hasDerivAt_const, hasDerivAt_id'])
        (fun a b => hasDerivAt_pi.2 fun j => by fin_cases j <;> simp [hasDerivAt_const, hasDerivAt_id'])]
      congr 1
      have a1 : ∀ t ∈ Icc (0 : ℝ) 1, L.Y t ≠ L.X s := fun t _ => (L.hXY s t).symm
      have a2 : ∀ u ∈ Icc (0 : ℝ) 1, L.Z u ≠ L.X s := fun u _ => L.hZX u s
      exact (degInt_charMap cY cZ (fun t _ u _ => L.hYZ t u) a1 a2).trans (hp _ a1 a2)
    · show sliceInt _ 1 s = 4 * π * (q : ℝ)
      rw [sliceInt_eq L.contDiff_char L.nrm_char 1 s (P := fun a b => ![b, s, a]) (Or.inr (by funext a b j; fin_cases j <;> rfl))
        (fun a b => hasDerivAt_pi.2 fun j => by fin_cases j <;> simp [hasDerivAt_const, hasDerivAt_id'])
        (fun a b => hasDerivAt_pi.2 fun j => by fin_cases j <;> simp [hasDerivAt_const, hasDerivAt_id'])]
      congr 1
      have a1 : ∀ t ∈ Icc (0 : ℝ) 1, L.Z t ≠ L.Y s := fun t _ => (L.hYZ s t).symm
      have a2 : ∀ u ∈ Icc (0 : ℝ) 1, L.X u ≠ L.Y s := fun u _ => L.hXY u s
      refine Eq.trans ?_ ((degInt_charMap cZ cX (fun t _ u _ => L.hZX t u) a1 a2).trans (hq _ a1 a2))
      congr 1; funext a b; exact (charMap_cyc _ _ _).symm
    · show sliceInt _ 2 s = 4 * π * (r : ℝ)
      rw [sliceInt_eq L.contDiff_char L.nrm_char 2 s (P := fun a b => ![a, b, s]) (Or.inl (by funext a b j; fin_cases j <;> rfl))
        (fun a b => hasDerivAt_pi.2 fun j => by fin_cases j <;> simp [hasDerivAt_const, hasDerivAt_id'])
        (fun a b => hasDerivAt_pi.2 fun j => by fin_cases j <;> simp [hasDerivAt_const, hasDerivAt_id'])]
      congr 1
      have a1 : ∀ t ∈ Icc (0 : ℝ) 1, L.X t ≠ L.Z s := fun t _ => (L.hZX s t).symm
      have a2 : ∀ u ∈ Icc (0 : ℝ) 1, L.Y u ≠ L.Z s := fun u _ => L.hYZ u s
      refine Eq.trans ?_ ((degInt_charMap cX cY (fun t _ u _ => L.hXY t u) a1 a2).trans (hr _ a1 a2))
      congr 1; funext a b; exact charMap_cyc _ _ _

end QOU.TripleLinking
