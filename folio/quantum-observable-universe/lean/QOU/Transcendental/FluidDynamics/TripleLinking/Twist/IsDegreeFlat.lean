import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IHtpTrans
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IsConjTwistTrans
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.UMapExistsSmooth

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: `flat`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

Archimedean step: T2 `flat`

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- A map that does not depend on one coordinate has the degree `0`. -/
theorem IsDegree.flat (hD : IsDegree D) {w : E3 → ℍ[ℝ]} (h : UMap w) (i : Fin 3) (hi : ∀ x, w (zeroAt i x) = w x) : D w = 0 := by
  obtain ⟨g, cg, ug, H⟩ := h.exists_smooth
  have cz : Continuous (zeroAt i) := (contDiff_zeroAt (n := 0) i).continuous
  have ug' : UMap fun x => g (zeroAt i x) := ⟨ug.cont.comp cz, isPer_zeroAt ug.per i, fun x => ug.unit _⟩
  have cg' : ContDiff ℝ 1 fun x => g (zeroAt i x) := cg.comp (contDiff_zeroAt i)
  have e : D w = D fun x => g (zeroAt i x) := by
    obtain ⟨H, cH, pH, uH, H0, H1⟩ := H
    exact hD.htp ⟨fun q => H (q.1, zeroAt i q.2), cH.comp (continuous_fst.prodMk (cz.comp continuous_snd)), fun t => isPer_zeroAt (pH t) i, fun q => uH _,
      fun x => (H0 _).trans (hi x), fun x => H1 _⟩
  have z : ∀ x, volPull (fun x => g (zeroAt i x)) x = 0 := fun x => by
    have d : pDer (fun x => g (zeroAt i x)) i x = 0 := by rw [pDer_zeroAt cg]; simp
    have l : logL (fun x => g (zeroAt i x)) i x = 0 := by rw [logL, d, mul_zero]
    rw [volPull]
    have i3 : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    rcases i3 with rfl | rfl | rfl <;> rw [l] <;> simp [vol3]
  have : (D w : ℝ) = 0 := by
    rw [e, hD.smooth ug' cg', sphDeg]
    simp [z]
  exact_mod_cast this

end QOU.TripleLinking
