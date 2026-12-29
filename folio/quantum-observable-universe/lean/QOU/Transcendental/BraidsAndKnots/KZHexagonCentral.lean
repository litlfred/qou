import QOU.Transcendental.BraidsAndKnots.KZShiftPhi
import QOU.Transcendental.BraidsAndKnots.KZHexagon

/-!
# The hexagon with a central total residue

Stage S3 prerequisite of bean `qou-zoyv`. `KZHexagon.hexagon` is stated with the residue at
infinity `C = −A − B`. In the Drinfeld category the three residues are `t₁₂, t₁₃, t₂₃` and
`T = t₁₂ + t₁₃ + t₂₃` commutes with each of them. Then `C = t₁₃ − T`, and shift invariance
(`KZShiftPhi`) removes `T` from the associators. What remains is

  `e^{−iπA} Φ(C', A) e^{−iπC'} Φ(B, C') e^{−iπB} Φ(A, B) = e^{−iπT}`,   `T = A + B + C'`

(`hexagon_central`), whenever `T` commutes with `A, B, C'`. Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S3)

Archimedean step: T3 `commute_eπ`. The remaining 6 statement(s) of this file are one per module in the `KZHexagonCentral/` chain; import `QOU.Transcendental.BraidsAndKnots.KZHexagonCentral.HexagonRearranged` for all of them.

-/

namespace QOU.KZ.KZHexagonCentral

open QOU.KZ.FuchsianFormal QOU.KZ.FuchsianParam QOU.KZ.AssociatorKZ QOU.KZ.KZPentagon
  QOU.KZ.KZHexagon QOU.KZ.KZShiftPhi

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- `NormedSpace.exp` lemmas need a `ℚ`-algebra structure; restrict scalars from `ℂ`
(Lean v4.35 port: Mathlib now states them over `ℚ`). -/
noncomputable local instance (priority := 10) normedAlgebraRatOfCR : NormedAlgebra ℚ R :=
  NormedAlgebra.restrictScalars ℚ ℂ R

/-- `Φ(A, B)` commutes with anything commuting with `A` and `B`. -/
theorem commute_Φ {c A B : R} (hA : NonResonant A) (hB : NonResonant B) (hcA : Commute c A)
    (hcB : Commute c B) : Commute c (Φ A B hA hB) :=
  KZShift.commute_phiKZ A B c _ _ _ _ _ _ hcA hcB (commute_H0 hA hcA hcB) (commute_H0 hB hcB hcA)

omit [CompleteSpace R] in
theorem commute_eπ {c X : R} (h : Commute c X) : Commute c (eπ X) :=
  Commute.exp_right (h.smul_right _)


end QOU.KZ.KZHexagonCentral
