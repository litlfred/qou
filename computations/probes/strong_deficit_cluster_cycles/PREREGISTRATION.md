# Preregistration: strong deficit as a connected cluster term, and the first light nuclei with cycles

**Date:** 2026-12-13. **Beans:** `qou-h1e0` (strong deficit), `qou-brng` (extensive/many-body term).
**Source:** audit PR #14125, §3.1 (attack 1) and §3.2 (attack 2); owner chose "All five".
**Scope:** probe only. Nothing is wired. AME values are comparison only and enter no coefficient.

## What is already known (corpus-grep, before writing this)

- PR #13472 (merged), `computations/probes/cupcap_cycle_term/`: under the ruled bond word
  `e = q − σ` and port rule P1 (every quark strand carries at most one bond), trees, matchings,
  the bare-cell triangle and the bare-cell K₄ read exactly one `ln[2]_q` per bond. With nucleon
  cells, K₃ per order (over) reads 3.004–3.031 and ⁴He on K₄ (ppnn, Tait route) reads 5.903
  (over) / 5.978 (under), so B(⁴He) = 17.43 MeV. **Attack 2 for ⁴He is therefore already done
  (−38 %).** This preregistration does not re-run it as a new test.
- PR #13745 (open): the strong deficit is a per-contact ratio `R = (B_AME + Cc)/(B_prod + Cc)`
  with band medians 1.093, 1.080, 1.051, 1.026 (A = 16–40, 41–90, 91–150, 151–250).
- So the sign of the K₄ cell correction (negative, about −0.1 `ln[2]_q`) is already known for one
  isospin composition. The forecast below uses it; the new numbers are the other compositions and
  the band comparison.

## Literature (comparison only, no coefficient taken from it)

Mayer–Ursell cluster expansion (Ursell 1927; Mayer 1937), in the clique (Möbius) form of the
cluster variation method (Kikuchi 1951): a lattice energy is written as a sum over clusters
(edges, triangles, tetrahedra) of connected coefficients obtained by Möbius inversion of the
finite-cluster values. For ⁶Li the textbook picture is α + d (Wildermuth and Tang, *A Unified
Theory of the Nucleus*, 1977), with α–d separation energy 1.47 MeV. Held in the library:
Procacci–Yuhjtman `arxiv-1508.07379v2` (Mayer convergence). They give the form, not numbers.

## Attack 1: the strong deficit as a connected cluster term

**Coefficients (fixed before any comparison).** With the two-row Convention-D trace, the ruled
bond word, port rule P1 and Tait routes, uniform average over strand choices (K₃) and over
labellings (both arms reported, the uniform arm scored):

- `c₃(Z) = L(K₃; composition) − 3` for compositions ppp, ppn, pnn, nnn;
- `c₄(Z) = L(K₄; composition) − 6 − Σ_{4 faces} c₃(face composition)` for pppp … nnnn;
- isospin-symmetric averages `c̄₃`, `c̄₄` with binomial weights (N = Z mixing, first order);
- both transports (over, under) reported; the verdict must hold for both or it is split.

**Prediction for a nucleus.** On the production core with counts `n_e`, `n_t` (from
`binding_error_budget/rows_cache.json`) and `n_tet` bracketed in `[0, n_t/4]` (FCC: each
triangle lies in at most one tetrahedron), the per-edge cluster factor is
`F = 1 + (n_t c̄₃ + n_tet c̄₄)/n_e` in units of the bond, applied to the production edge term
`edge_unc/2`. This assumes every clique is fully realised (an upper bound on `|F − 1|`; the
saturated placement realises fewer). `R_pred = (B_prod + Cc + (edge_unc/2)(F − 1))/(B_prod + Cc)`.

**Predictions (verdicts):**

- **A1-P0.** Bare cells: `L(K₃) = 3`, `L(K₄) = 6` to engine precision in every strand choice and
  both transports (reproduces #13472).
- **A1-P1 (sign).** `R_pred − 1 > 0` in all four bands, for both `n_tet` brackets.
- **A1-P2 (size).** `|R_pred − 1| ≥ ½ (R_obs − 1)` in every band.
- **A1-P3 (shape).** `R_pred − 1` declines from band 1 to band 4.

The attack **passes** only if P1–P3 all hold. **Forecast (recorded now):** fails P1 or P2. The
K₄ ppnn correction is negative and about 1.7 % per bond, below the 2.6–9.3 % needed.

## Attack 2: the first light nuclei with cycles under P1

**A2-T1 (theorem, to be stated in Lean).** Under P1 every nucleon carries at most three bonds,
so a bond graph on A nucleons has at most `⌊3A/2⌋` bonds (handshake). With bare-cell additivity
the bond readout is at most `⌊3A/2⌋ ln[2]_q`, so B/A from bonds is at most `(3/2) E₀ ln[2]_q`.

**A2-T2 (structural).** K₄ saturates P1 at all four vertices, so under P1 a K₄ (α) inside a
larger nucleus bonds to nothing else. For ⁶Li the P1 graphs with the most bonds are the two
cubic graphs on six vertices (triangular prism, K₃,₃; 9 bonds); α + d (K₄ plus one bond) has 7.
Graph choice is by bond count (the principle that gave K₄ for ⁴He), never by result.

**A2-P1 (exact, 18 strands, sparse engine from PR #13807).** Bare cells on the prism and on
K₃,₃ read exactly 9 `ln[2]_q` (additivity beyond A = 4). One cell sample per graph (order
pnpnpn on the prism; one strand assignment; over) is reported as a sample, not an average.

**A2-P2 (comparison).** Report bare saturated ⁶Li = 9 bonds and α + d = 7 bonds against AME
31.994 MeV. Forecast: 9 bonds is about −17 %, 7 bonds about −35 %; no P1 graph reaches AME.

No outcome is tuned. Any failed prediction is reported as found.
