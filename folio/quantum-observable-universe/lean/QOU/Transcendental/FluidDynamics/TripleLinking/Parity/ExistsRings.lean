import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwSymm
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.OffLoopOfKnot

/-!
# The comparison of two links is even: `exists_rings`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `exists_rings`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- The rings around the two knots of a pair, as pairs of knots with the third knot as a loop. -/
lemma exists_rings {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) :
    ∃ m n : ℝ → S3, OffLoop X Y r m 0 1 ∧ OffLoop X Y r n 1 0 ∧
      (KnotPair m X ∧ IsLink m X 1 ∧ OffLoop m X 1 Y r 0) ∧ (KnotPair Y m ∧ IsLink Y m 0 ∧ OffLoop Y m 0 X 1 r) ∧
      (KnotPair Y n ∧ IsLink Y n 1 ∧ OffLoop Y n 1 X 0 r) ∧ (KnotPair n X ∧ IsLink n X 0 ∧ OffLoop n X 0 Y r 1) := by
  obtain ⟨m, km, om, m1, m2⟩ := exists_ring h
  obtain ⟨n, kn, on, n1, n2⟩ := exists_ring h.symm
  have pmX : KnotPair m X := ⟨km, h.hX, fun s t => ((om s).1 t).symm⟩
  have pYm : KnotPair Y m := ⟨h.hY, km, fun s t => (om t).2 s⟩
  have pYn : KnotPair Y n := ⟨h.hY, kn, fun s t => (on t).1 s⟩
  have pnX : KnotPair n X := ⟨kn, h.hX, fun s t => ((on s).2 t).symm⟩
  have lYX := isLink_symm hr
  exact ⟨m, n, .of_knot h.curves hr km om m2 m1, .of_knot h.curves hr kn (fun s => ⟨(on s).2, (on s).1⟩) n1 n2,
    ⟨pmX, m1, .of_knot pmX.curves m1 h.hY (fun s => ⟨fun t => ((om t).2 s).symm, fun t => h.disj t s⟩) lYX (isLink_symm m2)⟩,
    ⟨pYm, isLink_symm m2, .of_knot pYm.curves (isLink_symm m2) h.hX (fun s => ⟨fun t => (h.disj s t).symm, fun t => ((om t).1 s).symm⟩) (isLink_symm m1) hr⟩,
    ⟨pYn, isLink_symm n1, .of_knot pYn.curves (isLink_symm n1) h.hX (fun s => ⟨fun t => (h.disj s t).symm, fun t => ((on t).2 s).symm⟩) (isLink_symm n2) hr⟩,
    pnX, n2, .of_knot pnX.curves n2 h.hY (fun s => ⟨fun t => ((on t).1 s).symm, fun t => h.disj t s⟩) lYX (isLink_symm n1)⟩

end QOU.TripleLinking
