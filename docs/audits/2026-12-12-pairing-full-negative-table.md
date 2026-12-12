# Pairing scale from the strand network: the full table of results (2026-12-12)

Bean qou-r6r0, issue #12121. All results scope (a): "this construction alone does not reproduce", never a structural exclusion. Everything below is Reading or negative; nothing is wired and no Conditional row exists. Detail lives in [2026-12-05-pairing-scale-from-strand-network.md](2026-12-05-pairing-scale-from-strand-network.md) (Addenda 1-21).

## What stands (positive or partly positive)
| item | result | status |
|---|---|---|
| Level | needed G*A = 29.7 eps (flat over wide bands) vs dim_q(27) = [3]^2[6]/[2] = 29.43: within 0.2-2.7 % | Reading, convention dependent; Lean class PairClosure27 has no instance |
| Channel | like pairs (Y=2, I=1) lie only in the 27 of 8x8 | derived from quantum numbers (Addendum 11) |
| y_(2) = [3]/[2]^2 | exact sl2 identity for any doublet | proved identity; says nothing about which doublet |
| Deuteron cell | e*y_(2) = 2.2227 MeV, 0.084 % from AME, if H2 tracks spin | holds only under the spin reading |

## What failed
| question | trials | result | where |
|---|---|---|---|
| Scale from strand quantities | 9 scale trials | none reproduces the level without the dim_q(27) hypothesis | Addenda 1-4 |
| A-shape from surface fractions, filling, shell capacity, averaging over output braidings | several | all fail; averages 24.2/18.0/23.9 miss the 28.5-31 window | Addenda 2-4, 7 |
| Combined P/2 + dim_q(27) T1 | 3 | overshoot 1.6-1.9x; P/2 alone 0.61/0.68/0.89 flat vs slope -0.233 | PR 13717 |
| Count: what is the dim_q(27) count | M1-M3, S1-S3 | M1 0.431 no, M2 0.7606 vs y_(2) 1.05 % yes, M3 3.2 % no; sl3 analogues 10.8 %, 32.9 % no; S3 is the exact sl2 identity | PR 13730 |
| Unlike-pair share vs bond classes (13738) | 3 | 6.0 %, 28.4 %, -22.4 % of the 6.07 MeV shortfall | PR 13739 |
| Which doublet | isospin deuteron 67 %, spin like pair 208 % | no single doublet fits deuteron and the like-pair count | PR 13747 |
| SU(4) reframing | sl4 shares 16 %/49 %, q-branching 2.2 % | fail; deuteron and like pair share the 6 | PR 13748 |
| (S,T) branching split | classical, q, product shares | exactly S<->T symmetric, equal weights, 33.6 %/75 % | PR 13749 |
| Unit eps | 3 | 1/4 and 1/[2]^2 both in window (13.21/13.07 MeV), undecidable; w_like needed; eps underived | PR 13752 |
| A-shape, three bands | 5 | only omega(A)/A matches (2 %), weak (2 numbers) | PR 13753 |
| A-shape, held-out | 7 bins | omega(A)/A CV 14.1 % does not beat A^(-1/3) 10.1 %; absolute level misses light bins 16-40 % | PR 13754 |

## Open (not negatives, just not done)
The origin of eps (b_pair, w_like belong to the binding threads), the A-shape, the (S,T) symmetry breaking needed to separate deuteron from like pair, bump/drop checks against the shell-closure threads, and any wiring (needs both Lean classes and an owner call).
