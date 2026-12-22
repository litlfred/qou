# Preregistration: Weinberg running period as the q-dimension of H^{1,0}(Bring) (beans qou-mr0u, qou-d69e)

Written 2026-12-13, before `weinberg_period_s5_qdim_probe.py` was first run. Continues
`docs/audits/2026-12-13-weinberg-period-family-reduction.md`, which reduced three of the four corpus
candidates to t = 4 + c h^2 with c in {0, 1, 5/2} (genus, [2]^2, [4]) and left c open.

Honesty note: the four candidate values of sin^2 theta_W(M_Z) were already on record (bean qou-mr0u)
before this was written. The criteria below use none of them and no measured value; the comparison
column is printed after the verdict and is not an input to it.

## Premises (stated, not proved)
- **P-gen.** The scaled period t = ln(M_U/M_Z)/(2 pi) is the q-dimension of the complex S_5-module
  H^{1,0}(Bring) (classical shadow: the genus 4 = dim H^{1,0}). This identification is the corpus's
  own reading of the "genus" candidates; it is NOT derived anywhere in the corpus, and this test does
  not derive it.
- **P-dim.** The q-dimension of an S_5-module is the sum of the q-hook dimensions of its irreducible
  constituents, dim_q(lambda) = [n]_q! / prod_c [h_c]_q (symmetric convention,
  `computations/substrate/young_qdim.py::dim_q`, the convention used corpus-wide).
- **P-bar.** The period is bar-even (q <-> q^{-1}); a real log-ratio of scales has no preferred
  orientation of q. This fixes the monomial normalisation q^k dim_q to k = 0.

## Corpus input (proved, not assumed)
H^1(Bring; R) = 2 (W (x) sgn) as a real S_5-module (`rem:equivariant-hodge-moduli-calibration-reading`,
from the cellular cochain complex). Hence H^{1,0} is a 4-dimensional complex S_5-module whose character
is that of W (x) sgn, the irreducible Specht module S^(2,1,1,1).

## Test
1. Compute dim_q(lambda) for all seven partitions of 5 (exact, sympy).
2. List the q-dimensions of every 4-dimensional S_5-module (all multisets of irreducibles of total
   dimension 4).
3. Survivors = candidates in {G: 4, F: [2]^2, Q: [4]} equal to dim_q(H^{1,0}); also report whether F
   equals the q-dimension of ANY 4-dimensional S_5-module.
4. Sweedler S: report its classical limit; it is pruned only under the extra premise that the period
   has a finite classical limit (not assumed here).

## Prediction rule
Under P-gen + P-dim + P-bar: t = dim_q(S^(2,1,1,1)). If that is [4]_q, then c = 5/2 and G, F are
excluded under these premises (G survives only as the q = 1 shadow). If none of the premises holds,
the verdict is "none forced", unchanged from the 2026-12-10 ruling. All four candidates are reported
either way. Nothing is wired; at most a Conditional row on P-gen.
