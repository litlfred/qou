# F14d: the non-PSD (indefinite) glue escape: pre-registration (bean qou-5a9z)

Committed before the Lean and before any number. Sibling F14, 2026-12-01; the front was handed over from F9.
Owner rules apply:
- #10604: *"formalize first.... only reduce fittings from here on out.. do not add"*;
- no fitting except CAL-1/2/3.

## Is an indefinite coupler DERIVED in the corpus? Yes: the knot-pair transfer matrices

Source: `folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-knot-pairs*.md`.
- The general form is T(c, d) = [[c·h + d, c], [c, d]], with h = q − q⁻¹. It is the Hecke letter c s + d as a 2×2 crossing block.
- Its determinant is d² + c d h − c².
- The three classes:

  | Pair | Class | (c, d) | det |
  |---|---|---|---|
  | pp | Type I | (1, 0) | −1 |
  | nn | Type II | (1, −h) | −1 |
  | pn | Type III, T_mix | (1, −h/2) | −(1 + h²/4) |

- All three are indefinite, so the PSD hypothesis of F15c's `sub_pairwise` (log-det submodularity) and of F15d's `resolvent_convex` fails for them.
- Nothing else is used. The q-6j face weight is F15's front; it is not touched here.

## Object

This is F15c's network (`mx0b/f15c_result.md`), with each pair glued by its corpus T instead of a PSD Laplacian edge:
- Nucleon network M = T_N, the colour ladder: diagonal q + 1/q, off-diagonal −1. p and n share it, as in F15c.
- Each pair (a, b) adds the 2×2 block T_{ab} on its contact sites (u in a, v in b): T_pp, T_nn, T_mix for pn.
- Scale 1, i.e. the corpus entries as given. The off-diagonal 1 has the same magnitude as the ladder bond.
- No other scale is used; any other would be a fit.

Slots: F(L) = Σ_eigenvalues f(λ), with f the production f. This needs every eigenvalue above −q. A configuration whose glued L breaks that is reported as UNSTABLE, not dropped.

Orientations, both reported and neither chosen:
- B_str = F(L_A) − Σ F(pieces), F15c's orientation. Binding is resistance up, the κ < 1 analogue.
- B_vac = −B_str.

## Choices (reported as a grid, none adopted)

- N ∈ {2, 3, 4, 6}.
- Contact sites:
  - "single": one site k per nucleon for all its partners;
  - "distinct": partners take sites k, k+1, k+2 (mod N), where N allows.
- Orientation of the non-symmetric T_pp, T_nn and T_mix on (u, v): both, as given and swapped.

## Decisive inequalities (Lean, before the numerics)

- I1. det T(c, d) = d² + c d h − c², which is < 0 for the three corpus classes, so each glue is indefinite.
- I2. Pure-hop model, x = per-level hop × contact Green's function. A uniform single-contact K_A gives det(I + x(J − I)) on the
  contact block, with closed form (1 + (A−1)x)(1 − x)^{A−1}. Exact pairwise comparisons:
  - (1 − x²)³ − (1 + 2x)(1 − x)² = −x³(x − 1)²(x + 2);
  - (1 − x²)⁶ − (1 + 3x)(1 − x)³ = x³(x − 1)³ P(x), with P(x) = x⁶ + 3x⁵ − 8x³ − 6x² + 6x + 8.
  - So for x < 0 (the R⁻¹-sign leg) the vacuum orientation is super-pairwise at A = 3, and also at A = 4 where P > 0.
    For x > 0 it is sub-pairwise.
  - This is the mechanism by which an indefinite glue can escape.
- I3. Pure off-diagonal hop on one pair: 1 − x² ≤ 1, so the stretch-orientation pair binding is ≤ 0.

## Reported

For every grid point:
- B(2) = B(²H) (pn);
- B(³H) (pnn), B(³He) (ppn), B(⁴He) (pnpn on K₄);
- the ratios against ²H, u₃ = B(³H) − Σ_pairs B(pair), and u₄;
- stability.

Both orientations are reported. Grid min and max are given per ratio; AME ³H/²H 3.813, ³He/²H 3.469 and ⁴He/²H 12.72 are for comparison only.

Decision: "the indefinite glue escapes sub-pairwise for ⁴He" iff u₄ + 4u₃-type excess > 0, i.e. B(⁴He) > Σ_pairs B(pair) at some STABLE grid
point, in the orientation where B(²H) > 0. Separately, it is reported whether ⁴He/²H reaches 12.72 anywhere; reaching it
selects nothing.
