# Why nucleons would sit on the FCC lattice (2026-12-27)

**Scope:** named choice N48. **Issue:** #21015. **Decision:** DR-3470. No measured value enters and no number changes.

## Verdict

1. **The earlier closure of N48 does not hold.** It said that FCC is the only close-packed stacking whose tetrahedra can carry four different spin-isospin states. Every close-packed stacking can (`prop:four-states-on-every-close-packing`, Lean `QOU.Nuclear.StackingFourStates.four_states`). The rule needed was that two tetrahedra never share a face, and that is a premise. The theorems about it in `PostLandingNTableClosures` §1 are correct as stated.
2. **N48 is equivalent to a simpler choice.** In the endless close packing, FCC is the same as: every contact is matched by the opposite one, so lines of touching nucleons run straight on (`prop:straight-contacts-force-fcc`, Lean `QOU.Nuclear.StraightContactsFCC.straight_contacts_fcc`).
3. **There is part of a reason for that choice, not a derivation.** See below.

## Part of a reason (by hand, not in the paper)

- Draw the Borromean rings of a nucleon as three ellipses in the coordinate planes, a standard placing. Reversal through the centre carries each ring to itself and keeps its direction, so u, u and d stay in place.
- Reversal commutes with every rotation, so neighbours need not be lined up with one another.
- Reversal turns every crossing over and exchanges q and 1/q. The ruled bond is unchanged: 1/q - σ⁻¹ = 1/q - (σ - q + 1/q) = q - σ. So is the trace of the nucleon (`prop:antiparticle-crossing-reversal`).

So **if** the places where neighbours attach are fixed by the nucleon's own link, they come in opposite pairs, and if all of them are filled the contacts are matched. Nothing in the paper says that the link fixes those places.

The link alone does not pick the twelve FCC directions either. The points (0, ±s, ±t) and their cyclic permutations have the same symmetry for all s and t: s = t is the FCC neighbourhood and t/s = 1.618 the icosahedron.

## Limits

- The proposition puts nucleons on FCC places. It does not say that every place is filled.
- It needs lines of contacts without end, so it says nothing about the surface of a nucleus.

## Literature

- All close-packed stackings have the same, greatest density: Hales and others, `hales2017`, cited in N48.
- A web search on 2026-12-27 for packings kept by reversal through each centre found no statement of `prop:straight-contacts-force-fcc`. The search was short; the result may well be known.

## Earlier notes that already doubted the closure

- `2026-12-07-qou-d2cu-undeclared-choices.md` item 1: densest packing does not single out FCC.
- `2026-12-11-n-table-drain-check.md`: N48 adds a new premise.
- `2026-12-26-nucleon-exclusion-and-odd-odd.md`: the row uses an exclusion between nucleons that the paper does not state.
