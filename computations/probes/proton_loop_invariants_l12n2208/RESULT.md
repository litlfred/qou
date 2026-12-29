# Result: the gates fail on L12n2208, so no value counts (2026-12-27)

Preregistration: `PREREGISTRATION.md` (commit c0108b5b5c9, before any L12n2208 run). The only change to the copied probe after that commit is the field entry `'L12n2208': 3` in `probe.py`, without which it cannot run.

- **G1 passes.** m004 gives S₂ = −1/8 + (11/216)√−3 and −1/24 + (11/216)√−3 (rational parts equal mod 1/24) and S₃ = −1/54 in two labelings (`run_m004.log`).
- **G2 fails.** The two labelings of L12n2208 that the probe reached (edges 0 to 3 dropped) give different values. S₂ = −9/16 − (23/48)√−3 and −301/864 − (8681/46656)√−3. S₃ = 509/93312 + (119/62208)√−3 and 1363705/20155392 − (103771/3359232)√−3. Neither S₂ matches its own diagram sum mod 1/24, and S₃ has an imaginary part, which a regular triangulation should not give (`run_L12n2208.log`).
- A diagnostic run over 40 random choices of dropped edges, at the unrotated labeling, found no choice with an invertible B. It is not part of the preregistered trials.

**Verdict.** The multi-cusp construction that passed on m203 (2 cusps) and L6a4 (3 cusps) does not give an invariant on this 4-cusp triangulation. So the candidates S₃ and 6·S₃ are not evaluated, and nothing is claimed about 12. Making the construction work for four cusps (the choice of the r rows that replace edge equations) is a change of method and needs a new preregistration.
