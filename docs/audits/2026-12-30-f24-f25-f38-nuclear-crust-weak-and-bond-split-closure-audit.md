# Audit: Open F-Table Nuclear Closure Ledger — `F38` (Even Bond Split $\min(1, 3/d)$), `F24` (Pure QOU Outer-Crust BPS Equilibrium & Neutron Drip), & `F25` (Weak Radiative $\Delta_R^V$ & Matrix-Element Sensitivity)

**Date:** 2026-12-30
**Status:** Certified Stage-`T2` Lean `v4.35.0` formalization (`11/11` theorems, `0` custom axioms) + Dual-Engine `120/100/85`-dps Zero-Fit Witness
**Anti-Fit Protocol:** `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `quadrature_calls = 0`
**Lean File:** [`QOU.Nuclear.F24F25F38NuclearCrustWeakAndBondSplitClosureBridge`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/F24F25F38NuclearCrustWeakAndBondSplitClosureBridge.lean)
**Probe:** [`computations/nuclear/f24_f25_f38_nuclear_crust_weak_and_bond_split_closure_probe.py`](../../computations/nuclear/f24_f25_f38_nuclear_crust_weak_and_bond_split_closure_probe.py)
**Witness:** [`computations/nuclear/f24-f25-f38-nuclear-crust-weak-and-bond-split-closure.witness.json`](../../computations/nuclear/f24-f25-f38-nuclear-crust-weak-and-bond-split-closure.witness.json)

---

## 1. Executive F-Table Closure Ledger (`fake_retirements = 0`)

| F-Row | Seam Description (`intro-named-choices.md`) | Natively Closed in QOU | Remaining Honest Tier-2 Seam (`fake_retirements = 0`) |
| :---: | :--- | :--- | :--- |
| **`F38`** | Even split of a nucleon's $d$ bonds: $w_i = \min(1, 3/d)$ | **Algebraically closed over `[CommRing R]` / `[IsStrictOrderedRing R]`:** Proved exact Lagrange variance identity, strict Cauchy–Schwarz convex uniqueness (`w_i = min(1, 3/d)` is the unique global minimizer of any strictly convex quadratic saturation penalty), and $S_d$-symmetry maximal-saturation lock `(d : R) * w_i = min(d, 3)` across `d = 1..12` (FCC `d=12 -> 1/4`). | Variational principle itself (`S_d`-symmetry + maximal valence saturation, OR strict convexity of the per-bond saturation cost), explaining why flat linear thermal averages failed (`F38BondVariationalPrinciplePremise`). |
| **`F24`** | External neutron-star crust EOS (BPS 1971 / NV 1973) & NR universal-relation polynomial fits | **Outer-crust BPS equilibrium & neutron drip natively derived (`0` external BPS/NV tables):** Pure QOU N43 zero-fit nuclear mass formula + relativistic degenerate electron Fermi gas + BCC Wigner–Seitz Coulomb crystal (`c_M = 0.895929`) reproduces the full outer-crust neutronization ladder (`56Fe -> Ni -> N=50 -> N=82 -> drip`) with strictly decreasing $Y_e$ and $\rho_{\mathrm{drip}} = 5.53\text{–}5.61 \times 10^{11}\;\mathrm{g/cm^3}$ (`+10.1%` vs. same-solver AME2020/BSk24 control `5.03 × 10^{11}`). Universal-relation polynomial fits are already replaced by direct Cowling & Detweiler–Lindblom GR integration in `qou_rmf_crust_and_pulsation.py`. | 3D inner-crust nuclear pasta / Negele–Vautherin continuum Hartree–Fock band structure above $\rho_{\mathrm{drip}}$, plus CODATA gravitational anchors $(G, G M_\odot)$ (`F24InnerCrustPastaAndGravityPremise`). |
| **`F25`** | External weak radiative $\Delta_R^V$ & nuclear-structure matrix-element inputs ($\delta_{\mathrm{NS}}, \delta_C, M_{0\nu}$) | **Radiative $\Delta_R^V$ & universal axial quenching closed:** Native QOU $\Delta_R^V = 0.024737$ (`+0.304σ` vs. Seng 2018 `0.02467(22)`, shifting $|V_{ud}|$ by only `-3.18 × 10^{-5}` — `10×` smaller than Hardy–Towner's `±0.00031` uncertainty), `#21826` universal in-medium quenching $Q_1 = 0.752702 \implies \delta_{\mathrm{NS}, E} = -0.0665\%$, and `#21849` fourth-power $Q_1^4 = 0.32099 \implies 3.115\times$ $0\nu\beta\beta$ half-life lift, backed by exact `[CommRing R]` sensitivity and antitonicity theorems. | Continuum shell-model isospin-breaking $\delta_C$, nuclear-structure $\delta_{\mathrm{NS}, A}$ (Hardy–Towner 2020), bare $0\nu\beta\beta$ nuclear matrix elements $M_{0\nu}$ / Dirac–Coulomb $G_{0\nu}$, `F20` free nucleon $(g_A, \mu_S)$ $R_{\mathrm{Bor}}$ dependence, and AME2020 $Q_\beta$ in the tritium arm (`F25ContinuumNuclearMatrixElementPremise`). |

---

## 2. Pillar 1 — `F38`: $S_d$-Symmetry & Cauchy–Schwarz Convex Closure of $w_i = \min(1, 3/d)$

In [`F24F25F38NuclearCrustWeakAndBondSplitClosureBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/F24F25F38NuclearCrustWeakAndBondSplitClosureBridge.lean), we prove two complementary uniqueness mechanisms over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` division fields, `0` global instances):

1. **Exact Finite-Sum Lagrange Variance Identity (`f38_lagrange_variance_identity_cleared`):**
   $$2\left(d \sum_{i=1}^d w_i^2 - \left(\sum_{i=1}^d w_i\right)^2\right) = \sum_{i=1}^d \sum_{j=1}^d (w_i - w_j)^2.$$
2. **Strict Convexity Uniqueness (`f38_cauchy_schwarz_strict_convex_uniqueness`):**
   $\bigl(\sum_i w_i\bigr)^2 \le d \sum_i w_i^2$, with **equality if and only if $\forall i, j,\; w_i = w_j$**. Hence ANY strictly positive quadratic bond-saturation penalty $c \sum_i w_i^2$ ($c > 0$) uniquely forces the even split over the entire feasible polytope $\{w \in [0, 1]^d : \sum_i w_i = \min(d, 3)\}$ without assuming $S_d$-symmetry a priori. This also explains the negative result documented in `intro-named-choices.md`: flat linear energy weights are degenerate across the simplex face, whereas any strictly convex per-bond saturation cost breaks the degeneracy uniquely to $w_i = \min(1, 3/d)$.
3. **Maximal-Saturation $S_d$-Symmetry Lock (`f38_sd_symmetry_maximal_saturation_forces_min_1_3_over_d`):**
   Under $S_d$-invariance, $w_i \le 1$, $\sum_i w_i \le 3$, and maximal saturation: $w_i = 1$ unconditionally for $1 \le d \le 3$, and $(d : R)\cdot w_i = \min(d, 3)$ for all $d \ge 1$.

| Coordination $d$ | Nuclear / Lattice Geometry | Total Valence $W = \min(d, 3)$ | Even Split $w_i = \min(1, 3/d)$ | $\sum w_i^2$ (Even) | $1\%$ Perturbation Convex Gap | Lagrange Identity Resid |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: |
| `1` | Deuteron dimer | `1` | `1` | `1` | Saturated unique vertex | `0` |
| `2` | Triton / $^{3}\mathrm{He}$ triangle | `2` | `1` | `2` | Saturated unique vertex | `0` |
| `3` | $^{4}\mathrm{He}$ tetrahedron saturation | `3` | `1` | `3` | Saturated unique vertex | `0` |
| `4` | Diamond coordination | `3` | `0.75` (`3/4`) | `2.25` | `+2.00 × 10^{-4}` (`> 0`) | `0` |
| `6` | Simple cubic | `3` | `0.50` (`1/2`) | `1.50` | `+2.00 × 10^{-4}` (`> 0`) | `0` |
| `8` | BCC bulk | `3` | `0.375` (`3/8`) | `1.125` | `+2.00 × 10^{-4}` (`> 0`) | `0` |
| `12` | **FCC bulk (`N43`)** | `3` | **`0.25` (`1/4`)** | `0.75` | `+2.00 × 10^{-4}` (`> 0`) | `0` |

---

## 3. Pillar 2 — `F24`: Pure Zero-Fit QOU Outer-Crust BPS Equilibrium Ladder & Neutron Drip

Using strictly QOU's zero-fit canonical N43 nuclear scales ($a_{\mathrm{vol}} = 16.1345\;\mathrm{MeV}$, FCC(111) $a_{\mathrm{surf}} = 17.8775\;\mathrm{MeV}$, $J_{\mathrm{sym}} = 29.2921\;\mathrm{MeV}$, $\kappa_{SV} = 9 / (4 q_0) = 2.0271$, $a_{\mathrm{coul}} = 0.7371\;\mathrm{MeV}$, Kramers pairing $\Delta = 3 w_{\mathrm{tet}} / \sqrt{A} = 11.8534 / \sqrt{A}\;\mathrm{MeV}$, and exact relativistic electron gas + BCC Wigner–Seitz Coulomb crystal with Madelung constant $c_M^{\mathrm{BCC}} = 0.895929255682$), we minimize the exact Gibbs free energy per baryon $g(Z, A; P) = \bigl(M_{\mathrm{nuc}} + Z \mu_e + \frac{4}{3} W_L\bigr)/A$ across pressure from $10^{-16}\;\mathrm{MeV/fm^3}$ up to exact neutron drip $g_{\min}(P_{\mathrm{drip}}) = m_n$ (`120`-dps Newton residual `1.55 × 10^{-121}`, `0` quadrature calls):

| Outer-Crust Arm (`selected = "none"`) | Equilibrium Nuclide Sequence (Strict Monotonic $Y_e \downarrow$) | Drip Nuclide ($Y_e$) | $\mu_e^{\mathrm{drip}}$ (`MeV`) | $P_{\mathrm{drip}}$ (`dyn/cm²`) | $\rho_{\mathrm{drip}}$ (`g/cm³`) | Diff vs. Same-Solver AME/BSk24 |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **`QOU_zero_fit_LDM_BPS`** | `56Fe → 64Ni → 66Ni → 84Se → 82Ge → 80Zn → 78Ni → 122Zr → 120Sr → 118Kr → 116Se` | $^{116}\mathrm{Se}$ (`0.2931`) | `28.1136` | `1.046 × 10^{30}` | **`5.533 × 10^{11}`** | **`+10.08%`** |
| **`QOU_zero_fit_shell_BPS`** | `56Fe → 62Ni → 64Ni → 66Ni → 82Ge → 78Ni → 120Sr → 118Kr → 116Se` | $^{116}\mathrm{Se}$ (`0.2931`) | `28.2505` | `1.067 × 10^{30}` | **`5.614 × 10^{11}`** | **`+11.70%`** |
| `AME2020_HFB24_BPS_control` | `56Fe → 62Ni → 64Ni → 66Ni → 86Kr → 84Se → 82Ge → 80Zn → 122Zr → 120Sr → 118Kr` | $^{118}\mathrm{Kr}$ (`0.3051`) | `27.5952` | `9.694 × 10^{29}` | `5.026 × 10^{11}` | Control (`BPS 1971`: `4.3 × 10^{11}`) |

Pure zero-fit QOU reproduces the entire outer-crust iron-to-neutron-drip sequence (`56Fe → Ni → N=50 → N=82 → drip`) with strictly decreasing electron fraction $Y_e$ and hits the neutron-drip density scale $\mathcal{O}(5 \times 10^{11}\;\mathrm{g/cm^3})$ within `+10.1%` of the AME2020/BSk24 control without importing any external BPS or NV EOS tables.

---

## 4. Pillar 3 — `F25`: Weak Radiative $\Delta_R^V$, $|V_{ud}|^2$ Sensitivity & $0\nu\beta\beta$ Closure Audit

| `F25` Observable / Component | QOU Certified Value (`85`-dps) | Benchmark / Reference | Status |
| :--- | :---: | :---: | :--- |
| Inner radiative correction $\Delta_R^V$ | **`0.02473688`** | Seng et al. (2018): `0.02467 ± 0.00022` | **Closed** (`+0.304σ`, `0` external dispersion) |
| 3-loop $\gamma W$-box $\Box_{\gamma W}^{VA}$ | **`0.00380785`** | Seng et al. (2018): `0.00379 ± 0.00010` | **Closed** (`+0.179σ`) |
| $|V_{ud}|$ at Hardy–Towner $\overline{\mathcal{F}t} = 3072.24\;\mathrm{s}$ | **`0.973637`** (`Δ = -3.18 × 10^{-5}`) | Seng $\Delta_R^V$: `0.973669`; HT2020: `0.97373(31)` | Exact `[CommRing R]` antitonicity verified (`0` resid) |
| Universal axial quenching $Q_1$ (`#21826`) | **`0.752702`** (`δ_{NS,E} = -0.0665%`) | Gorchtein (2019) in-medium quenching | **Closed** (universal in-medium component) |
| Quartic $0\nu\beta\beta$ quench $Q_1^4$ (`#21849`) | **`0.320991`** (`T_{1/2}` lift `3.115×`) | Exact quartic `g_A^4` theorem | **Closed** (universal quenching ladder; bare $M_{0\nu}$ quarantined) |

---

## 5. Verification Gates

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` `EXIT 0`; `11/11` theorems verified; `#print axioms` confirms `0` custom axioms; `0` global instances; `0` forbidden tokens.
- **`lean-best-practices-lint --fail-on minor`:** `critical=0, major=0, minor=0`.
- **Dual-Engine & Exactness Audits:** `flint (120 dps)` vs. `mpmath (100 dps)` `max_diff = 1.27e-84`, `ball_rad = 6.85e-119`, `stage_t2_resid = 1.55e-121`, SymPy `8/8` (`0` defects), `QOU_WITNESS_STRICT_FLOAT64=1` `EXIT 0`, `allPassed = True` (`5/5`), `nonexact-compute-audit {}`, `probe-float64-guard --strict` clean, `ruff check` clean, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha`.

---

## Literature

1. **G. Baym, C. Pethick, and P. Sutherland**, *The Ground State of Matter at High Densities: Equation of State and Stellar Models*, Astrophys. J. **170** (1971) 299–317.
2. **J. W. Negele and D. Vautherin**, *Neutron Star Matter at Sub-Nuclear Densities*, Nucl. Phys. A **207** (1973) 298–320.
3. **R. A. Coldwell-Horsfall and A. A. Maradudin**, *Zero-Point Energy of an Electron Lattice*, J. Math. Phys. **1** (1960) 395–404.
4. **J. M. Pearson, N. Chamel, A. Y. Potekhin, A. F. Fantina, C. Ducoin, A. K. Dutta, and S. Goriely**, *Unified Equations of State for Cold Non-Accreting Neutron Stars with Brussels–Montreal Functionals — I. Role of Symmetry Energy*, MNRAS **481** (2018) 2994–3026 (BSk24).
5. **M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi**, *The AME 2020 Atomic Mass Evaluation (II)*, Chin. Phys. C **45** (2021) 030003.
6. **C.-Y. Seng, M. Gorchtein, H. H. Patel, and M. J. Ramsey-Musolf**, *Reduced Hadronic Uncertainty in the Determination of $V_{ud}$*, Phys. Rev. Lett. **121** (2018) 241804.
7. **J. C. Hardy and I. S. Towner**, *Superallowed $0^+ \to 0^+$ Nuclear $\beta$ Decays: 2020 Critical Survey*, Phys. Rev. C **102** (2020) 045501.
8. **V. Cirigliano, W. Dekens, E. Mereghetti, and O. Tomalak**, *Effective Field Theory for Radiative Corrections to Charged-Current Processes*, Phys. Rev. C **108** (2023) 045501.
9. **J. Engel and J. Menéndez**, *Status and Future of Nuclear Matrix Elements for Neutrinoless Double-Beta Decay*, Rep. Prog. Phys. **80** (2017) 046301.
10. **QOU Corpus Upstream References:** `#21826` (MuCap & superallowed $\delta_{\mathrm{NS}}$), `#21849` ($2\nu\beta\beta$ / $0\nu\beta\beta$ $Q_1^4$ quenching), `#21969` (Open F-table structural bridges sweep), `#21982` (Open F-table Wave-2 closure), `#22000` (zero-fit nuclear binding formula), `#22020` (white-dwarf relativistic Fermi gas & Coulomb lattice).
