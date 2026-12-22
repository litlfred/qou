# Preregistration: cyclic bond word for A = 3 (EXPLORATION), 2026-12-13

Written before the first run of `framed_cycle_nuclide.py`. Scope (a); exploration only; nothing wired, raw stays default; the owner decides adoption.

## Candidate
Production A = 3 word: three nucleon blocks on strands 0-2, 3-5, 6-8 with chain bond letters at generators 2 and 5 (bond graph = path). Candidate adds a third bond between nucleons 1 and 3: the nucleon-3 strand is moved left across nucleon 2 by generators 5, 4, 3, the pair's bond letter is placed at generator 2, and the move is undone by 3^-1, 4^-1, 5^-1. The bond letter is the production letter for that pair type (pp: sigma, nn: sigma^-1, pn: colour-weighted). Conjugating letters are pure sigma / sigma^-1, so the added exponent sum is that of the bond letter alone. Bond graph = triangle. Nuclides: 3H (p n n) and 3He (p p n).
This is a choice of construction, not derived from the corpus; it is the smallest word whose bond graph has a cycle.

## Predictions fixed in advance
1. Control: framing N = 0 reproduces the raw trace to 1e-40.
2. Chain framed binding reproduces 5.906 MeV (= alpha ln[2] * 2) for both nuclides.
3. Triangle framed binding differs from 5.906 MeV (word-sensitive), per Addendum 6; 3H and 3He no longer coincide.
4. Decision rule: the triangle word is called better than chain on a nuclide only if its absolute binding error against AME (framed column) is smaller than the chain framed column's. Reported per nuclide, no tuning, no other word tried.

## Not claimed
Whether a nucleus has a cyclic bond graph; any adoption.
