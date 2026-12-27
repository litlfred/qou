import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.FigureEightVolumeIrrationalIff

/-!
# Irrationality and linear-independence statements for two QOU volumes

Conjecture audit, chunk C (2026-11-28): `conj:single-volume-irrationality` and
`conj:borel-zagier-qou-volumes`.

The earlier carrier `QOU.Archimedean.SingleVolumeIrrationality` takes the volumes as free real fields,
so `√2`, `√3`, … inhabit it; it says nothing about knot volumes.  Here the
numbers are defined as explicit convergent series:

* `catalanConstant = ∑_{n ≥ 0} (-1)^n / (2n+1)^2` (Catalan's constant `G`);
* `clausenPiThird = ∑_{k ≥ 1} sin(kπ/3) / k^2` (the Clausen value `Cl₂(π/3)`).

By Thurston and Milnor, `Vol(S³ ∖ Borromean rings) = 8G` and
`Vol(S³ ∖ 4₁) = 2 Cl₂(π/3)`.  Those two identities are literature facts, not
proved here; the Lean statements below are about the series values.

Statements (no instance, nothing assumed):

* `BorromeanVolumeIrrational`: `8G` is irrational.  Equivalent to the
  irrationality of Catalan's constant (`borromeanVolumeIrrational_iff`),
  a well-known open problem.
* `FigureEightVolumeIrrational`: `2 Cl₂(π/3)` is irrational (open).
* `FigureEightBorromeanLinIndep`: `2 Cl₂(π/3)` and `8G` are ℚ-linearly
  independent (open).
* `volFiveTwoBloch`: three times the Bloch–Wigner dilogarithm
  `D = BlochWigner_lob` summed over the roots of `z³ − z² + 1` in the upper
  half plane.  That cubic has one real root and one conjugate pair, so the sum
  has exactly one term, `z ≈ 0.87744 + 0.74486 i`, and `3 D(z) = 2.82812…`,
  the volume of `S³ ∖ 5₂` (three ideal tetrahedra of shape `z`; Neumann–Zagier,
  SnapPea).  The one-term count and the volume identity are cited, not proved.
* Linear independence does not imply irrationality; see `MathlibExt.LinIndepScalarMember`.
* `FiveTwoVolumeIrrational`, `QOUVolumesIrrational` (all three irrational) and
  `QOUVolumesLinIndep` (all three ℚ-linearly independent): the full statements
  of the two conjectures.  `QOUVolumesLinIndep.twoVolumes` shows the
  three-volume statement implies the two-volume one.

`catalan_summable` and `clausenPiThird_summable` show the series converge, so
each `tsum` is the genuine sum and not the junk value `0`.

The earlier steps of this file are a chain of modules under `VolumeIrrationalityStatements/`, one
archimedean step each (issue #12834).

Archimedean step: T1 QOUVolumesLinIndep.twoVolumes
-/

namespace QOU.Transcendental.Volumes
open Real

open Polynomial in
/-- The 5₂ shape cubic `z³ − z² + 1` over `ℂ`. -/
noncomputable def fiveTwoShapeCubic : ℂ[X] := X ^ 3 - X ^ 2 + 1

/-- `3 · Σ D(z)` over the roots `z` of `z³ − z² + 1` with `Im z > 0`; this is
    `Vol(S³ ∖ 5₂) = 2.82812…` (one root, cited). -/
noncomputable def volFiveTwoBloch : ℝ :=
  3 * ∑ z ∈ ((fiveTwoShapeCubic.aroots ℂ).toFinset.filter (fun z => 0 < z.im)),
    BlochWignerLobachevsky.BlochWigner_lob z

/-- **Lean statement** of the `5₂` part of `conj:single-volume-irrationality`. -/
def FiveTwoVolumeIrrational : Prop := Irrational volFiveTwoBloch

/-- **Lean statement** of `conj:single-volume-irrationality`: the three volumes
    `2 Cl₂(π/3)`, `3 D(z_{5₂})` and `8G` are each irrational. -/
def QOUVolumesIrrational : Prop :=
  FigureEightVolumeIrrational ∧ FiveTwoVolumeIrrational ∧ BorromeanVolumeIrrational

/-- **Lean statement** of `conj:borel-zagier-qou-volumes`: the three volumes are
    linearly independent over `ℚ`. -/
def QOUVolumesLinIndep : Prop :=
  LinearIndependent ℚ ![volFigureEightSeries, volFiveTwoBloch, volBorromeanSeries]

/-- The three-volume independence implies the two-volume one. -/
theorem QOUVolumesLinIndep.twoVolumes (h : QOUVolumesLinIndep) :
    FigureEightBorromeanLinIndep := by
  unfold QOUVolumesLinIndep at h
  unfold FigureEightBorromeanLinIndep
  have hf : Function.Injective (![0, 2] : Fin 2 → Fin 3) := by decide
  have := h.comp _ hf
  convert this using 1
  funext i
  fin_cases i <;> rfl

end QOU.Transcendental.Volumes
