---
# qou-s53q
$schema: bean/1.0.0
title: 'Exact seminormal products in atom_level_wedderburn_tower and staircase_ew_residual_conjecture (scipy.sparse float64 + ARPACK eigs)'
status: completed
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T18:00:00Z
updated_at: 2026-12-11T22:45:00Z
parent: qou-n72n
---

- `computations/atom_level_wedderburn_tower.py`: 2397 scipy.sparse float64 products of seminormal matrices at lines 90-91, with `float(d_for_ctype(...))` added to the diagonal; seminormal matrices come from `pyhecke/syt_prefix_cache.py` as float64 sparse.
- `computations/staircase_ew_residual_conjecture.py`: 86975 sparse matmuls at line 313 and `scipy.sparse.linalg.eigs` (ARPACK, a numerical eigen-search) near line 320.

Exact route: seminormal entries are rational functions of q (Young orthogonal form at rational q, or `_cached_seminormal` at a sympy Symbol as in PR 13492); traces of word products are exact in Q(q). Replace ARPACK by an exact characteristic polynomial and certified root isolation, or drop the eigenvalue sample if only traces are cited.

## Done when

Both witnesses are produced without float64 on the value path, and the cited numbers are unchanged to their printed width (or the change is stated).

Found by the qou-zxm2 runtime call count (2026-12-11, main 143504f39); see qou-zxm2 for the method.

## Note (2026-12-11)

Not started. The float runs take about 10 min (atom tower) and 8 min (staircase, 87k sparse matmuls plus ARPACK). mpf object matrices cost about 642x (mass_at_3A_proper note), so an exact route needs structure: traces of word products from SYT-path sums, or block-diagonal characters via Murnaghan-Nakayama-type q-formulas, rather than dense products.

## Triage (2026-12-11)

- **atom_level_wedderburn_tower:** do not rewrite it. Its witness records an owner ruling of 2026-08-15: "retired rather than rewritten in mpmath ... a leaf nobody reads". Production tr_M goes through the lossless transfer matrix (tr_m_atom_via_transfer). Retiring the script to fsh-guts is the consistent next step, and it needs a card.
- **staircase_ew_residual_conjecture:** for ρ_3, the exact route from close_321 (PR 13654) applies as is: Young's rational seminormal form, the charpoly over Q at the pin, and certified roots. ρ_2 is trivial. ρ_4 has dim 768, which is too big for a charpoly over Q at 50-digit rationals; certified enclosures would be needed. The ρ_5 sparse ARPACK sweep stays numeric.
- Done in PR 13654: staircase ρ_2 and ρ_3 now use exact spectra, and their values are unchanged. ρ_4 and ρ_5 stay numeric and are labelled with `spectrum_method`.
- Correction: the staircase commits missed PR 13654, which merged before they were pushed. They are now in PR 13696.
- Atom tower: retired to fsh-guts in PR 13678, by owner tap. Both blocks were repointed to tr_m_atom_via_transfer.
- ρ₄ certified attempt: ball arithmetic plus acb_mat.eig (Rump) took about 16 min at dim 768 and isolated 0 of 768 eigenvalues, because the spectrum is highly degenerate. The next route is a structural block split, for example under the λ ↦ −1/λ involution seen on (3,2,1), before certification. Open.

## Done (2026-12-11, PR 13696; Carl: "Split that matrix into blocks")
- **Block split.** The head is σ_1..σ_5; the tail σ_7, σ_9 (and σ_11, σ_13 for ρ_5) commutes with the head and within itself. So V_λ = ⊕_{μ⊢6} V_μ ⊗ W_{λ/μ}, and the spectrum is {r · Π ε_g^{c_g}}, with r exact per-block roots and joint multiplicities from q = 1 characters.
- **ρ_4:** 7 blocks, all eigenvalues real, 256 distinct; agrees with the full float matrix to 4.3e-15.
- **ρ_5:** all 292,864 eigenvalues exact in 38 s, with 415 distinct values; the ARPACK code is removed.
- **Old ρ_5 artifact:** its best ratio of 1.0000000000002 came from two numerical copies of one degenerate eigenvalue.
- **Caveat:** the ρ_5 best distinct ratio of 1.01134 (3.2e-4 from q^(1/9)) is the best of about 86k ratios, so it is look-elsewhere and not evidence.
