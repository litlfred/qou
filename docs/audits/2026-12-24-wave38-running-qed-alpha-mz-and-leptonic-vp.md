# Lean Wave 38 Audit — Running QED Coupling $\alpha(0) \to \alpha(M_Z)$, Exact 1L/2L/3L Leptonic Vacuum Polarization, Heavy-Top Decoupling & QED Landau Pole

- **Date:** 2026-12-24
- **Stage-`T2` Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/RunningQEDAlphaMZAndLeptonicVPBridge.lean`
- **Certified Producer:** `computations/standard_model/running_qed_alpha_mz_and_leptonic_vp_probe.py`
- **Certified Witness:** `computations/standard_model/running-qed-alpha-mz-and-leptonic-vp-bridge.witness.json`
- **Parameter Budget:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"` (fuses QOU's Form C Bloch $B_3$ $\alpha(0)$, 2L Pendleton–Ross $m_t$, and 4L $\alpha_s(M_Z)$ with zero free parameters).

---

## 1. Executive Summary

Wave 38 formalizes and certifies the exact QED vacuum-polarization running from the Thomson limit $\alpha(0)^{-1} = 137.0359991737$ to the electroweak scale $\alpha(M_Z)^{-1} \approx 128.94$, connecting QOU's Form C $\alpha(0)$ (`#18978`) directly to Sirlin $\Delta r$ (`#19081`) and $Z$-pole asymmetries (`#19025`):

1. **Exact Dyson Resummation & Inverse-Coupling Linearity (Pure `[CommRing R]` Lean):**
   - `dyson_resummation_inverse_linearity`, `dyson_uv_screening_strict_ordering`, `dyson_two_step_multiplicative_composition`, and `delta_alpha_three_sector_top_reduction`: proves $\alpha^{-1}(Q^2) = \alpha^{-1}(0)(1 - \Delta\alpha)$, strict UV screening ($\alpha(0) < \alpha(Q^2)$ & $\alpha^{-1}(Q^2) < \alpha^{-1}(0)$ for $0 < \Delta\alpha < 1$), exact two-step composition, and top-decoupling reduction.

2. **Exact 1L Finite-$m_\ell$ + 2L Källén–Sabry + 3L Steinhauser Leptonic Vacuum Polarization (`0.03149777` Closure):**
   - Pure `[CommRing R]` proof (`lepton_vp_mass_hierarchy_ordering`): proves strict hierarchy **`0 < Δα_τ < Δα_μ < Δα_e`** (`48.223 < 92.024 < 174.730 × 10⁻⁴`, electron dominates leptonic running!).
   - Directly evaluating Steinhauser (1998, `Phys. Lett. B 429, 158`, Eqs. (5)–(10)) quenched + double-bubble 3-loop formulas in 115-dps `flint.arb` from QOU's Form C $\alpha(0)$ yields $\Delta\alpha_{\mathrm{lep}}^{(3\mathrm{L})}(M_Z) = 0.0314977705$ (`1L = 314.1909 × 10⁻⁴`, `2L = 0.77617 × 10⁻⁴`, `3L = 0.01063 × 10⁻⁴`), reproducing Steinhauser Table 1's 2L and 3L entries to **all printed digits** and total `0.031497686` within `2.68 ppm` (attributable solely to the 1998→2024 PDG $M_Z, m_\tau$ input update!).

3. **Exact Appelquist–Carazzone Heavy-Top Decoupling (`-4/45` Coefficient & Strict Negativity):**
   - Pure `[CommRing R]` proofs (`top_decoupling_charge_color_coeff`, `top_decoupling_negativity_and_monotonicity`): proves $N_c Q_t^2 / 15 = 3 \cdot (4/9) / 15 = 4/45$, strict negativity $\Delta\alpha_{\mathrm{top}} < 0$, and monotonic heavy-mass suppression as $m_t \to \infty$.
   - From QOU's $m_t = 172.5135\;\mathrm{GeV}$: $\Delta\alpha_{\mathrm{top}}^{(1\mathrm{L,lead})} = -5.769 \times 10^{-5}$, $\Delta\alpha_{\mathrm{top}}^{(1\mathrm{L,exact})} = -5.949 \times 10^{-5}$, $\Delta\alpha_{\mathrm{top}}^{(2\mathrm{L,QCD})} = -6.467 \times 10^{-5}$.
   - Combining $\Delta\alpha_{\mathrm{lep}}^{(3\mathrm{L})} + \Delta\alpha_{\mathrm{had}}^{(5)} + \Delta\alpha_{\mathrm{top}}^{(2\mathrm{L})}$ yields **$1/\alpha(M_Z) = 128.9450$ (`-0.431σ` with KNT19 hadronic VP)** and **$128.9354$ (`-1.116σ` with PDG hadronic VP)** vs PDG 2024 (`128.951 ± 0.014`).

4. **Exact QED UV Landau-Pole Obstruction vs QCD Asymptotic-Freedom Dichotomy:**
   - Pure `[CommRing R]` proofs (`qed_landau_pole_obstruction_and_screening`, `qcd_asymptotic_freedom_vs_qed_dichotomy`): proves no finite QED coupling can survive at $b_{\mathrm{QED}} \alpha(0) L_{\mathrm{Landau}} = 1$, whereas QCD ($3 b_0 = 33 - 2 n_f > 0 \iff 2 n_f < 33$) remains strictly bounded in $(0, \alpha_{s0})$ for EVERY $L > 0$.
   - Quantitatively, both the pure-electron Landau pole ($10^{277.16}\;\mathrm{GeV}$) and 3-generation SM QED Landau pole ($10^{34.94}\;\mathrm{GeV}$) sit safely **$> 15.8$ orders of magnitude above the Planck scale** ($M_{\mathrm{Pl}} = 10^{19.09}\;\mathrm{GeV}$).

---

## 2. Formal Lean 4.24.0 Theorem Ledger (`RunningQEDAlphaMZAndLeptonicVPBridge.lean`)

11 pure Stage-`T2` theorems over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` boundary hits, `0/0/0` lint:
- **Section 1 (Dyson Resummation):** `dyson_resummation_inverse_linearity`, `dyson_uv_screening_strict_ordering`, `dyson_two_step_multiplicative_composition`, `delta_alpha_three_sector_top_reduction`.
- **Section 2 (Lepton Hierarchy):** `lepton_vp_mass_hierarchy_ordering`.
- **Section 3 (Top Decoupling):** `top_decoupling_charge_color_coeff`, `top_decoupling_negativity_and_monotonicity`.
- **Section 4 (Landau Pole vs QCD):** `qed_landau_pole_obstruction_and_screening`, `qcd_asymptotic_freedom_vs_qed_dichotomy`.
- **Section 5 (Non-Vacuity & Capstone):** `nonvacuity_int_witness_wave38`, `wave38_running_qed_alpha_capstone_package`.

---

## 3. Literature & Experimental References

1. **G. Källén and A. Sabry**, *K. Dan. Vidensk. Selsk. Mat.-Fys. Medd.* **29** (1955) No. 17.
2. **T. Appelquist and J. Carazzone**, "Infrared Singularities and Massive Fields", *Phys. Rev. D* **11** (1975) 2856–2861.
3. **L. D. Landau, A. A. Abrikosov, and I. M. Khalatnikov**, *Dokl. Akad. Nauk SSSR* **95** (1954) 1177.
4. **D. J. Gross and F. Wilczek**, *Phys. Rev. Lett.* **30** (1973) 1343; **H. D. Politzer**, *Phys. Rev. Lett.* **30** (1973) 1346.
5. **M. Steinhauser**, "Leptonic contribution to the effective electromagnetic coupling constant up to three loops", *Phys. Lett. B* **429** (1998) 158–161 (`arXiv:hep-ph/9803313`).
6. **C. Sturm**, "Leptonic contributions to the effective electromagnetic coupling at four-loop order in QED", *Nucl. Phys. B* **874** (2013) 698–719 (`arXiv:1305.0581`).
7. **A. Keshavarzi, D. Nomura, and T. Teubner**, *Phys. Rev. D* **101** (2020) 014029 (KNT19 $\Delta\alpha_{\mathrm{had}}^{(5)} = 0.02761(11)$).
8. **Particle Data Group** (S. Navas et al.), *Phys. Rev. D* **110** (2024) 030001 ($1/\alpha(M_Z) = 128.951 \pm 0.014$).
