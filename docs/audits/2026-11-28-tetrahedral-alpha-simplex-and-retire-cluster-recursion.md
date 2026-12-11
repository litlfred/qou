# 3D Tetrahedral $\alpha$-Simplex Nuclear Coordination, Young Content-Sum Isospin Identity, and Retirement of `alpha_cluster_recursion.py`

**Date:** 2026-11-28  
**Beans:** `qou-n0so`, `qou-pg2f`  
**Anchor & Precision:** `physical_proton` (`q_0 = q_at(95)`), working precision `95` dps, serialized output `85` dps (`0` `float64`, `0` free parameters, `NO FITTING EXCEPT CAL-1/2/3`)

---

## 1. Diagnosis Replaced (`qou-n0so` & `qou-pg2f`)

Heavy-nuclide truncation audits across ${}^{56}\mathrm{Fe}$, ${}^{208}\mathrm{Pb}$, and ${}^{238}\mathrm{U}$ identified three distinct structural defects in legacy nuclear-binding scripts:

1. **Unscreened All-Pairs $\binom{A}{2}$ Blowup & Spurious $f_{nn}$ Sign (`OLD m_can` in `borromean_binding_recompute.py`):**  
   Summing all $\binom{A}{2}$ nucleon pairs without 3D close-packed coordination saturation yields `28,203` pairs at ${}^{238}\mathrm{U}$ (`39.5x` the `714` bulk tetrahedral cap), while setting $f_{nn} = z_D - h_0 < z_D = f_{pp} = f_{pn}$ makes each $nn$ pair $1.56\times$ more attractive than $pn$ instead of Pauli-repulsive (`15,556.06 MeV` at ${}^{238}\mathrm{U}$ vs AME2020 `1,801.69 MeV`).
2. **1D Open-Chain Bond Truncation (`NEW-1` $B_{\mathrm{sym}} - E_C$):**  
   Retaining only $A - 1$ bonds (`< 1` bond per nucleon vs `3` bonds per nucleon inside a tetrahedral $\alpha$-cell) under-binds heavy nuclei once $E_C \propto Z(Z-1)/A^{1/3}$ grows (`-177.10 MeV` at ${}^{208}\mathrm{Pb}$, `-249.17 MeV` at ${}^{238}\mathrm{U}$).
3. **Ad-Hoc All-Pairs Whitehead-Link $\alpha$-Cluster Recursion (`computations/alpha/alpha_cluster_recursion.py`):**  
   Evaluated $B(n_\alpha) = n_\alpha (64 m_e G) + \binom{n_\alpha}{2} m_e \operatorname{Vol}(7^2_1)$, combining an unproved `magic-A` heuristic, quadratic $O(n_\alpha^2)$ all-pairs growth, the wrong bound sign on unbound ${}^8\mathrm{Be}$, and bare float64 AME2020 literals.

---

## 2. Division-Free `[CommRing R]` Formalization (`QOU.Nuclear.TetrahedralAlphaSimplexCoordination`)

Implemented in `folio/quantum-observable-universe/lean/QOU/Nuclear/TetrahedralAlphaSimplexCoordination.lean` (`0 sorry`, `0` custom axioms, `0 [Field]`, `0 Real.*`, wired into `QOU.lean`):

- **`tetrahedral_simplex_intra_bonds` & `chain1D_bonds_lt_one_per_nucleon`:**  
  Certifies $\binom{4}{2} = 6$ intra-cell edges (`2 * 6 = 3 * 4`, `3` bonds/nucleon) vs $4 - 1 = 3$ open-chain bonds, and $A - 1 < A < 3 A$ for all $A \ge 1$.
- **`two_mul_choose_two`, `three_mul_lt_choose_two_of_ge_eight`, & `six_mul_lt_choose_two_of_ge_fourteen`:**  
  Proves $2 \binom{A}{2} = A(A - 1)$, $3 A < \binom{A}{2}$ ($6 A < A(A - 1)$) for all $A \ge 8$, and $6 A < \binom{A}{2}$ ($12 A < A(A - 1)$) for all $A \ge 14$, plus `benchmark_nuclide_bond_counts` through $A = 238$ and `threeDSimplexBondsCube` ($3 u^3 - 3 u^2 = 3 u^2 (u - 1)$).
- **Exact Young-Diagram Content-Sum Isospin Quadratic Identities (`§2`):**  
  Bridges recursive finite-partition box sums `youngRowContentSum` over $\mathbb{Z}$ to `[CommRing R]` polynomials `twoContentSum2`, `twoRowSqSum2`, `twoContentSum4`, and `twoRowSqSum4`, proving:
  - `four_mul_quark_twoRow_content_diff_eq`: $4 \Delta C_2^{\mathrm{horiz}}(3N, 3Z) = 9(N - Z)^2$ and $4 \Delta C_2(3N, 3Z) = 9(N - Z)^2 + 6(N - Z)$ for $Z + N = 2k$;
  - `four_mul_quark_fourRow_spinPaired_content_diff_eq`: $8 \Delta C_2^{\mathrm{horiz}}(3n, 3n, 3z, 3z) = 9(N - Z)^2$ and $8 \Delta C_2 = 9(N - Z)^2 + 24(N - Z)$ for $N = 2n, Z = 2z, n + z = 2m$;
  - `four_mul_nucleon_fourRow_spinPaired_content_diff_eq` and `parity_free_fourRow_quark_content_diff_eq` (valid for arbitrary $Z, N \in R$ without parity assumptions);
  - `benchmark_fe56_pb208_young_content_certificates`: exact finite-diagram verification on ${}^{56}\mathrm{Fe}$ and ${}^{208}\mathrm{Pb}$.
- **`pauli_content_excess_nonneg_and_zero_iff` & `spurious_nn_allpairs_overbinds_asymmetry` (`§3`):**  
  Proves $\Delta C_2 \ge 0$ with equality iff $N = Z$ over `[IsStrictOrderedRing R]`, and proves that $b_{pn} < b_{nn}$ makes $(m - d, m + d)$ strictly more bound than $(m, m)$ by $(b_{nn} - b_{pn}) d (2m + d - 1) > 0$.

---

## 3. Zero-Parameter 85-dps 10-Nuclide Benchmark (`tetrahedral_alpha_simplex_coordination_probe.py`)

Evaluated strictly from `(m_e, q_0^{(p)}, m_{\pi^\pm})` at `95`/`85` dps against `codata_constants.ame_binding_mev`:

| Nuclide | $Z$ | $N$ | $A$ | $B_{\mathrm{AME2020}}$ (MeV) | $B_{\mathrm{old},\binom{A}{2}}$ (MeV) | $B_{1\mathrm{D}}$ (MeV) | $B_{3\mathrm{D},\mathrm{simplex}}$ (MeV) | $3\mathrm{D}$ Rel. Error |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| ${}^2\mathrm{H}$ | 1 | 1 | 2 | 2.224566 | 2.083531 | 2.071036 | 2.102288 | $-5.50\%$ |
| ${}^4\mathrm{He}$ | 2 | 2 | 4 | 28.29566 | 6.539661 | 7.048773 | 27.95440 | $-1.21\%$ |
| ${}^8\mathrm{Be}$ | 4 | 4 | 8 | 56.49948 | 18.37310 | 15.36765 | 54.82996 | $-2.96\%$ ($Q_{2\alpha} = +1.08\;\mathrm{MeV} > 0$) |
| ${}^{12}\mathrm{C}$ | 6 | 6 | 12 | 92.16174 | 37.93104 | 21.94414 | 90.98428 | $-1.28\%$ ($Q_{3\alpha} = -7.12\;\mathrm{MeV} < 0$) |
| ${}^{16}\mathrm{O}$ | 8 | 8 | 16 | 127.6193 | 65.74110 | 27.03429 | 128.0096 | $+0.31\%$ |
| ${}^{24}\mathrm{Mg}$ | 12 | 12 | 24 | 198.2570 | 146.2157 | 33.30916 | 202.4235 | $+2.10\%$ |
| ${}^{40}\mathrm{Ca}$ | 20 | 20 | 40 | 342.0522 | 406.5999 | 32.38793 | 347.5049 | $+1.59\%$ |
| ${}^{56}\mathrm{Fe}$ | 26 | 30 | 56 | 492.2597 | 814.8406 | 39.83640 | 498.2898 | $+1.23\%$ |
| ${}^{208}\mathrm{Pb}$ | 82 | 126 | 208 | 1636.430 | 11820.26 | $-177.095$ | 1608.612 | $-1.70\%$ |
| ${}^{238}\mathrm{U}$ | 92 | 146 | 238 | 1801.689 | 15556.06 | $-249.167$ | 1779.160 | $-1.25\%$ |

Mean absolute relative error drops from **`175.44%`** (`OLD` all-pairs) and **`80.01%`** (`1D` open chain) to **`1.91%`** across `2H..238U` with zero fitted parameters, while reproducing both ${}^8\mathrm{Be} \to 2\,{}^4\mathrm{He}$ Coulomb threshold instability and ${}^{12}\mathrm{C}$ triangular re-binding.

---

## 4. Consumer Rewiring & Retirement (`qou-pg2f`)

- Moved `computations/alpha/alpha_cluster_recursion.py` to `computations/_deprecated/alpha_cluster_recursion.py` and relocated its script-QA sidecar to `computations/_deprecated/script-qa/alpha_cluster_recursion.script-qa.json`.
- Added `computations/alpha/tetrahedral_alpha_simplex.py` (`85`-dps library) and rewired all live importers (`computations/b_over_a_v5_unified.py`, `computations/mass_table_comprehensive.py`, `computations/canonical_isotope_witness.py`), regenerating `computations/b-over-a-v5-unified.witness.json` at `85` dps (`Family 3` mean `|rel err| = 1.85%`, `0` float literals, `0` `float(...)` casts).
