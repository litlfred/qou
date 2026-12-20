# N-Table Tier 2D Audit: Zero-Free-Parameter Finite-Cluster $D_3$ FCC Simplicial Dihedral Edge-Share Law (`N44`), Tetrahedral vs 3D Spatial Ratios (`N47`), and $S_3$ Weyl-Chamber Higgs Fold (`F4`)

**Date:** 2026-12-17
**Tracking Issue:** `#15354`
**Producer:** `computations/nuclear/ntable_tier2_n44_fcc_cluster_n47_f4_probe.py`
**Stamped Witness:** `computations/nuclear/ntable-tier2-n44-fcc-cluster-n47-f4.witness.json` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `allPassed = true`)
**Calibration Inputs:** Only the three physical calibration inputs $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$; locally varying substrate parameter $q(x) > 1$ evaluated at our local ambient patch benchmark $q_0 = 1.10997858275138080759166909561493342417121139562027\dots$ (cross-checked at muon benchmark $q_\mu = 1.10997882555495749136723699666111602835133280241891\dots$).

---

## 1. Executive Summary & Claims

1. **Part A (`N44` — Finite-Cluster $D_3$ FCC Simplicial Dihedral Edge-Share Law & Asymptotic $A^{-1/3}$ Surface Constant):**
   - On the close-packed tetrahedral–octahedral honeycomb over $D_3 = \{(x,y,z) \in \mathbb{Z}^3 : x + y + z \equiv 0 \pmod 2\}$, the $n$-th closed tetrahedral layer $L_n$ ($|2x-1| + |2y-1| + |2z-1| \le 2n+1$, $A_n = \frac{2}{3}n(n+1)(n+2) = 4\binom{n+2}{3}$, $N_\alpha(n) = \binom{n+2}{3} \in \{1, 4, 10, 20, 35, \dots\}$) has exact edge count
     $$E_n = 2n(2n - 1)(n + 2)$$
     and exact $(t_e, o_e)$ incident tetrahedral–octahedral cell-pair distribution ($k_e = t_e + o_e \in \{1, 2, 3, 4\}$):
     $$\#\{(1,0)\} = 6, \qquad \#\{(0,1)\} = 12(n - 1), \qquad \#\{(1,1)\} = 12n(n - 1), \qquad \#\{k_e = 3\} = 0, \qquad \#\{(2,2)\} = E_{n-1} = 2(n - 1)(2n - 3)(n + 1).$$
   - Defining the normalized finite-cluster dihedral closure fraction $\alpha_{\mathrm{dih}}(A) = \frac{1}{3 E_A}\sum_{e \in E_A}(t_e + o_e - 1) \in [0, 1]$ (vanishing identically on the open ${}^4\mathrm{He}$ $K_4$ simplex where $k_e \equiv 1$ and $s = 1$, and approaching $1$ in the four-cell interior where $(t_e, o_e) = (2, 2)$ closes $2\theta_T + 2\theta_O = 2\pi$), closed layers evaluate to the exact zero-free-parameter rational formula
     $$\alpha_{\mathrm{dih}}(L_n) = \frac{(n - 1)^2 (2n + 3)}{n(2n - 1)(n + 2)} \in \left\{0,\; \frac{7}{24},\; \frac{12}{25},\; \frac{33}{56},\; \frac{208}{315},\; \dots\right\},$$
     whose complement expands asymptotically in $A_n$ as
     $$1 - \alpha_{\mathrm{dih}}(L_n) = \frac{4n^2 + 2n - 3}{n(2n - 1)(n + 2)} = \left(\frac{16}{3}\right)^{1/3} A_n^{-1/3} + O(A_n^{-2/3}), \qquad c_{\mathrm{surf}}^{\mathrm{FCC}} = \left(\frac{16}{3}\right)^{1/3} \approx 1.7471609284467582\dots$$
     At ${}^{208}\mathrm{Pb}$ ($A = 208$), the discrete layered simplicial fraction $\alpha_{\mathrm{dih}}^{\mathrm{lay}}(208) = \frac{1031}{1470} \approx 0.70136054$ matches the derived continuum limit $1 - (16/3)^{1/3}\cdot 208^{-1/3} \approx 0.70512013$ to $|\Delta\alpha| = 0.00375958$ with zero fitted parameters.
   - Explicit vertex-disjoint $2 D_3$ $\alpha$-cluster polyhedra for $N_\alpha = 1\dots 10$ (${}^4\mathrm{He}$ through ${}^{40}\mathrm{Ca}$) reproduce the exact inter-$\alpha$ bond sequence $B_\alpha^{\mathrm{FCC}}(N_\alpha) = (0, 1, 3, 6, 8, 12, 15, 18, 21, 24)$, while the $\{111\}$-reflected $D_{3h}$ trigonal bipyramid twin for ${}^{20}\mathrm{Ne}$ ($N_\alpha = 5$, mirror apex at $(\frac{8}{3}, \frac{8}{3}, \frac{8}{3}) \in \frac{1}{3}\mathbb{Z}^3$) gives $9$ equilateral $\alpha$–$\alpha$ bonds.
   - Across an 18-nuclide AME2020 benchmark spanning all 10 $\alpha$-conjugate nuclei ($A = 4\dots 40$) and 8 doubly-magic/magic nuclei (${}^{48}\mathrm{Ca}\dots {}^{208}\mathrm{Pb}$), replacing the vertex port-capped baseline (`7.629%` median $|\Delta B|/B$) or uniform bulk two-row Markov share $z_2 = q_0^3/(q_0^2+1)$ (`4.596%` median $|\Delta B|/B$, `+10.50%` overbinding on ${}^{208}\mathrm{Pb}$) by the zero-free-parameter half-twist dihedral share $s_k = z_2 q_0^{-k/2}$ (spliced at the cutoff-free Young-tableau content boundary $A \le 16$ with the $2 D_3$ $\alpha$-cluster polyhedra) lowers median $|\Delta B|/B$ to **`1.319%`** (`16O: -0.136%`, `36Ar: -0.003%`, `40Ca: +0.065%`, `100Sn: +0.228%`, `132Sn: +0.955%`, `208Pb: -0.313%`).

2. **Part B (`N47` Geometric Ratios & `F4` $S_3$ Weyl-Chamber Higgs Fold):**
   - **`N47` Simplex vs 3D Spatial Ratios:** On the regular $K_4$ $\alpha$-tetrahedron in $D_3$ (physical bond spacing $d = \frac{3}{2}\bar{\lambda}_\pi = 2.1207253966\;\mathrm{fm}$, Yukawa strand-pair range $a = \frac{1}{2}\bar{\lambda}_\pi = 0.7069084655\;\mathrm{fm}$ from exact SI $\hbar c = 197.3269804593\;\mathrm{MeV\cdot fm}$ and $\mathrm{Cal}_\pi$), the centroid-to-face height over full altitude is $h_{\mathrm{centroid}} / H_{\mathrm{tet}} = \frac{1}{d_{\mathrm{spatial}} + 1} = \frac{1}{4}$ (`< 10^{-96}` residual), whereas the simplex inradius-to-circumradius ratio $r_{\mathrm{in}} / R_{\mathrm{circ}} = \frac{1}{3}$, the tetrahedral dihedral cosine $\cos\theta_T = \frac{1}{3}$, and the 3-axis isotropic directional projection $\frac{1}{3}\sum_{i=1}^3 (\hat{\mathbf{n}}_0\cdot \hat{\mathbf{e}}_i)^2 = \frac{1}{d_{\mathrm{spatial}}} = \frac{1}{3}$ coincide identically with $a / d = \frac{1}{3}$, while the two-pion Compton-diameter screening product satisfies $\mu \bar{\lambda}_\pi = 2$ ($\mu d = 3$) identically under arbitrary spatial homothety.
   - **`F4` Weyl-Chamber Fold $|B_3 / P_3| = |S_3| = 6$:** Folding the 3-strand symmetric representation $\dim_q V_{(3)} = [3]_q$ across the $|S_3| = 3! = 6$ Weyl chambers gives $m_H^{(0)} / v = [3]_q / 6 \iff \lambda_H^{(0)} = m_H^{(0)2} / (2 v^2) = [3]_q^2 / 72$. Evaluated side-by-side (`selected = "none"`) at derived Bring–Schwinger $v_{\mathrm{weak}}(q_0) = 246.21964356\;\mathrm{GeV}$ against PDG 2024 $m_H^{\mathrm{exp}} = 125.20 \pm 0.11\;\mathrm{GeV}$:
     - Half-step Hecke polynomial $[3]_{q_0}^{\mathrm{sym}}/6 = (q_0 + 1 + q_0^{-1})/6 = 0.5018161445$ gives $m_H^{(\mathrm{sym},0)}(q_0) = 123.55699\;\mathrm{GeV}$ (`-1.312%`, `-14.94σ`);
     - Balanced $U_{q_0}(\mathfrak{su}_2)$ spin-$1$ quantum dimension $[3]_{q_0}^{\mathrm{bal}}/6 = (q_0^2 + 1 + q_0^{-2})/6 = \frac{1}{2} + \frac{h_0^2}{6} = 0.5072843681$ gives $m_H^{(\mathrm{Pl},0)}(q_0) = 124.90338\;\mathrm{GeV}$ (**`-0.237%`**, **`-2.70σ`** tree-level before radiative pole matching).

---

## 2. Exact 85-dps Tables & Before/After Metrics

### 2.1 Closed Tetrahedral $D_3$ FCC Layers $L_n$ ($n = 1\dots 5$)

| Layer $n$ | $A_n$ | $N_\alpha$ | $E_n$ | $F_n$ | $T_n$ | $O_n$ | $(k=1, 2, 3, 4)$ | Exact $\alpha_{\mathrm{dih}}(L_n)$ | $\alpha_{\mathrm{dih}}(L_n)$ (decimal) | Derived $1 - (16/3)^{1/3} A_n^{-1/3}$ | Mean $\Theta_e / (2\pi)$ |
|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|
| $1$ | $4$ | $1$ | $6$ | $4$ | $1$ | $0$ | $(6, 0, 0, 0)$ | $0$ | $0.00000000$ | $0.00000000$ | $0.19591328$ |
| $2$ | $16$ | $4$ | $48$ | $44$ | $7$ | $4$ | $(18, 24, 0, 6)$ | $7/24$ | $0.29166667$ | $0.30663873$ | $0.47551084$ |
| $3$ | $40$ | $10$ | $150$ | $156$ | $29$ | $16$ | $(30, 72, 0, 48)$ | $12/25$ | $0.48000000$ | $0.48912705$ | $0.61649041$ |
| $4$ | $80$ | $20$ | $336$ | $372$ | $75$ | $40$ | $(42, 144, 0, 150)$ | $33/56$ | $0.58928571$ | $0.59451987$ | $0.69679346$ |
| $5$ | $140$ | $35$ | $630$ | $724$ | $153$ | $80$ | $(54, 240, 0, 336)$ | $208/315$ | $0.66031746$ | $0.66352183$ | $0.74884388$ |

### 2.2 Explicit $2 D_3$ $\alpha$-Cluster Polyhedra ($N_\alpha = 1\dots 10$, Hafstad–Teller Sequence)

| $N_\alpha$ | Nuclide | Polyhedral Geometry | $A$ | Intra-$K_4$ Edges | Inter-$\alpha$ Hinges $B_\alpha$ | Total $D_3$ Edges | $K_4$ Cells |
|---:|---|---|---:|---:|---:|---:|---:|
| $1$ | ${}^4\mathrm{He}$ | $T_d$ single $K_4$ tetrahedron | $4$ | $6$ | $0$ | $6$ | $1$ |
| $2$ | ${}^8\mathrm{Be}$ | $D_{3d}$ two-$\alpha$ dumbbell | $8$ | $12$ | $1$ | $13$ | $2$ |
| $3$ | ${}^{12}\mathrm{C}$ | $D_{3h}$ equilateral triangle | $12$ | $18$ | $3$ | $21$ | $3$ |
| $4$ | ${}^{16}\mathrm{O}$ | $T_d$ supertetrahedron | $16$ | $24$ | $6$ | $30$ | $4$ |
| $5$ | ${}^{20}\mathrm{Ne}$ | $C_{4v}$ FCC square pyramid ($D_{3h}$ HCP twin in $\frac{1}{3}\mathbb{Z}^3$) | $20$ | $30$ | $8$ ($9$ twin) | $38$ | $5$ |
| $6$ | ${}^{24}\mathrm{Mg}$ | $O_h$ regular octahedron | $24$ | $36$ | $12$ | $48$ | $6$ |
| $7$ | ${}^{28}\mathrm{Si}$ | $C_{3v}$ mono-capped octahedron | $28$ | $42$ | $15$ | $57$ | $7$ |
| $8$ | ${}^{32}\mathrm{S}$ | $C_s$ bicapped octahedron (supertetrahedral truncation) | $32$ | $48$ | $18$ | $66$ | $8$ |
| $9$ | ${}^{36}\mathrm{Ar}$ | $C_{3v}$ tricapped octahedron | $36$ | $54$ | $21$ | $75$ | $9$ |
| $10$ | ${}^{40}\mathrm{Ca}$ | $T_d$ ten-$\alpha$ supertetrahedron | $40$ | $60$ | $24$ | $84$ | $10$ |

### 2.3 Zero-Free-Parameter 18-Nuclide AME2020 Binding Benchmark (`selected = "none"`)

At $q_0$, the two-row Markov share is $z_2 = q_0^3/(q_0^2+1) = 0.61268803714646525\dots$ and the half-twist ribbon dihedral shares $s_k = z_2 q_0^{-k/2}$ ($k = 0\dots 4$) are $(0.61268804,\; 0.58154261,\; 0.55198057,\; 0.52392136,\; 0.49728848)$.

| Nuclide | $(Z, N)$ | $E_A$ | Exact $\alpha_{\mathrm{dih}}(A)$ | $B_{\mathrm{AME2020}}$ (MeV) | Port-Capped Baseline (MeV / %) | Uniform Bulk $z_2$ (MeV / %) | Unspliced Half-Twist $s_k$ (MeV / %) | Topological Ikeda + $s_k$ Splice (MeV / %) |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| ${}^4\mathrm{He}$ | $(2,2)$ | $6$ | $0$ | $28.2957$ | $27.0634$ (`-4.35%`) | $29.2409$ (`+3.34%`) | $29.2409$ (`+3.34%`) | $27.0634$ (`-4.35%`) |
| ${}^8\mathrm{Be}$ | $(4,4)$ | $18$ | $1/9$ | $56.4995$ | $53.0900$ (`-6.03%`) | $54.3539$ (`-3.80%`) | $52.7947$ (`-6.56%`) | $52.7689$ (`-6.60%`) |
| ${}^{12}\mathrm{C}$ | $(6,6)$ | $32$ | $1/6$ | $92.1617$ | $82.4189$ (`-10.57%`) | $88.3340$ (`-4.15%`) | $85.2416$ (`-7.51%`) | $90.7860$ (**`-1.49%`**) |
| ${}^{16}\mathrm{O}$ | $(8,8)$ | $48$ | $7/24$ | $127.6193$ | $114.5649$ (`-10.23%`) | $128.8194$ (`+0.94%`) | $123.0815$ (`-3.56%`) | $127.4452$ (**`-0.14%`**) |
| ${}^{20}\mathrm{Ne}$ | $(10,10)$ | $63$ | $19/63$ | $160.6448$ | $148.6658$ (`-7.46%`) | $165.0686$ (`+2.75%`) | $157.4278$ (`-2.00%`) | $157.4278$ (**`-2.00%`**) |
| ${}^{24}\mathrm{Mg}$ | $(12,12)$ | $79$ | $71/237$ | $198.2570$ | $182.7916$ (`-7.80%`) | $201.6648$ (`+1.72%`) | $192.1220$ (`-3.09%`) | $192.1220$ (`-3.09%`) |
| ${}^{28}\mathrm{Si}$ | $(14,14)$ | $96$ | $5/16$ | $236.5368$ | $219.7207$ (`-7.11%`) | $241.5045$ (`+2.10%`) | $229.6732$ (`-2.90%`) | $229.6732$ (`-2.90%`) |
| ${}^{32}\mathrm{S}$ | $(16,16)$ | $114$ | $22/57$ | $271.7802$ | $249.8786$ (`-8.06%`) | $283.4368$ (`+4.29%`) | $267.8861$ (`-1.43%`) | $267.8861$ (**`-1.43%`**) |
| ${}^{36}\mathrm{Ar}$ | $(18,18)$ | $132$ | $29/66$ | $306.7167$ | $281.2019$ (`-8.32%`) | $325.9674$ (`+6.28%`) | $306.7075$ (`-0.003%`) | $306.7075$ (**`-0.003%`**) |
| ${}^{40}\mathrm{Ca}$ | $(20,20)$ | $150$ | $12/25$ | $342.0522$ | $310.3516$ (`-9.27%`) | $365.2366$ (`+6.78%`) | $342.2754$ (`+0.065%`) | $342.2754$ (**`+0.065%`**) |
| ${}^{48}\mathrm{Ca}$ | $(20,28)$ | $181$ | $263/543$ | $416.0012$ | $356.6171$ (`-14.27%`) | $426.6822$ (`+2.57%`) | $398.9823$ (`-4.09%`) | $398.9823$ (`-4.09%`) |
| ${}^{56}\mathrm{Fe}$ | $(26,30)$ | $222$ | $58/111$ | $492.2600$ | $434.7567$ (`-11.68%`) | $516.3911$ (`+4.90%`) | $480.8448$ (`-2.32%`) | $480.8448$ (`-2.32%`) |
| ${}^{56}\mathrm{Ni}$ | $(28,28)$ | $222$ | $58/111$ | $483.9957$ | $450.6404$ (`-6.89%`) | $524.8153$ (`+8.43%`) | $489.1646$ (`+1.07%`) | $489.1646$ (**`+1.07%`**) |
| ${}^{90}\mathrm{Zr}$ | $(40,50)$ | $380$ | $61/114$ | $783.8973$ | $727.4697$ (`-7.20%`) | $836.2078$ (`+6.67%`) | $774.4560$ (`-1.20%`) | $774.4560$ (**`-1.20%`**) |
| ${}^{100}\mathrm{Sn}$ | $(50,50)$ | $426$ | $118/213$ | $825.1626$ | $812.3167$ (`-1.56%`) | $897.8170$ (`+8.80%`) | $827.0414$ (`+0.23%`) | $827.0414$ (**`+0.228%`**) |
| ${}^{120}\mathrm{Sn}$ | $(50,70)$ | $532$ | $499/798$ | $1020.5386$ | $937.4812$ (`-8.14%`) | $1103.7045$ (`+8.15%`) | $1009.2916$ (`-1.10%`) | $1009.2916$ (**`-1.10%`**) |
| ${}^{132}\mathrm{Sn}$ | $(50,82)$ | $591$ | $379/591$ | $1102.8432$ | $1022.6554$ (`-7.27%`) | $1219.8141$ (`+10.61%`) | $1113.3747$ (`+0.95%`) | $1113.3747$ (**`+0.955%`**) |
| ${}^{208}\mathrm{Pb}$ | $(82,126)$ | $961$ | $1913/2883$ | $1636.4302$ | $1584.7462$ (`-3.16%`) | $1808.2521$ (`+10.50%`) | $1631.3038$ (`-0.31%`) | $1631.3038$ (**`-0.313%`**) |
| **18-Nuclide Median $|\Delta B|/B$** | — | — | — | — | **`7.629%`** | **`4.596%`** | **`1.718%`** | **`1.319%`** |

### 2.4 Part B (`N47` & `F4`) 85-dps Comparison Summary (`selected = "none"`)

| Quantity | Formula | Value at $q_0$ (abbreviated from 85 dps) | Reference / Target | Residual / Status |
|---|---|---:|---:|---|
| $\hbar c$ (exact SI) | $\frac{h c \cdot 10^9}{2\pi e}$ | $197.32698045930246589\;\mathrm{MeV\cdot fm}$ | CODATA 2022 exact SI | Exact rational / $\pi$ |
| $\bar{\lambda}_\pi$ ($\mathrm{Cal}_\pi$) | $\hbar c / m_{\pi^\pm}$ | $1.41381693107902375\;\mathrm{fm}$ | $m_{\pi^\pm} = 139.57039\;\mathrm{MeV}$ | Exact from $\mathrm{Cal}_\pi$ |
| $h_{\mathrm{centroid}} / H_{\mathrm{tet}}$ | $K_4$ barycentre-to-face / altitude | $0.25000000000000000$ | $1 / (d_{\mathrm{spatial}} + 1) = 1/4$ | $2.34 \times 10^{-97}$ |
| $r_{\mathrm{in}} / R_{\mathrm{circ}}$, $\cos\theta_T$, $\langle \hat{n}_i^2\rangle$ | $K_4$ inradius/circumradius, dihedral cosine, 3D axis projection | $0.33333333333333333$ | $a / d = 1 / d_{\mathrm{spatial}} = 1/3$ | $4.68 \times 10^{-97}$ |
| $\mu \bar{\lambda}_\pi$ and $\mu d$ | $(1/a)\bar{\lambda}_\pi$ and $(1/a)d$ | $2.00000000000000000$, $3.00000000000000000$ | $(2, 3)$ | $0$ (homothety invariant) |
| $v_{\mathrm{weak}}(q_0)$ | Bring–Schwinger electroweak fixed point | $246.21964356171226358\;\mathrm{GeV}$ | $v_{\mathrm{Fermi}} = 246.21965079\;\mathrm{GeV}$ | $-29.4\;\mathrm{ppb}$ |
| `F4` Arm Sym ($[3]_{q_0}^{\mathrm{sym}}/6$) | $\frac{q_0 + 1 + q_0^{-1}}{|S_3|} v_{\mathrm{weak}}(q_0)$ | $0.50181614445 \times v_{\mathrm{weak}} = 123.556992\;\mathrm{GeV}$ | PDG $125.20 \pm 0.11\;\mathrm{GeV}$ | $-1.312\%$ (`-14.94σ`) |
| `F4` Arm Single-Sheet $H_3(q_0)$ | $\frac{[3]_{q_0}^{\mathrm{bal}} + 3}{2 |S_3|} v_{\mathrm{weak}}(q_0)$ | $0.50364218404 \times v_{\mathrm{weak}} = 124.006599\;\mathrm{GeV}$ | PDG $125.20 \pm 0.11\;\mathrm{GeV}$ | $-0.953\%$ (`-10.85σ`) |
| `F4` Arm Spin-1 Plancherel ($[3]_{q_0}^{\mathrm{bal}}/6$) | $\frac{q_0^2 + 1 + q_0^{-2}}{|S_3|} v_{\mathrm{weak}}(q_0)$ ($\lambda_{\mathrm{Pl}} = \frac{[3]_{q_0}^{\mathrm{bal},2}}{72}$) | $0.50728436809 \times v_{\mathrm{weak}} = 124.903376\;\mathrm{GeV}$ | PDG $125.20 \pm 0.11\;\mathrm{GeV}$ | **`-0.237%`** (**`-2.70σ`** tree-level) |

---

## 3. Literature Checked

1. **Hafstad, L. R. & Teller, E. (1938),** *"The Alpha-Particle Model of the Nucleus,"* *Physical Review* **54**, 681–692 — Checked Table I close-packed $\alpha$-cluster bond numbers $B_\alpha(N_\alpha)$ for $4N$ nuclei from ${}^4\mathrm{He}$ through ${}^{40}\mathrm{Ca}$: $(0, 1, 3, 6, 9, 12, 15, 18, 21, 24)$, confirming that our vertex-disjoint $2 D_3$ sublattice placement reproduces every bond count identically except at $N_\alpha = 5$ (${}^{20}\mathrm{Ne}$), where pure $ABC$ FCC stacking forces a $C_{4v}$ square pyramid ($8$ bonds) while the $ABA$ $\{111\}$-reflected $D_{3h}$ trigonal bipyramid twin in $\frac{1}{3}\mathbb{Z}^3$ yields Hafstad and Teller's $9$-bond isomer.
2. **Ikeda, K., Takigawa, N. & Horiuchi, H. (1968),** *"The Systematic Structure-Change into the Molecule-like Structures in the Self-Conjugate $4n$ Nuclei,"* *Progress of Theoretical Physics Supplement* **E68**, 464–475 — Checked the threshold cluster-dissociation hierarchy motivating the regime boundary between few-$\alpha$ molecule-like polyhedra ($A \le 16$) and bulk shell/lattice closure ($A > 16$).
3. **Cook, N. D. & Dallacasa, V. (1987),** *"Face-centered-cubic solid-phase theory of the nucleus,"* *Physical Review C* **35**, 1883–1890 — Checked the taxicab tetrahedral layer closures $A_n = \frac{2}{3}n(n+1)(n+2) = (4, 16, 40, 80, 140, 224)$ around the central $K_4$ site in $D_3$, against which our closed-form edge polynomial $E_n = 2n(2n-1)(n+2)$ and $(t_e, o_e)$ boundary breakdown are proved.
4. **Coxeter, H. S. M. (1973),** *Regular Polytopes* (3rd ed., Dover) — Checked the regular 3-simplex ($K_4$) and regular 3-orthoplex (octahedron) dihedral angles $\theta_T = \arccos(1/3)$ and $\theta_O = \pi - \arccos(1/3)$, supplementary pairing $\theta_T + \theta_O = \pi$ in the alternating cubic honeycomb, and the $d$-simplex inradius-to-altitude ($1/(d+1) = 1/4$) vs inradius-to-circumradius ($1/d = 1/3$) ratios.
5. **Wang, M., Huang, W. J., Kondev, F. G., Audi, G. & Naimi, S. (2021),** *"The AME 2020 atomic mass evaluation (II),"* *Chinese Physics C* **45**, 030003 — Experimental total nuclear binding energies $B_{\mathrm{AME2020}}(Z, N)$ used in `computations/data/ame2020.json`.
6. **Navas, S. et al. (Particle Data Group, 2024),** *"Review of Particle Physics,"* *Physical Review D* **110**, 030001 — Empirical comparison values $m_{\pi^\pm} = 139.57039\;\mathrm{MeV}$ ($\mathrm{Cal}_\pi$) and $m_H = 125.20 \pm 0.11\;\mathrm{GeV}$.

---

## 4. What Can Be Promoted to Derived vs What Remains Open in the Next Register Pass

1. **Ready to Promote to Derived inside `N44` (Eliminating the Separate Continuum $A^{-1/3}$ Surface Parameter):**
   - The continuum $A^{-1/3}$ surface saturation law $1 - \alpha_A \sim c_{\mathrm{surf}} A^{-1/3}$ is **not** an independent parameter or functional choice: on closed tetrahedral $D_3$ FCC layers $L_n$, the discrete simplicial dihedral cell-closure fraction $\alpha_{\mathrm{dih}}(L_n) = \frac{(n-1)^2(2n+3)}{n(2n-1)(n+2)}$ is an exact rational invariant with zero-free-parameter leading asymptotic constant $c_{\mathrm{surf}}^{\mathrm{FCC}} = (16/3)^{1/3}$.
   - **What remains conditional in `N44`:** Selecting between the multiplicative half-twist ribbon gluing rule $s_k = z_2 q^{-k/2}$ across the $k_e \in \{1,2,3,4\}$ cell link (which achieves `1.319%` 18-nuclide median error and `-0.313%` on ${}^{208}\mathrm{Pb}$) versus an affine interpolation $s(\alpha) = (1-\alpha)\cdot 1 + \alpha z_2$ or geometric-mean vertex port-capping `min(1, 3/\deg(v))` requires deriving the exact cellular trace factorization of a boundary edge on a finite $D_3$ subcomplex from the ribbon category (`conj:bond-share-is-contact-count`).

2. **Clarified Scope for `N47` ($a/d = 1/3$ and $\mu\bar{\lambda}_\pi = 2$):**
   - **Derived geometry:** On the regular $K_4$ simplex in $\mathbb{R}^3$, $r_{\mathrm{in}}/R_{\mathrm{circ}} = \cos\theta_T = \langle (\hat{\mathbf{u}}\cdot \hat{\mathbf{e}}_i)^2\rangle_{S^2} = 1/d_{\mathrm{spatial}} = 1/3$ (distinct from $h_{\mathrm{centroid}}/H_{\mathrm{tet}} = 1/(d_{\mathrm{spatial}}+1) = 1/4$), and once $a = \bar{\lambda}_\pi / 2$ and $d = \frac{3}{2}\bar{\lambda}_\pi$ are identified, $\mu \bar{\lambda}_\pi = 2$ and $\mu d = 3$ follow identically with exact homothety invariance.
   - **What remains chosen in `N47`:** The physical bridge identifying the close-packed nucleon contact spacing $d$ with $\frac{3}{2}\bar{\lambda}_\pi$ (or equivalently the strand-pair Yukawa range $a = \bar{\lambda}_\pi/2$ with $r_{\mathrm{in}}/R_{\mathrm{circ}} \cdot d = d/3$) rather than $\bar{\lambda}_\pi$ itself remains the content of `N47`.

3. **Clarified Scope for `F4` ($|S_3| = 6 \implies m_H^{(0)} = [3]_q v / 6$):**
   - **Derived algebra:** $|B_3 / P_3| = |S_3| = 3! = 6$, the equivalence $m_H^{(0)}/v = [3]_q / 6 \iff \lambda_H^{(0)} = [3]_q^2 / 72$, and the ring-level skein identity $72\lambda_{\mathrm{Pl}} - 9 = h_A^2(6 + h_A^2)$ for $[3]_q^{\mathrm{bal}} = q^2 + 1 + q^{-2}$ are exact identities; furthermore, the 85-dps comparison decisively separates the balanced $U_{q_0}(\mathfrak{su}_2)$ spin-$1$ quantum dimension $[3]_{q_0}^{\mathrm{bal}}/6$ (`124.903 GeV`, `-0.237%` tree-level) from the half-step Hecke polynomial $(q_0 + 1 + q_0^{-1})/6$ (`123.557 GeV`, `-1.312%`).
   - **What remains open in `F4`:** Deriving from the electroweak scalar action why the tree-level Higgs quartic $\lambda_H^{(0)}(\mu_0)$ evaluates to the $S_3$-folded spin-$1$ Plancherel weight $\frac{1}{2}([3]_{q_0}^{\mathrm{bal}} / |S_3|)^2 = [3]_{q_0}^{\mathrm{bal},2}/72$ at the electroweak matching scale $\mu_0$ remains an open obligation (`rem:sm-params-higgs-mass`).
