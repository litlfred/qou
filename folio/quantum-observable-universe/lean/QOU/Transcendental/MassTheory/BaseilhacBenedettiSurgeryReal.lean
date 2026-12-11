import QOU.Transcendental.MassTheory.BaseilhacBenedettiSurgeryReal.StateSumDecPrimePrimeEq

/-!
# QOU.Transcendental.MassTheory.BaseilhacBenedettiSurgeryReal — Complex Flattening Layer

-- Ref: [baseilhac-benedetti2007] S. Baseilhac, R. Benedetti, *Quantum hyperbolic geometry*,
--   Algebr. Geom. Topol. 7 (2007), §6.2, Lemma 6.3 and Thm 6.4, pp. 897–899.

Complex logarithmic flattening layer (`Complex.log` + `Real.pi * I`) behind `QOU/Transcendental/`;
the `[CommRing R]` state-sum factorization core and `[Field K]` cross-ratio product live in
`QOU/MassTheory/BaseilhacBenedettiSurgery.lean`.

The earlier steps of this file are a chain of modules under `BaseilhacBenedettiSurgeryReal/`, one
archimedean step each (issue #12834).

Archimedean step: T1 surgery_formula_of_first
-/

namespace QOU.Mass.BaseilhacBenedetti
open Complex
variable {N : ℕ}

theorem surgery_formula_of_first (S : CuspedSurgeryQHG N)
    (h : EqUpToRoot N S.HW (stateSum S.dec'')) : BaseilhacBenedettiThm64 S :=
  ring_surgery_formula_of_first S.toRing h

end QOU.Mass.BaseilhacBenedetti
