import QOU.MassTheory.PauliWitness.CharacterRatio

/-!
Pauli witness for 4He (Z = N = 2): the nucleus element has 1 proton pairs,
1 neutron pairs and 4 mixed pairs. On it the alternating and symmetric
one-dimensional characters of H_A(q) agree, so its Pauli ratio is exactly 1.
-/

namespace QOU.MassTheory.PauliWitness

/-- Pauli witness for 4He: `χ_(1^A) = χ_(A)` on the nucleus element. -/
theorem witness_4He {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    ((List.replicate 1 CrossingType.pp ++ List.replicate 1 CrossingType.nn ++
        List.replicate (2 * 2) CrossingType.pn).map (altChar q qi)).prod
      = ((List.replicate 1 CrossingType.pp ++ List.replicate 1 CrossingType.nn ++
        List.replicate (2 * 2) CrossingType.pn).map (symChar q qi)).prod :=
  altChar_eq_symChar_balanced q qi hq 1 2

end QOU.MassTheory.PauliWitness
