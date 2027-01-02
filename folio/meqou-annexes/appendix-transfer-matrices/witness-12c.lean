import QOU.MassTheory.PauliWitness.CharacterRatio

/-!
Pauli witness for 12C (Z = N = 6): the nucleus element has 15 proton pairs,
15 neutron pairs and 36 mixed pairs. On it the alternating and symmetric
one-dimensional characters of H_A(q) agree, so its Pauli ratio is exactly 1.
-/

namespace QOU.MassTheory.PauliWitness

/-- Pauli witness for 12C: `χ_(1^A) = χ_(A)` on the nucleus element. -/
theorem witness_12C {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    ((List.replicate 15 CrossingType.pp ++ List.replicate 15 CrossingType.nn ++
        List.replicate (2 * 18) CrossingType.pn).map (altChar q qi)).prod
      = ((List.replicate 15 CrossingType.pp ++ List.replicate 15 CrossingType.nn ++
        List.replicate (2 * 18) CrossingType.pn).map (symChar q qi)).prod :=
  altChar_eq_symChar_balanced q qi hq 15 18

end QOU.MassTheory.PauliWitness
