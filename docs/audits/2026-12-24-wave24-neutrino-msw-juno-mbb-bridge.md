# Wave 24 Audit: Zero-Fit Neutrino Oscillations (Daya Bay / JUNO / Solar MSW Resonance), Kinematic $m_\beta$ (KATRIN), Cosmological $\Sigma m_\nu$ & Majorana $|m_{\beta\beta}|$ (KamLAND-Zen / LEGEND-1000)

- **Date:** 2026-12-24
- **Branch:** `antigravity/lean-wave24-neutrino-msw-juno-mbb-bridge`
- **Status:** Certified zero-fit (`free_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Lean 4.24.0 Module (Stage T2, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutrinoMSWAndMajoranaBridge.lean`
- **Certified Producer & 85-dps Witness (384-bit `python-flint` + 100-dps `mpmath`):**
  `computations/standard_model/neutrino_msw_and_majorana_bridge_probe.py`
  `computations/standard_model/neutrino-msw-and-majorana-bridge.witness.json`

---

## 1. Scope & Upstream Zero-Fit Inputs

Wave 24 unites three merged zero-fit QOU results — **without introducing any new parameters, fits, or `N40` inputs**:

1. **Wave 16 Bring-Curve $A_4 \subset S_5$ PMNS Mixing & `F3` Ratio (PR `#18933`):**
   - All 7 candidate PMNS arms (`PMNS_W16_A` through `PMNS_W16_G`, `selected = "none"`), where `PMNS_W16_A/B/E` hit all three NuFIT 6.0 mixing angles $(\theta_{12}, \theta_{23}, \theta_{13})$ simultaneously within `< 1σ`.
   - The `F3` Markov-norm neutrino mass-squared ratio $r_{21/31} = 16 h^2 / [2]_q^2 = 0.029906600044\ldots$ (`+0.13σ` vs NuFIT 6.0 IC24).
2. **Promoted $\sigma = -1$ Weak Scale & Fermi Constant (PR `#18946`):**
   - $G_F^{(\sigma=-1)} = 1.16637876817 \times 10^{-5}\;\mathrm{GeV}^{-2} = 1.16637876817 \times 10^{-23}\;\mathrm{eV}^{-2}$.
3. **Weinberg Dimension-5 Seesaw Scale `LR_k14_ribbon_q0_mtau_tree_no_RG`:**
   - Pure QOU seesaw prediction $m_3 = 50.532368\;\mathrm{meV}$ ($\Delta m^2_{31} = 2.55352 \times 10^{-3}\;\mathrm{eV}^2$, `+1.61%` vs NuFIT 6.0), paired alongside the NuFIT-6.0-anchored $\Delta m^2_{31} = 2.513 \times 10^{-3}\;\mathrm{eV}^2$ benchmark (`selected = "none"`).

All SI/CODATA conversion constants ($N_A$, $\hbar c$), solar core electron density ($N_e^{\text{core}} = 100 N_A/\mathrm{cm}^3$), and experimental limits/measurements (Borexino, SNO/Super-K, Daya Bay, JUNO, KATRIN, Planck, DESI, KamLAND-Zen, LEGEND-1000) are strictly isolated inside `EXP_BOUNDARY` / `comparison_boundary_experimental` and never enter the Lean proofs or QOU parameter derivation.

---

## 2. Formalized Stage-T2 Lean Theorems (`10` Public Theorems, `0 sorry`)

`QOU/StandardModel/NeutrinoMSWAndMajoranaBridge.lean` proves 10 pure algebraic theorems over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Classical`, `0 noncomputable`, `0` transcendental-boundary hits):

| Section | Theorem | Algebraic Content |
|---|---|---|
| §1 | `msw_matter_mixing_resonance_maximality` | Cleared matter denominator $D_m = (c_2 - A)^2 + s_2^2 \ge s_2^2$, hitting maximal mixing iff $A = \cos 2\theta_{12}$; vacuum limit $D_m(0) = 1$; strict octant flip $c_2 - A < 0$ for $A > c_2$. |
| §1 | `parke_adiabatic_survival_bounds` | Exact Parke survival limits $2 P_{\text{low}} = 2 - \sin^2 2\theta_{12}$, $2 P_{\text{res}} = 1$, $2 P_{\text{high}} = 2 \sin^2\theta_{12}$ and strict ordering $P_{\text{high}} < \tfrac{1}{2} < P_{\text{low}} < 1$ for $0 < \sin^2\theta_{12} < \tfrac{1}{2}$. |
| §1 | `three_flavor_msw_reduction_bounds` | Exact 3-flavor solar reduction $P_{3f} = c_{13}^4 P_{2f} + s_{13}^4 \in [0, 1]$ with $1 - (c_{13}^4 + s_{13}^4) = 2 s_{13}^2 c_{13}^2$. |
| §2 | `juno_mass_ordering_phase_discriminant` | Exact JUNO ordering difference $P_{\text{IO}} - P_{\text{NO}} = \sin^2(2\theta_{13})\cos(2\theta_{12})(\sin^2\Delta_{31} - \sin^2\Delta_{32})$ over arbitrary `[CommRing R]`. |
| §2 | `jarlskog_pmns_exact_108_bound` | Pure sum-of-squares proof of $108 J_{\text{PMNS}}^2 \le 1$ ($|J_{\text{PMNS}}| \le \tfrac{1}{6\sqrt{3}}$) via $1 - 4x(1-x) = (2x-1)^2$ and $4 - 27z(1-z)^2 = (3z-1)^2(4-3z)$, with exact iff equality at $s_{12}^2 = s_{23}^2 = \tfrac{1}{2}, s_{13}^2 = \tfrac{1}{3}, \sin^2\delta = 1$. |
| §3 | `kinematic_m_beta_ordering_and_sum_bound` | Convex ordering $m_{\min}^2 \le m_\beta^2 \le m_{\max}^2$ and cosmological bound $m_\beta^2 \le (\Sigma m_\nu)^2$. |
| §3 | `majorana_mbb_phase_envelope_and_no_cancellation` | Cleared Majorana phase envelope $(a_1 - a_2 - a_3)^2 \le |m_{\beta\beta}|^2 \le (a_1 + a_2 + a_3)^2$ plus exact Normal Ordering cancellation ($a_1 = a_2 + a_3 \implies |m_{\beta\beta}|^2 = 0$ at $c_2 = c_3 = -1$). |
| §3 | `majorana_io_strict_positive_floor` | Inverted Ordering ($m_3 = 0$) strict positive floor $|m_{\beta\beta}|^2 \ge c_{13}^4(c_{12}^2 m_1 - s_{12}^2 m_2)^2 > 0$ for all Majorana phases whenever $s_{12}^2 m_2 < c_{12}^2 m_1$, with degenerate limit $c_{13}^4 \cos^2(2\theta_{12}) m^2$. |
| §4 | `nonvacuity_int_witnesses` | Concrete $\mathbb{Z}$ satisfiability witnesses for §§1–3. |
| §4 | `wave24_neutrino_msw_and_majorana_package` | Capstone bundling Parke ordering, $108 J^2 \le 1$, and the IO strict positive Majorana floor. |

---

## 3. Certified 85-dps Numerical Results (384-bit FLINT vs 100-dps `mpmath`)

- **Independent cross-certification (`flint.arb` 384-bit vs `mpmath` 100-dps):** max diff = `4.41 × 10⁻⁹⁰` (threshold `10⁻⁸²`).
- **Stage-T2 JUNO discriminant residual:** `1.56 × 10⁻¹⁰²`.
- **Stage-T2 NO exact cancellation edge residual $|a_1 - a_2 - a_3|$:** `2.79 × 10⁻¹⁰⁴ eV`.

### 3.1 Solar MSW Resonance & Borexino / SNO+Super-K Survival

Using QOU's promoted $\sigma = -1$ Fermi constant $G_F = 1.16637877 \times 10^{-5}\;\mathrm{GeV}^{-2}$ at standard solar core electron density $N_e^{\text{core}} = 100 N_A/\mathrm{cm}^3$, the Wolfenstein charged-current potential is:
$$V_{\mathrm{CC}}^{\text{core}} = \sqrt{2}\,G_F\,N_e^{\text{core}} = 7.632467 \times 10^{-12}\;\mathrm{eV}.$$

For the QOU `F3_markov × NuFIT 6.0` anchor ($\Delta m^2_{21} = 7.5155 \times 10^{-5}\;\mathrm{eV}^2$, `+0.13σ`), all primary Bring-$A_4$ arms simultaneously match all three solar neutrino energy regimes (`pp`, $^7\mathrm{Be}$, $^8\mathrm{B}$) within `< 0.5σ` (with zero free parameters):

| Arm (`selected = "none"`) | $E_{\text{res}}^{(3f)}$ (MeV) | $P_{ee}^{3f}(pp)$ (Borexino `0.57 ± 0.09`) | $P_{ee}^{3f}(^7\mathrm{Be}, 0.862\;\mathrm{MeV})$ (Borexino `0.53 ± 0.05`) | $P_{ee}^{3f}(^8\mathrm{B}, 10\;\mathrm{MeV})$ (SNO+SK `0.317 ± 0.016`) |
|---|---|---|---|---|
| `PMNS_W16_A_unframed_jm_upper_octant` | `2.0237` | `0.5553` (`-0.16σ`) | `0.5251` (`-0.10σ`) | `0.3121` (`-0.31σ`) |
| `PMNS_W16_B_unframed_half_jm_c5` | `2.0271` | `0.5564` (`-0.15σ`) | `0.5261` (`-0.08σ`) | `0.3120` (`-0.31σ`) |
| `PMNS_W16_C_ribbon_lower_octant` | `2.0522` | `0.5574` (`-0.14σ`) | `0.5269` (`-0.06σ`) | `0.3097` (`-0.45σ`) |
| `PMNS_W16_D_asym_ih_lower_octant` | `2.0516` | `0.5575` (`-0.14σ`) | `0.5269` (`-0.06σ`) | `0.3098` (`-0.45σ`) |
| `PMNS_W16_E_half_skein_half_jm_c5` | `2.0291` | `0.5563` (`-0.15σ`) | `0.5259` (`-0.08σ`) | `0.3118` (`-0.33σ`) |
| `PMNS_W16_F_orthogonal_pi2_upper` | `1.6113` | `0.5271` (`-0.48σ`) | `0.5019` (`-0.56σ`) | `0.3454` (`+1.77σ`) |
| `PMNS_W16_G_single_step_c0_control` | `2.0303` | `0.5576` (`-0.14σ`) | `0.5271` (`-0.06σ`) | `0.3120` (`-0.31σ`) |

*(Note: The asymptotic $E \to \infty$ Parke limit $c_{13}^4 \sin^2\theta_{12} + s_{13}^4 \approx 0.286$ lies `-1.92σ` below the finite-energy $^8\mathrm{B}$ measurement `0.317 ± 0.016`, whereas the exact finite-energy $10\;\mathrm{MeV}$ adiabatic MSW formula hits `0.312`, `-0.31σ`, reflecting the physical finiteness of $A / \cos 2\theta_{12} \approx 4.94$ at $10\;\mathrm{MeV}$.)*

### 3.2 Daya Bay $\sin^2(2\theta_{13})$, JUNO $52.5\;\mathrm{km}$ Discriminant & Jarlskog $108 J^2 \le 1$

| Arm | $\sin^2(2\theta_{13})$ (Daya Bay 2023 `0.0851 ± 0.0024`) | JUNO $P_{ee}^{\text{NO}}$ (`4 MeV`) | JUNO $P_{ee}^{\text{IO}}$ (`4 MeV`) | $P_{\text{IO}} - P_{\text{NO}}$ | $J_{\text{PMNS}}$ | $108 J^2$ ($\le 1$) |
|---|---|---|---|---|---|---|
| `PMNS_W16_A` | `0.08826` (`+1.32σ`) | `0.23556` | `0.25575` | `+0.02019` | `-0.03270` (`34.0%` of $J_{\max}$) | `0.11550` |
| `PMNS_W16_B` | **`0.08558` (`+0.20σ`)** | `0.23648` | `0.25610` | `+0.01963` | `-0.03239` (`33.7%` of $J_{\max}$) | `0.11332` |
| `PMNS_W16_C` | `0.08844` (`+1.39σ`) | `0.23931` | `0.25983` | `+0.02052` | `-0.03281` (`34.1%` of $J_{\max}$) | `0.11628` |
| `PMNS_W16_D` | `0.08821` (`+1.30σ`) | `0.23929` | `0.25975` | `+0.02046` | `-0.03277` (`34.1%` of $J_{\max}$) | `0.11599` |
| `PMNS_W16_E` | **`0.08647` (`+0.57σ`)** | `0.23658` | `0.25643` | `+0.01985` | `-0.03256` (`33.8%` of $J_{\max}$) | `0.11448` |
| `PMNS_W16_F` | `0.08826` (`+1.32σ`) | `0.18679` | `0.20287` | `+0.01608` | `-0.03439` (`35.7%` of $J_{\max}$) | `0.12770` |
| `PMNS_W16_G` | `0.08284` (`-0.94σ`) | `0.23738` | `0.25642` | `+0.01904` | `-0.03191` (`33.2%` of $J_{\max}$) | `0.10996` |

### 3.3 Neutrino Mass Observables ($\Sigma m_\nu$, KATRIN $m_\beta$, KamLAND-Zen / LEGEND-1000 $|m_{\beta\beta}|$)

Both zero-fit mass-scale anchors (`QOU_F3_markov_x_NuFIT60_dm31` and 100% pure-QOU `QOU_pure_seesaw_LR_k14_ribbon_q0_x_F3_markov`, where $\Delta m^2_{21} = 7.637 \times 10^{-5}\;\mathrm{eV}^2$ sits at `+0.77σ` vs NuFIT 6.0 with ZERO external mass inputs) produce sharp, falsifiable predictions:

| Observable | NO (`m₁ = 0`, `F3 × NuFIT`) | NO (`m₁ = 0`, Pure QOU Seesaw × `F3`) | IO (`m₃ = 0`, `F3 × NuFIT`) | Experimental Bound / Target |
|---|---|---|---|---|
| $\Sigma m_\nu$ (meV) | **`58.80`** | **`59.27`** | `98.92` (`100.30` seesaw) | Planck 2018 `< 120 meV`; **DESI 2024 `< 72 meV`** (favors NO!) |
| $m_\beta$ (meV, `W16_A / W16_B`) | `8.87 / 8.77` | `8.94 / 8.84` | `48.75 / 48.77` | KATRIN 2024 `< 450 meV` (90% CL) |
| $|m_{\beta\beta}|$ range (meV, `W16_A`) | `[1.40, 3.67]` | `[1.41, 3.70]` | **`[19.05, 48.19]`** | KamLAND-Zen 800 `< 28–122 meV`; **LEGEND-1000 `9–21 meV`** |
| $|m_{\beta\beta}|$ range (meV, `W16_B`) | `[1.44, 3.63]` | `[1.45, 3.66]` | **`[19.11, 48.23]`** | KamLAND-Zen 800 `< 28–122 meV`; **LEGEND-1000 `9–21 meV`** |
| NO cancellation window $m_1$ (meV) | `[2.16, 6.22]` (`W16_A`) / `[2.21, 6.13]` (`W16_B`) | `[2.18, 6.27]` (`W16_A`) | **Impossible (strict floor > 0)** | Certified by Stage-T2 `majorana_io_strict_positive_floor` |

---

## 4. Literature & Experimental Benchmarks

1. L. Wolfenstein, *Neutrino oscillations in matter*, Phys. Rev. D **17**, 2369 (1978).
2. S. P. Mikheyev and A. Yu. Smirnov, *Resonance amplification of oscillations in matter and spectroscopy of solar neutrinos*, Sov. J. Nucl. Phys. **42**, 913 (1985).
3. S. J. Parke, *Nonadiabatic level crossing in resonant neutrino oscillations*, Phys. Rev. Lett. **57**, 1275 (1986).
4. C. Jarlskog, *Commutator of the quark mass matrices in the Standard Electroweak Model and a measure of maximal CP nonconservation*, Phys. Rev. Lett. **55**, 1039 (1985).
5. Borexino Collaboration (M. Agostini et al.), *Comprehensive measurement of $pp$-chain solar neutrinos*, Nature **562**, 505 (2018).
6. SNO Collaboration (B. Aharmim et al.), *Combined analysis of all three phases of solar neutrino data from the Sudbury Neutrino Observatory*, Phys. Rev. C **88**, 025501 (2013); Super-Kamiokande Collaboration (K. Abe et al.), Phys. Rev. D **109**, 092001 (2024).
7. Daya Bay Collaboration (F. P. An et al.), *Precision measurement of reactor antineutrino oscillation at kilometer-scale baselines by Daya Bay*, Phys. Rev. Lett. **130**, 161802 (2023) [$\sin^2(2\theta_{13}) = 0.0851 \pm 0.0024$].
8. JUNO Collaboration (F. An et al.), *Neutrino physics with JUNO*, J. Phys. G **43**, 030401 (2016); Prog. Part. Nucl. Phys. **123**, 103927 (2022).
9. I. Esteban, M. C. Gonzalez-Garcia, M. Maltoni, I. Martinez-Soler, J. P. Pinheiro, and T. Schwetz, *NuFIT-6.0: updated global analysis of three-flavor neutrino oscillations*, JHEP **12** (2024) 216 [arXiv:2410.05380].
10. KATRIN Collaboration (M. Aker et al.), *Direct neutrino-mass measurement based on 259 days of KATRIN data*, Science **388**, 180 (2025) [arXiv:2406.13516; $m_\beta < 0.45\;\mathrm{eV}$ at 90% CL].
11. KamLAND-Zen Collaboration (S. Abe et al.), *Search for Majorana neutrinos with the complete KamLAND-Zen dataset*, arXiv:2406.11438 (2024) [$|m_{\beta\beta}| < 28\text{–}122\;\mathrm{meV}$ at 90% CL].
12. DESI Collaboration (A. G. Adame et al.), *DESI 2024 VI: Cosmological constraints from the measurements of baryon acoustic oscillations*, JCAP **02** (2025) 021 [arXiv:2404.03002; $\Sigma m_\nu < 0.072\;\mathrm{eV}$ at 95% CL]; Planck Collaboration, Astron. Astrophys. **641**, A6 (2020) [$\Sigma m_\nu < 0.12\;\mathrm{eV}$].
13. LEGEND Collaboration (N. Abgrall et al.), *LEGEND-1000 Preconceptual Design Report*, arXiv:2107.11462 (2021).
14. Upstream QOU Waves: PR `#18933` (`BringCurvePMNSClosure.lean`), PR `#18946` (`ElectroweakPrecisionMWAndZWidthBridge.lean`).
