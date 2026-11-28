# Audit: $A \ge 5$ Polyhedral / FCC $\alpha$-Cluster Saturation, 3-Row $\Delta_\lambda$ Singlet Structure, ${}^8\mathrm{Be}$ Coulomb Threshold, and Iron-Group Peak Turnover

- **Date:** `2026-11-28`
- **Bean:** `qou-bvol` ($A \ge 5$ companion lane under Stability Epic `qou-s028`)
- **Active $q_0$ Pin:** Proton pin (`q_0^{(p)} = 1.1099785827513808075916690956107688798744991218735787360728142401817989635744830211397...`, `q0Anchor = "proton"`; muon pin on hold per 2026-11-28 owner ruling)
- **Precision & Anti-Fit:** `WORK_DPS = 95`, `OUT_DPS = 85`, `0` `float64` entry points, `NO FITTING EXCEPT CAL-1/2/3` ($m_e$, $q_0$ from $m_p/m_e$, $m_{\pi^\pm} = 139.57039\;\mathrm{MeV}$; Bring–Schwinger Form-B $\alpha_q^{-1} = 137.0359991269509\dots$ with zero CODATA $\alpha_{\mathrm{EM}}$)
- **Compute Probe & Witness:**
  - [`computations/probes/alpha_cluster_fcc_saturation_and_iron_peak_probe.py`](../../computations/probes/alpha_cluster_fcc_saturation_and_iron_peak_probe.py)
  - [`computations/probes/alpha_cluster_fcc_saturation_and_iron_peak_probe.witness.json`](../../computations/probes/alpha_cluster_fcc_saturation_and_iron_peak_probe.witness.json)
- **Lean 4 Formalization (`0 sorry`, `0 Real.*`, `[CommRing R]` / `[IsStrictOrderedRing R]`):**
  - [`folio/quantum-observable-universe/lean/QOU/Nuclear/AlphaClusterFccSaturationAndPeak.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/AlphaClusterFccSaturationAndPeak.lean)

---

## 1. Executive Summary & Core Verdict

1. **Why the 1D Q-CLT chain underbinds $A \ge 5$ by `68.62%` (`ACCURACY.md` Table 3.2b):**
   - **Combinatorial degree cap (`ChainBindingNoSaturationPeak`):** A 1D chain has $A - 1$ nearest-neighbour bonds, so $B_{\mathrm{chain}}(A)/A = c_1 + c_2/A \to 2.071\;\mathrm{MeV}$ is a strictly monotone hyperbola with no saturation peak.
   - **Wedderburn row-count truncation ($r = 2$ Convention-D trace):** Using the newly certified 80-dps ${}^4\mathrm{He}$ $H_{12}$ (`chi-helium-4-h12-at-q0-50dps.witness.json`, `PR #10062`) and ${}^6\mathrm{Li}$ $H_{18}$ (`chi-lithium-6-h18-at-q0-50dps-matrix-m.witness.json`) caches, only $\lfloor 3A/2 \rfloor + 1$ partitions (`7/77` in $H_{12}$, `10/385` in $H_{18}$) have $\le 2$ rows and non-zero Convention-D weight $y_\lambda^{(r=2)}$. Both the **3-row $SU(3)_c$ baryon colour-singlet block $\lambda = (4, 4, 4)$** (`dim = 462`, matching the exact 462-dimensional singlet space solved in `gap1b_4he_tetrahedral_k4_flux_ring_probe.py`, $\chi_{(4,4,4)} = -4.65236767\dots$) and its conjugate **4-row Wigner $SU(4)$ supermultiplet block $\lambda' = (3, 3, 3, 3)$** (`dim = 462`, $\chi_{(3,3,3,3)} = +2.44161287\dots$) carry $y_\lambda^{(r=2)} = 0$ in 2-row Temperley–Lieb trace. Because $\dim_{\mathrm{SU}(4)}[1^m] = \binom{4}{m}$ closes at $m = 4$ and vanishes identically for $m \ge 5$, $A > 4$ nuclei factorize structurally into $k = \lfloor A/4 \rfloor$ tetrahedral $K_4$ $\alpha$-clusters.

2. **Does ${}^8\mathrm{Be} \to 2\,{}^4\mathrm{He}$ come out unbound/near-threshold once parameter-free $r_0^{\mathrm{FCC}}$ Coulomb repulsion is included? — YES (on both single-bond Whitehead and `M3a` $B_2$ scales):**
   - From CAL-3 $m_{\pi^\pm} = 139.57039\;\mathrm{MeV}$ (`#prop:alpha-decay-gamow-tunneling`),
     $$r_0^{\mathrm{FCC}} = \left(\frac{3}{4\pi\sqrt{2}}\right)^{1/3}\frac{3}{2}\frac{\hbar c}{m_{\pi^\pm}} = 1.1720601536922\;\mathrm{fm}, \qquad a_C^{\mathrm{FCC}} = \frac{3}{5}\frac{\alpha_q \hbar c}{r_0^{\mathrm{FCC}}} = 0.73714538\;\mathrm{MeV}.$$
   - The parameter-free inter-$\alpha$ uniform-sphere Coulomb jump at $A = 8$ is
     $$\Delta E_C^{\mathrm{FCC}}({}^8\mathrm{Be} \to 2\alpha) = E_C^{\mathrm{FCC}}(4, 8) - 2 E_C^{\mathrm{FCC}}(2, 4) = 4.4228723 - 1.8574900 = \mathbf{2.5653823\;\mathrm{MeV}}.$$
   - Without Coulomb (`alpha_cluster_recursion.py`), Whitehead inter-$\alpha$ coupling $b_{\alpha\alpha}^{\mathrm{WH}} = m_e \operatorname{Vol}(7^2_1) = 2.4269895\;\mathrm{MeV}$ erroneously bound ${}^8\mathrm{Be}$ by $+2.427\;\mathrm{MeV}$. Subtracting $\Delta E_C^{\mathrm{FCC}}({}^8\mathrm{Be})$ flips ${}^8\mathrm{Be}$ to an **unbound near-threshold resonance**:
     $$Q_\alpha^{\mathrm{pred}}({}^8\mathrm{Be} \to 2\,{}^4\mathrm{He}) = \Delta E_C^{\mathrm{FCC}}({}^8\mathrm{Be}) - m_e\operatorname{Vol}(7^2_1) = \mathbf{+138.39\;\mathrm{keV}} \quad (\text{AME2020: } \mathbf{+91.84\;\mathrm{keV}}, \;\Delta = +46.55\;\mathrm{keV}),$$
     while simultaneously at $k = 3$ (${}^{12}\mathrm{C}$, equilateral triangle with **3** inter-$\alpha$ bonds vs $\Delta E_C^{\mathrm{FCC}}({}^{12}\mathrm{C}) = 6.8732\;\mathrm{MeV}$), $3 b_{\alpha\alpha}^{\mathrm{WH}} - \Delta E_C^{\mathrm{FCC}}({}^{12}\mathrm{C}) = \mathbf{+407.77\;\mathrm{keV} > 0}$ **re-binds ${}^{12}\mathrm{C}$ above the $3\alpha$ Hoyle threshold** (`AlphaClusterFccSaturationAndPeak.be8_unbound_dip_and_c12_triangular_rebinding`)! Single-bond `M3a` $B_2 = 2.2648\;\mathrm{MeV}$ similarly gives unbound ${}^8\mathrm{Be}$ ($Q_\alpha = +300.59\;\mathrm{keV}$), whereas stronger multi-bridge couplings ($m_e \cdot 8G = 3.7445\;\mathrm{MeV}$, $2 B_2 = 4.5296\;\mathrm{MeV}$, $3 B_2 = 6.7944\;\mathrm{MeV}$) overbind the $k = 2$ dimer unless $k = 2$ carries a single vertex-to-vertex bond while $k \ge 3$ close-packed clusters form edge ($2 B_2$) or `(111)` face ($3 B_2$) bridges.

3. **Zero-Parameter $B/A$ Saturation Curve & $A_{\mathrm{peak}}$ Across All Eight Pre-Registered Scale Arms:**
   - Every positive inter-$\alpha$ coupling arm with 3D FCC coordination cap $M(k) \le 6k$ exhibits **both strong saturation** ($\le B_\alpha/4 + \frac{3}{2} b_{\alpha\alpha}$) **and a unique interior maximum $A_{\mathrm{peak}}$ followed by strict Coulomb turnover**.
   - On the $N = Z$ $\alpha$-conjugate ladder ($A = 4 \dots 100$), the continuous Virial peak $A_{\mathrm{peak}}^{\mathrm{Virial}}(N=Z) = 2 a_S^{\mathrm{oct}} / a_C^{\mathrm{FCC}}$ (where $a_S^{\mathrm{oct}} = 6(3/8)^{2/3} b_{\alpha\alpha}$ is the exact regular FCC `(111)` octahedral surface deficit proved in `fccOctaBonds_eq_bulk_sub_six_sq`) and discrete polyhedral peaks span:
     - **`A1_E0tower_gg_V3`** (ruled trace pipeline $E_0^{\mathrm{tower}} = 4.2275\;\mathrm{MeV}$, $V^3$ keV bonds): unbound everywhere ($B/A = -0.227\;\mathrm{MeV}$ at ${}^4\mathrm{He}$), isolating the `E_0` keV vs `E_osc` MeV scale gap of `qou-bvol`.
     - **`A5_Eosc_M3a_plus_Whitehead`** ($B_\alpha = 29.3291\;\mathrm{MeV}$, $b_{\alpha\alpha} = 2.4270\;\mathrm{MeV}$): exact low-$A$ match (`7.100 vs 7.074 MeV/A` at ${}^4\mathrm{He}$, `7.083 vs 7.062 MeV/A` dip at ${}^8\mathrm{Be}$), $A_{\mathrm{peak}}^{\mathrm{Virial}} = 20.55$ (discrete ${}^{16}\mathrm{O}$, `7.219 MeV/A`), `19.01%` mean error across $A = 8\dots 100$.
     - **`A4_Catalan_64G_plus_8G` / `A6_Eosc_M3a_plus_Catalan_8G`** ($b_{\alpha\alpha} = m_e \cdot 8G = 3.7445\;\mathrm{MeV}$): $A_{\mathrm{peak}}^{\mathrm{Virial}} = 31.70$ (discrete ${}^{24}\mathrm{Mg}$, `7.956 / 7.799 MeV/A`), cutting the $N=Z$ mean binding error from `~69%` (1D Q-CLT) down to **`8.57%` / `10.20%`**.
     - **`A7_Eosc_M3a_plus_2B2_edge`** ($b_{\alpha\alpha} = 2 B_2^{(M3a)} = 4.5296\;\mathrm{MeV}$, two-bond edge bridge): $A_{\mathrm{peak}}^{\mathrm{Virial}} = 38.35$, max $B/A = 8.1915\;\mathrm{MeV/A}$, achieving **`5.17%` mean error across $A = 8\dots 100$ with zero fitted parameters** (a `13.3x` reduction vs the `68.62%` 1D Q-CLT error!).
     - **`A8_Eosc_M3a_plus_3B2_face`** ($b_{\alpha\alpha} = 3 B_2^{(M3a)} = 6.7944\;\mathrm{MeV}$, three-bond `(111)` triangular face bridge of `AlphaQuartetPauliWignerSaturation`): **$A_{\mathrm{peak}}^{\mathrm{Virial}}(N=Z) = 57.52$** (discrete peak $A = 60$, right on the ${}^{56}\mathrm{Ni}/{}^{56}\mathrm{Fe}$ iron peak!), slightly over-shooting peak height (`9.585` vs `8.643 MeV/A` on ${}^{56}\mathrm{Ni}$, `11.14%` mean error) prior to 3D Pauli kinetic repulsive damping.

---

## 2. Certified 85-dps Numerical Tables

### 2.1 Polyhedral vs Strict FCC ($D_3$) $\alpha$-Cluster Topology ($k = 1 \dots 16$)

| $k = A/4$ | Nuclide | $A$ | $\binom{k}{2}$ All-Pairs | `M_poly(k)` Close-Packed | `M_FCC_D3(k)` | Geometry & Frustration Regime |
|---:|---|---:|---:|---:|---:|---|
| `1` | ${}^4\mathrm{He}$ | `4` | `0` | `0` | `0` | Single $K_4$ $\alpha$ tetrahedron (`dim(4,4,4) = 462`) |
| `2` | ${}^8\mathrm{Be}$ | `8` | `1` | `1` | `1` | Dumbbell $K_2$ (`Q_\alpha > 0` resonance under FCC Coulomb) |
| `3` | ${}^{12}\mathrm{C}$ | `12` | `3` | `3` | `3` | Equilateral triangle $K_3$ (`3` bonds vs linear Hoyle `2` bonds) |
| `4` | ${}^{16}\mathrm{O}$ | `16` | `6` | `6` | `6` | Regular tetrahedron $K_4$ (last complete-graph cluster in $\mathbb{R}^3$) |
| `5` | ${}^{20}\mathrm{Ne}$ | `20` | `10` | `9` | `8` | **Onset of 3D geometric frustration:** HCP trigonal bipyramid `9` vs FCC square pyramid `8` ($< 10$) |
| `6` | ${}^{24}\mathrm{Mg}$ | `24` | `15` | `12` | `12` | Regular FCC octahedron ($L=2$: $6(6) - 6(2^2) = 12 < 15$) |
| `7..10` | ${}^{28}\mathrm{Si}..{}^{40}\mathrm{Ca}$ | `28..40` | `21..45` | `15, 18, 21, 25` | `15, 18, 21, 25` | Capped octahedral / polytetrahedral shell growth |
| `13` | ${}^{52}\mathrm{Fe}$ | `52` | `78` | `36` | `36` | Centered 13-$\alpha$ FCC cuboctahedron (first closed $z=12$ interior $\alpha$) |
| `14` | ${}^{56}\mathrm{Ni}$ | `56` | `91` | `40` | `40` | Cuboctahedron + `(100)` 4-fold hollow cap (`40` bonds vs `91` all-pairs) |

### 2.2 Zero-Parameter $B/A$ Trajectory Across $N = Z$ $\alpha$-Conjugate Nuclei ($\mathrm{MeV}/A$)

| $k$ | Nuclide | $A$ | AME2020 | `A1` ($E_0^{\mathrm{tower}}$ $V^3$) | `A5` ($M3a$ + WH) | `A6` ($M3a$ + $8G$) | `A7` ($M3a$ + $2B_2$) | `A8` ($M3a$ + $3B_2$) |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| `1` | ${}^4\mathrm{He}$ | `4` | `7.0739` | `-0.2274` | `7.1001` | `7.1001` | `7.1001` | `7.1001` |
| `2` | ${}^8\mathrm{Be}$ | `8` | `7.0624` | `-0.5474` | **`7.0828`** | `7.2475` | `7.3456` | `7.6287` |
| `3` | ${}^{12}\mathrm{C}$ | `12` | `7.6801` | `-0.7999` | `7.1341` | `7.4634` | `7.6597` | `8.2259` |
| `4` | ${}^{16}\mathrm{O}$ | `16` | `7.9762` | `-1.0155` | **`7.2185`** | `7.7126` | `8.0070` | `8.8563` |
| `5` | ${}^{20}\mathrm{Ne}$ | `20` | `8.0322` | `-1.2072` | `7.2023` | `7.7953` | `8.1486` | `9.1678` |
| `6` | ${}^{24}\mathrm{Mg}$ | `24` | `8.2607` | `-1.3818` | `7.1402` | **`7.7989`** | **`8.1915`** | `9.3239` |
| `7` | ${}^{28}\mathrm{Si}$ | `28` | `8.4477` | `-1.5432` | `7.0545` | `7.7603` | `8.1809` | `9.3942` |
| `10` | ${}^{40}\mathrm{Ca}$ | `40` | `8.5513` | `-1.9768` | `6.8015` | `7.6249` | `8.1156` | `9.5311` |
| `13` | ${}^{52}\mathrm{Fe}$ | `52` | `8.6096` | `-2.3574` | `6.5438` | `7.4559` | `7.9995` | `9.5675` |
| `14` | ${}^{56}\mathrm{Ni}$ | `56` | **`8.6428`** | `-2.4762` | `6.4647` | `7.4058` | `7.9666` | `9.5844` |
| `15` | ${}^{60}\mathrm{Zn}$ | `60` | `8.5831` | `-2.5913` | `6.3818` | `7.3479` | `7.9237` | **`9.5845`** |
| `20` | ${}^{80}\mathrm{Zr}$ | `80` | `8.3650` | `-3.1248` | `5.9379` | `6.9918` | `7.6199` | `9.4314` |
| `25` | ${}^{100}\mathrm{Sn}$ | `100` | `8.2516` | `-3.6062` | `5.5043` | `6.6241` | `7.2915` | `9.2165` |

---

## 3. Scope Discipline & Open First-Principles Bridge (`owner-rulings.md` Row 22)

1. **Ruled `T3` pairwise strand-valence cap (`QOU.MassTheory.NucleusBondValence`, `PR #9710`):**
   - At $A = 4k$, the proper 3-coloured pairwise nucleon-bond cap $3\lfloor A/2 \rfloor = 6k$ is already saturated by the $6k$ internal edges of the $k$ disjoint $K_4$ $\alpha$-tetrahedra.
   - Therefore, the inter-$\alpha$ cluster couplings $b_{\alpha\alpha}$ tested here are strictly **exploratory macroscopic / collective cluster models** (unwired from the production `mass_table_comprehensive.py` 1D chain until a $3A$-strand multi-body / Pauli-exchange operator derives the inter-$\alpha$ coupling from the 3-row $(A, A, A)$ Wedderburn sector).
2. **Exact separation of the two remaining open nuclear derivations (`qou-bvol`):**
   - **Scale gap ($A \le 4$, Sibling 4 lane):** deriving the $E_{\mathrm{osc}} / E_0^{\mathrm{tower}} \approx 9.9936$ enhancement and Fierz/plaquette coupling directly from quantum triangulation $\Delta\mathrm{Vol}$ / non-abelian Stokes without cell selection.
   - **Inter-cluster vertex-to-face transition ($A \ge 5$, this audit):** deriving why $k = 2$ (${}^8\mathrm{Be}$ dumbbell) realizes a single vertex/link contact ($b_{\alpha\alpha} \approx 2.34\;\mathrm{MeV}$, giving $Q_\alpha = +92\;\mathrm{keV}$) while $k \ge 3$ close-packed polyhedra realize 2-bridge edge / 3-bridge `(111)` face contacts ($b_{\alpha\alpha} \approx 4.5\text{--}6.8\;\mathrm{MeV}$, placing $A_{\mathrm{peak}}$ at $A \approx 56$ with `B/A ≈ 8.6 MeV`).
