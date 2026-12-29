# Results: the open-shell Wigner premise

Script `open_shell.py`, witness `open-shell.json`. It reads production's per-nucleus residuals
(`heavy_overbinding_macroscopic/binding-mass-residuals.csv`, dB = pred − AME, 2,548 nuclei). mpmath only.

| Test | Prediction | Result |
|---|---|---|
| S: heavy nuclei (A > 150) with active orbitals filled | P1: under 10 % | **56 % (598 of 1,067): P1 failed** |
| R: Spearman(c, dB) over A = 57–150 | P2: below −0.1 | **+0.237: P2 failed, wrong sign** |
| V: v₀ = b_pair − b_like = 0.4828 MeV, heavy signed median shift | P3: under 0.5 MeV | **+4.1 and +7.7 MeV: P3 failed** |
| V: all-nuclei median \|dB\|/B | P4: no gain over 0.02 points | 0.556 % → 1.285 % (worse): P4 held |

Signed median dB (MeV) by band:

| Band | Production | + open-shell Wigner at v₀ |
|---|---|---|
| A ≤ 56 | +0.17 | +2.67 |
| A 57–150 | +1.94 | +5.69 |
| A 151–208 | +16.15 | +20.21 |
| A > 208 | +30.09 | +37.75 |

## Against my expectation
P1 was wrong. I expected heavy proton numbers to sit below the last magic number under A/2, but for A ≳ 200 the
N = Z Fermi level is far enough above 82 that Z/2 > 41, so most heavy nuclei do fill active orbitals.

## Reading (scope a)
The scale-free test settles it. Nuclei with more active orbitals filled are **already more overbound** (Spearman +0.24),
so an attractive open-shell Wigner term, at any positive strength, pushes the residual the wrong way. At the candidate
strength v₀ it doubles the median error and makes every band more overbound. The open-shell premise does not supply
T9's binding-reducing |N − Z|/A term; it has the opposite sign relative to where the residual is.

Nothing is wired. The premise remains a Reading, and no Lean class is drafted for it.

Update 2026-12-28: the script now runs in exact rational arithmetic. At 50 digits, rounding had split some
residuals that are exactly equal, so tied ranks were not averaged; the Spearman coefficient is 0.237111, not
0.237112. Every other number and all four prediction verdicts are unchanged.
