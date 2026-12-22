# Hinge weight: candidate derivations (owner, 2026-12-22 11:05Z, "Keep closing gaps"; coordinator relay 12:11Z)

The hinge is production's w_hinge = b·ρ²·η_TV, with η_TV = [2]²/([3]²[4]) = −1/(Δ₂θ(2,2,2)). It is the only cell
class whose surface-to-volume ratio (3.15) matches the bulk demand of 2.75
(`../bulk_coefficients_derived/RESULTS.md` §20). The demand corresponds to a hinge about 1.5–1.6 × its present
weight. I have seen that number, so it is never used to choose among candidates.

## Ruled out

| # | Candidate | Why it is out | Where |
|---|---|---|---|
| 1 | Shelling rule, b·ρ^(V−2) = b·ρ⁴ | 14 × w_hinge; moves (a_vol, a_surf) by (+7.0, +22.2) MeV, 22 × the demand | bulk §23 |
| 2 | No hinge (weight 0) | Moves the pair by (−0.54, −1.70): the wrong sign | bulk §23 |
| 3 | Turaev–Viro, every label fixed (B0) | The density is a product over cells, so the connected part is exactly 0, the same as #2 | bulk §24, addendum 14 |
| 4 | Turaev–Viro, shared label summed over {0, 2, 4} (B1) | η₁ = 4.986 gives 37.5 × w_hinge, about 60 × the demand | bulk §24 |
| 5 | Port-cap or vacuum-ring saturation | Proved in Lean: a bond to a fresh strand multiplies the trace by exactly 1/d for every k, so the vacuum-ring trace caps nothing | `VacuumRingFreshStrand.lean`, branch claude/port-cap-trace-forest-7rv0kw |

## Left

| # | Candidate | Status |
|---|---|---|
| 6 | **The Markov-trace connected part of the hinge.** The exact bond-graph trace R of qou-hkab and route C (log of the mirror-averaged trace ratio, in bond units, with M(K4) = 6) is evaluated on the hinge graph H = K4 ∪_e K4 (6 nucleons, 11 bonds). The hinge's additive term is its Möbius connected part, c_h = R(H) − 2R(K4) + R(K2). Because #5 shows that fresh bonds don't saturate, any nonzero c_h comes from the strand cycles the shared edge closes. That is exactly the gluing a hinge stands for. | **Preregistered**: PREREGISTRATION.md |
| 7 | Kenyon conductance ratio for the hinge (ρ² comes from Kenyon) | No hinge rule in Kenyon 2002; the corpus cites Kenyon only for ρ. Not posed. |

If #6 fails, no candidate in the corpus is left, and the hinge stays an underived gluing correction.
