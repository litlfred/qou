# Audit: Nuclear Binding Scale Bridge, Canonical Quantum Triangulation $\Delta\mathrm{Vol}_A$, Non-Abelian $K_4$ Stokes Closure, and Quotient LP Shadow Prices (`A = 2..4`, Bean `qou-bvol`)

- **Date:** `2026-11-28`
- **Bean:** `qou-bvol` (`accuracy-binding-gap-a2-to-4-and-a5-quantum-vol`)
- **Formal Lean 4 Backing (`0 sorry`, standard 3 axioms, `[CommRing R]` & `[Group G]`):**
  `folio/quantum-observable-universe/lean/QOU/Nuclear/DilogarithmSaddleOscillatorScaleAndStokesK4.lean`
- **85-dps Compute Probe & Witness (`WORK_DPS = 95`, `OUT_DPS = 85`, `0 float64`, `free_parameters = 0`):**
  - `computations/probes/nuclear_binding_triangulation_stokes_probe.py`
  - `computations/probes/nuclear-binding-triangulation-stokes-probe.witness.json`
- **Aether Pin Discipline (`2026-11-28` Owner Ruling):** Strictly proton-pinned aether parameter
  $q_0^{(p)} = 1.109978582751380807591669095610768879874499121873578736072814240181798963574483021137$
  (`physical_proton` in `computations/q0_anchor_manifest.json`). The muon pin is **on hold** per the
  `2026-11-28` owner directive until rederivation.
- **Anti-Fit Discipline (`2026-09-05` / `2026-11-28` Owner Rulings):** `NO FITTING, EXCEPT CAL-1/2/3`
  (`free_parameters = 0`). `ACCURACY.md` Table 3.2a status on `gap1b_4he` `M3a` (`Selected`) is **not**
  upgraded to `Derived`, because three explicit microscopic choices remain unclosed without fitting.

---

## 1. Executive Classification (`Derived` vs `Falsified` vs `Open Structural Gap`)

| Hypothesis / Mechanism | Verdict | Exact Theorem / 85-dps Measurement | Consequence for `ACCURACY.md` |
|---|---|---|---|
| **1a. Algebraic bridge $E_{\mathrm{osc}} \leftrightarrow E_0^{\mathrm{tower}} \leftrightarrow E_{\mathrm{Planck}}$** | **Derived** (`Lean 4` + 85 dps) | $E_{\mathrm{osc}}(q)/E_0^{\mathrm{tower}}(q) = \hbar_q^{-1} - \hbar_q = 9.993597740105986883\dots$, $E_{\mathrm{Planck}}(q) = q^2 E_{\mathrm{osc}}(q)$ (`energyScale_osc_tower_planck_bridge`, residual $5.99\times 10^{-95}$) | Explains the exact factor-of-$10$ ratio between `Selected` $E_{\mathrm{osc}}$ and `Conditional` $E_0^{\mathrm{tower}}$ |
| **1b. Semiclassical $(q - 1)^{-2}$ exponent selection** | **Derived** (exponent $s = 2$ unique) | As $q \to 1^+$, $m_p(q) \asymp 12\,\mathrm{Vol}(4_1) E_{\mathrm{osc}}(q) \asymp (q-1)^{-2}$; at $q = 1 + 10^{-4}$, $B_2(E_{\mathrm{osc}})/m_p = 1.5996\times 10^{-3}$ stays $O(1)$ while $B_2(E_0^{\mathrm{tower}})/m_p = 1.5994\times 10^{-7} \to 0$ as $O(q-1)$ | Eliminates $s = 1$ ($E_0^{\mathrm{tower}}$) for any $O(1)$ Hoefsmit shift $|E_-(q)|$; **leaves $q_0^k$ ($k \in \{0, 1, 2\}$) metric factor open** |
| **2. Canonical quantum triangulation volume defect $\Delta\mathrm{Vol}_A = \mathrm{Vol}(\widehat{W}) - A\cdot 8G$** | **Falsified as $A=2..4$ replacement** | Exact tree vanishing $|\Delta\mathrm{Vol}_{\mathrm{tree}}| \le 5.34\times 10^{-28}$ on ${}^2\mathrm{H}, P_3, P_4$ (`0 MeV` for deuteron!); cycle jump $\Delta\mathrm{Vol}(K_3) = +41.391$ (`21.151 MeV`, `+149.4%`), $\Delta\mathrm{Vol}(K_4^{\mathrm{Tait}}) = +134.479$ (`68.718 MeV`, `+142.9%`) | $\Delta\mathrm{Vol}_A$ is a pure $b_1(K_A) > 0$ cycle invariant with zero 2-body support and positive volume excess |
| **3a. Non-abelian Yekutieli Stokes closure $\partial\mathcal{T}(K_4) = I$ & 4-cycle 2-triangle factorization** | **Derived** (`Lean 4` `[Group G]` + `462D`) | $H_3 H_1 H_2 K_0 = 1$ and $C_{0123} = H_3 H_1,\; C_{0231} = H_1 H_2,\; C_{0312} = H_2 H_3$ (`k4_yekutieli_nonabelian_stokes_closure`, `462D` residual $\le 5.62\times 10^{-96}$) | Proves Hamiltonian 4-cycles introduce **zero** independent 2-cells beyond the 4 tetrahedral triangles of $\partial\Delta^3$ |
| **3b. Zero-choice recovery of `M3a` (`29.329 MeV` ${}^4\mathrm{He}$) from Stokes curvature alone** | **Refuted without cell selection** | Dropping explicit 4-cycles (`M3a_triangles_only_pos`) lowers ${}^4\mathrm{He}$ from `29.3291 MeV` (`+3.65%`) to `22.9953 MeV` (`-18.73%`); oriented $H_\triangle$ splits `+` (`23.5089 MeV`) vs `-` (`15.0964 MeV`); $-\frac{1}{2}\Omega_2^T\Omega_2$ overbinds (`45.3104 MeV` raw; `49.1897 MeV` edge-subtracted) | Confirms `ACCURACY.md` Table 3.2a `M3a` **must stay `Selected`** (not `Derived`) |
| **4. Ruled $\gamma\gamma$ $V^3$ rescue via Hoefsmit $S^{[A,A,A]}$, Quotient LP $y_0^{*,\mathrm{quot}}$, or `#10019` 4-strand $H_4(q_0)$** | **Falsified** (keV-bounded) | Hoefsmit $V^3 +$ plaquettes in $E_{\mathrm{osc}}$: `0.205 keV` (${}^2\mathrm{H}$), `1.77 keV` ($A=3$), `27.84 keV` (${}^4\mathrm{He}$); Quotient LP $y_0^{*,\mathrm{quot}}$ pinned to writhe-0 `(3A, 0)` channel at $A = 3, 4$ giving **exact `0 MeV`**; `#10019` 8-strand deuteron $\le 6.686\;\mathrm{keV}$ in $E_0^{\mathrm{tower}}$ (`66.82 keV` in $E_{\mathrm{osc}}$) | Confirms the single-crossing Fierz operator `V2` vs near-identity $\gamma\gamma$ $V^3 = I + O(h^3)$ is the primary microscopic bottleneck |

---

## 2. Dilogarithm / $q$-Planck vs Compton–Markov Scale Bridge (Section A)

In `DilogarithmSaddleOscillatorScaleAndStokesK4.lean` (`§1`, pure `[CommRing R]` with unit witnesses
$q \cdot q_{\mathrm{inv}} = 1$ and $(q - 1) \cdot u_{\mathrm{inv}} = 1$, zero `[Field]` binders),
setting $\hbar_q := 1 - q_{\mathrm{inv}}$ and $\hbar_q^{-1} := q \cdot u_{\mathrm{inv}}$, we prove:
$$
\hbar_q^2 q^2 = (q - 1)^2, \qquad
(1 - \hbar_q^2) q^2 = 2q - 1, \qquad
E_{\mathrm{osc}} = E_0^{\mathrm{tower}}\!\left(\hbar_q^{-1} - \hbar_q\right), \qquad
E_{\mathrm{Planck}} = q^2 E_{\mathrm{osc}}.
$$
For the single-mode quantum-dilogarithm / $q$-Pochhammer partition factor $Z_1(q) = (1 - q^{-1})^{-1}$:
- $E_0^{(0)}(q) = m_e \left|\frac{d}{dq}\ln Z_1(q)\right| = \frac{m_e}{q(q-1)}$ is the first $q$-derivative (Markov step);
- $E_{\mathrm{osc}}(q) = m_e \left(q\frac{d}{dq}\ln Z_1(q)\right)^2 = \frac{m_e}{(q-1)^2}$ is the squared $\ln q$-drift;
- $E_{\kappa_2}(q) = m_e \left(q\frac{d}{dq}\right)^2 \ln Z_1(q) = \frac{m_e q}{(q-1)^2} = q E_{\mathrm{osc}}(q)$ is the exact second $\ln q$-cumulant (saddle curvature);
- $E_{\mathrm{Planck}}(q) = \frac{m_e}{\hbar_q^2} = q^2 E_{\mathrm{osc}}(q)$ is the state-integral carrier entering $m_p(q) + 12 m_e = 2\,\mathrm{Vol}(4_1) F_{\mathrm{Bor}}(q) E_{\mathrm{Planck}}(q)$.

### Proton-Pinned 85-dps Scale Table ($q_0^{(p)} = 1.10997858275138080759\dots$)

| Scale Symbol | Formula | Value at $q_0^{(p)}$ (MeV, truncated from 85 dps) | Ratio $/ E_0^{\mathrm{tower}}(q_0)$ | Ratio $/ E_{\mathrm{osc}}(q_0)$ |
|---|---|---:|---:|---:|
| $E_0^{(0)}(q_0)$ | $m_e / (q_0(q_0 - 1))$ | `4.18598136329447589695` | `0.990182813537664526` | `0.099081716044258508` ($\hbar_{q_0}$) |
| $E_0^{\mathrm{tower}}(q_0)$ | $m_e q_0 / ((q_0 - 1)(2q_0 - 1))$ | `4.22748335562903055027` | `1` | `0.100064063613786714` |
| $\alpha_{\mathrm{Catalan}}$ | $8 G_{\mathrm{Catalan}} m_e$ | `3.74445965994161032476` | `0.885741956455110968` | `0.088630963700074195` |
| $E_{\mathrm{osc}}(q_0)$ | $m_e / (q_0 - 1)^2$ | `42.2477681091499537705` | `9.993597740105986883` ($\hbar_{q_0}^{-1} - \hbar_{q_0}$) | `1` |
| $E_{\kappa_2}(q_0)$ | $q_0 m_e / (q_0 - 1)^2$ | `46.8941177702032490323` | `11.092679456150245391` | $q_0 = 1.109978582751380808$ |
| $E_{\mathrm{Planck}}(q_0)$ | $m_e / \hbar_{q_0}^2 = q_0^2 E_{\mathrm{osc}}(q_0)$ | `52.0514663819465442941` | `12.312636382230037067` | $q_0^2 = 1.232052454166763931$ |

**Why $s = 2$ is derived while $k \in \{0, 1, 2\}$ in $q_0^k E_{\mathrm{osc}}$ remains open:**
Because $|E_-(q)|$ on Hoefsmit $S^{[2,2,2]}$ has a finite, nonzero $q \to 1^+$ limit
($|E_-(1 + 10^{-4})| = 0.03896019\dots$) while $m_p(q) \sim 12\,\mathrm{Vol}(4_1) E_{\mathrm{osc}}(q)$,
$(q - 1)^{-2}$ is the **unique** pole order maintaining $\lim_{q \to 1^+} B_A(q)/m_p(q) \in (0, \infty)$.
However, by `three_quadratic_carriers_strict_hierarchy`, $\{E_{\mathrm{osc}}, q E_{\mathrm{osc}}, q^2 E_{\mathrm{osc}}\}$
all share the identical $q \to 1^+$ limit yet differ at $q_0^{(p)}$ by $+11.00\%$ ($q_0$) and $+23.21\%$ ($q_0^2$);
choosing $k = 0$ ($E_{\mathrm{osc}}$) over $k = 1$ ($E_{\kappa_2}$) or $k = 2$ ($E_{\mathrm{Planck}}$) requires an
unclosed Compton-oscillator Jacobian derivation.

---

## 3. Canonical Quantum Triangulation Volume Defect $\Delta\mathrm{Vol}_A$ (Section B)

Every bare $\gamma\gamma$ $V^3$-bonded nuclear word on $3A$ strands consists purely of invertible braid
generators $\sigma_g^{\pm 1}$, so its braid closure $\widehat{W}$ defines a canonical $3A$-component link
exterior $S^3 \setminus \widehat{W}$. Using `SnapPy 3.3.2` (`Link.deconnect_sum()` followed by
`Manifold.high_precision().volume()`):

| Link ID | $A$ | Graph Class | Strands / Comps | Prime Summands (`tet`, orientation) | $\mathrm{Vol}(\widehat{W})$ | $\Delta\mathrm{Vol}_A = \mathrm{Vol} - A\cdot 8G$ | $\Delta\mathrm{Vol}_A / (8G)$ | $m_e |\Delta\mathrm{Vol}_A|$ (MeV) | Error vs AME2020 |
|---|---:|---|---:|---|---:|---:|---:|---:|---:|
| `1N_Borromean_V3` | 1 | `tree` ($b_1=0$) | `3 / 3` | `1` (`8`, pos) | `7.327724753418` | $+2.59\times 10^{-65}$ | $0$ | `0` | — |
| `2H_K2_1V3_bond` | 2 | `tree` ($b_1=0$) | `6 / 6` | `2` (`14, 8`) | `14.655449506836` | $+1.24\times 10^{-58}$ | $0$ | `0.000000` | **`-100.00%`** (vs `2.2246`) |
| `3H_P3_tree_2V3` | 3 | `tree` ($b_1=0$) | `9 / 9` | `3` (`14, 14, 8`) | `21.983174260253` | $-5.34\times 10^{-28}$ | $0$ | `0.000000` | **`-100.00%`** (vs `8.4818`) |
| `4He_P4_tree_3V3` | 4 | `tree` ($b_1=0$) | `12 / 12` | `4` (`8, 14, 14, 14`) | `29.310899013671` | $-2.28\times 10^{-46}$ | $0$ | `0.000000` | **`-100.00%`** (vs `28.2957`) |
| `3H_K3_cycle_over` | 3 | `cycle` ($b_1=1$) | `9 / 9` | `2` (`62, 8`, all pos) | `63.373900182403` | **`+41.390725922150`** | `+5.648510` | `21.150618` | **`+149.36%`** (vs `8.4818`) |
| `3H_K3_cycle_under` | 3 | `cycle` ($b_1=1$) | `9 / 9` | `2` (`8, 62`, all pos) | `63.373900182403` | **`+41.390725922150`** | `+5.648510` | `21.150618` | **`+149.36%`** (vs `8.4818`) |
| `4He_K4_DDa_over` | 4 | `cycle` ($b_1=3$) | `12 / 12` | `2` (`8, 134`, all pos) | `126.304786970566` | **`+96.993887956895`** | `+13.236563` | `49.563775` | **`+75.16%`** (vs `28.2957`) |
| `4He_K4_3Hp_over` | 4 | `cycle` ($b_1=3$) | `12 / 12` | `2` (`141, 8`) | `129.288073160314` | **`+99.977174146643`** | `+13.643686` | `51.088231` | **`+80.55%`** (vs `28.2957`) |
| `4He_K4_Tait_over` | 4 | `cycle` ($b_1=3$) | `12 / 12` | **`1` (`189`, all pos!)** | `163.789630681923` | **`+134.478731668252`** | `+18.352045` | `68.718491` | **`+142.86%`** (vs `28.2957`) |

**Falsification conclusion:** Along any acyclic bond tree ($b_1 = 0$, which includes the entire $A = 2$
deuteron topology $K_2$!), JSJ/connected-sum splitting isolates the $A$ Borromean complements with
$\Delta\mathrm{Vol}_{\mathrm{tree}}(A) = 0$ identically. Closed bond cycles ($K_3, K_4$) produce a large
*positive* hyperbolic volume jump ($\Delta\mathrm{Vol} > 0$) whose magnitude in $m_e$ units overshoots
${}^3\mathrm{H}$ and ${}^4\mathrm{He}$ by $+75\%$ to $+149\%$ while leaving ${}^2\mathrm{H}$ at `0 MeV`.

---

## 4. Non-Abelian Yekutieli Stokes Closure & `M3a` 12-Model Ablation on $S^{[A,A,A]}$ (Section C)

### 4.1 Exact Non-Abelian Group Theorems (`DilogarithmSaddleOscillatorScaleAndStokesK4.lean` §2)
1. **`k4_yekutieli_nonabelian_stokes_closure` (`[Group G]`):** For arbitrary edge holonomies
   $U_{ab} \in G$ ($U_{ba} = U_{ab}^{-1}$) on $K_4$, the three vertex-$0$-rooted triangular face
   holonomies $H_3 = U_{01}U_{12}U_{20}$, $H_1 = U_{02}U_{23}U_{30}$, $H_2 = U_{03}U_{31}U_{10}$
   and the whisker-conjugated opposite face $K_0 = U_{01}(U_{13}U_{32}U_{21})U_{10}$ satisfy
   $H_3 \cdot H_1 \cdot H_2 \cdot K_0 = 1$ identically in $G$ (certified on `462D` $S^{[4,4,4]}$ to
   $3.75\times 10^{-96}$ for Fierz and $5.62\times 10^{-96}$ for $V^3$, with genuinely non-commuting face
   pairs $\max_{a\neq b}\|[H_a, H_b]v\|_\infty = 0.138427$ for single-crossing Fierz and $0.001398$ for
   ruled $\gamma\gamma$ $V^3$).
2. **`k4_hamiltonian_four_cycles_factor_into_triangles` (`[Group G]`):** All three vertex-$0$-rooted
   oriented Hamiltonian 4-cycles factor into two adjacent triangles:
   $C_{0123} = H_3 H_1$, $C_{0231} = H_1 H_2$, $C_{0312} = H_2 H_3$ (`462D` residual $\le 1.87\times 10^{-96}$).
3. **`k3_and_k4_plaquette_squares_edge_multiplicity` (`[CommRing R]`):** Expanding $\sum_\triangle F_\triangle^2$
   counts every 2-body edge square $\omega_e^2$ with multiplicity $A - 2$ (`1` on $K_3$, `2` on $K_4$).

### 4.2 Complete 12-Model Hoefsmit $S^{[A,A,A]}$ Eigenvalue & Scale-Chart Battery (`dim = 5, 42, 462`)

AME2020 comparison boundary: $B({}^2\mathrm{H}) = 2.224566\;\mathrm{MeV}$, $B({}^3\mathrm{H}) = 8.481796\;\mathrm{MeV}$
($B({}^3\mathrm{He}) = 7.718041\;\mathrm{MeV}$), $B({}^4\mathrm{He}) = 28.295662\;\mathrm{MeV}$.

| Operator Model on $S^{[A,A,A]}$ | ${}^2\mathrm{H}$ ($E_{\mathrm{osc}}$) | $A=3$ ($E_{\mathrm{osc}}$ / vs ${}^3\mathrm{H}$) | ${}^4\mathrm{He}$ ($E_{\mathrm{osc}}$ / vs ${}^4\mathrm{He}$) | ${}^4\mathrm{He}$ ($E_0^{\mathrm{tower}}$) | ${}^4\mathrm{He}$ ($E_{\kappa_2}$) | ${}^4\mathrm{He}$ ($E_{\mathrm{Planck}}$) |
|---|---:|---:|---:|---:|---:|---:|
| `M2_2body_only` (Tait Fierz) | `2.2648 MeV` (`+1.81%`) | `6.9349 MeV` (`-18.24%`) | `14.0497 MeV` (`-50.35%`) | `1.4059 MeV` | `15.5949 MeV` | `17.3100 MeV` |
| **`M3a_triangles_only_pos`** ($\binom{A}{3}\mathcal{P}_\triangle$ **only**) | `2.2648 MeV` (`+1.81%`) | `9.0140 MeV` (`+6.27%`) | **`22.9953 MeV` (`-18.73%`)** | `2.3010 MeV` | `25.5242 MeV` | `28.3314 MeV` |
| **`M3a_tri_plus_4cyc_pos`** (`ACCURACY.md` `Selected`) | `2.2648 MeV` (`+1.81%`) | `9.0140 MeV` (`+6.27%`) | **`29.3291 MeV` (`+3.65%`)** | `2.9348 MeV` | `32.5546 MeV` | `36.1349 MeV` |
| `M3a_tri_plus_4cyc_neg` (`-` sign) | `2.2648 MeV` (`+1.81%`) | `7.5655 MeV` (`-10.80%`) | `17.5360 MeV` (`-38.03%`) | `1.7547 MeV` | `19.4646 MeV` | `21.6053 MeV` |
| `Stokes_oriented_H_pos` ($U_{ba}=U_{ab}^{-1}$, `+`) | `2.2648 MeV` (`+1.81%`) | `9.4798 MeV` (`+11.77%`) | `23.5089 MeV` (`-16.92%`) | `2.3524 MeV` | `26.0944 MeV` | `28.9642 MeV` |
| `Stokes_oriented_H_neg` ($U_{ba}=U_{ab}^{-1}$, `-`) | `2.2648 MeV` (`+1.81%`) | `6.8962 MeV` (`-18.69%`) | `15.0964 MeV` (`-46.65%`) | `1.5106 MeV` | `16.7567 MeV` | `18.5996 MeV` |
| `Stokes_quad_raw_unsubtracted` ($-\frac{1}{2}\sum\Omega_2^T\Omega_2$) | `2.2648 MeV` (`+1.81%`) | `14.4305 MeV` (`+70.13%`) | `45.3104 MeV` (`+60.13%`) | `4.5339 MeV` | `50.2936 MeV` | `55.8248 MeV` |
| `Stokes_quad_edge_subtracted` (minus $(A-2)$ edge sq.) | `2.2648 MeV` (`+1.81%`) | `7.2167 MeV` (`-14.92%`) | `49.1897 MeV` (`+73.84%`) | `4.9221 MeV` | `54.5996 MeV` | `60.6043 MeV` |
| **`GG_V3_2body_pos / neg`** (ruled $\gamma\gamma$ $V^3$ edges) | `0.000205 MeV` (`-99.99%`) | `0.00090 MeV` (`-99.99%`) | `0.00294 MeV` (`-99.99%`) | `0.00029 MeV` | `0.00326 MeV` | `0.00362 MeV` |
| **`GG_V3_plaquette_pos / neg`** ($\gamma\gamma$ $V^3$ + plaq.) | `0.000205 MeV` (`-99.99%`) | `0.00177 MeV` (`-99.98%`) | **`0.02784 MeV` (`-99.90%`)** | `0.00279 MeV` | `0.03091 MeV` | `0.03431 MeV` |

**Key diagnostic findings from Section C:**
1. **4-Cycle Contribution to `M3a`:** Removing the 3 Hamiltonian 4-cycles $\mathcal{P}_\square$ while
   keeping all 4 tetrahedral triangles $\mathcal{P}_\triangle$ drops ${}^4\mathrm{He}$ in $E_{\mathrm{osc}}$
   by **`6.3338 MeV`** (`29.3291` $\to$ `22.9953 MeV`, `-18.73%`). Because `C_{abcd} = H_f H_{f'}` is
   topologically a product of two triangular faces rather than a separate 2-cell of $\partial\Delta^3$,
   giving $\mathcal{P}_\square$ unit weight alongside $\mathcal{P}_\triangle$ is a model-selection choice
   (curiously, `M3a_triangles_only_pos` in $E_{\mathrm{Planck}}$ lands at `28.3314 MeV`, `+0.13%`, while
   overbinding ${}^2\mathrm{H}$ at `2.7903 MeV`, `+25.43%` — illustrating why scale and plaquette weight
   cannot be traded off post hoc!).
2. **Sign vs Quadratic Curvature:** $-\frac{1}{2}\sum_\triangle \Omega_2^T \Omega_2$ removes the $\pm$
   sign choice unconditionally, and subtracting the Lean-proven $(A-2)$ 2-body edge-square multiplicity
   brings $A = 3$ from `14.4305 MeV` (`+70.13%`) to `7.2167 MeV` (`-14.92%` vs ${}^3\mathrm{H}$, `-6.50%`
   vs ${}^3\mathrm{He}$), but higher-order non-commuting 3-edge products on `462D` $S^{[4,4,4]}$ still
   overbind ${}^4\mathrm{He}$ (`49.1897 MeV`).
3. **Ruled $\gamma\gamma$ $V^3$ on $S^{[A,A,A]}$:** Replacing single-crossing Fierz `V2` with ruled
   $\gamma\gamma$ $V^3$ collapses binding on $S^{[A,A,A]}$ by three to four orders of magnitude (`0.205 keV`
   for ${}^2\mathrm{H}$, `27.84 keV` for ${}^4\mathrm{He}$ even in $E_{\mathrm{osc}}$), proving that the
   keV suppression of $V^3$ is intrinsic to $V^3 = I + O(h^3)$ and not an artifact of trace projection.

---

## 5. Two-Row Quotient Wedderburn LP Shadow Prices $y_0^{*,\mathrm{quot}}$ & `#10019` $H_4(q_0)$ Census (Section D)

In `DilogarithmSaddleOscillatorScaleAndStokesK4.lean` (`§3`, `quotient_wedderburn_lp_shadow_price_duality`),
we prove over any strict ordered commutative ring that for positive channel magnitudes
$t_r = |y_{(n-r,r)}(q_0)\chi_{(n-r,r)}(W)|$, the Quotient Wedderburn diagonal LP has exact unique dual
shadow price $y_0^{*,\mathrm{quot}}(W) = \min_{0 \le r \le \lfloor n/2\rfloor} t_r$. Solving all 7 free
and $K_A$-bonded words at 340-bit MPFR in `qou-clarabel` (`qou-gg-cli --lp-batch`) confirms this theorem
to $|y_0^{*,\mathrm{Clarabel}} - \min_r t_r| \le 8.25\times 10^{-87}$ (KKT residuals $\le 1.91\times 10^{-93}$):

| Word ID | $A$ ($n$) | `tr_M(W)` | Min Channel $\lambda_{r^*}$ | $y_0^{*,\mathrm{quot}}(W)$ | $r_{\mathrm{tr}} = \frac{\mathrm{tr}_M(\mathrm{bound})}{\mathrm{tr}_M(\mathrm{free})}$ | $r_{y_0} = \frac{y_0^*(\mathrm{bound})}{y_0^*(\mathrm{free})}$ | $-E_0^{\mathrm{tower}}\ln r_{\mathrm{tr}}$ | $-E_0^{\mathrm{tower}}\ln r_{y_0}$ |
|---|---:|---:|---|---:|---:|---:|---:|---:|
| `A2_free_vv` | `2 (6)` | `0.997126395046` | `(3, 3)` | `0.075267831106` | — | — | — | — |
| `A2_2H_K2_vv` | `2 (6)` | `0.995627874246` | `(3, 3)` | `0.075211082713` | `0.998497160633` | `0.999246047191` | `6.3580 keV` | `3.1885 keV` |
| `A3_free_vvv` | `3 (9)` | `0.995692690656` | **`(9, 0)`** | `0.022122276030` | — | — | — | — |
| `A3_3H_K3_over_vvv` | `3 (9)` | `0.991293492155` | **`(9, 0)`** | `0.022122276030` | `0.995581770818` | **`1` (exact!)** | `18.7194 keV` | **`0.0000 keV`** |
| `A4_free_vvvv` | `4 (12)` | `0.994261047698` | **`(12, 0)`** | `0.003965758016` | — | — | — | — |
| `A4_4He_K4_DDa_over_vvvv` | `4 (12)` | `0.985663465434` | **`(12, 0)`** | `0.003965758016` | `0.991352791820` | **`1` (exact!)** | `36.7149 keV` | **`0.0000 keV`** |
| `A4_4He_K4_Tait_over_vvvv` | `4 (12)` | `0.985826633725` | **`(12, 0)`** | `0.003965758016` | `0.991516901932` | **`1` (exact!)** | `36.0151 keV` | **`0.0000 keV`** |

**Structural obstruction on $y_0^{*,\mathrm{quot}}$ for $A \ge 3$:** Because every $V^3 = (\sigma_s \sigma_{s+1}^{-1})^3$
block has net braid writhe $3 - 3 = 0$, its character on the 1D trivial shape $(3A, 0)$ is identically
$\chi_{(3A,0)}(W) = (q_0 \cdot q_0^{-1})^{3N_V} = 1$. For $n = 9$ and $n = 12$ at $q_0^{(p)}$,
$y_{(n,0)}(q_0) \cdot 1$ is strictly smaller than $y_{(n-r,r)}(q_0)\chi_{(n-r,r)}(W) \approx y_{(n-r,r)}(q_0)\dim(n-r,r)$
for every $r \ge 1$, pinning $y_0^{*,\mathrm{quot}}(W_{\mathrm{bound}}) = y_0^{*,\mathrm{quot}}(W_{\mathrm{free}}) = y_{(3A,0)}(q_0)$
and forcing $-\ln(y_0^{*,\mathrm{quot}}(\mathrm{bound})/y_0^{*,\mathrm{quot}}(\mathrm{free})) = 0$ identically!
Likewise, across the `#10019` 4-strand flavoured $H_4(q_0)$ census (`126` words $\le 6$ vertices $\to$ `12`
passing nucleon words $\to$ `288` passing 8-strand deuteron pairs), $\max B_{\mathrm{tower}} = 6.686070\;\mathrm{keV}$
(`-99.70%` vs `2.224566 MeV`; `66.818 keV` even in $E_{\mathrm{osc}}$, `-97.00%`), while typed `uud`/`udd`
nucleon blocks fail reading-3 positivity (`ratio > 1`, unbound by `-2.58` to `-18.33 keV`).

---

## 6. Remaining Open Requirements to Upgrade `ACCURACY.md` Table 3.2a from `Selected` to `Derived`

Per `accuracy-scorecard.md` and `NO FITTING EXCEPT CAL-1/2/3`, `ACCURACY.md` Table 3.2a **remains unchanged**
(`Selected` on `gap1b_4he` `M3a` in $E_{\mathrm{osc}}$; `Conditional` on bare $\gamma\gamma$ $V^3$ in
$E_0^{\mathrm{tower}}$). Closing the status from `Selected` to `Derived` requires three non-fitted derivations:
1. **Vertex bridge (`V3` $\to$ `V2`):** Derive how the ruled $\gamma\gamma$ nucleon interface produces an
   $O(h^0)/O(h^1)$ single-crossing colour-exchange vertex (`V2` Fierz) rather than the $O(h^3)$-suppressed
   colour-singlet $V^3$ loop.
2. **Metric power $k \in \{0, 1, 2\}$ in $q_0^k E_{\mathrm{osc}}$:** While $(q - 1)^{-2}$ is now derived
   from $\lim_{q \to 1^+} B_A(q)/m_p(q) \in (0, \infty)$, derive the exact $q_0^0$ prefactor distinguishing
   $E_{\mathrm{osc}} = m_e/(q_0 - 1)^2$ from $q_0 E_{\mathrm{osc}}$ and $q_0^2 E_{\mathrm{osc}} = m_e/\hbar_{q_0}^2$.
3. **3D spatial-braid action fixing plaquette sign & 4-cycle weight:** Derive the relative weight of
   2-triangle chord products ($C_{abcd} = H_f H_{f'}$) vs elementary triangular faces ($H_f$) and linear
   holonomy sign from a single microscopic 3D spatial-braid Hamiltonian without post-hoc cell selection.
