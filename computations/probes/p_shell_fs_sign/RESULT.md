# Result: 3P fine-structure ordering from the hole sign (bean qou-zf1c, check O3)

Run 2026-12-19 after the preregistration commit 3f8c109ed2. Script `p_shell_fs_sign_probe.py`, witness
`p-shell-fs-sign.witness.json`. Exact rationals. **Outcome (a): S1 and S2 pass.**

| Atom | A / zeta | Lowest level (QOU) | Lowest level (NIST ASD) | Lande ratio QOU | NIST | Residual |
|---|---|---|---|---|---|---|
| C 2p2 | +1/2 | 3P0 (normal) | 3P0 | 2 | 1.646 | +21.5 % |
| O 2p4 | -1/2 | 3P2 (inverted) | 3P2 | 2 | 2.303 | -13.2 % |

- S1 (scored): both orderings match. The (M_L, M_S) = (1, 1) subspace is one determinant for N = 2 and N = 4, so the
  stretched state is pure 3P, and its diagonal of sum l_z s_z gives A = +zeta/2 for p2 and -zeta/2 for p4.
- S2: |A| is the same for both, the particle-hole symmetry of the p shell.
- S3 (not blind): both within the 25 percent bar. The Lande ratio 2 misses because second-order spin-orbit mixing
  with 1D and 1S, and the spin-spin and spin-other-orbit terms, are not in this route.

## What this closes, and on what condition

Check O3 of qou-zf1c ("O3 fine-structure ordering has no route") now has a route: the inverted O ground term follows
from the hole sign once zeta > 0. zeta > 0 comes from computations/probes/zeta_sign_dirac/, which is conditional on the
Dirac-pair input H1' (PR 15896). So O3 is closed conditional on H1'. The rest of qou-zf1c (the R ratio and the Slater
integrals) is unchanged, and the bean stays open.
