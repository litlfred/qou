# Audit: Primary-Source Pin of the $4_1$ (`m004`) Neumann–Zagier Weight & Rotated 3D-Index Charge-Basis Convention (`qou-m1nz`)

**Date:** 2026-11-28  
**Bean:** `qou-m1nz`  
**Lean module:** `folio/quantum-observable-universe/lean/QCalculus/FigureEightRotated3DIndexConvention.lean`  
**85-dps probe & witness:** `computations/probes/figure_eight_rotated_3d_index_pin_probe.py`, `computations/probes/figure-eight-rotated-3d-index-pin.witness.json`

## 1. Question & Context

Bean `qou-m1nz` tracked the apparent discrepancy between:
1. The certified figure-eight 3D-index assembly (`computations/probes/figure_eight_3d_index.py`, reproducing Garoufalidis–Hodgson–Hoffman–Rubinstein [`garoufalidis-hodgson-hoffman-rubinstein2016`, `arXiv:1604.02688`] Example 4.1: $I_{\mathcal{T}}(0) = 1 - 2q - 3q^2 + 2q^3 + 8q^4 + 18q^5 + 18q^6 + 14q^7 - 12q^8 - 52q^9 - 106q^{10} + \cdots$);
2. The Garoufalidis–Gu–Mariño [`garoufalidis-gu-marino2023peacock`, `arXiv:2012.00062v3`] §3.1 eq. (61) Stokes descendant tower $\mathsf{S}^+_{\sigma_1\sigma_1}(1; q) = 1 - 8q - 9q^2 + 18q^3 + 46q^4 + 90q^5 + 62q^6 + \mathcal{O}(q^7)$, which by GGM §1.4 eq. (21) (proved for $4_1$ in §5.4 eq. (141)) equals the rotated 3D-index $\mathrm{Ind}^{\mathrm{rot}}_{4_1}(0, 1; q) = \sum_{e \in \mathbb{Z}} \mathcal{I}_{4_1}(0, e)(q)$.

Four sub-questions remained to be established cleanly in Lean 4 and at 85-dps substrate precision:
- **(Q1) Residual Neumann–Zagier weight $\nu$:** Does the `m004` 2-tetrahedron gluing carry an unpinned $q^{\nu \cdot k / 2}$ prefactor?
- **(Q2) Homology cycle convention:** Which peripheral cycle in $H_1(\partial M; \mathbb{Z}) = \mathbb{Z}\mu \oplus \mathbb{Z}\lambda$ is summed in $\mathrm{Ind}^{\mathrm{rot}}_{4_1}(0, x; q)$?
- **(Q3) Global sign of GGM eq. (59a):** Why did literal transcription of GGM eq. (59a) in `qbeta_m1_meridian_sum_pins_eq61_probe.py` give $-\mathsf{S}^+_{1,1}(q)$?
- **(Q4) Substrate-point vs coefficient tension:** Why did `qbeta_g3_ggm_stokes_41.py` report `S⁺_(σ1σ1)(q_sub) = Σ_e I(0,e)(q_sub) = 0.42764420131745803633` while `qbeta_m1_index_stokes_dictionary.py` obtained $[1, -2, -3, 4, 12, 28, 22]$?

---

## 2. Exact Primary-Source Findings (Zero Fitted Parameters)

### 2.1 Unit Residual Neumann–Zagier Weight ($\nu = 0$) from Triality Cancellation
In GHHR Example 4.1 (`arXiv:1604.02688v1`, p. 8, lines 630–655), Thurston's 2-tetrahedron triangulation $\mathcal{T}$ (`m004`) has quadrilateral-weight rows $(a_1, b_1, c_1; a_2, b_2, c_2)$:
- $E_1 = (2, 1, 0;\; 2, 1, 0)$, $E_2 = (0, 1, 2;\; 0, 1, 2)$ ($E_1 + E_2 = (2,2,2;2,2,2)$),
- Meridian $\mu = (0, 0, 1;\; -1, 0, 0)$, Longitude $\lambda = (0, 0, 0;\; 2, 0, -2)$.

Setting $(k_1, k_2) = (k, 0)$ on $x\mu + y\lambda$ gives $(2k, k, x)$ and $(2k - x + 2y, k, -2y)$. Substituting $J_\Delta(a, b, c) = (-q^{1/2})^{-b} I_\Delta(b - c, a - b)$ (`b_1 = b_2 = k`) cancels the edge weight $q^k = (q^{1/2})^{2k}$ identically (`m004_nz_weight_cancels`):
$$I_{\mathcal{T}}(x\mu + y\lambda)(q) = \sum_{k \in \mathbb{Z}} q^k J_\Delta(2k, k, x)\, J_\Delta(2k - x + 2y, k, -2y) = \sum_{k \in \mathbb{Z}} I_\Delta(k - x, k)\, I_\Delta(k + 2y, k - x + 2y).$$
No extra Neumann–Zagier $q^{\nu \cdot k / 2}$ prefactor exists.

### 2.2 Cycle Convention: Sum the Meridian $x$, Not the Longitude $y$
In Dimofte–Gaiotto–Gukov / Beem–Dimofte–Pasquetti / GGM eqs. (19), (21), (128), and (141) (`GGM_peacock_20v4.tex` lines 692, 726, 3347, 3437), $(m_{\mathrm{DGG}}, e_{\mathrm{DGG}}) = (2y, x)$: the magnetic flux $m_{\mathrm{DGG}}$ is the longitude label and the electric charge $e_{\mathrm{DGG}}$ summed in $\mathrm{Ind}^{\mathrm{rot}}_{4_1}(0, x; q) = \sum_{e \in \mathbb{Z}} \mathcal{I}_{4_1}(0, e)(q)\, x^e$ is the **meridian** label $x$ at $y = 0$.

Symbolic expansion of GGM eq. (141) ($\mathsf{S}^+(x; q)_{1,1} = J^+(x, x^{-1}; q) J^-(x, x^{-1}; q) + J^+(x^{-2}, x^{-1}; q) J^-(x^2, x; q)$) cancels all apparent $(1 - x)$ poles and matches $\sum_{e \in \mathbb{Z}} I_{\mathcal{T}}(e\mu)(q)\, x^e$ identically at every $x$-monomial:
- $[q^0] = 1$,
- $[q^1] = -(x^{-2} + 2x^{-1} + 2 + 2x + x^2)$ (value $-8$ at $x = 1$),
- $[q^2] = -(x^{-2} + 2x^{-1} + 3 + 2x + x^2)$ (value $-9$ at $x = 1$),
- $[q^3] = x^{-4} + 2x^{-3} + 3x^{-2} + 2x^{-1} + 2 + 2x + 3x^2 + 2x^3 + x^4$ (value $18$ at $x = 1$),
- $[q^4] = x^{-4} + 4x^{-3} + 6x^{-2} + 8x^{-1} + 8 + 8x + 6x^2 + 4x^3 + x^4$ (value $46$ at $x = 1$).

At $x = 1$, $\sum_{e \in \mathbb{Z}} I_{\mathcal{T}}(e\mu)(q)$ through $q^{14}$ equals:
$$[1, -8, -9, 18, 46, 90, 62, 10, -170, -424, -702, -962, -1045, -774, 65].$$
Moreover, Lean theorem `m004_meridian_finite_support_q12` proves over $\mathbb{Z}$ that every lattice point $(e, k) \notin [-12, 12] \times [-4, 4]$ has minimum $q$-degree strictly $> 12$, so the finite box computes the infinite series through $q^{12}$ with **zero truncation error**.

### 2.3 Exact Sign Derivation of GGM eq. (59a) and Factorization $\mathsf{S}^+_{1,1}(1; q) = G^0_0(q)\, G^1_0(q)$
From GGM Conjecture 10 eqs. (56a)–(56b) (`M41I`, `M41II`), $\det W_{-1}(q) = 2$, and $\mathfrak{S}_{IV \to I} = \mathsf{S}^+(0) = \begin{psmallmatrix} 1 & 3 \\ 0 & 1 \end{psmallmatrix}$:
$$\mathsf{S}^+(q) = M_{II}(q)^{-1} M_I(q) \begin{pmatrix} 1 & 3 \\ 0 & 1 \end{pmatrix} = \frac{1}{2} \begin{pmatrix} 0 & +1 \\ 1 & 1 \end{pmatrix} W_{-1}(q) \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix} W_{-1}(q)^T \begin{pmatrix} 0 & -1 \\ 1 & 2 \end{pmatrix}.$$
GGM eq. (59a) (`S41p`, `GGM_peacock_20v4.tex` line 1460) printed $\begin{psmallmatrix} 0 & -1 \\ 1 & 1 \end{psmallmatrix}$ in the leftmost factor, which negates the entire top row (`ggm_printed_eq59a_top_row_sign_flip`), giving $\mathsf{S}^+(0) = \begin{psmallmatrix} -1 & -3 \\ 0 & 1 \end{psmallmatrix}$ instead of eq. (60)'s $\begin{psmallmatrix} 1 & 3 \\ 0 & 1 \end{psmallmatrix}$. With the derived matrix $\begin{psmallmatrix} 0 & +1 \\ 1 & 1 \end{psmallmatrix}$ (`ggm_stokes_sandwich_from_sector_matrices`), all four printed series eqs. (61)–(64) hold with exact positive sign, and the $(1, 1)$ entry collapses algebraically to the single product:
$$\mathsf{S}^+_{\sigma_1\sigma_1}(1; q) = G^0_0(q)\, G^1_0(q).$$

### 2.4 Resolution of the Substrate-Point vs Coefficient Note & 85-dps Cross-Check
Inspection of `computations/probes/qbeta_g3_ggm_stokes_41.py` (lines 338–354) shows that `g3` evaluated **only** the Stokes power series $\mathsf{S}^+_{1,1}(q_{\mathrm{sub}})$ (`ORD_SUB = 1600`, $13$ stable digits) and labelled its print line `"S⁺_(σ1σ1)(q_sub) = Σ_e I(0,e)(q_sub)"` by invoking GGM eq. (21); it did not evaluate an independent 3D-index sum.

At proton-pinned $q_0^{(p)} = 1.10997858275138080759166909561\ldots$ ($q_{\mathrm{sub}} = 1/q_0^{(p)} = 0.900918283955741492160822882481\ldots$), evaluating both sides independently at `WORK_DPS = 95` (`OUT_DPS = 85`) via rapidly convergent $q$-hypergeometric sums gives:

| Quantity at $q_{\mathrm{sub}} = (q_0^{(p)})^{-1}$ | 85-dps Value |
|---|---|
| $G^0_0(q_{\mathrm{sub}})\, G^1_0(q_{\mathrm{sub}})$ (GGM Stokes) | `0.4276442013174580363342471942701257799196692526857462290469050630168828123959251942432` |
| $\sum_{e \in \mathbb{Z}} I_{\mathcal{T}}(e\mu)(q_{\mathrm{sub}})$ (GHHR meridian sum) | `0.4276442013174580363342471942701257799196692526857462290469050630168828123959251942432` |
| Absolute residual $|\Delta|$ | $1.25 \times 10^{-88} < 10^{-86}$ |
| $\sum_{y \in \mathbb{Z}} I_{\mathcal{T}}(y\lambda)(q_{\mathrm{sub}})$ (longitude sum, refuted) | `0.85934590768757039613...` ($\mathcal{O}(1)$ disagreement $0.4317 > 0.4$) |
