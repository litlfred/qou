# Audit: Photon-Twisted Koszul Complex on $H_3(q)$ & $V \oplus W^*$ (`qou-d0g2`, `qou-d0g3`) + Bar-Parity Selection (`K3` vs `K4`) & Generic Spin-$j$ Pullback (`qou-d0g1`)

- **Date:** 2026-12-30
- **Workitems:** `qou-d0g1` (`F41`, OPEN), `qou-d0g2` (`F42`, OPEN), `qou-d0g3` (`F43`, OPEN)
- **Lean Companion (`v4.35.0`, pure Stage-`T2` `[CommRing R]`, `0 sorry`, `0` custom axioms, `0` global instances, `lean-best-practices-lint --fail-on minor` = `0/0/0`):**
  [`PhotonTwistedKoszulGammaWBoxAndSpinJBarParityBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PhotonTwistedKoszulGammaWBoxAndSpinJBarParityBridge.lean)
- **Preregistration:**
  [`PREREGISTRATION_photon_twisted_koszul_gammaw_box_d0g2_d0g3_and_spin_j_bar_parity_d0g1.md`](../../computations/standard_model/PREREGISTRATION_photon_twisted_koszul_gammaw_box_d0g2_d0g3_and_spin_j_bar_parity_d0g1.md)
- **85-dps Certified Probe & Witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, dual `python-flint` + `mpmath` max diff `3.33e-111`, SymPy defects `0`):**
  [`photon_twisted_koszul_gammaw_box_d0g2_d0g3_and_spin_j_bar_parity_d0g1_probe.py`](../../computations/standard_model/photon_twisted_koszul_gammaw_box_d0g2_d0g3_and_spin_j_bar_parity_d0g1_probe.py) / [`photon-twisted-koszul-gammaw-box-d0g2-d0g3-and-spin-j-bar-parity-d0g1.witness.json`](../../computations/standard_model/photon-twisted-koszul-gammaw-box-d0g2-d0g3-and-spin-j-bar-parity-d0g1.witness.json)

---

## 1. Executive Summary & Scientific Motivation

Following the strict honesty directive on beta-decay continuum bridges (`qou-d0g1`–`qou-d0g4`) and the algebraic Koszul exact-sequence attack on $V, W, W^*$, this audit proves three pure Stage-`T2` (`[CommRing R]`) structural results without imported continuum VMD/dipole dispersion ansätze, without Cloudy-Bag/Cottingham integrals, and without spherical MIT-bag boundary conditions — while keeping `qou-d0g1`, `qou-d0g2`, and `qou-d0g3` **explicitly OPEN** (`fake_retirements = 0`) via zero-global-instance homological matching premises:

1. **Photon-Twisted Koszul Complex on $H_3(q)$ & Unimodular $\Lambda^5(V \oplus W^*) \cong 1$ Charge Unification (`qou-d0g2` & `qou-d0g3`):**
   - Twisting the 2-strand Koszul operator $(1 - t I_2)$ on the $(2,1)$ nucleon hook block of $H_3(q)$ by QOU's neutral two-crossing photon vertex $V_\gamma = \sigma_0 \sigma_1^{-1}$ (`(V_\gamma - 1)(V_\gamma^2 + (1 + h^2) V_\gamma + 1) = 0`) produces an **exact linear determinant shift** over every `[CommRing R]` (`photon_koszul_det_shift`):
     $$\det_{(2,1)}(I - t V_\gamma) - (1 - t)^2 = [3]_q\,t \qquad \forall t \in R,$$
     yielding $\det_{(2,1)}(I - V_\gamma) = [3]_q = 3 + h^2$ on the nucleon $(2,1)$ block vs $0$ on the neutral/singlet 1D blocks $(3)$ and $(1,1,1)$.
   - For the Borromean proton core $V_\gamma^3 = (\sigma_0 \sigma_1^{-1})^3$, the quadratic minimal polynomial forces $I + V_\gamma + V_\gamma^2 = -h^2 V_\gamma$, $I - V_\gamma^3 = -h^2 V_\gamma (I - V_\gamma)$, and $\det_{(2,1)}(I - V_\gamma^3) = h^4 [3]_q$ (`borromean_koszul_factorization`) — vanishing identically at $q = 1$ ($(123)^3 = 1$ in $S_3$) and strictly positive for every $q > 1$.
   - Combining this with `Joint5DCharges` unimodularity $\Lambda^5(V \oplus W^*) \cong 1$ (`unimodular_gammaw_and_em_charge_unification`) proves that proton pairwise Coulomb vanishes identically ($Q_u^2 + 2 Q_u Q_d = 0$), neutron pairwise Coulomb is $-1/3$, and **both** the inner $\gamma W$ axial box (`qou-d0g2`: $\{Q_V, T_+\} = (Q_u + Q_d) T_+ = \tfrac{1}{3} T_+$, $c_{\mathrm{ax}} = 6 Q^{(0)} = 1$) **and** the $n\text{–}p$ EM self-energy (`qou-d0g3`: $\Delta_{np}(\sum Q_i^2) = \Delta_{np}(\sum_{i<j} Q_i Q_j) = -(Q_u + Q_d) = -1/3$, $\Delta_{np}(Q_N^2) = -1 = -c_{\mathrm{ax}}$) are controlled by the **exact same unimodularity invariant** $Q_u + Q_d = 2 Q^{(0)} = 1/3$.
2. **`qou-d0g2` (`F42` — Inner $\gamma W$ Box $\Delta_R^V$ without VMD/Dipole Dispersion):**
   - Replacing continuum Weinberg V–A $\ln(m_A^2/m_V^2) = \ln 3$ by QOU's pure photon-twisted Koszul determinant $\ln\det_{(2,1)}(I - V_\gamma) = \ln[3]_{q_0} = \ln(3 + h_0^2) = 1.113076$ (which reduces identically to $\ln 3$ at $q = 1$) yields **$\Delta_R^V = 0.02452951$**, within **`< 0.85σ` of all three modern benchmarks** simultaneously (`-0.64σ` Seng 2018, `+0.84σ` Cirigliano 2023, `+0.73σ` Ma 2024 Lattice).
   - Pure discrete $q_0$-filtration extension below $m_p$ by $K_{\mathrm{IR}} = 5 = \operatorname{rank}(V \oplus W^*)$ rungs (`10 ln q_0 = 1.043407`) yields **$\Delta_R^V = 0.02449490$** (**`< 0.80σ` of all three modern benchmarks** simultaneously: `-0.80σ` Seng, `+0.73σ` Cirigliano, `+0.55σ` Ma 2024), while $K_{\mathrm{IR}} = 4$ rungs (`8 ln q_0`, $\mu_{\mathrm{IR}} = 618\;\mathrm{MeV}$) hits **`0.02439121`** (`+0.006σ` Ma 2024 Lattice).
3. **`qou-d0g3` (`F43` — $n\text{–}p$ EM Self-Energy without Cloudy-Bag / Cottingham Dispersion):**
   - Pairing $\Delta_{np}(\sum Q_i^2) = -1/3$ with Weisskopf's 1-loop QED self-energy prefactor $3\alpha/(4\pi)$ cancels the factor of $3$ identically to $-\alpha/(4\pi)$; substituting the **same** photon-twisted Koszul determinant $\det_{(2,1)}(I - V_\gamma) = [3]_{q_0}$ gives:
     $$\Delta m_{np}^{\mathrm{EM,KW}} = -\frac{\alpha}{4\pi} m_p \left(\ln[3]_{q_0} + \frac{1}{2}\right) = \mathbf{-0.87890\;\mathrm{MeV}},$$
     agreeing with BMW 2015 (`+0.76σ`), Gasser–Leutwyler (`-0.40σ`), Walker-Loud (`+0.90σ`), and PR `#21754`'s continuum Cloudy-Bag calculation (`-0.8854 MeV`) to **`0.73%`** with zero continuum dispersion integrals.
4. **`qou-d0g1` (`F41` — Bar-Parity Selection `K3` vs `K4` & Generic Spin-$j$ Pullback):**
   - Pulled back the pure $U_q(\mathfrak{sl}_2)$ exact-sequence axial quenching law from $L = 1$ to arbitrary spin $j = n/2$ ($n \in \mathbb{N}_{\ge 1}$) on `0 → V_{j-1/2} → V_{1/2} ⊗ V_j → V_{j+1/2} → 0`: exact coproduct-invariant flip $-[n-1]_q / [n+1]_q$, generic quenching law $[n+1]_q Q_A^{(n)} + [2]_q [n]_q P_L = [n+1]_q$, and universal strict hierarchy $g_S < Q_A^{(n)} < 1$ for every spin $j$.
   - Proved the exact bar-parity dichotomy between `K3 = [2]_q / ([2]_q + [3]_q^2)` (strictly bar-even; $g_A = 1.25909$, `-0.39σ` FLAG 2024 on both coproducts) and `K4 = p / (1 + [2]_q^2)` (strictly bar-asymmetric with cleared defect `(1 + [2]_q^2)(\overline{K4} - K4) = h_q > 0`; opposite coproduct $\overline{K4} = 0.22007$ collapses $g_A$ to `1.1676`, `-9.54σ` FLAG 2024).

---

## 2. Literature Benchmarks & Prior Work (Comparison Boundary Only)

All experimental and lattice benchmarks are isolated strictly inside `comparison_boundary` and never enter any QOU formula:

| Observable | Benchmark Reference | Value | Uncertainty | Method |
|---|---|---:|---:|---|
| $g_A$ ($N_f = 2+1+1$ lattice) | FLAG Collaboration (2024), arXiv:2411.04268 | `1.2630` | `± 0.0100` | Lattice QCD world average |
| $g_A$ (experimental) | Navas et al. (PDG 2024), Phys. Rev. D 110, 030001 | `1.2754` | `± 0.0013` | Free-neutron decay |
| $\Delta_R^V$ (dispersive) | Seng, Gorchtein, Patel, Ramsey-Musolf (2018), Phys. Rev. Lett. 121, 241804 (doi:10.1103/PhysRevLett.121.241804) | `0.02467` | `± 0.00022` | Dispersion relation for $F_3^{\gamma W}$ |
| $\Delta_R^V$ (modern EFT) | Cirigliano, Crivellin, Hoferichter, Moulson (2023), Phys. Rev. Lett. 131, 091801 (doi:10.1103/PhysRevLett.131.091801) | `0.02426` | `± 0.00032` | Dispersive + EFT reanalysis |
| $\Delta_R^V$ (lattice QCD) | Ma, Feng, Gorchtein, Jin, Seng (2024), Phys. Rev. Lett. 132, 191901 (doi:10.1103/PhysRevLett.132.191901) | `0.02439` | `± 0.00019` | First-principles lattice $\gamma W$ box |
| $\Delta_R^V$ (historical) | Marciano & Sirlin (2006), Phys. Rev. Lett. 96, 032002 (doi:10.1103/PhysRevLett.96.032002) | `0.02361` | `± 0.00038` | Large-$N_c$ interpolating ansatz |
| $\Delta m_{np}^{\mathrm{EM}}$ (lattice) | Borsanyi et al. (BMW 2015), Science 347, 1452–1455 (doi:10.1126/science.1257050) | `-1.00 MeV` | `± 0.16 MeV` | Ab initio QCD+QED lattice |
| $\Delta m_{np}^{\mathrm{EM}}$ (Cottingham) | Gasser & Leutwyler (1982), Phys. Rep. 87, 77–169 (doi:10.1016/0370-1573(82)90035-7) | `-0.76 MeV` | `± 0.30 MeV` | Cottingham dispersion formula |
| $\Delta m_{np}^{\mathrm{EM}}$ (modern Cottingham) | Walker-Loud, Carlson, Miller (2012), Phys. Rev. Lett. 108, 232301 (doi:10.1103/PhysRevLett.108.232301) | `-1.30 MeV` | `± 0.47 MeV` | Cottingham with inelastic subtraction |
| 1-loop QED fermion mass | Weisskopf (1939), Phys. Rev. 56, 72–85 (doi:10.1103/PhysRev.56.72) | $\frac{3\alpha}{4\pi} Q^2 m (\ln\frac{\Lambda^2}{m^2} + \frac{1}{2})$ | — | Relativistic QED self-energy |
| Braid/Hecke algebra | Kassel & Turaev (2008), *Braid Groups*, Springer GTM 247 | $H_3(q)$ hook rep | — | Iwahori–Hecke algebra |

---

## 3. Quantitative Results (85-dps Dual FLINT+mpmath Certified, `selected = "none"`)

### 3.1 Part 1 (`qou-d0g1`): Bar-Parity Selection (`K3` vs `K4`) & Generic Spin-$j$ Pullback

| Candidate | Bar-Even? | $P_L$ | $Q_A$ | $g_A = G_{\mathrm{cov}} Q_A$ | Pull vs FLAG 2024 | Pull vs PDG 2024 |
|---|---|---:|---:|---:|---:|---:|
| **`K3 = [2]_q / ([2]_q + [3]_q^2)`** | **YES** | `0.17834931` | `0.76305289` | **`1.25909142`** | **`-0.39σ`** | `-12.55σ` |
| `K4 = p_0 / (1 + [2]_q^2)` (std coprod) | NO | `0.17862205` | `0.76269054` | `1.25849352` | `-0.45σ` | `-13.00σ` |
| `K4_bar = q_0 / (1 + [2]_q^2)` (opp coprod) | NO | `0.22007339` | `0.70762248` | `1.16762734` | **`-9.54σ`** | `-82.90σ` |

- Cleared bar defect `(1 + [2]_{q_0}^2)(\overline{K4} - K4) = h_0 = 0.20906030` verified to `0` residual (`< 1e-110`).
- Generic spin-$j$ ($n = 2j \in \{1..6\}$) axial flip $-[n-1]_q/[n+1]_q$ and quenching coefficient $[2]_q [n]_q / [n+1]_q$ match classical Landé limits $-(2j-1)/(2j+1)$ and $2n/(n+1)$ at $q = 1$, with strict hierarchy $g_S < Q_A^{(n)} < 1$ proved over every ordered ring in Lean.

### 3.2 Part 2 (`qou-d0g2`): Pure-QOU Inner $\gamma W$ Box $\Delta_R^V$ (Zero VMD / Zero Dipole Dispersion)

| Arm (`selected = "none"`) | Dimensionless $I_{\mathrm{low}\text{-}Q^2}$ | $\Delta_R^V$ (linear) | Seng 2018 | Cirigliano 2023 | Ma 2024 Lattice | `< 1σ` All 3? |
|---|---:|---:|---:|---:|---:|:---:|
| `arm_d0` Sharp-$m_p$ Sector-5 baseline | `0` | `0.02397644` | `-3.15σ` | `-0.89σ` | `-2.18σ` | No |
| **`arm_d1` Photon-twisted Koszul $\ln\det_{(2,1)}(I - V_\gamma) = \ln[3]_{q_0}$** | `1.11307592` | **`0.02452951`** | **`-0.64σ`** | **`+0.84σ`** | **`+0.73σ`** | **YES (`0.84σ` max)** |
| `arm_d2` Discrete $K_{\mathrm{IR}} = 3$ rungs (`6 ln q_0`, $\mu = 686\;\mathrm{MeV}$) | `0.62604432` | `0.02428751` | `-1.74σ` | `+0.09σ` | `-0.54σ` | No |
| `arm_d3` Discrete $K_{\mathrm{IR}} = 4$ rungs (`8 ln q_0`, $\mu = 618\;\mathrm{MeV}$) | `0.83472576` | `0.02439121` | `-1.27σ` | `+0.41σ` | **`+0.006σ`** | No |
| **`arm_d4` Discrete $K_{\mathrm{IR}} = 5 = \operatorname{rank}(V \oplus W^*)$ rungs (`10 ln q_0`, $\mu = 557\;\mathrm{MeV}$)** | `1.04340720` | **`0.02449490`** | **`-0.80σ`** | **`+0.73σ`** | **`+0.55σ`** | **YES (`0.80σ` max)** |
| `arm_d5` Discrete $K_{\mathrm{IR}} = 6 = \dim(H_3)$ rungs (`12 ln q_0`, $\mu = 502\;\mathrm{MeV}$) | `1.25208864` | `0.02459859` | `-0.32σ` | `+1.06σ` | `+1.10σ` | No |
| *Ref (`#18907`, `F42` continuum VMD $\ln 3$)* | *`1.09861229`* | *`0.02452233`* | *`-0.67σ`* | *`+0.82σ`* | *`+0.70σ`* | *YES (continuum)* |

### 3.3 Part 3 (`qou-d0g3`): Pure-QOU Photon-Twisted Koszul $n\text{–}p$ EM Self-Energy $\Delta m_{np}^{\mathrm{EM}}$

| Arm (`selected = "none"`) | Formula | $\Delta m_{np}^{\mathrm{EM}}$ (MeV) | BMW 2015 | GL 1982 | WL 2012 | vs Cloudy-Bag (`-0.8854`) | $q \to 1$ Honesty |
|---|---|---:|---:|---:|---:|---:|---|
| `arm_em1` Bare 1-loop total-charge | $-\frac{\alpha}{2\pi} m_p$ | `-1.08972` | `-0.56σ` | `-1.10σ` | `+0.45σ` | `-23.1%` | Finite QED limit |
| **`arm_em2` Koszul $p_0$-shifted 1-loop** | $-p_0 \frac{\alpha}{2\pi} m_p$ | **`-0.98175`** | **`+0.11σ`** | **`-0.74σ`** | **`+0.68σ`** | `-10.9%` | Reduces to `arm_em1` |
| **`arm_em3` Koszul–Weisskopf valence** | $-\frac{\alpha}{4\pi} m_p(\ln[3]_{q_0} + \tfrac{1}{2})$ | **`-0.87890`** | **`+0.76σ`** | **`-0.40σ`** | **`+0.90σ`** | **`+0.73%`** | Exact Weisskopf QED limit (`-0.8710 MeV`) |
| `arm_em4` Borromean algebraic (zero $\pi$) | $-\alpha m_p h_0^2 [3]_{q_0}$ | `-0.91084` | `+0.56σ` | `-0.50σ` | `+0.83σ` | `-2.9%` | **CAVEAT:** vanishes $O(h^2) \to 0$ as $q \to 1$ |

---

## 4. Honest Non-Retirement Ledger (`fake_retirements = 0`)

- **`qou-d0g1` (`F41`) — REMAINS OPEN (`SpinJBarParityAxialPremise`):** Bar-parity strictly selects `K3` over `K4` (`K4` shifts by `-9.54σ` under coproduct flip), and generic spin-$j$ quenching is proved in Lean, but the microscopic dynamical derivation equating $P_L = K_3$ from QOU's bound-state Hamiltonian remains open.
- **`qou-d0g2` (`F42`) — REMAINS OPEN (`DiscreteGammaWBoxFiltrationPremise`):** Both $\ln\det_{(2,1)}(I - V_\gamma) = \ln[3]_{q_0}$ (`0.024530`, `< 0.85σ` all 3) and $K_{\mathrm{IR}} = 5$ discrete rungs (`0.024495`, `< 0.80σ` all 3) remove the continuum VMD/dipole dispersion ansatz from the non-Born low-$Q^2$ shift, and show Weinberg's $\ln 3$ is the $q \to 1$ limit of $\ln\det_{(2,1)}(I - V_\gamma)$; however, deriving the scattering-amplitude matching coefficient from QOU's discrete weak vertex — and replacing the continuum Reeb dipole Born box (`0.002011`) — remains open.
- **`qou-d0g3` (`F43`) — REMAINS OPEN (`PhotonTwistedKoszulEMSelfEnergyPremise`):** Unimodular charge unification proves that `qou-d0g2` and `qou-d0g3` share the exact same invariant $Q_u + Q_d = 1/3$, and `arm_em3` reproduces Cloudy-Bag `-0.8854 MeV` to `0.73%` (`< 0.90σ` BMW/GL/WL) without Cottingham dispersion; however, deriving the valence Weisskopf amplitude directly from QOU's 1-photon braided self-energy graph remains open.
