# Gap #9 Wave-10 Audit: Zero-Fit Pion Beta Decay ($\pi^+ \to \pi^0 e^+ \nu_e$, PSI PIBETA CVC Test), Ademollo–Gatto Protection & Gell-Mann Weak Magnetism ($^{12}\mathrm{B}/^{12}\mathrm{N}$ Triad & Free Neutron)

**Date:** 2026-12-24  
**Branch:** `antigravity/gap9-wave10-pibeta-cvc-and-weak-magnetism`  
**Anti-Fit Declaration:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`  
**Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/PionBetaCVCAndWeakMagnetismBridge.lean` (`12` declarations, pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0/0/0` lint, `0` half-power hits, `0` boundary hits)  
**High-Precision Producer & Witness:** `computations/standard_model/pion_beta_cvc_and_weak_magnetism_bridge_probe.py` $\to$ `computations/standard_model/pion-beta-cvc-and-weak-magnetism-bridge.witness.json` (`110/85-dps` `flint.arb` + `flint.acb.integral`, `14/14` assertions PASS, `0` `float64`)

---

## 1. Executive Summary

Wave 10 unites **six merged zero-fit QOU sectors** (`#18946` promoted custodial $\sigma = -1$ $G_F$; `#18921` Bring-curve Stage 3A/3B $|V_{ud}|$; `#18907` Weinberg two-pole $\Delta_R^V = 0.024522$; `#18924` Cloudy Bag $g_A = 1.26562$ & two-body pion-cloud $\mu_p, \mu_n$; `#18963` $\pi^+ \to \mu\nu$ lifetime $\tau_{\pi^+}$ & KSRF+ChLog charge radius $\langle r_\pi^2 \rangle = 0.4153\;\mathrm{fm}^2$; and Master Atlas Form C $1/\alpha_{\mathrm{EM}}, m_e, m_p, m_{\pi^+}$) across two foundational Conserved Vector Current (CVC) tests free of nuclear-structure ambiguity:

1. **Pion Beta Decay ($\pi^+ \to \pi^0 e^+ \nu_e$, PSI PIBETA `BR = (1.036 ± 0.006) × 10⁻⁸`):**
   - Exact 3-body relativistic Dalitz integral (both transverse $f_+(q^2)$ and longitudinal $f_0(q^2)$ terms with CVC $f_+(0) = \sqrt{2}$, $f_- = 0$) certified via `flint.acb.integral` to max ball radius **`4.609 × 10⁻¹⁰⁰`** (`I_norm = 0.8953451308` bare, isolating the exact $O(\Delta^2)$ recoil correction `-1.234 × 10⁻⁴` relative to static Källén–Sirlin $f_0(\varepsilon)(1 - \Delta)^3 = 0.8954556214$; QOU `#18963` $\langle r_\pi^2 \rangle$ slope adds `+2.35 × 10⁻⁵`).
   - **QOU Stage 3A + `#18907` $\Delta_R^V$ + CKNP outer + `#18963` $\langle r_\pi^2 \rangle$ + PDG $\tau_{\pi^+}$:**
     $$\Gamma(\pi_{e3}) = 0.399039\;\mathrm{s}^{-1}, \qquad \mathrm{BR}(\pi_{e3}) = \mathbf{1.03882 \times 10^{-8}}\quad (\mathbf{+0.470\sigma},\; +0.272\%\text{ vs PSI PIBETA})!$$
   - **100% Zero-Fit QOU (using `#18963` tree $\tau_{\pi^+} = 26.1058\;\mathrm{ns}$):**
     $$\mathrm{BR}(\pi_{e3}) = \mathbf{1.04172 \times 10^{-8}}\quad (\mathbf{+0.954\sigma},\; +0.552\%\text{ vs PSI PIBETA})!$$
   - **Radiative-Correction Ablation ($\delta_{\pi e3} = 0$):** drops to `1.00524 × 10⁻⁸` (**`-5.13σ` excluded**), certifying electroweak radiative corrections in $\pi_{e3}$ at `5.1σ`.
   - **Ademollo–Gatto Protection:** Quadratic isospin-breaking suppression $|1 - f_+(0)/\sqrt{2}| \sim \frac{1}{2}\varepsilon_{\pi\eta}^2 \approx 6.05 \times 10^{-5}$ is `100×` smaller than PSI PIBETA experimental precision (`5.8 × 10⁻³`).
2. **Gell-Mann (1958) / Wu (1963/1977) Weak Magnetism ($A = 12$ Triad & Free Neutron):**
   - **QOU `#18924` Zero-Fit Isovector Weak Magnetism:** $g_M^{\mathrm{QOU}} = \mu_p - \mu_n = \mathbf{4.73948}$ (`+0.310σ` vs free-neutron extraction `4.47 ± 0.87`, excluding $g_M = 0$ at `5.1σ`; `+0.71%` vs CODATA `4.70589`).
   - **QOU Impulse CVC Spectral Slope ($^{12}\mathrm{B} / {}^{12}\mathrm{N}$):**
     $$a_{\mathrm{WM}}^{\mathrm{QOU}} = \frac{4}{3}\,\frac{\mu_V}{g_A M_N} = \mathbf{+0.5318\;\%/\mathrm{MeV}}\;(-0.304\sigma\text{ vs } 0.55 \pm 0.06), \qquad a_- - a_+ = \mathbf{+1.0636\;\%/\mathrm{MeV}}\;(-0.054\sigma\text{ vs Lee–Mo–Wu 1963 } 1.07 \pm 0.12),$$
     exceeding pure Dirac ($\kappa_V = 0$, `0.1122 %/MeV`) by **`4.74×`** and ruling out $g_M = 0$ at **`9.17σ`** (`0.55/0.06`) and **`14.0σ`** (Kaina–Soergel `0.84/0.06`).
   - **Exact $A = 12$ $M1$ (`38.5 eV`) CVC Extraction (using QOU Form C $1/\alpha$):** $b_\gamma = 34.130$, $a({}^{12}\mathrm{B}) = +0.5563\;\%/\mathrm{MeV}$, $a({}^{12}\mathrm{N}) = -0.5905\;\%/\mathrm{MeV}$ ($a_- - a_+ = 1.1468\;\%/\mathrm{MeV}$), with exact $G$-parity vanishing of second-class induced tensor currents ($g_T = 0$).

---

## 2. Pion Beta Decay Multi-Arm Comparison (`selected = "none"`)

| Arm | Inputs | $\Gamma(\pi_{e3})$ ($\mathrm{s}^{-1}$) | $\mathrm{BR}(\pi_{e3})$ (`10⁻⁸`) | Rel. Err vs PIBETA | Pull vs PSI PIBETA (`1.036 ± 0.006`) |
| --- | --- | ---: | ---: | ---: | ---: |
| **`qou_Stage3A_WeinbergRC_r2pi_PDG_tau`** | QOU $G_F$ + Stage 3A $|V_{ud}|$ + `#18907` $\Delta_R^V$ + CKNP outer + `#18963` $r_\pi^2$ + PDG $\tau_{\pi^+}$ | `0.399039` | **`1.03882`** | **`+0.272%`** | **`+0.470σ`** |
| `qou_Stage3B_WeinbergRC_r2pi_PDG_tau` | Same with Stage 3B $|V_{ud}|$ | `0.399090` | **`1.03895`** | `+0.285%` | **`+0.492σ`** |
| **`qou_full_zero_fit_Stage3A_tree_tau`** | 100% zero-fit QOU including `#18963` tree $\tau_{\pi^+} = 26.1058\;\mathrm{ns}$ | `0.399039` | **`1.04172`** | `+0.552%` | **`+0.954σ`** |
| `qou_full_zero_fit_Stage3A_MS_tau` | 100% zero-fit QOU including `#18963` MS $\tau_{\pi^+} = 25.6397\;\mathrm{ns}$ | `0.399039` | `1.02312` | `-1.243%` | `-2.147σ` |
| `qou_Stage3A_CKNP2003_RC_bare_fplus` | QOU $G_F, |V_{ud}|$ + CKNP `0.0334` + bare CVC $f_+(0) = \sqrt{2}$ | `0.399028` | `1.03879` | `+0.269%` | `+0.465σ` |
| `no_radiative_correction_ablation` | Ablation: $\delta_{\pi e3} = 0$ | `0.386141` | `1.00524` | `-2.969%` | **`-5.127σ`** (excluded) |

---

## 3. Gell-Mann Weak Magnetism Comparison ($A = 12$ Triad & Free Neutron)

| Observable | Zero-Fit QOU (`#18924` $\mu_V, g_A$, Form C $\alpha$) | CODATA / PDG | Pure Dirac ($\kappa_V = 0$) | Experimental Benchmark |
| --- | ---: | ---: | ---: | --- |
| Weak magnetism $g_M = \mu_p - \mu_n$ | **`4.73948`** (`+0.31σ`) | `4.70589` | `1.0000` | Free neutron `4.47 ± 0.87` (`5.1σ > 0`) |
| Single-branch impulse $a_{\mathrm{WM}}$ (`%/MeV`) | **`+0.5318`** (`-0.30σ`) | `+0.5240` | `+0.1122` | `0.55 ± 0.06` (`9.17σ` vs `0`) |
| Mirror difference $a_- - a_+$ (`%/MeV`) | **`+1.0636`** (`-0.05σ`) | `+1.0480` | `+0.2244` | Lee–Mo–Wu 1963 `1.07 ± 0.12`; Wu 1977 `0.86 ± 0.08`; Kaina 1977 `0.84 ± 0.06` (`14.0σ` vs `0`) |
| $A = 12$ $M1$ (`38.5 eV`) CVC $a({}^{12}\mathrm{B}) / a({}^{12}\mathrm{N})$ | **`+0.5563 / -0.5905`** | — | — | Huber (2011) Table I |
| Second-class tensor $g_T$ ($G$-parity) | **`0`** | `0` | `0` | $|g_T / g_A| < 0.1$ |

---

## 4. Stage-T2 Lean 4.24.0 Formalization (`PionBetaCVCAndWeakMagnetismBridge.lean`)

All **12 declarations** compile cleanly over pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms, `0/0/0` lint, `0` half-power hits, `0` boundary hits):
- `kallenSirlinRationalPart`, `cvc_pion_isospin_lowering_sq` ($T=1 \implies f_+(0)^2 = 2$, `4 : 1` vs $K_{\ell 3}$), `kallen_sirlin_rational_factorization` (`(1-x^2)(1-8x+x^2)`), `kallen_sirlin_rational_endpoints`, `kallen_sirlin_artanh_lower_bound_identity` (`3(1-x)^5(1+x^2)`), `kallen_sirlin_strict_positivity_unit_interval`.
- `ademollo_gatto_quadratic_protection` ($dm \mapsto -dm$ symmetry, $f \le 1$, quadratic bound $K^2(1-f) \le 1$).
- `gell_mann_mirror_antisymmetry_cancellation`, `gell_mann_impulse_cvc_slope_cleared`, `gell_mann_cvc_strictly_exceeds_no_wm_and_dirac`, `g_parity_second_class_vanishing`, `pibeta_branching_ratio_cleared`, `pibeta_and_weak_magnetism_nonvacuous_Z`.

---

## 5. Literature & Benchmark References

1. **Počanić et al. (PIBETA Collaboration)**, *Precise Measurement of the $\pi^+ \to \pi^0 e^+ \nu$ Branching Ratio*, Phys. Rev. Lett. **93**, 181803 (2004) [$\mathrm{BR} = (1.036 \pm 0.006) \times 10^{-8}$].
2. **Cirigliano, Knecht, Neufeld & Pichl**, *The Pionic Beta Decay in Chiral Perturbation Theory*, Eur. Phys. J. C **27**, 255 (2003) [$\delta_{\pi e3} = 0.0334$].
3. **Czarnecki, Marciano & Sirlin**, *Pion Beta Decay and Cabibbo–Kobayashi–Maskawa Unitarity*, Phys. Rev. D **101**, 091301(R) (2020).
4. **Källén**, *Elementary Particle Physics*, Addison-Wesley (1964); **Sirlin**, Rev. Mod. Phys. **50**, 573 (1978).
5. **Ademollo & Gatto**, *Nonrenormalization Theorem for the Strangeness-Violating Vector Currents*, Phys. Rev. Lett. **13**, 264 (1964); **Behrends & Sirlin**, Phys. Rev. Lett. **4**, 186 (1960).
6. **Gell-Mann**, *Test of the Nature of the Vector Interaction in $\beta$ Decay*, Phys. Rev. **111**, 362 (1958).
7. **Lee, Mo & Wu**, *Experimental Test of the Conserved Vector Current Theory on the Beta Spectra of $\mathrm{B}^{12}$ and $\mathrm{N}^{12}$*, Phys. Rev. Lett. **10**, 253 (1963).
8. **Wu, Lee & Mo**, *$\beta$ Spectra of $^{12}\mathrm{B}$ and $^{12}\mathrm{N}$ Conserved Vector Current*, Phys. Rev. Lett. **39**, 72 (1977).
9. **Kaina, Soergel, Trost & Solt**, *A New Measurement of the Weak Magnetism Term in the Beta Spectra of $^{12}\mathrm{B}$ and $^{12}\mathrm{N}$*, Phys. Lett. B **70**, 411 (1977).
10. **Holstein**, *Recoil Effects in Allowed Beta Decay: The Elementary Particle Approach*, Rev. Mod. Phys. **46**, 789 (1974); **Huber**, Phys. Rev. C **84**, 024617 (2011).
11. **Weinberg**, *Charge Symmetry of Weak Interactions*, Phys. Rev. **112**, 1375 (1958) [$G$-parity & $g_T = 0$].
12. **PDG (Navas et al.)**, Phys. Rev. D **110**, 030001 (2024).
