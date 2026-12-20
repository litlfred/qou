# Preregistration: residual-symmetry mixing patterns forced by Aut(Bring) = S5 (2026-12-18)

Written before the probe first ran. Conditional C (`ident:bring-a4-seesaw-pmns-weinberg-lock`), attack (a).

## Question
Which leptonic mixing patterns |U_ij|^2 does the S5 = Aut(Bring) action force under the standard
residual-symmetry construction (U = U_e^dagger U_nu, U_e diagonalises a residual abelian subgroup G_e
acting non-degenerately on a 3-dim flavour space W, U_nu diagonalises a residual Z2 or Klein four G_nu)?

## Inputs (all exact, no measured value)
- S5 acting on the five Bring coordinates K^5 = C^5 by permutation (permutation rep 1 + 4), on 4 (x) sgn,
  and on Lambda^2 K^5 = 4 + 6 (the 10 of the corpus generation module).
- Every subgroup H of S5 (generated from pairs of elements), and every H-irreducible 3-dim
  subspace W inside these modules (via character projectors over Q(sqrt5)).
- Every pair (G_e, G_nu) of subgroups of H with G_e abelian acting on W with 3 distinct joint
  characters, G_nu a Klein four or Z2 subgroup.

## Outputs recorded (whatever they are)
1. The list of subgroups of S5 having a 3-dim irreducible representation (expected from the
   standard classification: A4, S4, A5; recorded as a check, not assumed).
2. For each (H, W, G_e, G_nu): the exact |U_ij|^2 matrix up to row/column permutation, and
   whether it is TBM, trimaximal TM2 (one column all 1/3), golden ratio GR1, bimaximal BM,
   the all-1/3 "magic" matrix, or other.
3. Whether TBM arises with H = A4 (prediction from Lam 2008: no; only TM2 / all-1/3).
4. Whether a golden-ratio pattern arises from a W that lies in a Bring module (K^5, H^1, Lambda^2 K^5).

## Decision rule
No pattern is selected by comparison with data. The probe only records which patterns are
forced by which (H, G_e, G_nu); comparison with NuFIT is a separate labelled step afterwards.
