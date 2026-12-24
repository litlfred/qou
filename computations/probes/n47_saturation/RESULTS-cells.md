# N47 saturation probe 2: results (2026-12-20)

Preregistration: `PREREGISTRATION-cells.md` (commit 194ab6fde6a; hinge bond count corrected 9 → 11 in 24576bb59f8, before any code). Code: `cells_probe.py`. Output: `cells.out.txt`. Scope (a); nothing wired.

## Bulk cell weights (production evaluator, its own complex, caps and placement, N = Z, per nucleon, units of b_pair)

| A | bond | face | tet | hinge | total S |
|---|---|---|---|---|---|
| 40 | 1.3725 | 1.7783 | 0.3771 | 0.0568 | 3.585 |
| 100 | 1.3730 | 1.8946 | 0.5162 | 0.1105 | 3.894 |
| 200 | 1.3724 | 1.9883 | 0.5248 | 0.1199 | 4.006 |

The three-strand port caps cut the bond share to 1.37 per nucleon (probe 1 used 6 uncapped bonds), and the faces, tetrahedra and hinges add about 2.6. The production strong energy is about 4 b_pair ≈ 9.1 MeV per nucleon in the bulk.

## Predictions

| prediction | result (bulk proxy A = 200) |
|---|---|
| C1 reading A exact: minimum iff x* < φ, bound iff x* < 1, for every S | **holds** (sympy: e″x*²/b = −S(x*² − x* − 1), e/b = S(x* − 1)/2) |
| **C2** reading A: x* > φ, no saturation | **holds**: x* = 3.157, a maximum, e = +9.84 MeV |
| **C3** reading B: bound minimum in 0.5 < x < 6 | **fails**: x* = 2.122, a maximum, e = +32.9 MeV |
| C4 reading B: minimum in [2.5, 3.5] | not scored (C3 failed) |

A = 40 and A = 100 give the same verdicts.

## Exact form used (an improvement on the preregistered method, not a change of model)
Because every cell is normalised at the self-consistent stationary point, reading B is algebraic too, not transcendental: with M = Σ S_c m_c and M₂ = Σ S_c m_c²,
x*³ + x*² = 2T(a)/(b M), e″(x*)x*²/b = 3M(x*+1) − M − M₂(x*+1)², e(x*)/b = M(x*+1)/2 − S.
So the brackets are those of a cubic root and the signs are exact, with no sign-change search.

## Reading
With the Pauli pressure as the only repulsion, the full production cell energy does not saturate in either reading. The single stationary point is a barrier top, not a minimum, and it is unbound. Under reading A a bound minimum needs x* < 1, which needs S > T(a)/b_pair ≈ 83, about 20 times the production bulk weight. So saturation in this minimal model does not fix d at 3a, or at any spacing. The ingredient it lacks is a repulsion that is stiffer than the Pauli term at short range (a core). That is a new premise and is not adopted without an owner card.
