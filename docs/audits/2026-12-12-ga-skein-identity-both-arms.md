# One skein identity for both g_A arms (weak row 5)

Date 2026-12-12. Scope (a), exact algebra. Nothing wired, no Conditional row. Prereg [`PREREGISTRATION.md`](../../computations/probes/ga_skein_identity/PREREGISTRATION.md) (committed before the probe), probe `computations/probes/ga_skein_identity/`, Lean `QOU/Nuclear/GaSkeinIdentity.lean` (lean-direct exit 0, no sorry).

## Literature first
Corpus: shared-coupling ledger (2026-12-05) finding 1 records two G's and says the 5/3 arm carries a Cayley skein identity tied to V_us. Large-N_c analysis (Dashen, Jenkins, Manohar, hep-ph/9405431) fixes g_A only to O(1/N_c^2) and picks no q-deformation.

## Result
1. The shared-G arm also has a skein identity: 4(3[3]-4) - 5[2]^2 = 7h^2 (I1, solved from the coefficient equations; one scale free). The 5/3 arm has 12(5[3]) - 15(3[2]^2) = 15h^2.
2. Both arms are g_A = 5/4 + k h^2/[2]^2, with k = 5/12 (5/3 arm) and k = 7/4 (shared-G) (I2). The q = 1 value is 5/4 for both, so the arms differ only in the coefficient of the one q-dependent quantity u = h^2/[2]^2.
3. Since V_ud^2 = [2]^2/([2]^2 + 4h^2), u = (1/V_ud^2 - 1)/4, so g_A = 5/4 + k(1/V_ud^2 - 1)/4 (I3, matches the recorded q0 values 1.254504 and 1.268915 to 4e-7). So in this family g_A and V_ud are one parameter, and the arm choice is the single number k.
Predictions held (I1 solvable, k values, I3).

## Seen after the fact (not a result)
The k that would give PDG g_A = 1.2754 is 2.35001. It lies between no corpus value and is within 0.7 % of 7/3, which has no derivation here; it is one candidate seen after the numbers, so it is not tested or proposed.

## What this changes
The 'two G's' question reduces to which k, a question about one coefficient with exact classical limit 5/4. The Lean lemmas are ring identities and say nothing about which arm is right.
