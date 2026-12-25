# Wave 31 Audit: Zero-Fit Top-Quark $W$-Boson Helicity Fractions ($F_0, F_L, F_R$), Exact $V-A$ Longitudinal Dominance & Precision $W$-Boson Decay Width / Branching Ratios

- **Date:** 2026-12-24
- **Branch:** `antigravity/lean-wave31-top-helicity-and-w-boson-branching-ratios`
- **Status:** Certified zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Lean 4.24.0 Module (Stage T2, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `6` public theorems, `0 sorry`, `0` custom axioms, `0` boundary hits, `0/0/0` lint):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/TopHelicityAndWBosonDecaysBridge.lean` (imported in `QOU.lean`)
- **120/85-dps Certified Producer & Witness (`python-flint` `arb` + `mpmath` + `SymPy`, strict 2-step SHA):**
  `computations/standard_model/top_helicity_and_w_boson_decays_probe.py`
  `computations/standard_model/top-helicity-and-w-boson-decays-bridge.witness.json`

---

## 1. Scope & Upstream Zero-Fit QOU Inputs

Wave 31 evaluates both **top-quark $t \to W^+ b$ $W$-boson helicity fractions ($F_0, F_L, F_R$)** through **exact closed-form analytic NLO QCD + NNLO QCD + $m_b$ + NLO EW** and **precision $W$-boson partial/total widths ($\Gamma_W$, $\Gamma(W \to \ell\nu)$, $\mathrm{BR}(W \to \ell\nu)$, $\mathrm{BR}(W \to \mathrm{had})$)** at 4-loop QCD + 1-loop EW directly from QOU's proton-pinned electroweak & QCD stack (**zero fitted parameters**, `fitted_parameters = 0`, `selected = "none"`, zero `N40`, zero numerical quadrature):
- $m_t^{\mathrm{pole}} = 172.5135\;\mathrm{GeV}$ (Wave 18 `#18944` / heavy-quark unification RG),
- $M_W = 80.35526\;\mathrm{GeV}$ (2-loop ACFW / Plancherel `#18954`), giving $x = M_W / m_t = 0.4657910$,
- $v_{\mathrm{weak}} = 246.21964\;\mathrm{GeV}$, $G_F = 1 / (\sqrt{2} v^2) = 1.1663788 \times 10^{-5}\;\mathrm{GeV}^{-2}$ (promoted custodial $\sigma = -1$ `#18946`),
- $\alpha_s(M_Z) = 0.11795 \xrightarrow{\text{4L RK4}} \alpha_s(M_W) = 0.120249$, $\alpha_s(m_t) = 0.107607$ (Wave 26 `#18996`),
- Bring-curve CKM $|V_{ud}|^2 + |V_{us}|^2 = 0.9999897$ (`#18921`).

All PDG (2024), ATLAS+CMS 8 TeV combination (2020), and ATLAS 13 TeV Run-2 (2023) benchmarks are strictly isolated in `comparison_boundary_experimental`.

---

## 2. Formalized Stage-T2 Lean Theorems (`6` Public Theorems, `0 sorry`)

`QOU/StandardModel/TopHelicityAndWBosonDecaysBridge.lean` compiles over pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0` boundary hits, `0/0/0` lint):

1. `top_helicity_born_simplex_and_longitudinal_dominance` — Exact massless-bottom Born simplex $F_0 + F_L + F_R = 1$, $F_R = 0$, $0 < F_0, F_L < 1$, and exact **Goldstone-Equivalence Longitudinal Dominance Equivalence** $m_t^2 > 2 M_W^2 \iff 2 F_0 > 1 \iff F_0 > F_L$.
2. `top_helicity_finite_mb_kallen_chirality_identity` — Exact finite-$m_b$ Källén chirality product identity $N_L \cdot N_R = 4 W^2 T B$ (with $K^2 = (T - W - B)^2 - 4 W B$), proving exact $V-A$ right-handed vanishing $N_R = 0$ at $B = 0$ and strict chiral hierarchy $N_L > N_R > 0$ for $B > 0$.
3. `w_boson_branching_simplex_ckm_unitarity_and_qcd_shift` — Exact branching simplex $3 B_\ell + B_{\mathrm{had}} = 1$, exact CKM 2-row unitarity cancellation ($S_{\mathrm{CKM}} = 2 \implies \Gamma_{\mathrm{had}} = 2 N_c R_{\mathrm{QCD}} \Gamma_\ell$, independent of CKM angles/phases), and exact $N_c = 3$ QCD shift identities $(3 + 6 R_{\mathrm{QCD}})(3 B_{\mathrm{had}} - 2) = 6(R_{\mathrm{QCD}} - 1) > 0$ proving $R_{\mathrm{QCD}} > 1$ raises $B_{\mathrm{had}} > 2/3$ and lowers $B_\ell < 1/9$.
4. `w_boson_tree_level_color_discrimination_nc3_vs_nc1` — Exact tree-level $N_c = 3$ (`1/9`, `2/3`) vs $N_c = 1$ (`1/5`, `2/5`) strict separation $15(B_{\mathrm{had}}^{(3)} - B_{\mathrm{had}}^{(1)}) = 4 > 0$ and $45(B_\ell^{(1)} - B_\ell^{(3)}) = 4 > 0$.
5. `nonvacuity_int_witnesses` — Concrete `ℤ` satisfiability witnesses.
6. `wave31_top_helicity_and_w_boson_capstone_package` — Unified Wave-31 capstone certificate.

---

## 3. Certified 120/85-dps Predictions vs LHC Run-2 & PDG 2024

All `11/11` witness assertions pass, `9/9` `SymPy` Stage-T2 defects are identically `0`, the exact Fischer–Groote–Körner–Mauser (2001) NLO QCD sum rule $\hat\Gamma_L^{(1)} + \hat\Gamma_+^{(1)} + \hat\Gamma_-^{(1)} = \hat\Gamma_{\mathrm{tot}}^{(1)}$ holds to **`0 × 10⁻¹⁰⁸`**, and independent 120-dps `flint.arb` vs 105-dps `mpmath` cross-check agrees to **`< 10⁻⁹⁸`**.

### A. Top-Quark $t \to W^+ b$ Helicity Fractions ($x = M_W/m_t = 0.465791$, $\alpha_s(m_t) = 0.107607$)

| Perturbative Arm (`selected = "none"`) | $F_0$ (Longitudinal) | $F_L$ (Left-Handed) | $F_R$ (Right-Handed) | Notes / Pulls |
|---|---:|---:|---:|---|
| **Born ($m_b = 0$)** | `0.697388` | `0.302612` | `0` | Exact Goldstone dominance ($m_t > \sqrt{2} M_W$) |
| **Born ($m_b = 4.78\;\mathrm{GeV}$)** | `0.696721` | `0.302899` | `0.000379` | Exact $N_L N_R = 4 W^2 T B$ residual `< 10⁻¹⁰⁵` |
| **Exact Analytic NLO QCD (FGKM 2001, $m_b = 0$)** | `0.689857` | `0.309115` | `0.001029` | Closed-form $\mathrm{Li}_2(\pm x)$; sum-rule `0 × 10⁻¹⁰⁸` |
| **Full NNLO QCD + $m_b$ + NLO EW** | **`0.688077`** | **`0.310314`** | **`0.001609`** | **Matches CKP 2010 SM (`0.687/0.311/0.0017`)!** |
| *ATLAS 13 TeV Run-2 (PLB 2023)* | `0.684 ± 0.015` (**`+0.27σ`**) | `0.318 ± 0.009` (**`-0.85σ`**) | `-0.002 ± 0.014` (**`+0.26σ`**) | **All 3 fractions `< 0.86σ`!** |
| *ATLAS+CMS 8 TeV Comb. (JHEP 2020)* | `0.693 ± 0.014` (**`-0.35σ`**) | `0.315 ± 0.011` (**`-0.43σ`**) | `-0.008 ± 0.007` (`+1.37σ`) | Consistent within `1.4σ` |

### B. Precision $W$-Boson Decay Width & Branching Ratios ($\alpha_s(M_W) = 0.120249$, $R_{\mathrm{QCD}}^{(4\mathrm{L})} = 1.039402$)

| Observable | Zero-Fit QOU (4L QCD + 1L EW) | PDG 2024 Benchmark | Pull ($\sigma$) | Counterfactual $N_c = 1$ |
|---|---:|---:|---:|---:|
| **$\Gamma_W$ (total)** | **`2.08804 GeV`** | `2.085 ± 0.042 GeV` | **`+0.072σ`** | `1.148 GeV` (`-22.3σ`) |
| **$\Gamma(W \to \ell\nu)$** | **`226.227 MeV`** | `226.4 ± 4.6 MeV` | **`-0.038σ`** | `226.2 MeV` |
| **$\mathrm{BR}(W \to \ell\nu)$** | **`10.8344%`** | `10.86 ± 0.09%` | **`-0.28σ`** | `19.698%` (**`+98.20σ` excluded!**) |
| **$\mathrm{BR}(W \to \mathrm{had})$** | **`67.4967%`** | `67.41 ± 0.27%` | **`+0.32σ`** | `40.906%` (**`-98.16σ` excluded!**) |

---

## 4. Literature

1. M. Fischer, S. Groote, J. G. Körner, and M. C. Mauser, *Longitudinal, transverse-plus and transverse-minus $W$-bosons in unpolarized top quark decays at $O(\alpha_s)$*, Phys. Rev. D **63**, 031501(R) (2001) [hep-ph/0011075]; Phys. Rev. D **65**, 054036 (2002).
2. A. Czarnecki, J. G. Körner, and J. H. Piclum, *Helicity fractions of $W$ bosons from top quark decays at NNLO in QCD*, Phys. Rev. D **81**, 111503(R) (2010) [arXiv:1005.2625].
3. H. S. Do, S. Groote, J. G. Körner, and M. C. Mauser, *Electroweak and finite width corrections to top quark decays into transverse and longitudinal $W$-bosons*, Phys. Rev. D **67**, 091501(R) (2003) [hep-ph/0209185].
4. ATLAS and CMS Collaborations, *Combination of the $W$ boson polarization measurements in top quark decays using ATLAS and CMS data at $\sqrt{s} = 8\;\mathrm{TeV}$*, JHEP **08** (2020) 051 [arXiv:2005.03799].
5. ATLAS Collaboration, *Measurement of the polarisation of $W$ bosons produced in top-quark decays using dilepton events at $\sqrt{s} = 13\;\mathrm{TeV}$*, Phys. Lett. B **843**, 137829 (2023) [arXiv:2209.14903].
6. A. Denner and T. Sack, *The $W$-boson width*, Z. Phys. C **46**, 653 (1990); P. A. Baikov, K. G. Chetyrkin, and J. H. Kühn, Phys. Rev. Lett. **101**, 012002 (2008).
7. S. Navas et al. (Particle Data Group), Phys. Rev. D **110**, 030001 (2024).
8. Upstream QOU PRs: `#18921` (Bring-curve CKM), `#18944` ($m_t^{\mathrm{pole}}$), `#18946` ($\sigma = -1$ $G_F$), `#18954` ($M_W$), `#18996` (4L $\alpha_s$).
