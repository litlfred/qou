---
# qou-vhbw
$schema: bean/1.0.0
title: 'Exact determinants, pseudo-inverses and spectra in 5 Gram/eigen producers (binding_k_solver, close_321_weinberg_gap, molecular-frobenius-lp, gram-matrix-dual, confinement-operator-selection)'
status: todo
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T18:00:00Z
updated_at: 2026-12-11T18:00:00Z
parent: qou-n72n
---

- `computations/binding_k_solver.py`: `np.linalg.det` and `eigvalsh` on 33 block matrices (lines 301-330). Also crashes on main: `TypeError: unsupported format string passed to mpf.__format__`.
- `computations/close_321_weinberg_gap.py` line 304: det computed as the product of `np.linalg.eigvals` in complex128.
- `computations/molecular-frobenius-lp.py` lines 155, 433: Gram eigenvalues via `eigvals` (recorded as a witness parameter) and one `svd`.
- `computations/gram-matrix-dual.py`: `eigvalsh` x3, `det` x2, `norm`, and `pyhecke.gram.G_PINV`.
- `computations/confinement-operator-selection.py`: `pinv` x2, `det` x2.

Shared: `tools/pyhecke/python/pyhecke/gram.py:457` computes `G_PINV = np.linalg.pinv(G)` in float64 at import time, so every producer that imports pyhecke runs one float pinv (value-path only where G_PINV is used). The mp twin `gram_quotient_pinv_mp()` and the proved radical `radical_mp` already exist.

Exact route: det and characteristic polynomial over Q(q) (sympy / flint), eigenvalues as certified roots of that polynomial, pseudo-inverse from the proved radical. Make `G_PINV` lazy so import does no float linear algebra.

## Done when

The five witnesses carry exact det/charpoly or certified eigenvalue cuts, and binding_k_solver runs to completion.

Found by the qou-zxm2 runtime call count (2026-12-11, main 143504f39); see qou-zxm2 for the method.

## Progress (2026-12-11)

- close_321_weinberg_gap: block determinants are now exact signed monomials ±q^k, and conjugate-pair products are exactly ±1 (PR 13549). The (3,2,1) spectrum for paths B and C is still numpy.
- binding_k_solver: the crash is fixed (PR 13546). Its determinants can use the same monomial rule; its symmetric spectra are still float.
- Exact 6×6 NF Gram over Q(q): the closed form now lives in `option_e_phase1_h3_cross_check.py` (PR 13546). Reuse it for gram-matrix-dual, confinement-operator-selection and the molecular-frobenius-lp spectrum.
- Making `G_PINV` lazy also needs `computations/substrate/hecke_core.py` (it imports G_PINV at module load).
