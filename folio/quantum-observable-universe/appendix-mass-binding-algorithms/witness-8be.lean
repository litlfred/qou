import QOU.MassTheory.PauliWitness.CharacterRatio

/-!
Pauli witness for 8Be (Z = N = 4): the nucleus element has 6 proton pairs,
6 neutron pairs and 16 mixed pairs. On it the alternating and symmetric
one-dimensional characters of H_A(q) agree, so its Pauli ratio is exactly 1.
-/

namespace QOU.MassTheory.PauliWitness

/-- Pauli witness for 8Be: `χ_(1^A) = χ_(A)` on the nucleus element. -/
theorem witness_8Be {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    ((List.replicate 6 CrossingType.pp ++ List.replicate 6 CrossingType.nn ++
        List.replicate (2 * 8) CrossingType.pn).map (altChar q qi)).prod
      = ((List.replicate 6 CrossingType.pp ++ List.replicate 6 CrossingType.nn ++
        List.replicate (2 * 8) CrossingType.pn).map (symChar q qi)).prod :=
  altChar_eq_symChar_balanced q qi hq 6 8

end QOU.MassTheory.PauliWitness
