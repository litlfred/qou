# Hard-Root Attack #2 (`N47`): Two-Yukawa ($\sigma/\pi + \omega$) Equilibrium on the $D_3 \cong Q(A_3)$ FCC Lattice & Link to `#18975` RMF / `F20` 3N-MEC

**Date:** 2026-12-24  
**Branch:** `antigravity/attack-root-n47-two-yukawa-fcc-equilibrium-and-f20`  
**Anti-Fit Declaration:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`  
**Verdict:** **`N47_IRREDUCIBLE_ROOT_NARROWED_TO_4PCT_PHYSICAL_BRACKET`** (honest negative on non-circular derivation of the exact rational `3/2`; strong positive on physical scale emergence `[1.418, 1.559]` enclosing `3/2` and empirical saturation `[1.462, 1.501]` with FSU `+0.06%` from `3/2`)  
**Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/N47TwoYukawaFCCEquilibriumAttack.lean` (`14` declarations, pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0/0/0` lint, `0` half-power hits, `0` boundary hits)  
**High-Precision Producer & Witness:** `computations/standard_model/n47_two_yukawa_fcc_equilibrium_attack_probe.py` $\to$ `computations/standard_model/n47-two-yukawa-fcc-equilibrium-attack.witness.json` (`110/85-dps` `flint.arb`, `14/14` assertions PASS, `0` `float64`)

---

## 1. Executive Summary & Honest Structural Verdict

Following Wave-7's (`#18984`) proof of the **Single-Yukawa Golden-Ratio No-Go** ($u = 3 > \varphi \implies 1 + 3 - 9 = -5 < 0$, unstable maximum), Hard-Root Attack #2 directly tests whether QOU's own zero-fit two-Yukawa meson-exchange couplings (`#18928/#18975` Walecka QHD-I RMF $C_S^2 = 363.589, C_V^2 = 277.826$; `#18924` Cloudy Bag $g_A = 1.26562$; `#18931` `F20` $\delta G_{\mathrm{MEC}} = 0.1329$) on the $D_3 \cong Q(A_3)$ FCC lattice derive `N47`'s touching diameter $d = \tfrac{3}{2}\bar{\lambda}_\pi = 2.1207\;\mathrm{fm}$:

1. **Universal Two-Yukawa Stability & Monotonicity (Proved over `[CommRing R]` / `[IsStrictOrderedRing R]`):**
   For any two-Yukawa static potential $V(r) = C_\omega \frac{e^{-m_\omega r}}{r} - C_\sigma \frac{e^{-m_\sigma r}}{r}$ with $0 < m_\sigma < m_\omega$, at ANY stationary point $W(1 + y) = S(1 + x)$ ($x = m_\sigma r_* < y = m_\omega r_*$):
   $$(1 + y)\,r_*^3 V''(r_*) = S\,(y - x)\,(x y + x + y) > 0, \qquad (1 + y)\,r_* V(r_*) = -S\,(y - x) < 0.$$
   Every stationary point is **automatically strictly convex AND strictly bound** (directly overcoming Wave-7's $-5 < 0$ single-Yukawa obstruction), and the equilibrium radius $r_*$ is **unique and strictly increasing** in $C_\omega / C_\sigma$.
2. **Positive Physical Scale Emergence (`±4%` Bracket Strictly Enclosing `3/2`):**
   - **Zero-fit QOU RMF $\omega$ (`α_ω = 15.3625`) + Cloudy Bag $1S_0$ OPE $\pi$ (`f_πNN²/(4π) = 0.07301`, ratio `210.42`):**
     Unique stable bound minimum at $r_* = 2.0448\;\mathrm{fm}$, **$u_* = r_* / \bar{\lambda}_\pi = 1.4463$ (`-3.58%` from `3/2`)**!
   - **Cross-row `F20` MEC-dressed OPE (`1 + δG_MEC = 1.1329`):** shifts strictly inward to **$u_* = 1.4179$ (`-5.47%`)**.
   - **Sakurai KSRF VMD $\omega$ (`g_ω² = 9 g_ρ²`, `α_ω = 25.31`) + QOU OPE $\pi$:** lands at **$u_* = 1.5595$ (`+3.96%`)** — bracketing `N47 = 3/2` cleanly on **`[1.418, 1.559]`**!
   - **Empirical nuclear saturation density (`n_0 ∈ [0.148, 0.160] fm⁻³`):** maps on FCC ($n_{\mathrm{FCC}} = \sqrt{2}/d^3$, exact cleared law $729\,n_{\mathrm{FCC}}^2\bar{\lambda}_\pi^6 = 128$) to **`d/bar_lambda_pi ∈ [1.4624, 1.5009]`**, with Horowitz–Piekarewicz FSU (`0.148 fm⁻³`) hitting **`1.5009` (`+0.061%` from `3/2`)**!
3. **Honest Obstructions Preventing Retirement of `N47` (Why Exact `3/2` Remains an Irreducible Root):**
   - **Non-circularity barrier with `#18928/#18975`:** QOU's continuum RMF couplings $(C_S^2, C_V^2)$ were solved *at* `N47`'s $\rho_0^{\mathrm{FCC}} = 0.14827\;\mathrm{fm}^{-3}$, so invoking them cannot close `N47` without circularity.
   - **Static $\sigma+\omega$ vs relativistic saturation barrier:** Without Lorentz scalar suppression $\rho_S = (M^*/E_F^*)\rho_B < \rho_B$, the static 2-body $\sigma+\omega$ pair potential at $m_\sigma = 520\text{–}550\;\mathrm{MeV}$ sits at the short-range core–attraction well $r_* = 0.565\text{–}0.617\;\mathrm{fm}$ ($u_* = 0.400\text{–}0.436$, `-71%` below `3/2`).
   - **FCC Madelung vs Fermi-kinetic interplay:** Multi-shell FCC pion coherence (`m = 1..400`, exact theta-series shells `z_1..z_4 = [12, 6, 24, 12]`, `ω`-tail `< 8.7 × 10⁻⁷⁴`) contracts the static minimum to $1.094\,\bar{\lambda}_\pi$, while Fermi-gas kinetic repulsion expands it back to $1.316\,\bar{\lambda}_\pi$ (and $1.417\,\bar{\lambda}_\pi$, `-5.53%`, bound at `-4.62 MeV` for NN-shell $3\times$ OPE).
   - **Conclusion:** `N47` is **not retired** and `intro-named-choices.md` is not modified. Its order-unity scale is physically grounded to `±4%` by zero-fit $\omega\text{--}\pi$ equilibrium and empirical saturation, while the exact rational `3/2` remains an irreducible structural root tightly linked to `#18975` RMF and `F20` 3N-MEC.

---

## 2. Quantitative Attack Tables (`110/85-dps`, `selected = "none"`)

### 2.1 (a) 2-Body Two-Yukawa Pair Equilibria (Target `N47`: $u = 3/2 = 1.5000$)

| Arm | $\alpha_\omega$ | $\alpha_{\mathrm{attr}}$ | $m_{\mathrm{attr}}$ (MeV) | $r_*$ (fm) | $u_* = r_*/\bar{\lambda}_\pi$ | vs `3/2` | $V(r_*)$ (MeV) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| **`qou_rmf_omega_plus_1S0_OPE_pi`** | `15.3625` | `0.07301` | `139.57` | **`2.0448`** | **`1.4463`** | **`-3.58%`** | `-1.213` |
| `qou_rmf_omega_plus_F20_MEC_OPE_pi` | `15.3625` | `0.08271` | `139.57` | `2.0047` | **`1.4179`** | `-5.47%` | `-1.439` |
| `sakurai_ksrf_vmd_omega_plus_OPE_pi` | `25.3056` | `0.07301` | `139.57` | `2.2048` | **`1.5595`** | `+3.96%` | `-1.013` |
| `qou_rmf_omega_plus_walecka_sigma_520` | `15.3625` | `8.8748` | `520.00` | `0.6166` | `0.4361` | `-70.92%` | `-133.22` |
| `qou_rmf_omega_plus_walecka_sigma_550` | `15.3625` | `9.9284` | `550.00` | `0.5654` | `0.3999` | `-73.34%` | `-147.31` |

### 2.2 (b/c) Full Convergent FCC Madelung–Yukawa Lattice Sum & Fermi-Kinetic Balance

| Arm | Shells | $d_*$ (fm) | $u_* = d_*/\bar{\lambda}_\pi$ | $\rho = \sqrt{2}/d_*^3$ ($\mathrm{fm}^{-3}$) | $E(d_*)$ (MeV) |
| --- | --- | ---: | ---: | ---: | ---: |
| QOU $\omega + 1S_0$ OPE $\pi$ (FCC static) | `m = 1..400` | `1.5469` | `1.0941` | `0.3822` | `-31.96` |
| Sakurai KSRF $\omega + 1S_0$ OPE $\pi$ (FCC static) | `m = 1..400` | `1.756` | `1.242` | `0.261` | `-22.2` |
| QOU $\omega + 1S_0$ OPE $\pi$ (FCC + Fermi kinetic) | `m = 1..400` | `1.8603` | `1.3158` | `0.2197` | `+2.02` |
| **QOU $\omega + 3\times$ OPE $\pi$ (NN $z_1=12$ + Fermi kinetic)** | `m = 1` | **`2.0034`** | **`1.4170`** (`-5.53%`) | `0.1759` | **`-4.62`** |

### 2.3 (d) Empirical Nuclear Saturation Density $n_0 \to d_{\mathrm{FCC}} / \bar{\lambda}_\pi$

| Benchmark | $n_0$ ($\mathrm{fm}^{-3}$) | $d_{\mathrm{FCC}} = (\sqrt{2}/n_0)^{1/3}$ (fm) | $u = d_{\mathrm{FCC}} / \bar{\lambda}_\pi$ | vs `N47 = 3/2` |
| --- | ---: | ---: | ---: | ---: |
| **QOU `N47` exact ($d = \tfrac{3}{2}\bar{\lambda}_\pi$)** | **`0.14827`** | **`2.1207`** | **`1.50000`** | `0.00%` |
| Horowitz–Piekarewicz FSU RMF | `0.14800` | `2.1220` | **`1.50092`** | **`+0.061%`** |
| PREX-II / DD-ME2 RMF | `0.15200` | `2.1032` | `1.48764` | `-0.824%` |
| SLy4 / Skyrme empirical | `0.15500` | `2.0896` | `1.47798` | `-1.468%` |
| Bethe–Weizsäcker canonical | `0.16000` | `2.0676` | `1.46242` | `-2.505%` |

---

## 3. Stage-T2 Lean 4.24.0 Formalization (`N47TwoYukawaFCCEquilibriumAttack.lean`)

All **14 declarations** compile cleanly over pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms, `0/0/0` lint, `0` half-power hits, `0` boundary hits):
- `twoYukawaCurvatureNum`, `two_yukawa_curvature_identity`, `two_yukawa_equilibrium_strict_convexity`, `two_yukawa_binding_identity`, `two_yukawa_equilibrium_strictly_bound`, `single_yukawa_u3_no_go_contrast`.
- `two_yukawa_coupling_ratio_strict_growth` (uniqueness & strict monotonicity of $r_*$ in $C_\omega / C_\sigma$).
- `fcc_bcc_sc_packing_density_strict_hierarchy` ($n_{\mathrm{SC}} < n_{\mathrm{BCC}} < n_{\mathrm{FCC}}$ from $16 < 27 < 32$), `fcc_touching_diameter_n47_density_identity` ($729\,n_{\mathrm{FCC}}^2\bar{\lambda}_\pi^6 = 128$), `fcc_density_strict_decrease_in_diameter`, `fcc_first_four_shells_coordination_sum` ($12 + 6 + 24 + 12 = 54$).
- `n47_rmf_coupling_ratio_scaling`, `n47_f20_mec_shift_direction`, `n47_brackets_strictly_enclose_3_over_2`, `n47_two_yukawa_attack_nonvacuous_Z`.

---

## 4. Literature & Benchmark References

1. **Walecka**, *A Theory of Highly Condensed Matter*, Ann. Phys. **83**, 491 (1974); **Serot & Walecka**, Adv. Nucl. Phys. **16**, 1 (1986).
2. **Boguta & Bodmer**, *Relativistic Calculation of Nuclear Matter and the Nuclear Surface*, Nucl. Phys. A **292**, 413 (1977).
3. **Todd-Rutel & Piekarewicz** (FSUGold), Phys. Rev. Lett. **95**, 122501 (2005); **Chen & Piekarewicz** (FSU2R), Phys. Rev. C **90**, 044305 (2014) [$n_0 = 0.148\;\mathrm{fm}^{-3}$].
4. **Machleidt**, *The Meson Theory of Nuclear Forces and Nuclear Structure*, Adv. Nucl. Phys. **19**, 189 (1989) [Bonn OBEP $\pi, \sigma, \omega, \rho$].
5. **Sakurai**, *Theory of Strong Interactions*, Ann. Phys. **11**, 1 (1960); **Kawarabayashi & Suzuki**, Phys. Rev. Lett. **16**, 255 (1966); **Riazuddin & Fayyazuddin**, Phys. Rev. **147**, 1071 (1966) [KSRF relation].
6. **Chabanat et al. (SLy4)**, Nucl. Phys. A **635**, 231 (1998); **Lalazissis et al. (DD-ME2)**, Phys. Rev. C **71**, 024312 (2005).
7. **Conway & Sloane**, *Sphere Packings, Lattices and Groups*, 3rd ed., Springer (1999) [$D_3 \cong A_3$ FCC theta series $\frac{1}{2}(\theta_3^3 + \theta_4^3)$].
8. **PDG (Navas et al.)**, Phys. Rev. D **110**, 030001 (2024) [$m_\pi = 139.57039\;\mathrm{MeV}$, $m_\omega = 782.66\;\mathrm{MeV}$, $m_\rho = 775.26\;\mathrm{MeV}$].
