---
# qou-vhbw
$schema: bean/1.0.0
title: 'Exact determinants, pseudo-inverses and spectra in 5 Gram/eigen producers (binding_k_solver, close_321_weinberg_gap, molecular-frobenius-lp, gram-matrix-dual, confinement-operator-selection)'
status: completed
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T18:00:00Z
updated_at: 2026-12-22T16:50:15Z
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

## Progress 2 (2026-12-11, PR 13613)

computations/exact_gram_h3.py: the H_3 Gram over Q(q). Its spectrum is exact: 0 (×1), W (×3), −W (×1) and (q⁸+q⁶+2q⁴+q²+1)/(q²+1) (×1), where W = (q⁴+q²+1)/(q²+1)². G is indefinite. The quotient inverse (G+P)⁻¹ − P is exact.
- Done: gram-matrix-dual and confinement-operator-selection (det exactly 0).
- Open: molecular-frobenius-lp, whose Gram spectrum print and svd can take the same exact spectrum; binding_k_solver, where the block dets are ±q^k (as in PR 13549) but the symmetric spectra are big; borromean-axial-coupling, whose LP can read gram_*_exact fields; the (3,2,1) spectrum in close_321; and making `pyhecke.gram.G_PINV` lazy (computations/substrate/hecke_core.py imports it).

## Progress 3 (2026-12-11, PRs 13620, 13635, 13654)

- molecular-frobenius-lp: the closed-form Gram spectrum replaces eigvals, and the LP uses the exact certificate (PR 13620).
- pyhecke.gram G_PINV is lazy, through PEP 562; the hecke_core re-exports are lazy too (PR 13635).
- binding_k_solver: det ρ_λ(β) = (−1)^{e·m₋} q^{e·χ_λ(τ)} by the content formula, with no LU (PR 13635).
- close_321: the (3,2,1) spectrum is computed in Young's rational seminormal form, with the charpoly over Q at the pin and certified roots (PR 13654). The charpoly is anti-reciprocal, so the spectrum pairs λ ↔ −1/λ; the old comment's (a, 1/a) pairing was wrong. Over Q(q) the charpoly is irreducible of degree 16, with coefficients in Z[q] after scaling by q¹¹².
- Still open: the symmetric-part spectra in binding_k (eigvalsh, blocks up to dim 216), which have no structure. Certified interval enclosures would be the route.
- Progress 4 (PR 13677): binding_k symmetric-part spectra are certified. computations/certified_spectra.py uses arb balls with Weyl and Ostrowski bounds, which also handles multiple eigenvalues. Radii are ≤ 5.7e-14, and no PSD verdict changes. Only chi (float64 trace) remains.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22 closed: re-checked on main 63191e01e9
The last open part, chi in binding_k_solver, is done on main: at the pin it is taken by certified_spectra.exact_word_trace (exact over Q) and the numpy trace is only a cross-check. The other producers named above were finished in PRs 13620, 13635, 13654 and 13677. Off the pin (q != Q0) the float path is kept on purpose, as the code says.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)
