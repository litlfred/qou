# The pairing term of the alpha particle counts a bond twice

**Date:** 2026-12-24. **Lean:** `QOU/Nuclear/PairingBeyondTheBond.lean`. **Status:** nothing is wired. No scored value, block or table changes. AME2020 is
used for the scores only.

## Literature and corpus

The pairing energies are Racah's seniority formula (1943) in Kerman's quasi-spin form (1961), proved in
`QOU/Nuclear/QuasiSpinSeniorityStaggering.lean`. The [⁴He deficit note](2026-12-06-he4-binding-deficit.md) and its
[second round](2026-12-06-he4-singlet-residual-and-joint-alpha-score.md) split the tetrahedron into edges, faces and cell and left a
remainder of about 1.8 MeV at full edge share, without a pairing term. The term discussed here was added later.

## The term

The producer adds `(3/2) w_tet/√A` to every light even-even nucleus. For ⁴He this is 2.545 MeV, on top of the full tetrahedron. The size
is a reading (`docs/audits/2026-12-11-derived-pairing-gap.md`), not a derivation.

## What is proved

On a level with room for Ω pairs, the pairing force on one pair is its own bond, `-G`, plus the part that moves the pair to another slot.

* With one slot the second part is zero (`scatter_one_slot`, `force_one_slot`).
* The energy of one pair is `-ΩG`, so beyond the bond it gains `-(Ω - 1)G` (`pairing_beyond_bond`).
* A proton pair and a neutron pair with one slot each have together exactly their two bonds (`two_kinds_one_slot`).

## What is assumed

The lowest level of ⁴He holds one proton pair and one neutron pair, so Ω = 1 for each. The premise is that the like bond of the
tetrahedron is the energy `G` of that pair. Then the added term counts the two like bonds a second time. The premise is not proved. It says nothing
about ⁸Be, ¹²C and heavier nuclei, where Ω > 1 and the part that moves pairs is present.

## Effect

Preregistered before the run (`PREREGISTRATION-alpha-pairing.md`, project files, `one-radius-2026-12-24/`). SW is the producer with the derived volume,
surface and edge energy and one radius. ODE also has the contact and tensor halves of the symmetry energy. "A" drops the term in ⁴He and in ⁸Be, which
is built from two ⁴He.

| Arm | Alpha, 1051 decays | Binding, 2548 nuclei | Binding, A ≤ 16 | ⁴He minus measured |
|---|---|---|---|---|
| SW | 52.1 % | 0.787 % | 4.07 % | +1.22 MeV |
| SWA | 15.9 % | 0.787 % | 4.38 % | −1.33 MeV |
| ODE | 47.6 % | 0.432 % | 4.07 % | +1.22 MeV |
| ODEA | 15.4 % | 0.432 % | 4.38 % | −1.33 MeV |

Beta does not change. ⁴He itself is not better: its error changes sign and is slightly larger. The alpha score improves because the
heavy decays had about 2 MeV too much energy. The reason for dropping the term is the double count, not the score. In
today's production, with its two radii, the same change makes the alpha error worse (17.9 to 32.5 %), because errors cancel there.

## Open

* Prove or refute that the like bond is the energy of the pair.
* The missing 1.33 MeV of ⁴He.
