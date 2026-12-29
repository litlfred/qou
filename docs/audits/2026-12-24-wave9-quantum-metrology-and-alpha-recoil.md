# Audit: Wave-9 Zero-Fit Quantum Metrology Web & Atomic-Recoil $\alpha$-Tension Discriminator (`Rb-2020` vs `Cs-2018` vs `a_e` Fan-2023)

- **Date:** 2026-12-24
- **Branch:** `antigravity/ew-wave9-quantum-metrology-and-alpha-recoil`
- **Lean Module (Stage-T2 `[CommRing R]`):** [`folio/quantum-observable-universe/lean/QOU/StandardModel/QuantumMetrologyAndAlphaRecoilBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/QuantumMetrologyAndAlphaRecoilBridge.lean) (registered in `QOU.lean`; `20/20` theorems, `0 sorry`, standard axioms only)
- **Certified Producer & Witness (`105`-dps `flint.arb`, `85`-dps output, `20/20` passed):**
  - [`computations/standard_model/quantum_metrology_and_alpha_recoil_bridge_probe.py`](../../computations/standard_model/quantum_metrology_and_alpha_recoil_bridge_probe.py)
  - [`computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json`](../../computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json)
- **Anti-Fit Contract:** `fitted_parameters = 0`, `selected = "none"`. Every assertion verifies a pure algebraic, 2019 SI duality, scaling-ladder, or monotonicity identity; all 4 experimental determinations of $1/\alpha$ and CODATA 2022 benchmarks are strictly isolated to `comparison_boundary_experimental`.

---

## 1. Pillar 1 — Four-Experiment $1/\alpha$ Atomic-Recoil & $a_e$ Tension Discriminator

Modern precision physics faces a **`5.49 σ`** discrepancy between the two highest-precision atom-interferometry determinations of $h/m(X)$: LKB Paris $^{87}\mathrm{Rb}$ (Morel et al. 2020) vs UC Berkeley $^{133}\mathrm{Cs}$ (Parker et al. 2018). Evaluated strictly at QOU's zero-fit Form C Bloch $B_3$ two-loop prediction (`#18950`):
$$\frac{1}{\alpha_{\mathrm{Form\,C}}} = \mathbf{137.035999173696},$$
QOU provides a sharp zero-parameter discriminator across all four independent determinations:

| Independent Experimental Determination | Measured $1/\alpha$ | QOU Form C Pull | Relative Residual |
|---|---|---|---|
| **CODATA 2022** (Mohr et al. 2024) | `137.035999177(21)` | **`-0.157 σ`** | `-0.0241 ppb` |
| **Northwestern $a_e$** (Fan et al. 2023, PRL 130, 071801) | `137.035999166(15)` | **`+0.513 σ`** | `+0.0562 ppb` |
| **LKB Paris $^{87}\mathrm{Rb}$ recoil** (Morel et al. 2020, Nature 588, 61) | `137.035999206(11)` | **`-2.937 σ`** | `-0.2357 ppb` |
| **UC Berkeley $^{133}\mathrm{Cs}$ recoil** (Parker et al. 2018, Science 360, 191) | `137.035999046(27)` | **`+4.729 σ`** | `+0.9318 ppb` |

- Lean proves exact bracket localization (`alpha_tension_bracket_localization`), exact $\Delta\chi^2 = z_{\mathrm{Cs}}^2 - z_{\mathrm{Rb}}^2 > 0$ statistical preference (`alpha_recoil_chi2_preference_criterion`: **$\Delta\chi^2 = +13.74$** favoring `Rb-2020` over `Cs-2018`, disfavouring `Cs-2018` at **`4.73 σ`** on the Form C two-loop slot only; see the 2026-12-26 scope note below), and exact factor-of-2 quadratic recoil sensitivity (`recoil_quadratic_sensitivity_doubling`: `+0.932 ppb` in $1/\alpha$ implies `-1.864 ppb` in $h/m_{\mathrm{Cs}}$).

---

## 2. Pillar 2 — Exact 2019 SI Quantum Standards & Form C Vacuum Constants

Under the May 20, 2019 SI redefinition (`h = 6.62607015 × 10⁻³⁴ J·s`, `c = 299792458 m/s`, `e = 1.602176634 × 10⁻¹⁹ C`, `k_B = 1.380649 × 10⁻²³ J/K` exact), the five quantum metrology standards carry **zero experimental uncertainty**, while the electromagnetic vacuum constants $(Z_0, \mu_0, \varepsilon_0)$ are directly fixed by $\alpha$:
- **Exact 2019 SI Quantum Standards** (all dualities proved over `[CommRing R]` in §1):
  - $R_K = h/e^2 = 25812.8074593045\;\Omega$, $G_0 = 2 e^2/h = 7.74809172986 \times 10^{-5}\;\mathrm{S}$ ($R_K G_0 = 2$),
  - $K_J = 2e/h = 483597.848416984\;\mathrm{GHz/V}$, $\Phi_0 = h/(2e) = 2.06783384846 \times 10^{-15}\;\mathrm{Wb}$ ($K_J \Phi_0 = 1$, $e R_K K_J = 2$, $2 \Phi_0^2 G_0 = h$),
  - $\sigma_{\mathrm{SB}} = 2\pi^5 k_B^4 / (15 h^3 c^2) = 5.67037441918 \times 10^{-8}\;\mathrm{W\,m^{-2}\,K^{-4}}$.
- **Vacuum Constants from QOU Form C $\alpha$** (`si_vacuum_impedance_maxwell_identities`, `vacuum_permeability_increases_permittivity_decreases_with_alpha`):
  - $Z_0 = 2\alpha R_K = \mathbf{376.730313421\;\Omega}$ vs CODATA 2022 `376.730313412(59) Ω` (**`+0.157 σ`**).
  - $\mu_0 / (4\pi \times 10^{-7}) - 1 = \mathbf{-0.109\;\mathrm{ppb}}$ vs CODATA 2022 `-0.133(155) ppb` (**`+0.157 σ`**).
  - $\varepsilon_0 = 8.8541878186 \times 10^{-12}\;\mathrm{F/m}$ vs CODATA 2022 `8.8541878188(14) × 10⁻¹²` (**`-0.157 σ`**).

---

## 3. Pillar 3 — Full Atomic & Electron Metrology Ladder (`[CommRing R]` §2–§3)

Lean proves every cleared-denominator ladder identity (`a_0 : \bar\lambda_C : r_e = 1 : \alpha : \alpha^2`, $a_0 r_e = \bar\lambda_C^2$, $4\pi a_0 R_\infty = \alpha$, $E_h = 2 h c R_\infty$, $3\sigma_T = 8\pi \alpha^4 a_0^2$, $m_e \mu_B = m_p \mu_N$) and strict ordering ($0 < r_e < \bar\lambda_C < a_0$, $0 < \mu_N < \mu_B$):

| Constant | QOU Form C + SI 2019 Prediction | CODATA 2022 Value | Pull |
|---|---|---|---|
| Bohr radius $a_0$ | `5.29177210532 × 10⁻¹¹ m` | `5.29177210544(82) × 10⁻¹¹ m` | **`-0.15 σ`** |
| Compton wavelength $\lambda_C$ | `2.42631023538 × 10⁻¹² m` | `2.42631023538(76) × 10⁻¹² m` | **`0.00 σ`** |
| Classical electron radius $r_e$ | `2.81794032053 × 10⁻¹⁵ m` | `2.8179403205(13) × 10⁻¹⁵ m` | **`+0.02 σ`** |
| Thomson cross-section $\sigma_T$ | `6.65245870536 × 10⁻²⁹ m²` | `6.6524587051(62) × 10⁻²⁹ m²` | **`+0.04 σ`** |
| Electron mass from $R_\infty + \alpha_{\mathrm{Form\,C}}$ | `9.10938371346 × 10⁻³¹ kg` | `9.1093837139(28) × 10⁻³¹ kg` | **`-0.16 σ`** |
| Hartree energy $E_h$ | `27.2113862472 eV` | `27.211386245981(30) eV` | `+0.046 ppb` |
| Bohr magneton $\mu_B$ | `9.27401006574 × 10⁻²⁴ J/T` | `9.2740100657(29) × 10⁻²⁴ J/T` | **`+0.01 σ`** |
| Nuclear magneton $\mu_N$ (QOU $m_p/m_e$) | `5.05078373926 × 10⁻²⁷ J/T` | `5.0507837393(16) × 10⁻²⁷ J/T` | **`-0.03 σ`** |

---

## 4. Literature References

1. **Josephson (1962); von Klitzing, Dorda & Pepper (1980):** Phys. Lett. **1** (1962) 251; Phys. Rev. Lett. **45** (1980) 494.
2. **BIPM SI Brochure (9th Edition, 2019):** *The International System of Units (SI)*, exact definitions of $h, c, e, k_B$.
3. **Parker, Yu, Zhong, Estey & Müller (Berkeley Cs-2018):** Science **360** (2018) 191.
4. **Morel, Yao, Cladé & Guellati-Khélifa (LKB Rb-2020):** Nature **588** (2020) 61–65.
5. **Fan, Myers, Sukra & Gabrielse (Northwestern $a_e$, 2023):** Phys. Rev. Lett. **130** (2023) 071801.
6. **Mohr, Newell, Taylor & Tiesinga (CODATA 2022, 2024):** Rev. Mod. Phys. (2024) (`arXiv:2409.03787`).
7. **PDG (2024):** S. Navas et al., Phys. Rev. D **110** (2024) 030001.

## Scope note (2026-12-26, owner tap "All four now")

The Cs-2018 preference above holds **only for the Form C two-loop slot**, which is itself
Conditional (bean `qou-l4t2`). With the other slots on record the same comparison favours Cs over
Rb: Δχ² = −42.65 (slot 0, Form B), −60.84 (B1 planar Chern–Simons), −36.98 (B2 Zagier L3).
The four slots span 0.42 ppb in 1/α (2.8 σ_exp), so the model cannot arbitrate between the recoil
experiments until the slot is proved. Measurement and preregistration:
[`2026-12-26-alpha-arm-spread-vs-recoil.md`](2026-12-26-alpha-arm-spread-vs-recoil.md).

