import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicCurve.ClosedCurveOfSmooth
import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicCurve.Defs

/-!
# The characteristic map along three closed curves: `sphMap_charQ`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicCurve`.

Archimedean step: T2 `sphMap_charQ`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The characteristic map of three disjoint smooth closed curves** has their linking numbers as degrees. -/
theorem sphMap_charQ {X Y Z : ℝ → S3} (sX : ContDiff ℝ 1 fun s => (X s).v) (sY : ContDiff ℝ 1 fun s => (Y s).v) (sZ : ContDiff ℝ 1 fun s => (Z s).v)
    (pX : ∀ s, X (s + 1) = X s) (pY : ∀ s, Y (s + 1) = Y s) (pZ : ∀ s, Z (s + 1) = Z s) (hXY : ∀ s t, X s ≠ Y t) (hYZ : ∀ t u, Y t ≠ Z u)
    (hZX : ∀ u s, Z u ≠ X s) {p q r : ℤ} (hp : IsLink Y Z p) (hq : IsLink Z X q) (hr : IsLink X Y r) : SphMap (charQ X Y Z) ![p, q, r] := by
  have cX := closedCurve_of_smooth sX pX
  have cY := closedCurve_of_smooth sY pY
  have cZ := closedCurve_of_smooth sZ pZ
  let g : E3 → E3 := fun x => charMap (X (x 0)) (Y (x 1)) (Z (x 2))
  have h0 : ∀ x : E3, confF (X (x 0)) (Y (x 1)) (Z (x 2)) ≠ 0 := fun x => confF_ne (hXY _ _).symm (hZX _ _) (hYZ _ _)
  have pr : ∀ (i : Fin 3) {X : ℝ → S3}, (ContDiff ℝ 1 fun s => (X s).v) → ContDiff ℝ 1 fun x : E3 => (X (x i)).v := fun i _ h => h.comp (contDiff_apply ℝ ℝ i)
  have hg : ContDiff ℝ 1 g := by
    have c := contDiff_confF (pr 0 sX) (pr 1 sY) (pr 2 sZ)
    refine contDiff_iff_contDiffAt.2 fun x => ?_
    exact (((contDiffAt_nrm (h0 x)).comp x c.contDiffAt).inv (nrm_ne (h0 x))).smul c.contDiffAt
  have hn : ∀ x, nrm (g x) = 1 := fun x => nrm_unitV (h0 x)
  refine ⟨qI.contDiff.comp hg, fun x i => congrArg qI ?_, fun x => ?_, fun x => isIm_quatI _, fun i s => ?_⟩
  · fin_cases i <;> simp [pX, pY, pZ]
  · rw [charQ, norm_qI]; exact hn x
  · fin_cases i
    · show sliceInt (fun x => qI (g x)) 0 s = 4 * π * (p : ℝ)
      rw [sliceInt_eq hg hn 0 s (P := fun a b => ![s, a, b]) (Or.inl (by funext a b j; fin_cases j <;> rfl))
        (fun a b => hasDerivAt_pi.2 fun j => by fin_cases j <;> simp [hasDerivAt_const, hasDerivAt_id'])
        (fun a b => hasDerivAt_pi.2 fun j => by fin_cases j <;> simp [hasDerivAt_const, hasDerivAt_id'])]
      congr 1
      have a1 : ∀ t ∈ Icc (0 : ℝ) 1, Y t ≠ X s := fun t _ => (hXY s t).symm
      have a2 : ∀ u ∈ Icc (0 : ℝ) 1, Z u ≠ X s := fun u _ => hZX u s
      exact (degInt_charMap cY cZ (fun t _ u _ => hYZ t u) a1 a2).trans (hp _ a1 a2)
    · show sliceInt (fun x => qI (g x)) 1 s = 4 * π * (q : ℝ)
      rw [sliceInt_eq hg hn 1 s (P := fun a b => ![b, s, a]) (Or.inr (by funext a b j; fin_cases j <;> rfl))
        (fun a b => hasDerivAt_pi.2 fun j => by fin_cases j <;> simp [hasDerivAt_const, hasDerivAt_id'])
        (fun a b => hasDerivAt_pi.2 fun j => by fin_cases j <;> simp [hasDerivAt_const, hasDerivAt_id'])]
      congr 1
      have a1 : ∀ t ∈ Icc (0 : ℝ) 1, Z t ≠ Y s := fun t _ => (hYZ s t).symm
      have a2 : ∀ u ∈ Icc (0 : ℝ) 1, X u ≠ Y s := fun u _ => hXY u s
      refine Eq.trans ?_ ((degInt_charMap cZ cX (fun t _ u _ => hZX t u) a1 a2).trans (hq _ a1 a2))
      congr 1; funext a b; exact (charMap_cyc _ _ _).symm
    · show sliceInt (fun x => qI (g x)) 2 s = 4 * π * (r : ℝ)
      rw [sliceInt_eq hg hn 2 s (P := fun a b => ![a, b, s]) (Or.inl (by funext a b j; fin_cases j <;> rfl))
        (fun a b => hasDerivAt_pi.2 fun j => by fin_cases j <;> simp [hasDerivAt_const, hasDerivAt_id'])
        (fun a b => hasDerivAt_pi.2 fun j => by fin_cases j <;> simp [hasDerivAt_const, hasDerivAt_id'])]
      congr 1
      have a1 : ∀ t ∈ Icc (0 : ℝ) 1, X t ≠ Z s := fun t _ => (hZX s t).symm
      have a2 : ∀ u ∈ Icc (0 : ℝ) 1, Y u ≠ Z s := fun u _ => hYZ u s
      refine Eq.trans ?_ ((degInt_charMap cX cY (fun t _ u _ => hXY t u) a1 a2).trans (hr _ a1 a2))
      congr 1; funext a b; exact charMap_cyc _ _ _

end QOU.TripleLinking
