/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.LowerWronskAddInt

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `S_low`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `S_low`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash cutPlane entries_det jfac_mul actT_mul latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant kappaU img IsModularOffResonant BothLoci)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta)

open scoped MatrixGroups

variable {n : ℕ}

/-- the values of `contCocycleS` and `contCocycleSInv` on the lower half plane -/
theorem S_low (k : ℤ) {z τ : ℂ} {p : Param n} (h : τ.im < 0) (hr : RegularPoint z p τ) (hE : PrefactorRegular z p τ) :
    contCocycleS z p (τ + k) = lowerCocycle (invShift k) z p τ ∧ contCocycleSInv z p (τ + k) = Ring.inverse (lowerCocycle (invShift k) z p τ) := by
  have h' : (τ + k).im < 0 := by simpa using h
  have hj := jfac_ne_low (invShift k) h
  have r1 := (hr.add k).rp
  have r2 : PrefactorRegular z p (τ + k) := fun j h1 => hE j (lat_add k h1)
  have r3 := hE.act (invShift k) hj
  have r4 := (hr.act (invShift k) hj).rp
  have h3 := actT_im_low (invShift k) h
  rw [jfac_invShift] at hj
  rw [jfac_invShift, actT_invShift] at r3 r4
  rw [actT_invShift] at h3
  have hd : (fun j : Fin (n + 1) => (diagWeight (τ + k)⁻¹ j)⁻¹) = fun i => (τ + k) ^ kappaU i := funext fun j => by
    unfold diagWeight kappaU; split_ifs <;> simp
  have e1 : contCocycleS z p (τ + k) = lowerCocycle (invShift k) z p τ := by rw [contCocycleS_low h' r1 r2 r3, lowerCocycle, jfac_invShift, actT_invShift, lowerWronsk_add_int, hd]
  refine ⟨e1, ?_⟩
  have u1 := lowerWronsk_unit h' r1 r2
  have u2 := lowerWronsk_unit h3 r4 r3
  rw [← e1]
  refine (inverse_eq_of_mul_eq_one ?_).symm
  rw [contCocycleS_low h' r1 r2 r3, contCocycleSInv_low h' r1 r2 r3, ← mul_assoc, ← mul_assoc, Ring.inverse_mul_cancel_right _ _ u1, mul_assoc _ (scale _) (scale _), scale_mul,
    show (fun i : Fin (n + 1) => (diagWeight (τ + k)⁻¹ i)⁻¹ * diagWeight (τ + k)⁻¹ i) = fun _ => 1 from funext fun i => inv_mul_cancel₀ (diagWeight_ne (inv_ne_zero hj) i), scale_one, mul_one,
    Ring.mul_inverse_cancel _ u2]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
