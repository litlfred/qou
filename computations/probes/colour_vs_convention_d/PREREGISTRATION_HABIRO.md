# Preregistration: Habiro colour-k trace (PR 15731) versus the z_3 singlet weight (2026-12-19)
Scope (a). Exact Fraction at the proton-pin q0. Conditional only; nothing wired. Written before the run.
Habiro's formula (PR 15731) gives J_k(G), G = (s0 s1^-1)^3 in B_3, k = the colour label of the Jones (sl_2) coloured trace; its
k = 1 term carries the unnormalised factor [2]^3. G has writhe 0, so no framing factor.
- H1: J_1(G) = [2]^3 * tr_{z_2}(G) exactly, with tr_z(G) = sum over shapes of y_lambda(z) chi_lambda(G) on H_3(q), z_2 = z_D.
  (If H1 holds, Habiro's "colour-k" is the sl_2 label of the D-family trace, not the QCD colour sl_3.)
- H2: tr_{z_3}(G) != tr_{z_2}(G); the difference is the (1^3)-block term y_{111}(z_3) * chi_{111}(G) plus the re-weighting of the other blocks.
- H3: J_1(G) != [2]^3 * tr_{z_3}(G) (the sl_3 trace does not reproduce Habiro k=1).
J_1(G) is taken from the committed probe output of PR 15731 (8.119784414161146322763042 at q0) and also recomputed here exactly
from the Habiro sum at k=1. Failure of H1 would mean the match needs a normalisation I have not identified (reported as such, not fitted).
