# Do g, the asymmetry scale and the pairing scale share one structural factor? No evidence; Casimir ratios cannot reach it (2026-12-05)

Preregistration with addendum: `computations/probes/nucleon_su4_shared_factor/PREREGISTRATION.md` (both committed before the numbers).
Inputs are sibling audit figures (asymmetry missing c2*A / b_pair 26.6 to 31.4, PR 12127; pairing missing factor 29.76, PR 12121 audit; g/E0 66 to 121, PR 12097).
Comparison, scope (a); nothing wired.

## Casimir-eigenvalue ratios (coordinator request)
Values: SU(3) C2 of 8, 10, 27 = 3, 6, 8; SU(4) spin-isospin 4C of the shapes 4, 6, 10, 15 = 15, 20, 36, 32 (from `casimir4x`).
All 42 ordered ratios: largest 12 (36/3). Targets 26.6 to 31.4 (asymmetry) and 29.76 (pairing), window 10 percent: **0 hits** (preregistered
prediction held). Casimirs of these irreps grow quadratically in the labels, so a Casimir ratio cannot supply a factor near 30. The SU(3) 27
and the SU(4) deuteron channel (the 6, 4C = 20) are different groups, so their Casimir ratio is also not a coupling ratio.
dim_q(27) = 29.43 (asymmetry thread) is a dimension, not a Casimir ratio; the two-coupling class has mu/kappa = -0.786 fixed by
the weights alone, so it does not carry the size.

## Shared factor
Asymmetry (31.4) and pairing (29.76) differ by 5.7 percent, but they are normalised by different base scales (b_pair versus eps = b_pair*w_like/4),
so numeric closeness is not identification. The integers 30 and 32 are on the structural list (2 x 15, and the 32 of the mean-field normalisation),
which is a selection hazard: with 12 candidates and a 5 percent window a random target hits one with probability near one half. No constant is chosen.
The scale g (66 to 121 x E0) is on yet a third normalisation. Verdict: no shared factor is demonstrated; one would need the normalisation ratios
b_pair : eps : E0 derived first, which they are not (U-1).
