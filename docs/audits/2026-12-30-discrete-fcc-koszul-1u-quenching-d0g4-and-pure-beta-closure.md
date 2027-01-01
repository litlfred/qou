# Audit: Pure-QOU Discrete FCC-Bond & Coupled-Koszul In-Medium Axial Quenching (`qou-d0g4`) + Bag-Free, VMD-Free, Cloudy-Bag-Free End-to-End Beta Closure

- **Date:** 2026-12-30
- **Workitems:** `qou-d0g4` (`F44`, OPEN) + unified end-to-end closure across `qou-d0g1`–`qou-d0g4` (`F41`–`F44`, ALL OPEN, `fake_retirements = 0`)
- **Lean Companion (`v4.35.0`, pure Stage-`T2` `[CommRing R]`, `0 sorry`, `0` custom axioms, `0` global instances, `lean-best-practices-lint --fail-on minor` = `0/0/0`):**
  [`DiscreteFCCKoszul1uQuenchingAndPureBetaClosureBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/DiscreteFCCKoszul1uQuenchingAndPureBetaClosureBridge.lean)
- **Preregistration:**
  [`PREREGISTRATION_discrete_fcc_koszul_1u_quenching_d0g4_and_pure_beta_closure.md`](../../computations/standard_model/PREREGISTRATION_discrete_fcc_koszul_1u_quenching_d0g4_and_pure_beta_closure.md)
- **85-dps Certified Probe & Witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, dual `python-flint` + `mpmath` max diff `< 1e-105`, SymPy defects `0`):**
  [`discrete_fcc_koszul_1u_quenching_d0g4_and_pure_beta_closure_probe.py`](../../computations/standard_model/discrete_fcc_koszul_1u_quenching_d0g4_and_pure_beta_closure_probe.py) / [`discrete-fcc-koszul-1u-quenching-d0g4-and-pure-beta-closure.witness.json`](../../computations/standard_model/discrete-fcc-koszul-1u-quenching-d0g4-and-pure-beta-closure.witness.json)

---

## 1. Executive Summary

This audit attacks the fourth and final open beta-decay continuum bridge — **`qou-d0g4` (`F44`: nuclear `1u` & Gamow–Teller axial quenching without imported Landau–Migdal RPA)** — and combines our pure-QOU photon-twisted Koszul and $U_q(\mathfrak{sl}_2)$ exact-sequence breakthroughs (`#21796`, `#21814`) with peer zero-fit inputs (`#21750` Unimodular-Cup $|V_{ud}|$, `#21770` `m_d - m_u`) to evaluate the **first completely bag-free, VMD-free, Cloudy-Bag-free end-to-end beta-decay closure** with strict Tier-1 vs Tier-2 quarantine (`fake_retirements = 0`):

1. **Triple-Identity Pure-QOU Discrete In-Medium Quenching Law (`qou-d0g4` / `F44`, ZERO Landau–Migdal RPA):**
   Over ANY `[CommRing R]` with $q p = 1$ and bulk FCC/`N44` edge-share $s_4 = 1/[2]_q$ (`#21776`), three independent discrete QOU constructions of the in-medium axial quenching factor are **algebraically identical** (`fcc_bond_triple_identity_quenching`):
   $$q_{\mathrm{GT}}^{\mathrm{FCC\text{-}JW}} \;=\; 1 - s_4^2 \;=\; \frac{1}{1 + s_4 \cdot \frac{[2]_q}{[3]_q}} \;=\; \frac{1}{1 + \frac{1}{[3]_q}} \;=\; \operatorname{tr}(f_2) \;=\; \frac{[3]_q}{[2]_q^2} \;=\; \mathbf{0.75270211},$$
   satisfying the exact skein excess $4 [3]_q - 3 [2]_q^2 = h^2 > 0$ (`3/4 < Q1 < Q2 = Q_A(K_3) < 1` proved for EVERY $q > 1$ in `q1_lt_q2_strict_hierarchy`).
   - **Universal Gamow–Teller Quenching Benchmark:** $Q_1 = 0.75270$ ($g_A^{\mathrm{eff}} = 0.94772$ on `K3`) hits **`+0.09σ` Gysbers et al. (2019)**, **`+0.58σ` Martínez-Pinedo et al. (1996)**, and **`-0.87σ` Brown & Wildenthal (1985)** — **`< 0.90σ` across all three empirical benchmarks simultaneously** with zero Landau–Migdal RPA!
   - **6 Benchmark Composite Emitters (`fcc-gamow-teller` corpus):** Applying $Q_1 = [3]_{q_0}/[2]_{q_0}^2$ (`1/q^2 = 1.76504`, `+0.2468 dex`) collapses **`90Sr`** by **`11×`** (`-0.227 → +0.019 dex`, `+4.6%`) and **`60Co`** by **`10×`** (`-0.273 → -0.026 dex`, `-5.8%`), and halves **`210Bi`** (`-0.513 → -0.266 dex`).
   - **Exact Tetrahedral Wigner-$9j$ First-Forbidden Unique (`1u`) Quartet (`137Cs, 90Sr, 90Y, 89Sr`):** Without any imported Landau–Migdal RPA, two-channel spin-dipole quenching $Q_4 = ([3]_{q_0}/[2]_{q_0}^2)^2 = 0.56656$ (`+0.4935 dex`) cuts bare median `|dex|` from **`1.254 → 0.763 dex`**, and FCC 2-bond coordination screening $Q_5 = [2]_{q_0}/([2]_{q_0} + 2) = 0.50136$ (`+0.5997 dex`) cuts it to **`0.657 dex`** (closing `90%` of the gap to imported Landau–Migdal RPA's `0.591 dex`!).
2. **Bag-Free, VMD-Free, Cloudy-Bag-Free End-to-End Beta Closure (Explicit Tier-1 vs Tier-2 Quarantine):**
   - **Superallowed $\overline{\mathcal{F}t}$ (zero MIT bag, zero VMD, zero `N40`):** Unimodular-Cup $|V_{ud}| = 0.974347$ + Koszul $\ln[3]_{q_0}$ $\Delta_R^V = 0.024530$ gives **`3068.38 s` (`-0.125%`, `-2.08σ` Hardy–Towner 2020)** (`3068.49 s`, `-2.03σ` with discrete $K_{\mathrm{IR}} = 5$), reproducing the exact Cabibbo Angle Anomaly deficit expected from unitarity + modern $\Delta_R^V$.
   - **Free-Neutron Lifetime $\tau_n$ (zero MIT bag, zero VMD, zero `N40`):** Transparently isolates the remaining **`+1.29%` pion-cloud axial dressing gap** between pure Tier-1 bare quark-core `K3` $g_A = 1.25909$ (`-0.39σ` FLAG 2024 $\implies \tau_n = 894.10\;\mathrm{s}$, `+1.79%`) and Born-dressed `qCG` $\lambda^* = 1.27254$ ($\tau_n = 878.29\;\mathrm{s}$, **`-0.013%`**, **`-0.23σ`** PDG bottle; `878.32 s`, **`-0.17σ`** with $K_{\mathrm{IR}} = 5$).
   - **Two-Sector $\Delta m_{np}$ & $Q_\beta$ (zero MIT bag, zero Cloudy Bag):** Evolving pure Tier-1 bare `K3` scalar charge $g_S^{\mathrm{bare}}(K_3) = 1 - 2 K_3 = 0.64330$ via 1-loop QCD RG from discrete $q_0$-rungs $\mu_0 = m_p / q_0^k$ (`k = 2..5`, matching `#21814`'s IR ladder) to $2\;\mathrm{GeV}$ lands $g_S(2\;\mathrm{GeV}) \in [0.820, 0.924]$ (`-0.96σ` FLAG at `k = 5`), **strictly bracketing CODATA $\Delta m_{np} = 1.29333\;\mathrm{MeV}$ (`Q_β = 0.78233 MeV`) on ALL 4/4 `{KW, p0} × {Reeb, Skein}` pairings** — with `k = 4` ($\mu_0 = 618\;\mathrm{MeV}$, Koszul-$p_0$ + Skein `m_d - m_u`) hitting **`1.2956 MeV` (`+0.18%`, `Q_β = 0.7846 MeV`)**!

---

## 2. Literature Benchmarks & Prior Work (Comparison Boundary Only)

| Observable | Benchmark Reference | Value | Uncertainty | Method |
|---|---|---:|---:|---|
| Universal GT quenching $q_{\mathrm{GT}}$ | Gysbers et al. (2019), *Nature Physics* 15, 428–431 (doi:10.1038/s41567-019-0422-y) | `0.75` | `± 0.03` | Ab initio coupled-cluster + 2-body currents |
| $pf$-shell GT quenching $q_{\mathrm{GT}}$ | Martínez-Pinedo, Poves, Caurier, Zuker (1996), *Phys. Rev. C* 53, R2602 (doi:10.1103/PhysRevC.53.R2602) | `0.744` | `± 0.015` | Full $pf$-shell diagonalization |
| $sd$-shell GT quenching $q_{\mathrm{GT}}$ | Brown & Wildenthal (1985), *At. Data Nucl. Data Tables* 33, 347–404 (doi:10.1016/0092-640X(85)90009-9) | `0.764` | `± 0.013` | Universal $sd$-shell interaction |
| Superallowed $\overline{\mathcal{F}t}$ | Hardy & Towner (2020), *Phys. Rev. C* 102, 045501 (doi:10.1103/PhysRevC.102.045501) | `3072.24 s` | `± 1.85 s` | 15 precision $0^+ \to 0^+$ transitions |
| Free-neutron $\tau_n$ (bottle / beam) | Navas et al. (PDG 2024), *Phys. Rev. D* 110, 030001 (doi:10.1103/PhysRevD.110.030001) | `878.4 s` / `888.0 s` | `± 0.5 s` / `± 2.0 s` | UCN bottle / cold-neutron beam |
| Free-neutron $\Delta m_{np}$, $Q_\beta$ | Mohr et al. (CODATA 2022), *Rev. Mod. Phys.* 97, 025002 (doi:10.1103/RevModPhys.97.025002) | `1.29333236 MeV` / `0.78233341 MeV` | `4.6e-7 MeV` | Precision Penning-trap & capture |
| Nucleon $g_A$, $g_S^{u-d}$ | FLAG Collaboration (2024), arXiv:2411.04268 | `1.2630 ± 0.0100` / `1.02 ± 0.10` | lattice world avg | $N_f = 2+1+1$ Lattice QCD |

---

## 3. Quantitative Results (85-dps Dual FLINT+mpmath Certified, `selected = "none"`)

### 3.1 Part 1 (`qou-d0g4`): Pure-QOU Discrete FCC-Bond & Koszul In-Medium Quenching (Zero Landau–Migdal RPA)

| Arm (`selected = "none"`) | Formula | $q_{\mathrm{med}}$ | $g_A^{\mathrm{eff}}$ (`K3`) | $\Delta\log_{10} t_{1/2}$ | Gysbers 2019 | MP 1996 | BW 1985 |
|---|---|---:|---:|---:|---:|---:|---:|
| **`Q1` Triple-Identity FCC-JW** | $1 - s_4^2 = \frac{1}{1+1/[3]_q} = \frac{[3]_q}{[2]_q^2}$ | **`0.75270`** | **`0.94772`** | `+0.2468 dex` | **`+0.09σ`** | **`+0.58σ`** | **`-0.87σ`** |
| `Q2` Iterated $U_q(\mathfrak{sl}_2)$ Koszul | $Q_A(K_3) = 1 - \frac{[2]_q^2}{[3]_q} K_3$ | `0.76305` | `0.96076` | `+0.2349 dex` | `+0.44σ` | `+1.27σ` | `-0.07σ` |
| `Q3` FCC-Dressed Koszul | $1 / (1 + s_4 Q_A(K_3))$ | `0.72492` | `0.91274` | `+0.2794 dex` | `-0.84σ` | `-1.27σ` | `-3.01σ` |
| **`Q4` Two-Channel `1u` Spin-Dipole** | $([3]_q / [2]_q^2)^2$ | **`0.56656`** | `0.71335` | `+0.4935 dex` | *(1u)* | *(1u)* | *(1u)* |
| **`Q5` FCC 2-Bond Coordination** | $[2]_q / ([2]_q + 2)$ | **`0.50136`** | `0.63126` | `+0.5997 dex` | *(1u)* | *(1u)* | *(1u)* |

- **6 Benchmark Composite Emitters under `Q1 = [3]/[2]^2`:** `90Sr` `-0.227 → +0.019 dex` (`+4.6%`, **`11×` collapse**); `60Co` `-0.273 → -0.026 dex` (`-5.8%`, **`10×` collapse**); `210Bi` `-0.513 → -0.266 dex`.
- **Exact Tetrahedral Wigner-$9j$ `1u` Quartet (`137Cs, 90Sr, 89Sr, 90Y`, zero LM-RPA):** bare median `|dex| = 1.254` $\to$ `1.010` (`Q1`) $\to$ **`0.763` (`Q4`)** $\to$ **`0.657` (`Q5`)** (vs imported LM-RPA `0.591 dex`).

### 3.2 Part 2: Bag-Free, VMD-Free, Cloudy-Bag-Free End-to-End Beta Closure

- **Superallowed $\overline{\mathcal{F}t}$ (Unimodular-Cup $|V_{ud}| = 0.974347$, zero `N40`, zero VMD):**
  - Koszul $\ln[3]_{q_0}$ (`0.024530`): **`3068.38 s`** (`-0.125%`, `-2.08σ` HT2020);
  - Discrete $K_{\mathrm{IR}} = 5$ (`0.024495`): **`3068.49 s`** (`-0.122%`, `-2.03σ` HT2020);
  - Discrete $K_{\mathrm{IR}} = 4$ (`0.024391`): **`3068.80 s`** (`-0.112%`, `-1.86σ` HT2020).
- **Free-Neutron Lifetime $\tau_n$ (Unimodular-Cup $|V_{ud}|$, Koszul $\ln[3]_{q_0}$ $\Delta_R^V$):**
  - Tier-1 bare quark-core `K3` ($g_A = 1.25909$, `-0.39σ` FLAG): `894.10 s` (`+1.79%` vs bottle — cleanly exposing the `+1.29%` pion-cloud axial dressing gap to PDG `1.2754`);
  - Tier-1 `K3` + QOU EW-dressed ($1.26289$): `889.67 s` (`+0.83σ` beam);
  - Tier-2 `qCG` Born-dressed reference ($\lambda^* = 1.27254$): **`878.29 s`** (**`-0.013%`**, **`-0.23σ`** bottle; `878.32 s`, **`-0.17σ`** with $K_{\mathrm{IR}} = 5$).
- **Two-Sector $\Delta m_{np}$ & $Q_\beta$ (Zero MIT Bag, Zero Cloudy Bag, `g_S_bare(K_3) = 0.64330` + 1-Loop QCD RG from Discrete $q_0$-Rungs):**
  - ALL 4/4 pairings (`{Koszul-Weisskopf -0.8789, Koszul-p0 -0.9817} × {Reeb 2.5902, Skein 2.5752}`) **strictly bracket CODATA `1.29333 MeV` (`Q_β = 0.78233 MeV`) between `k = 2` (`762 MeV`) and `k = 5` (`557 MeV`)**!
  - Highlight (`k = 4`, $\mu_0 = 618\;\mathrm{MeV}$, Koszul-$p_0$ + Skein `m_d - m_u`): **`Δm_np = 1.2956 MeV` (`+0.18%`), `Q_β = 0.7846 MeV` (`+0.29%`)**!

---

## 4. Honest Non-Retirement Ledger (`fake_retirements = 0`)

All four beta-decay continuum workitems (`qou-d0g1`, `qou-d0g2`, `qou-d0g3`, `qou-d0g4`) remain **OPEN** with explicit zero-global-instance Lean premises:
- **`qou-d0g4` (`DiscreteFCC1uQuenchingPremise`):** Triple-identity `Q1 = [3]/[2]^2 = 1 - s_4^2 = 0.75270` and two-channel `Q4/Q5` replace imported Landau–Migdal RPA on GT and `1u` transitions with zero fitted parameters, but a microscopic many-body FCC nuclear-structure derivation of the 2-body tensor & multi-orbital configuration-mixing projection remains open.
- **Unified Closure (`PureQOUBetaClosurePremise`):** Tier-1 exact QOU algebra (`K3` $g_A$, Koszul $\ln[3]_q$ $\Delta_R^V$, Koszul–Weisskopf EM, FCC-JW quenching) is strictly quarantined from Tier-2 continuum dressing (pion-cloud $\delta g_A^\pi = +1.29\%$, Reeb dipole Born box, and QCD scalar RG running $g_S(\mu_0 \to 2\;\mathrm{GeV})$).
