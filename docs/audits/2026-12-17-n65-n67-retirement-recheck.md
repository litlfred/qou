# Re-check of the N65 and N67 retirements against the 2026-12-11 rule

Date: 2026-12-17. Asked for by the owner on the N64 to N67 retro card (option "Accept + re-check retirements"; row of 2026-12-17 in `docs/coordination/owner-rulings.md`).

**The rule** (owner card, 2026-12-11, same ledger): the #13288/#13315 retirements were reversed because they "restated the choice as a hypothesis, an ansatz or a new selection rule rather than deriving it". A retirement passes when what the row chose now follows from rows that stay counted plus proved or cited mathematics, with no new unlisted premise.

**Result.** N67 passes. N65 does not clearly pass: its algebra is exact and proved, but the premise that carries the content is set in the paper, not derived, and is listed in no counted row. Nothing in the register was changed by this note.

## 1. Literature

- Nielsen and Ninomiya (1981) for N66 (not re-checked here; N66 is not a retirement).
- Cheeger, Müller and Schrader, Commun. Math. Phys. 92 (1984) 405: fatness of a simplex, the hypothesis N67 named.
- Freudenthal (1942) and Kuhn (1960): the triangulation of the cube and of Z^d used for N67.
- Montvay and Münster, *Quantum Fields on a Lattice* (1994), ch. 1–2; Rothe, *Lattice Gauge Theories* (2012), ch. 3: the free lattice propagator, whose pole z satisfies z + z⁻¹ = 2 + m² in lattice units. This is the standard fact behind N65.

Citations are as given in the Lean file headers; DOIs were not re-verified in this session.

## 2. N67 (uniform fatness of the cell complex): passes

- **What the row chose:** the cell complex is uniformly fat in the sense of Cheeger, Müller and Schrader.
- **What the retirement uses:** the periodic hypercubic lattice, which is part of N64 by the owner's card of 2026-12-13 ("A: hypercubic"), and homothetic refinement, which is N64 itself.
- **What is proved:** `QOU/Units/FatKuhnLattice.lean` (`fatness_bound`, `kuhn_face_fat`, `dot_smul_smul`, `dot_perm`): every k-face of the Kuhn triangulation of Z^d has squared fatness at least 1/((k!)² d^k), unchanged under scaling and coordinate permutation. No `sorry`, no `axiom` in the file (grep). The file was not rebuilt in this session.
- **What is cited, not proved in Lean:** that every simplex of the Kuhn triangulation is a translate of a coordinate permutation of the standard one (Kuhn 1960), and the general statement for any cell complex with finitely many cells up to translation (Freudenthal 1942).
- **New premise introduced:** none beyond the choice of a triangulation of the hypercubic lattice, which any periodic choice satisfies.
- **Owner card:** yes, 2026-12-13 19:52Z, "Retire N67 (Recommended)".

Verdict: a derivation from a counted row plus proved and cited mathematics.

## 3. N65 (q = e^{a/ξ}): the algebra is exact; the premise is set, not derived

- **What the row chose:** the aether parameter is the exponential of lattice spacing over correlation length. The continuum-limit audit of 2026-12-13 listed it as a Reading (R-ξ), not a premise.
- **What the retirement uses:** (a) the nearest-neighbour lattice Laplacian of N64; (b) a mass term m_lat² = (q − 1)²/q = q + q⁻¹ − 2, the bulk quantum-pressure gap of Standard-Model row 34.
- **What is proved:** `QOU/StandardModel/LatticeGreensPoleAndCorrelationLengthN65.lean`: with that mass term the characteristic polynomial is (z − q)(z − q⁻¹), the decaying solution is G_n = G_0 q^{−n}, it is unique, and the per-step ratio is exactly q. Ring-first, no `sorry`, no `axiom` (grep). Not rebuilt in this session.
- **Where the content sits:** the identity z² − (2 + m²)z + 1 = (z − q)(z − q⁻¹) holds exactly when m² = q + q⁻¹ − 2. So "the decay per step is q" and "the mass term is q + q⁻¹ − 2" are the same statement. The theorem is correct, and it moves the choice from the conclusion into premise (b).
- **Status of premise (b) in the paper:** `thm:bring-s5-isotropy-and-lattice-greens-pole`, part 2, begins "Set m_lat² := (q − 1)² q⁻¹". The value of the pressure gap is taken from the lifting theorem; that the lattice field's mass term *is* that gap is set, and no block or Lean statement derives it. The 2026-12-13 audit already noted that the row-34 pressure is the lattice Laplacian symbol at imaginary momentum ln q, which is this same equivalence read the other way.
- **Is (b) in a counted row?** No. The N64 row does not state a mass term; the retired N65 row and the "derived" table name the gap as an input.
- **Owner card:** the Tier-1 drain row of 2026-12-17 records a tap relayed by the coordinator.

Verdict: not a restatement as an ansatz of the same form, and not a derivation from counted rows either. One identification (mass term = pressure gap) replaces another (q = e^{a/ξ}), and the new one is not listed. Under the 2026-12-11 rule this needs the owner: either the premise is written into a counted row, or N65 comes back.

## 4. What was not done

- No Lean build; `sorry` and `axiom` were checked by grep only.
- No search for a derivation of premise (b) beyond the blocks that mention the Helmholtz operator (six blocks, one relevant).
- No change to `intro-named-choices`, the ratchet baseline or any block.

## 5. Outcome (owner card, 2026-12-17)

The owner chose "State it in the N64 row": the mass-term premise is now a second clause of the N64 row, the N65 row reads "Merged into N64", and the dependency list says so. The count stays at 16. The Lean file, the theorem block and the ratchet baseline are unchanged.
