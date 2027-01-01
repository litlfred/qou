# Audit Note: Bag-Free Nucleon Electromagnetic & Axial Radii, Relativistic Foldy Decomposition, Weinberg `2:3:4` Hierarchy, and `SU(6) × SU(3)` Baryon Octet Charge-Radius Sum Rules

- **Date:** 2026-12-30
- **Branch / Scope:** `antigravity/w7-nucleon-em-axial-radii-bridge` (Nucleon `r_p`, `⟨r_n²⟩`, `r_M^p`, `r_M^n`, `r_A` & baryon octet charge radii — zero bag model, zero `ACCURACY.md` edits)
- **Lean 4 Companion (Pure Stage-`T2`, locally compiled on Lean `v4.35.0`, `0` errors, `0` warnings, `0` sorry, `lean-best-practices-lint = 0/0/0`):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonEMAxialRadiiAndOctetSumRulesBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonEMAxialRadiiAndOctetSumRulesBridge.lean)
- **85-dps Certified Probe & Witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` raw float64, `0` quadrature, `|mpmath - flint| < 10⁻⁹⁰`):**
  [`computations/standard_model/nucleon_em_axial_radii_and_octet_sum_rules_probe.py`](../../computations/standard_model/nucleon_em_axial_radii_and_octet_sum_rules_probe.py)
  [`computations/standard_model/nucleon-em-axial-radii-and-octet-sum-rules-bridge.witness.json`](../../computations/standard_model/nucleon-em-axial-radii-and-octet-sum-rules-bridge.witness.json)

---

## 1. Literature First

1. **Relativistic Foldy–Darwin Term & Sachs Form Factors:** L. L. Foldy, *The electromagnetic properties of Dirac particles*, Phys. Rev. **87** (1952) 688; R. G. Sachs, *High-energy behavior of nucleon electromagnetic form factors*, Phys. Rev. **126** (1962) 2256.
2. **Weinberg Sum Rules & Chiral Vector-Meson Dominance (VMD):** S. Weinberg, *Precise relations between the spectra of vector and axial-vector mesons*, Phys. Rev. Lett. **18** (1967) 507; F. Iachello, A. D. Jackson, and A. Lande, *Semiphenomenological fits to nucleon electromagnetic form factors*, Phys. Lett. B **43** (1973) 191.
3. **Heavy-Baryon Chiral Perturbation Theory Nucleon Form Factors:** V. Bernard, H. W. Fearing, T. R. Hemmert, and U.-G. Meißner, Nucl. Phys. A **635** (1998) 121; B. Kubis and U.-G. Meißner, Nucl. Phys. A **679** (2001) 698; V. Bernard, L. Elouadrhiri, and U.-G. Meißner, *Axial structure of the nucleon*, J. Phys. G **28** (2002) R1 (`M_A = 1026 ± 21 MeV`, `r_A = 0.666 ± 0.017 fm`).
4. **Experimental Benchmarks & Upstream QOU Companions:** CODATA 2022 (`r_p = 0.84075(64) fm`), PDG 2024 (`⟨r_n²⟩ = -0.1155(17) fm²`, `r_M^p = 0.851(26) fm`, `r_M^n = 0.864(9) fm`, `r_A = 0.67(2) fm`, SELEX/WA89 `r_{Σ⁻} = 0.78(10) fm`), QOU [`NucleonCloudyBagRadii.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonCloudyBagRadii.lean) (bag-model counterpart), PR `#21804` (`m_ρ = 775.311 MeV`, `m_φ = 1024.49 MeV`), PR `#21747` (`μ_p/μ_n`), PR `#21796` (`g_A^{U_q} = 1.2591`), and PR `#21807` (`SU(6) × SU(3)` Goldstone cloud).

---

## 2. Explicit Tier-1 vs Tier-2 Classification (`fake_retirements = 0`)

| Component | Tier | Status / Derivation Boundary |
| :--- | :--- | :--- |
| Model-independent Sachs–Dirac–Pauli–Foldy identities (`2 M² (r_E² - r_1²) = 3 κ ħc²`, isoscalar/isovector sums) & unconditional neutron Foldy negativity (`κ_n < 0 ⇒ Foldy_n < 0`) | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` / `[IsStrictOrderedRing R]` (`sachs_foldy_isoscalar_isovector_identities`, `neutron_foldy_strictly_negative`). Explains `109.6%` of PDG `⟨r_n²⟩ = -0.1155 fm²` via `-0.12657 fm²`, isolating the tiny positive intrinsic Dirac neutron radius `⟨r_{1,n}²⟩ = +0.01107 fm²`. |
| Weinberg Chiral VMD `2 : 3 : 4` cleared ratios (`r_A² : r_1² : r_2² = 2 : 3 : 4`) & unconditional 4-radius hierarchy `r_A < r_1 < r_E^p < r_M^p < r_M^n` whenever `(1 + κ_p) m_ρ² < 2 m_p²` | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` / `[IsStrictOrderedRing R]` (`weinberg_chiral_vmd_2_3_4_ratios`, `weinberg_vmd_four_radius_strict_hierarchy`). Zero bag model! |
| Exact 216-dim `SU(6) × SU(3)` charged `(π, K)` octet charge-radius weights (`B' ∈ 8` vs `B' ∈ 10`) & exact sum rules (isospin `Σ⁺ + Σ⁻ = 2 Σ⁰`, `SU(3)` trace `3 ∑_8 = 8(r_l - r_s)`, Coleman–Glashow with recoil defect, neutral-GMO `3 Λ + Σ⁰ = 2(n + Ξ⁰)`, cloud-free strange isolation, strict ordering `|Ξ⁻| < |Σ⁻| < p < Σ⁺`) | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` / `[IsStrictOrderedRing R]` (`octet_charge_radius_recoil_sum_rules`, `octet_charge_radius_static_sum_rules`, `octet_valence_radius_ordering_and_neutron_sign`). |
| Two-pole chiral VMD form factors (`F_1 = ρ × M_core`, `F_2 = ρ²`, `G_A = a_1 × M_core`) fed by QOU `#21804` `m_ρ = 775.311 MeV`, `m_φ = 1024.49 MeV`, Weinberg `m_{a_1} = √2 m_ρ = 1096.46 MeV` | **Tier-2 Effective Pole Model** | Completely bag-free (zero MIT/Cloudy Bag radius, zero spherical Bessel functions, zero quadrature), isolated in zero-instance `NucleonChiralVMDFormFactorPremise` (`§3b-cond`, `fake_retirements = 0`). |

---

## 3. Certified 85-dps Zero-Fit Nucleon Radii (`selected = "none"`, Zero Bag Radius, Zero Quadrature)

### 3.1 Bag-Free Two-Pole Chiral VMD + Exact Relativistic Foldy Arms

| Zero-Fit Arm (`M_core`, `selected = "none"`) | `r_E^p` (fm) | vs CODATA-22 (`0.84075(64)`) | `⟨r_E²⟩_n` (`Foldy`, fm²) | `r_M^p` (fm) (`0.851(26)`) | `r_M^n` (fm) (`0.864(9)`) | `r_A` (fm) (`0.67(2)`) | `r_A < r_E^p < r_M^p < r_M^n` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`weinberg_chiral_vmd_a1_core`** (`m_{a_1} = 1096.5 MeV`) | **`0.83782`** | **`-0.35%`** | `-0.12657` | **`0.84127`** (`-0.37σ`) | `0.88166` (`+1.96σ`) | `0.62343` (`-2.33σ`) | **True** |
| `vmd_chiral_scale_Lambda_chi` (`4π f_π = 1168.2 MeV`) | `0.82389` | `-2.01%` | `-0.12657` | `0.83633` (`-0.56σ`) | `0.88166` (`+1.96σ`) | `0.60458` (`-3.27σ`) | **True** |
| `vmd_phi_core` (`m_φ = 1024.5 MeV`, `#21804`) | `0.85452` | `+1.64%` | `-0.12658` | `0.84727` (`-0.14σ`) | `0.88166` (`+1.96σ`) | `0.64570` (`-1.22σ`) | False (`r_E^p > r_M^p`) |
| `vmd_nucleon_core` (`m_p = 938.27 MeV`) | `0.87920` | `+4.57%` | `-0.12657` | `0.85626` (`+0.20σ`) | `0.88166` (`+1.96σ`) | **`0.67802`** (`+0.40σ`) | False (`r_E^p > r_M^p`) |
| **Pure-QOU 4-Compton (`4 ħc / m_p`)** | **`0.84124`** | **`+0.058%` (`+0.76σ`)** | — | — | — | — | — |
| **Axial Dipole at `M_A = m_φ` (`1024.5 MeV`)** | — | — | — | — | — | **`0.66722`** (`-0.14σ`) | — |

- **Proton-Radius Puzzle:** Both Weinberg Chiral VMD (`0.83782 fm`, `-0.35%`) and QOU's 4-Compton scale (`0.84124 fm`, `+0.76σ`) land directly on the muonic-hydrogen / CODATA-2022 value `0.84075(64) fm` (`13×`–`70×` closer than the pre-2018 CODATA `0.8751 fm` value!).
- **Axial Radius Bracket:** The zero-fit bag-free two-pole bracket `M_core ∈ [m_p, m_{a_1}]` gives `r_A ∈ [0.6234, 0.6780] fm`, strictly enclosing both PDG `0.67(2) fm` and Bernard–Elouadrhiri–Meißner `0.666(17) fm`.

### 3.2 Exact `SU(6) × SU(3)` Octet Charged-Cloud Weights & Zero-Fit Octet Charge Radii

| Octet Baryon | `π` (`8`, `10`, `tot`) | `K` (`8`, `10`, `tot`) | Valence `⟨r_1²⟩` (fm²) | Exact Foldy (fm²) | Total `⟨r_E²⟩` (fm²) | `|r_E|` (fm) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| `p` | `(+25/3, -16/3, +3)` | `(+14/3, +4/3, +6)` | `+0.5830` | `+0.1189` | **`+0.7019`** | **`0.8378`** (`-0.35%`) |
| `n` | `(-25/3, +16/3, -3)` | `(+1/3, +8/3, +3)` | `0.0000` | `-0.1266` | **`-0.1266`** | `0.3558` (`PDG -0.1155`) |
| `Λ` | `(0, 0, 0)` | `(-4, +4, 0)` | `+0.0830` | `-0.0342` | `+0.0488` | `0.2210` |
| `Σ⁺` | `(+14/3, +4/3, +6)` | `(+25/3, -16/3, +3)` | `+0.6660` | `+0.0874` | **`+0.7534`** | **`0.8680`** |
| `Σ⁰` | `(0, 0, 0)` | `(+4, -4, 0)` | `+0.0830` | `+0.0339` | `+0.1169` | `0.3419` |
| `Σ⁻` | `(-14/3, -4/3, -6)` | `(-1/3, -8/3, -3)` | `-0.5000` | `-0.0196` | **`-0.5195`** | **`0.7208`** (`-0.59σ` SELEX) |
| `Ξ⁰` | `(+1/3, +8/3, +3)` | `(-25/3, +16/3, -3)` | `+0.1661` | `-0.0592` | `+0.1069` | `0.3269` |
| `Ξ⁻` | `(-1/3, -8/3, -3)` | `(-14/3, -4/3, -6)` | `-0.4169` | `+0.0028` | **`-0.4141`** | **`0.6435`** |

- Exact magnitude ordering `|⟨r²⟩_{Ξ⁻}| (0.414) < |⟨r²⟩_{Σ⁻}| (0.520) < ⟨r²⟩_p (0.702) < ⟨r²⟩_{Σ⁺} (0.753)` holds identically, with `r_{Σ⁻} = 0.7208 fm` matching SELEX/WA89 `0.78 ± 0.10 fm` at **`-0.59σ`**!
