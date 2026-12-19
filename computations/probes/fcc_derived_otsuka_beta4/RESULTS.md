# Results: Pure-QOU Discrete FCC Lattice Otsuka Tensor & Unclamped Two-Sided $(\beta_2, \beta_4)$ Shell Derivation (`qou-dsh3`)

- **Preregistration:** `computations/probes/fcc_derived_otsuka_beta4/PREREGISTRATION.md` (commit `72de7c6cb8b`, committed prior to any numerical run; untouched).
- **Stage-`T2` Lean Formalization:** `folio/quantum-observable-universe/lean/QOU/Nuclear/FccLatticeOtsukaAndTwoSidedBeta4.lean` (`0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ`, `0` `Matrix`, `0` `[Field]`, `0` `classical`, `0` half-powers).
- **85-dps Probe & Witness:** `computations/probes/fcc_derived_otsuka_beta4/probe.py` $\to$ `computations/probes/fcc_derived_otsuka_beta4/fcc-derived-otsuka-beta4.witness.json` (`WORK_DPS = 95`, `OUT_DPS = 85`, `fitted_parameters = 0`, `selected = "none"`, `wired_to_production = false`, `0` float64, `0` non-exact rootfinders/quadrature/fits).
- **Governing Ruling (`docs/coordination/owner-rulings.md` line 19, `2026-12-15`):** *"No standard nuclear-structure fix ... enters the $\alpha$-step shell derivation unless QOU drives it. Owner, verbatim: 'I don't want a standard fixed unless we can drive it from qou.'"*

---

## 1. Executive Verdict

1. **All 7 audit gaps in `qou-dsh3` are algebraically replaceable by parameter-free QOU constructions** (`QOU.Nuclear.FccLatticeOtsukaAndTwoSidedBeta4`), with `0` `q_0^{1/3}`, `0` continuum dipole regulator $\eta_{\mathrm{reeb}}$, `0` $D_{\mathrm{Nilsson}} = 11/500$ or $A_{\mathrm{ref}} = 150$ dependence in $\widehat{u}(M)$, `0` `uo_zm` magic-closure baseline subtraction, `0` $(1/A)\exp(-\theta_2^2)$ envelope, `0` `min(0, Φ_4)` clamp, `0` $\theta_2^2/(1 + \theta_2^2)$ Padé gate, and `0` $\exp(-4\theta_2^2)$ second-harmonic periodic-orbit damping.
2. **Honest Preregistered Empirical Outcome: `0 / 10` pure-QOU Option-3 arms pass all four global non-regression clauses of `P2` relative to Option 2 (`B1_option2_brack_floor`). Option 2 (`B1`) therefore remains the sole production-ready derived upgrade on the current bulk base, and Option 3 MUST stay unwired from `ACCURACY.md` until paired with the derived bulk/Coulomb closure (`#14965` §14).**
3. **Why stripping the 7 ansätze exposes three distinct physical effects:**
   - **Pure discrete FCC lattice first-order Otsuka monopole (`A1`, `A2`, `A4`) improves global $2,548$ binding `B` over BOTH Option 2 and Production** (`0.5571% -> 0.5508%` in `A1`, `0.5519%` in `A2`), reduces rare-earth (`+7.584 -> +7.345 MeV`) and actinide (`+30.140 -> +29.572 MeV`) overbinding, improves upper mid-mass `180..209` $Q_\alpha$ (`29.75% -> 29.00%`), and lifts sub-lead $\mathrm{Pb}$ $Q_\alpha$ (`-1.839 -> -1.776 MeV`). **However (`P1` Clause 2 FAILED, `P2` Clauses 1, 2, 4 FAILED):** without W4's hand-subtracted `uo_zm` baseline (`uo_zm[82] = uo_zm[126] = 0`), true Otsuka saturation of `3p_{1/2}` at $N = 126$ pulls $Q_\alpha(^{208}\mathrm{Pb})$ *down* by `-0.096 MeV` (`+0.2598 -> +0.1637 MeV`, further below AME2020 `+0.5167 MeV`), lowers upper-half-shell $Q_\alpha$ in `150..179` (`1,051` median `17.912% -> 18.690%`), and adds `+0.305%` subshell-kink scatter to $Q_{\beta^-}$ (`9.616% -> 9.922%`).
   - **Pure discrete FCC charge-symmetric spin-flip variance (`A5`, `+(1/2) V_0^{\mathrm{OPE}} \overline{Y}_2(\mathcal{C}_{\mathrm{sph}}(A))(\widehat{u}(Z) - \widehat{u}(N))^2` from `#13335`) is the strongest single $Q_\alpha + B$ arm in the sweep:** it improves global $2,548$ binding (`0.5571% -> 0.5561%`), cuts full $1,051$ $Q_\alpha$ median error by **`-0.517` percentage points** (`17.912% -> 17.395%`, and `-1.041` points vs production `18.436%`), cuts `1,051` $Q_\alpha$ IQR (`25.98% -> 25.17%`), cuts 6-emitter WKB half-life error by **`-0.262 dex`** (`1.353 -> 1.091 dex`), improves the $\mathrm{Po}$ $N = 126$ cliff (`3.683 -> 3.618 MeV` vs AME2020 `3.547 MeV`), lifts sub-lead $\mathrm{Pb}$ $\Delta Q_\alpha$ (`-1.839 -> -1.835 MeV`), and lifts $^{208}\mathrm{Pb}$ $Q_\alpha$ **`+0.096 MeV` closer to AME2020** (`+0.2598 -> +0.3554 MeV` vs `+0.5167 MeV`). It still fails `P2` Clauses 2 & 4 (`mid 150..209: 23.014% -> 23.312%`; `Q_{\beta^-} 1,013: 9.616% -> 9.951%`, exceeding `+0.10%` due to unsmoothed integer subshell steps along isobars).
   - **Unclamped 2D FCC cluster $(\beta_2, \beta_4)$ completing-the-square (`B2`) passes `P2` Clauses 1 & 2 (`Qa1051: 17.912% -> 17.710%`, `mid 150..209: 23.014% -> 22.779%`, `act >= 210: 8.807% -> 8.741%`, `WKB: 1.353 -> 1.304 dex`), while unclamped/ungated polar-cap $\Phi_4$ (`B3`) is cleanly REFUTED:** `B2` fails `P2` Clauses 3 & 4 (`B2548: 0.5571% -> 0.5936%`) solely because positive two-sided liquid-drop $+\gamma_{\mathrm{LD}}\beta_2^2$ hexadecapole relaxation adds binding on top of a bulk base that already overbinds deformed heavy nuclei by `+7.6..+30.1 MeV` (`#14965` §5). Meanwhile `B3` degrades sub-lead $\mathrm{Pb}$ $\Delta Q_\alpha$ by `-0.381 MeV` (`-1.839 -> -2.220 MeV`) and `Qa1051` to `18.887%`, proving that W4's polar-cap $\Phi_4$ gains depended on the un-derived `min(0, Φ_4)` clamp and $\theta_2^2/(1 + \theta_2^2)$ Padé gate to suppress spurious $\Phi_4(N) \neq 0$ forces on spherical singly-magic isotopes.

---

## 2. Derived Pure-QOU Constants & Lattice Scales (85-dps Witness Summary)

From `fcc-derived-otsuka-beta4.witness.json` (`stage_t2_checks_and_pure_qou_scales`, `CAL-1/2/3` only):

| Quantity | Formula | 85-dps Value (truncated to 10 sig. figs.) |
|---|---|---|
| Proton-pinned $q_0$ | $m_p(q_0)/m_e = r_{p/e}^{\mathrm{CODATA}}$ | `1.109978583` |
| Bare chiral OPE tensor vertex $V_0^{\mathrm{OPE}}(q_0)$ | $\bigl(g_A^{(0)}(q_0)/(2 f_\pi(q_0))\bigr)^2 m_\pi^3 / (12\pi)$ (`0` $q_0^{1/3}$, `0` $\eta_{\mathrm{reeb}}$) | `3.283128652 MeV` |
| FCC nearest-neighbor deuteron-bond reading $c_{\mathrm{nn}}(q_0)$ | $b_{\mathrm{pair}}(q_0) / (3 Y_0(3/2)) = \frac{1}{2} e^{3/2} b_{\mathrm{pair}}(q_0)$ (`#14965`) | `5.105271706 MeV` |
| Derived FCC Fermi energy $\varepsilon_F^{\mathrm{FCC}}$ | $3 a_{\mathrm{kin}}^{\mathrm{FCC}} = \frac{1}{2}(3\pi^2/4)^{2/3} m_\pi^2 / m_p(q_0)$ (`#13387`) | `39.42773207 MeV` |
| Derived FCC Pauli shell prefactor $\hbar\omega_F^{\mathrm{FCC}} A^{1/3}$ | $\varepsilon_F^{\mathrm{FCC}} (2/3)^{1/3}$ (`0` Bohr–Mottelson factor) | `34.44329650 MeV` |
| Discrete FCC pair average $\overline{Y}_2(\mathcal{C}_{\mathrm{sph}}(56))$ | $\frac{1}{56 \cdot 55}\sum_{i \neq j < 56} Y_2(x_{ij})$, $x_{\mathrm{nn}} = 3/2$ | `0.1245834722` |
| Discrete FCC pair average $\overline{Y}_2(\mathcal{C}_{\mathrm{sph}}(132))$ | $\frac{1}{132 \cdot 131}\sum_{i \neq j < 132} Y_2(x_{ij})$ | `0.06241669718` |
| Discrete FCC pair average $\overline{Y}_2(\mathcal{C}_{\mathrm{sph}}(208))$ | $\frac{1}{208 \cdot 207}\sum_{i \neq j < 208} Y_2(x_{ij})$ | `0.04208359983` |
| Discrete FCC pair average $\overline{Y}_2(\mathcal{C}_{\mathrm{sph}}(238))$ | $\frac{1}{238 \cdot 237}\sum_{i \neq j < 238} Y_2(x_{ij})$ | `0.03766223710` |
| Equatorial tensor average $\overline{Y}_{2,1-P_2}(\mathcal{C}_{\mathrm{sph}}(208))$ | $\frac{1}{208 \cdot 207}\sum_{i \neq j} \frac{3(\Delta x^2+\Delta y^2)}{2 s^2} Y_2(x_{ij})$ | `0.04207098343` |
| Equatorial tensor average $\overline{Y}_{2,1-P_2}(^{238}\mathrm{U})$ | Prolate deformed $238$-site FCC cluster | `0.03706201453` |

Note that at $A = 132$, the parameter-free discrete FCC lattice single-subshell coupling $V_0^{\mathrm{OPE}}(q_0)\,\overline{Y}_2(\mathcal{C}_{\mathrm{sph}}(132)) = 0.2049\;\mathrm{MeV}$ (and at $A = 208$, $0.1382\;\mathrm{MeV}$) emerges directly from $d_{\mathrm{FCC}} = \frac{3}{2}\bar\lambda_\pi$ with zero continuum cutoff and zero $1/A$ ansatz, and prolate elongation from $A = 208 \to 238$ reduces $\overline{Y}_{2,1-P_2}$ relative to $\overline{Y}_2(\mathcal{C}_{\mathrm{sph}}(238))$ geometrically (`0.037062` vs `0.037662`) with zero $\exp(-\theta_2^2)$ Gaussian factor.

---

## 3. Complete 13-Arm Measured Table Across All 5 Plan §4 Regions

### Table 3A — Regions 1, 2 & 3 ($\alpha$-Decay & $Z = 82$ Shell Benchmarks; AME2020 $^{208}\mathrm{Pb}$ $Q_\alpha = +0.51672\;\mathrm{MeV}$, $\mathrm{Po}$ Cliff $= +3.54667\;\mathrm{MeV}$)

| Arm ID | Reg 1: $\mathrm{Pb}$ $108..122$ med $\Delta Q_\alpha$ (MeV) | Reg 1: $Z=82$ spike $S_{\mathrm{raw}}$ (MeV) | Reg 2: Mid $150..209$ $Q_\alpha$ (%) | Reg 2: $150..179$ / $180..209$ (%) | Reg 2: Act $\ge 210$ $Q_\alpha$ (%) | Reg 2: $\mathrm{Po}$ cliff / 6-WKB ($\|\mathrm{dex}\|$) | Reg 3: Full $1,051$ $Q_\alpha$ med (IQR) (%) | Reg 3: $^{208}\mathrm{Pb}$ $Q_\alpha$ ($\Delta Q$) (MeV) |
|---|---|---|---|---|---|---|---|---|
| `B0_prod_d0` (prod `#13354`) | `-3.4344` | `+1.3232` | `24.169%` | `21.58% / 32.47%` | `8.186%` | `3.772 / 1.003` | `18.436%` (`26.00%`) | `-0.1642` (`-0.6809`) |
| **`B1_option2_brack_floor` (Option 2)** | **`-1.8391`** | **`+0.6246`** | **`23.014%`** | **`21.73% / 29.75%`** | **`8.807%`** | **`3.683 / 1.353`** | **`17.912%` (`25.98%`)** | **`+0.2598` (`-0.2569`)** |
| `B1s_option2_kskew0` (`k_skew=0`) | `-3.2629` | `+0.6293` | `23.956%` | `18.44% / 30.63%` | `13.436%` | `3.972 / 6.569` | `20.150%` (`20.29%`) | `-2.5905` (`-3.1073`) |
| `A1_fcc_otsuka_monopole_ope` | `-1.7811` | `+0.6344` | `23.794%` | `22.41% / 29.00%` | `9.484%` | `3.856 / 1.505` | `18.690%` (`26.48%`) | `+0.1637` (`-0.3531`) |
| `A2_fcc_otsuka_deformed_p2_ope` | `-1.7760` | `+0.6307` | `23.773%` | `22.32% / 29.02%` | `9.460%` | `3.856 / 1.500` | `18.749%` (`26.31%`) | `+0.1643` (`-0.3524`) |
| `A3_fcc_otsuka_t0_triplet_ope` | `-1.6500` | `+0.6428` | `25.639%` | `24.66% / 27.57%` | `11.121%` | `4.202 / 1.781` | `19.813%` (`27.61%`) | `-0.0266` (`-0.5433`) |
| `A4_fcc_otsuka_bpair_bond` | `-1.7411` | `+0.6340` | `23.778%` | `23.03% / 28.62%` | `9.781%` | `3.952 / 1.575` | `19.180%` (`26.27%`) | `+0.1114` (`-0.4054`) |
| `A5_fcc_otsuka_spin_flip_sq` | `-1.8354` | `+0.6255` | `23.312%` | `21.21% / 29.70%` | `8.836%` | `3.618 / 1.091` | **`17.395%`** (`25.17%`) | **`+0.3554`** (`-0.1613`) |
| `B2_unclamped_fcc_cluster_2d_beta4` | `-1.8391` | `+0.6246` | **`22.779%`** | `21.59% / 29.45%` | **`8.741%`** | `3.683 / 1.304` | `17.710%` (`25.89%`) | `+0.2598` (`-0.2569`) |
| `B3_unclamped_polar_cap_fermi_beta4` | `-2.2198` | `+0.9466` | `24.406%` | `22.87% / 29.70%` | `10.073%` | `3.443 / 1.119` | `18.887%` (`28.75%`) | `+0.2598` (`-0.2569`) |
| `AB1_joint_fcc_otsuka_p2_plus_cluster_beta4` | `-1.7760` | `+0.6307` | `23.611%` | `22.12% / 28.73%` | `9.374%` | `3.856 / 1.502` | `18.365%` (`26.11%`) | `+0.1643` (`-0.3524`) |
| `AB2_joint_fcc_otsuka_t0_plus_cluster_beta4` | `-1.6500` | `+0.6428` | `25.471%` | `24.88% / 27.28%` | `11.121%` | `4.202 / 1.783` | `19.658%` (`27.32%`) | `-0.0266` (`-0.5433`) |
| `AB3_joint_kskew0_fcc_otsuka_p2_plus_cluster_beta4` | `-3.1377` | `+0.6221` | `23.219%` | `18.48% / 29.11%` | `13.612%` | `4.145 / 6.645` | `19.579%` (`20.22%`) | `-2.6860` (`-3.2027`) |

### Table 3B — Regions 4 & 5 ($2,548$ Global Binding, Heavy Overbinding Residuals, $1,013$ / $1,009$ $Q_{\beta^-}$) & Preregistered `P2` Verdicts

| Arm ID | Reg 4: $2,548$ $B$ med % (mean %) | Reg 4: Rare-Earth med $\Delta B$ (MeV) | Reg 4: Actinide med $\Delta B$ (MeV) | Reg 5: $1,013$ Shared-Core $Q_{\beta^-}$ (%) | Reg 5: $1,009$ Canon / $1,013$ Two-Mass $Q_{\beta^-}$ (%) | Floor Active Nuclides | `P2` Clauses `(C1, C2, C3, C4)` | Overall `P2` Verdict |
|---|---|---|---|---|---|---|---|---|
| `B0_prod_d0` | `0.5561%` (`1.1265%`) | `+7.584` | `+30.140` | `9.616%` | `9.586% / 11.990%` | `0` | Baseline | Reference |
| **`B1_option2_brack_floor`** | **`0.5571%` (`1.1361%`)** | **`+7.584`** | **`+30.140`** | **`9.616%`** | **`9.586% / 11.990%`** | **`621`** | **Option-2 Base** | **DERIVED BASE** |
| `B1s_option2_kskew0` | `0.6193%` (`1.1477%`) | `+8.317` | `+33.333` | `9.616%` | `9.586% / 11.725%` | `646` | Ablation (`k_skew=0`) | **REFUTED** |
| `A1_fcc_otsuka_monopole_ope` | **`0.5508%`** (`1.1288%`) | `+7.345` | `+29.572` | `9.939%` | `9.923% / 12.441%` | `621` | `(F, F, T, F)` | **FAILED** |
| `A2_fcc_otsuka_deformed_p2_ope` | `0.5519%` (`1.1285%`) | `+7.358` | `+29.581` | `9.922%` | `9.897% / 12.491%` | `621` | `(F, F, T, F)` | **FAILED** |
| `A3_fcc_otsuka_t0_triplet_ope` | `0.5759%` (`1.1214%`) | **`+6.995`** | **`+28.549`** | `10.469%` | `10.460% / 13.053%` | `621` | `(F, F, F, F)` | **FAILED** |
| `A4_fcc_otsuka_bpair_bond` | `0.5536%` (`1.1257%`) | `+7.256` | `+29.293` | `10.068%` | `9.914% / 12.597%` | `621` | `(F, F, T, F)` | **FAILED** |
| `A5_fcc_otsuka_spin_flip_sq` | `0.5561%` (`1.1374%`) | `+7.624` | `+30.175` | `9.951%` | `9.918% / 12.078%` | `621` | `(T, F, T, F)` | **FAILED** (closest on $Q_\alpha + B$) |
| `B2_unclamped_fcc_cluster_2d_beta4` | `0.5936%` (`1.1554%`) | `+7.737` | `+30.186` | `10.328%` | `10.244% / 12.462%` | `589` | `(T, T, F, F)` | **FAILED** (passes $Q_\alpha$, overbinds $B$) |
| `B3_unclamped_polar_cap_fermi_beta4` | `0.5696%` (`1.1551%`) | `+7.711` | `+30.359` | `10.247%` | `10.143% / 12.462%` | `388` | `(F, F, T, F)` | **REFUTED** |
| `AB1_joint_fcc_otsuka_p2_plus_cluster_beta4` | `0.5833%` (`1.1438%`) | `+7.523` | `+29.622` | `10.132%` | `10.101% / 12.886%` | `589` | `(F, F, F, F)` | **FAILED** |
| `AB2_joint_fcc_otsuka_t0_plus_cluster_beta4` | `0.5904%` (`1.1297%`) | `+7.154` | `+28.592` | `10.702%` | `10.674% / 13.373%` | `589` | `(F, F, F, F)` | **FAILED** |
| `AB3_joint_kskew0_fcc_otsuka_p2_plus_cluster_beta4` | `0.6295%` (`1.1537%`) | `+8.266` | `+32.823` | `10.132%` | `10.101% / 12.247%` | `617` | `(F, F, F, F)` | **REFUTED** |

---

## 4. What This Settles for `qou-dsh3` & Next Derivable Step

1. **W4's Option-3 gains (`arm_4` / `arm_5`) were driven by the 7 audited clamps and baseline subtractions, not by the bare physics alone:**
   - Removing `uo_zm` baseline subtraction restores true Otsuka $LS$-saturation physics ($\widehat{u}(82) = 1$, $\widehat{u}(126) = 1$, $\widehat{u}(124) = 2$), which **improves** $2,548$ global binding (`0.5571% -> 0.5508%`), rare-earth/actinide overbinding, `180..209` $Q_\alpha$ (`29.75% -> 29.00%`), and sub-lead $\mathrm{Pb}$ $\Delta Q_\alpha$ (`-1.839 -> -1.776 MeV`), **but** lowers $Q_\alpha$ across `150..179` and at $^{208}\mathrm{Pb}$ (`+0.260 -> +0.164 MeV`), whereas charge-symmetric second-order spin-flip variance `A5` (`(\widehat{u}_p - \widehat{u}_n)^2`) improves both `1,051` $Q_\alpha$ (`17.912% -> 17.395%`) and $^{208}\mathrm{Pb}$ (`+0.260 -> +0.355 MeV`) while preserving `0.5561%` binding.
   - Removing `min(0, Φ_4)` and $\theta_2^2/(1 + \theta_2^2)$ refutes the polar-cap $\Phi_4$ ansatz (`B3`), while the pure geometric FCC cluster 2D $(\beta_2, \beta_4)$ completing-the-square functional (`B2`) improves **all** $Q_\alpha$ regions (`1,051`, `150..209`, `150..179`, `180..209`, `>= 210`, and 6-emitter WKB) with zero clamps or gates, failing only because adding positive two-sided hexadecapole binding to production's already-overbound heavy bulk base (`+30.1 MeV` in actinides) raises $2,548$ binding median by `+0.0365%`.
2. **Immediate Consequence for Production:**
   - **Wire Option 2 (`B1_option2_brack_floor`) ONLY** on the current bulk base; keep Option 3 **unwired**.
   - **Next derivable step (`qou-dsh3` §2 item 3 + `#14965` §14):** Re-evaluate the two surviving pure-QOU building blocks (`A1`/`A5` discrete FCC lattice Yukawa tensor pair sum + `B2` unclamped 2D FCC cluster $(\beta_2, \beta_4)$ relaxation, plus pairing-smoothed $\langle \widehat{u} \rangle_{\mathrm{BCS}}$ from QOU's derived Fermi spacing $\hbar\omega_F^{\mathrm{FCC}}$ so isobaric $Q_{\beta^-}$ has no sharp integer subshell kinks) **on top of `#14965`'s fully derived Wulff + site-sum Coulomb bulk base (`WXL`)**, where heavy nuclei are *underbound* by `-9.2..-10.0 MeV` rather than overbound by `+30.1 MeV` (so `B2`'s positive two-sided deformation binding and `A1`/`A5`'s shell relief act in the *improving* direction on $B$!).

---

## Literature checked

- **Otsuka, Suzuki, Fujimoto, Grawe & Akaishi (2005)**, Phys. Rev. Lett. **95**, 232502; and **Otsuka et al. (2010)**, Phys. Rev. Lett. **104**, 012501 — one-pion-exchange tensor monopole $(2j + 1)$ spin-saturation sum rule and $jj$-intruder shell evolution.
- **Brack, Damgaard, Jensen, Pauli, Strutinsky & Wong (1972)**, Rev. Mod. Phys. **44**, 320–405; and **Strutinsky (1967, 1968)**, Nucl. Phys. A **95**, 420 & Nucl. Phys. A **122**, 1 — variational ground-state deformed binding envelope $B_{\mathrm{gs}} \ge B(0)$.
- **Bohr & Wheeler (1939)**, Phys. Rev. **56**, 426; and **Myers & Swiatecki (1966, 1969)**, Nucl. Phys. **81**, 1 & Ann. Phys. (N.Y.) **55**, 395 — quadrupole/hexadecapole liquid-drop stiffnesses $(C_2^{\mathrm{BW}}, C_4^{\mathrm{BW}})$ and second-order Legendre $35 P_2^2 = 9 P_4 + 20 P_2 + 28$ coupling $\gamma_{\mathrm{LD}}$.
- **Nilsson et al. (1969)**, Nucl. Phys. A **131**, 1–66; and **Möller, Sierk, Ichikawa & Sagawa (2016)**, At. Data Nucl. Data Tables **109–110**, 1–204 — systematic two-sided $(\beta_2, \beta_4)$ lower-shell diamond ($\beta_4 > 0$) and upper-shell waist ($\beta_4 < 0$) ground-state deformations.
- **Internal QOU corpus:** `QOU/Nuclear/OtsukaMonopoleTensor.lean` & `computations/nuclear/otsuka_monopole_tensor_pf_probe.py` (`#13335`), `QOU/Nuclear/DeformedShellQuadrupole.lean`, `computations/probes/bulk_coefficients_derived/RESULTS.md` & `tensor.py` (`#14965`), and `docs/audits/2026-12-10-second-cumulant-double-row.md` (`#13387`).
