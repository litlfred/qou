# Coherent strands, full turns and roots of q

1 January 2027. No measured value is used. Carl's tap is in `docs/coordination/owner-rulings.md` (21:59 UTC).

## Literature

- On main: `prop:coherent-strands`, `thm:volume-form-root-of-q` and `def:strand-force`. No page joined the three.
- That the solutions of r^k = q form a torsor under the k-th roots of unity is the standard start of Kummer theory. Nothing new is claimed.
- The pages on main with "Kummer" in the title treat the divisibility of a class in H², Kummer congruences, or a dilogarithm. None of them is about the roots of q that volume forms ask for.

## Lean

`QOU/StandardModel/CoherentRootsAndTurns.lean`, standard axioms.

| Statement | Lean |
|---|---|
| A full turn has the factors c² and t²c² | `CrossingRatio.turn` |
| Equal turn ratios mean equal t up to a unit of square 1 | `turn_ratio_iff` |
| The solutions of r^k q = 1 form a torsor | `root_torsor` |
| A square root and a cube root of one q are one sixth root | `sixthRootEquiv` |

## What stays open

- Coherence does not choose the root.
- `rem:hochschild-kummer-connection` asks for a lock between sectors. Axiom S0 supplies it for the q of V and the q of W. The cross twists are not covered.
