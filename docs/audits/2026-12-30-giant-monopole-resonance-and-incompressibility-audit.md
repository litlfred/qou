# Isoscalar Giant Monopole Resonance ($E_{\mathrm{GMR}}$ Breathing Mode), Nuclear Incompressibility ($K_\infty, K_\tau$), & the $^{112\text{–}124}\mathrm{Sn}$ / $^{208}\mathrm{Pb}$ `RCNP / TAMU` Benchmarks

**Date:** 2026-12-30  
**Scope:** Zero-fit breathing-mode incompressibility certification directly extending `#21907` (GDR & dipole polarizability), `#21923` (zero-fit charge/matter RMS radii), and `#21953` (unified nuclear symmetry energy $J, L, K_{\mathrm{sym}}, K_0$) across all **7 RCNP / TAMU GMR landmarks** ($^{90}\mathrm{Zr}$, $^{112,116,120,124}\mathrm{Sn}$, $^{144}\mathrm{Sm}$, $^{208}\mathrm{Pb}$).  
**Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `quadrature_calls = 0`.

---

## 1. Executive Summary

1. **Stage-`T2` Ring-First Lean `v4.35.0` Bridge (`QOU.Nuclear.GiantMonopoleResonanceAndIncompressibilityBridge`):**
   - `11` pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` theorems (`0` `Field`, `0` `Module`, `0` `→ₗ[`, `0` `saddle`, `0` `sorry`, `0` custom axioms, `0` global instances, `0` deprecated `push_neg`, `0` empirical literals):
     - **§1 Blaizot Breathing-Mode Centroid Law:** Exact cleared cross-ratio & difference identities for $m_N \langle r^2\rangle E_{\mathrm{GMR}}^2 = \hbar^2 K_A$ (`blaizot_gmr_centroid_cleared_identities`), strict monotonicity of $E_{\mathrm{GMR}}^2$ in $K_A$ (`blaizot_gmr_strict_monotone_in_KA`), and strict inverse scaling (antitonicity) with $\langle r^2\rangle$ (`blaizot_gmr_strict_antitone_in_r2`).
     - **§2 Leptodermous Expansion, $K_\tau$ Skewness, & `Sn` Isotopic Isolation:** Exact cleared leptodermous expansion $A^2 K_A = A^2 K_\infty(1 + c_s u) + K_\tau (N - Z)^2 + A^2 K_{\mathrm{Coul}} Z^2 u^4$ (`leptodermous_incompressibility_cleared`), exact Blaizot–Sagawa skewness identity $K_\infty K_\tau = K_\infty(K_{\mathrm{sym}} - 6L) - Q_0 L$ (`ktau_skewness_identity_cleared`) and strict negativity criterion $K_\tau < 0$ (`ktau_strictly_negative_criterion`), plus exact `Z = 50` `Sn`-chain $K_\infty$ cancellation isolating $K_\tau (\delta_2^2 - \delta_1^2)$ (`sn_isotopic_asymmetry_isolation_cleared`, `sn_chain_negative_ktau_softening`).
     - **§3 Exact Monopole EWSR:** Exact cleared sum rule $m_N m_1(E0) = 2\hbar^2 A \langle r^2\rangle$ with strict linear growth in $A \langle r^2\rangle$ (`monopole_ewsr_strict_linear_growth`) and exact centroid-to-EWSR closure $m_N^2 m_1(E0) E_{\mathrm{GMR}}^2 = 2 A \hbar^4 K_A$ (`monopole_ewsr_and_centroid_closure_cleared`).
     - **§4 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`):** Non-class premise structures `GargColo2018GMRCompilationPremise`, `LiSnChainAsymmetryPremise`, and `ScalingModelSurfaceRatioPremise` wired into the unified capstone `giant_monopole_resonance_and_incompressibility_bridge`.

2. **Zero-Fit Softened QOU RMF Arms Crush Unsoftened Linear Walecka Control (`+75.66%` Failure):**
   - Across all 7 RCNP/TAMU landmarks ($^{90}\mathrm{Zr}$, $^{112,116,120,124}\mathrm{Sn}$, $^{144}\mathrm{Sm}$, $^{208}\mathrm{Pb}$) with zero-fit `#21923` $2\pi$-diffuseness matter radii:
     - **`wave5_unified_h0_invq0`** ($K_0 = 218.47\;\mathrm{MeV}$): median $|\mathrm{rel\ err}|$ = **`2.96%`** (exact Blaizot $K_{\mathrm{surf}} = -K_\infty$) / **`1.76%`** (SSM14 $K_{\mathrm{surf}} = -1.2 K_\infty$)!
     - **`wave5_unified_1over5_invq0`** ($K_0 = 227.02\;\mathrm{MeV}$): median **`4.39%`** (Blaizot) / **`2.39%`** (SSM14); $^{144}\mathrm{Sm}$ `+0.77%`, $^{90}\mathrm{Zr}$ `+1.90%`.
     - **`qou_hls_chiral_bb`** (`#21908`/`#21953`, $K_0 = 232.17\;\mathrm{MeV}$, $Q_0 = 420.99\;\mathrm{MeV}$): median **`4.97%`** (Blaizot) / **`1.80%`** (SSM14); $^{144}\mathrm{Sm}$ **`+0.73%`**, AND **`K_\tau = -566.91 MeV`** (**`-0.17σ`** vs Li et al. RCNP `-550 ± 100 MeV`!!).
     - **`qou_n44_thermal_gluing_bb`** (`#21908`/`#21953`, $K_0 = 247.05\;\mathrm{MeV}$, $Q_0 = 330.48\;\mathrm{MeV}$): hits doubly-magic $^{208}\mathrm{Pb}$ at **`13.998 MeV`** vs `13.96 ± 0.20 MeV` (**`+0.27%` / `+0.19σ`**!) AND **`K_\tau = -536.41 MeV`** (**`+0.14σ`** vs Li et al. RCNP `-550 ± 100 MeV`!!).
     - **`linear_walecka_qhd1_control`** ($K_0 = 573.09\;\mathrm{MeV}$): median **`+75.66%`** (`208Pb = 23.01 MeV` vs `13.96 MeV`) — decisively falsified by 7.7×–25.6× relative to QOU's softened RMF arms!

3. **Exact `^{112–124}Sn` Isotopic Asymmetry-Slope Isolation & Honest "Why is Tin so soft?" Audit (`fake_retirements = 0`):**
   - Computing the exact skewness $Q_0$ of QOU's `#21908` chiral Boguta–Bodmer arms resolves the bulk $K_\tau$ asymmetry slope directly inside Li et al.'s RCNP band (`-566.9 MeV` HLS `-0.17σ`, `-536.4 MeV` N44 `+0.14σ` vs `-550 ± 100 MeV`), whereas the Wave-5 unified arms sit higher at `-346.0 / -335.3 MeV` (`+2.0 / +2.1σ`).
   - Simultaneously, the famous open-shell superfluid **"Why is Tin so soft?"** offset (Garg & Colò 2018) is clearly visible and honestly preserved: `qou_n44_thermal_gluing_bb` nails doubly-magic $^{208}\mathrm{Pb}$ to `+0.27%` while overpredicting open-shell $^{112\text{–}124}\mathrm{Sn}$ by `+9.8%` (`~1.5 MeV`), and `qou_hls_chiral_bb` sits `+4.3%–5.7%` above Sn while `-5.3%` below $^{208}\mathrm{Pb}$ — reflecting microscopic neutron-pairing / phonon coupling in open-shell Sn isotopes (`fake_retirements = 0`).

4. **Dual-Engine + Exact SymPy Certification:**
   - All `5/5` exact SymPy symbolic Stage-`T2` checks pass identically (`0`), `max|flint.mid - mpmath| < 10^{-85}`, `max_rad_analytic = 4.37 × 10^{-109}`, `max_stage_t2_resid = 0`, `0` numerical quadrature calls, `0` raw JSON floats, `11/11` assertions passing (`allPassed = true`).

---

## 2. EOS Incompressibility Parameters (`selected = "none"`, `fitted_parameters = 0`)

| QOU Zero-Fit EOS Arm | $K_\infty$ (MeV) | $Q_0$ (MeV) | $L$ (MeV) | $K_{\mathrm{sym}}$ (MeV) | $K_\tau$ (MeV) | Pull vs Li RCNP (`-550 ± 100`) | Med $|\mathrm{err}|$ (`2π` Blaizot) | Med $|\mathrm{err}|$ (SSM14) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `wave5_unified_h0_invq0` | `218.47` | `427.19` | `54.67` | `+88.86` | `-346.05` | `+2.04σ` | **`2.96%`** | **`1.76%`** |
| `wave5_unified_1over5_invq0` | `227.02` | `422.63` | `54.42` | `+92.52` | `-335.35` | `+2.15σ` | **`4.39%`** | **`2.39%`** |
| `qou_hls_chiral_bb` (`#21908`) | `232.17` | `420.99` | `72.49` | `-0.55` | **`-566.91`** | **`-0.17σ`** | **`4.97%`** | **`1.80%`** |
| `qou_n44_thermal_gluing_bb` (`#21908`) | `247.05` | `330.48` | `72.00` | `-8.11` | **`-536.41`** | **`+0.14σ`** | `9.76%` | `6.07%` |
| `linear_walecka_qhd1_control` | `573.09` | `2254.57` | `99.03` | `+94.50` | `-889.28` | `-3.39σ` | **`+75.66%`** | `+70.40%` |

---

## 3. Seven RCNP / TAMU Landmarks & Exact Monopole EWSR $m_1(E0)$

| Nuclide | $E_{\mathrm{GMR}}^{\mathrm{exp}}$ (MeV) | `wave5_1over5` (MeV / %) | `qou_hls_chiral_bb` (MeV / %) | `qou_n44_thermal_bb` (MeV / %) | Walecka Control (MeV / %) | $m_1(E0)$ ($\mathrm{MeV\,fm^4}$) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{90}\mathrm{Zr}$ | `17.81(30)` | `18.15` (`+1.90%`) | `18.23` (`+2.36%`) | `19.05` (`+6.97%`) | `30.29` (`+70.06%`) | `134,757` |
| $^{112}\mathrm{Sn}$ | `16.20(10)` | `16.91` (`+4.39%`) | `17.01` (`+4.97%`) | `17.80` (`+9.87%`) | `28.46` (`+75.66%`) | `191,834` |
| $^{116}\mathrm{Sn}$ | `15.80(10)` | `16.70` (`+5.71%`) | `16.69` (`+5.66%`) | `17.50` (`+10.73%`) | `28.03` (`+77.40%`) | `203,046` |
| $^{120}\mathrm{Sn}$ | `15.50(10)` | `16.47` (`+6.26%`) | `16.34` (`+5.44%`) | `17.16` (`+10.70%`) | `27.57` (`+77.88%`) | `214,509` |
| $^{124}\mathrm{Sn}$ | `15.30(10)` | `16.22` (`+6.02%`) | `15.96` (`+4.33%`) | `16.79` (`+9.76%`) | `27.09` (`+77.07%`) | `226,216` |
| $^{144}\mathrm{Sm}$ | `15.40(30)` | `15.52` (`+0.77%`) | **`15.51` (`+0.73%`)** | `16.29` (`+5.79%`) | `26.27` (`+70.59%`) | `288,365` |
| $^{208}\mathrm{Pb}$ | `13.96(20)` | `13.51` (`-3.19%`) | `13.21` (`-5.34%`) | **`14.00` (`+0.27%`)** | `23.01` (`+64.83%`) | `525,057` |

- Exact monopole EWSR $m_1(E0) = 2\hbar^2 A\langle r^2\rangle / m_N$ grows strictly monotonically from `134,757 MeV·fm⁴` ($^{90}\mathrm{Zr}$) to `525,057 MeV·fm⁴` ($^{208}\mathrm{Pb}$), closing `monopole_ewsr_and_centroid_closure_cleared` identically (`0` residual).
- Comparing $^{112}\mathrm{Sn}$ ($\delta^2 = 0.01148$) to $^{124}\mathrm{Sn}$ ($\delta^2 = 0.03746$) cancels $K_\infty$ identically in all 5 arms (`K_tau_Sn_isolated_check == K_tau` to `0` residual).

---

## 4. Verification Gates

- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `EXIT 0` (`11` theorems, `0` custom axioms, `0` global instances).
- **`lean-best-practices-lint --fail-on minor`:** `0` critical, `0` major, `0` minor.
- **Forbidden tokens (`Module`, `→ₗ[`, `[Field`, `saddle`, `sorry`, `axiom`, `push_neg`):** `0` hits.
- **`nonexact-compute-audit`:** `{}` (Python) & `{}` (Lean).
- **`probe-float64-guard --diff --strict` & `ruff check`:** clean (`0` violations).
- **Dual-engine + exact SymPy witness (`giant-monopole-resonance-and-incompressibility.witness.json`):** `0` quadrature calls, `5/5` SymPy exact symbolic checks, `11/11` assertions passing (`allPassed = true`), `0` raw JSON floats, `max|flint.mid - mpmath| < 1e-85`, `max_rad_analytic = 4.37e-109`, `max_stage_t2_resid = 0`, strict 2-step `commitSha == scriptCommitSha`.

---

## Literature

- **[blaizot1980]** J. P. Blaizot, *"Nuclear compressibilities,"* Physics Reports **64** (1980) 171–248.
- **[youngblood1999]** D. H. Youngblood, H. L. Clark, and Y.-W. Lui, *"Incompressibility of nuclear matter from the giant monopole resonance,"* Physical Review Letters **82** (1999) 691–694; D. H. Youngblood et al., Physical Review C **69** (2004) 034315 & 054312.
- **[li2007]** T. Li et al., *"Isotopic dependence of the giant monopole resonance in the even-A $^{112\text{–}124}\mathrm{Sn}$ isotopes and the asymmetry term in nuclear incompressibility,"* Physical Review Letters **99** (2007) 162503; Physical Review C **81** (2010) 034309.
- **[stone2014]** J. R. Stone, N. J. Stone, and S. A. Moszkowski, *"Incompressibility in finite nuclei and nuclear matter,"* Physical Review C **89** (2014) 044316.
- **[garg-colo2018]** U. Garg and G. Colò, *"The compression-mode giant resonances and nuclear incompressibility,"* Progress in Particle and Nuclear Physics **101** (2018) 55–95.
- **[qou-prior-art]** QOU corpus zero-fit nuclear collective-mode & EOS chain: `#21864` (FCC $2\pi$-diffuseness), `#21907` (GDR, TRK sum rule, & electric dipole polarizability), `#21908` (causal HLS/N44 chiral Boguta–Bodmer RMF EOS), `#21923` (33-nuclide zero-fit charge/matter radii), and `#21953` (unified nuclear symmetry energy $J, L, K_{\mathrm{sym}}, K_0$ & r-process waiting points).
