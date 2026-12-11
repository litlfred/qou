# Preregistration: does the production placement make d*(A) constant?

Date 2026-12-05, pushed before code. Bean `qou-mbfv`. Follows `2026-12-05-bond-length-cell-consistency-all-a.md` (d*(A) from the site-centred FCC ball rises 1.3 -> 2.1 lambda over A = 3..60, spread 25-34 %).
Relay inputs read: edge-share note (PR 12113: a lone edge and each open-path edge carry exactly z_D; the closing edge differs by 0.7-2.4 %), lone-edge-share rules (PR 12136: R4 min(1,2/t_e)), alignment counts (PR 12137), fold by layers (PR 11289).
Nothing wired. mpmath, proton pin, no nuclear datum read.

## Literature first
Cook (FCC oscillator closures 4, 16, 40, 80, 140), Davies-Nix, Bohr-Mottelson vol. 1 (mean pair distance in finite packed clusters is surface-limited, ~ A^(1/3)(1 - c A^(-1/3))).

## Why the edge-share and cell-share rules do not enter d*(A) (stated before running, scope b)
The share rules (z_D, R3, R4) weight CONTACT bonds in the strong budget (a bond is a trace ratio / contact count). The Coulomb pair operator acts on every proton pair with a pair-distance kernel; no
contact budget multiplies it, and the Markov property makes a lone/open-path edge share independent of other edges. So no share rule re-weights the Coulomb pair sum; only the PLACEMENT (which sites hold the A nucleons) can change d*(A).

## Trials (6 primary)
Placement x arm: placements {O: site-centred FCC ball sequence (earlier probe), R: production radial ordering about the tetrahedral hole `build_fcc_shell_ordering(layers=False)`, F: layer fold F1 `layers=True`}
x arms {P point, Y Yukawa a = lambda/2}. For each, d*(A), A = 3..60, defined as before (mean site-pair energy = corpus ball pair energy at c = q0^2, derived f; Z = A//2).
Test per (placement, arm): T1: spread of d*(A) over A = 11..59 below 5 %.
Expectations: E1 all six fail T1 (any compact placement has the same A^(1/3) surface law); E2 R and F show closure steps (d* jumps at 4, 16, 40 for F) and are non-monotone; E3 none gives d*(A) near 1.5 lambda at all A.

## Scope
Scope (a) for placements tested; (b) only for "share rules do not enter", which follows from the operator structure above.
