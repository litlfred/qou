# Preregistration: second-neighbour strong pairs from the one-density Yukawa range

**Date:** 2026-12-07 · **Scope:** (a) comparison probe; nothing wired. Owner card 15:41:41Z, "Do all of these, row first" (the bulk cell-weight step). Committed before any number was computed.

## Why this candidate
The bulk cell route is closed inside the port placement (`docs/audits/2026-12-07-strong-cell-cap.md`), and the octahedron's alternatives in the corpus (per-dimension ρ², PR 12802) lower binding, not raise it. The base still under-binds the heavy band by −8.2 % (the ladder row), and the bulk strong count is 14.8 MeV per nucleon at N = Z.

Every strong term in the count lives on nearest-neighbour contacts. The one-density reading (`OneDensity`, Conditional, the row's own class) already gives the strand pair a Yukawa range a = λ̄_π/2 at site spacing d = (3/2)λ̄_π. Read as a pair interaction, the same range assigns a second-neighbour pair (distance √2·d, the octahedron diagonals: 3 per site in the bulk) the Yukawa ratio

  y₂ = [e^{−√2 d/a}/(√2 d)] / [e^{−d/a}/d] = e^{−3(√2−1)}/√2 = 0.2036…

of a nearest-neighbour pair. No parameter: d, a and the pair weights b (unlike) and b·w_like (like) are the row's. Each second-neighbour pair carries the bulk closed share 1/2, as nearest-neighbour edges do in the bulk. This is a Reading (a pair-potential tail that the bond network leaves out), not a derivation; it would need its own Lean class.

## Arms (base: `p_pref`, TF edges, octahedra, site-sum Coulomb, shell, minus the Pauli ladder; the ladder row, 7.21 %)
* ROW: the base.
* NN2: ROW plus y₂ · ½ · (b·n₂^{pn} + b·w_like·n₂^{like}), n₂ the second-neighbour pair counts by isospin.
* NN23 (convergence check): NN2 plus third neighbours (distance √3·d, ratio y₃ = e^{−3(√3−1)}/√3).

## Predictions
* P1: NN2 adds 0.4 to 0.8 MeV per nucleon in the bulk at N = Z.
* P2: NN2 heavy band (A ≥ 151) signed mean lies between −5 % and −1 % (from −8.2 %).
* P3: the light band (A ≤ 16) moves by less than +3 points.
* P4: NN23 differs from NN2 by less than 1 point on every band (the tail converges).

## Bar
* **Pass** if NN2 raises the heavy band by at least 3 points and the light band by no more than 3 points, and the mean drops below 7.21 %.
