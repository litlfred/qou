# Does stability make every bond neutral? (2027-01-02)

Bean qou-6ldx. Owner's remarks: "It wouldn't be stable in qILP" (14:38:36Z), "Does not meet least action principles"
(14:38:57Z), "Maybe only in certain q regimes" (14:39:54Z). No measured value is used.

## Literature

- In the paper: `prop:least-action-principle` (for positive braids the dequantised action is the number of crossings),
  `def:fixed-strand-q-ilp` (crossings are the first cost), `prop:port-budget-neutral-nucleons` (the circle).
- `2026-12-27-q-ilp-with-a-fixed-number-of-strands.md`, section 3: two nucleons cost 12 crossings apart and at least 16
  joined (by hand). `2026-11-28-nucleon-threshold-and-pair-window.md`: the edges in q for nucleons and pairs.
- That a permutation with c cycles on m moved points needs m - c transpositions is standard. No claim of novelty.

## Result

| Question | Answer | Status |
|---|---|---|
| Are the two arguments the same? | Only for positive braids, where the number of crossings (the first cost of the q-ILP) is the action. Nucleon cores contain inverse letters, so for them the two are not shown to agree. | proved for positive braids |
| Does it exclude bonds that are not neutral? | Yes among exchanges that move the same even number of strands. Then a nucleon has at most three bonds. For an odd number the least cost leaves one loop of three over: its bonds need not be neutral, and a nucleon in it can have four bonds. | Lean for the even case |
| The circle of seven | at least 14 crossings for 21 strands (the exact minimum is 15, by enumerating all 6^7 exchanges with this flux); ten neutral bonds need 10 for 20 | Lean for 14; the ten swaps by hand |
| Does q matter for the crossing count? | No. | |
| With the weight z = q^3/(q^2+1) for each crossing | At a fixed even number of moved strands, swaps weigh most exactly when q^3 < q^2 + 1, q below about 1.4656. With the rank-three weight q^5/(q^4+q^2+1) the edge is q^5 = q^4 + q^2 + 1, about 1.5701. | Lean for the inequalities |
| When do bonded pairs stop passing the confinement test? | At (q - 1/q)^2 = (sqrt 19 - 3)/2, q about 1.4937; single nucleons last to (q - 1/q)^2 = sqrt 3 - 1, about 1.5155. | nucleons: Lean; pairs: exact for bond words up to length 8, numerical up to 40 |

## What is not shown

- **That bonds form.** With the number of moved strands free, no exchange at all costs least. What pays for a bond is open.
- **If each bond earned the same gain whatever it carries**, the circle could win: it has 21 bonds and neutral bonds allow
  at most 10. So the gain has to belong to the exchanged strands, not to the bond.
- **The q-ILP as defined** (at the time; changed later the same day, see
  [the q-ILP with exchanges](2027-01-02-q-ilp-with-exchanges.md)). It asks each particle's strands to close on themselves. That excludes every exchange of strands
  between nucleons: the circle, and the neutral swaps too. In the 27 Dec audit "joined and neutral" means zero linking, with
  every strand returning to its own nucleon. So this result is not a statement about that q-ILP.
- **The axioms.** S0 and S1 of the Standard Model do not give neutral bonds: the circle is a permutation of strands, so it
  is a braid in any model of them.
- **The cap min(1, 3/d).** Only the limit of three follows. That all ports are used, and the even split, stay premises.

## Lean

`QOU/Nuclear/NeutralBondsLeastAction.lean`: no sorry, standard axioms only. `cost` is defined as moved strands minus
loops; that this is the least number of crossings is argued in the text.
