# Wave-17 Electroweak Audit: Atomic Parity Violation (`Q_W(^{133}Cs)`), Polarized Møller Scattering (`Q_W(e)`), & Full `sin²θ_W(Q)` Running (`Q = 0 → M_Z → 1 TeV`)

**Date:** 2026-12-24  
**Scope:** Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` formalization and 110/85-dps proton-pinned `python-flint` + `mpmath` + `SymPy` certification uniting QOU's zero-fit electroweak stack (`#18954` EWPO, `#18969` low-energy running, `#18936` nuclear neutron skins, `#19025` Z-pole `sin²θ_eff^ℓ`, `#19027` SMEFT UV decoupling) across atomic parity violation, polarized Møller scattering, and the complete running of $\sin^2\hat\theta_W(Q)$ from $Q = 0$ through $M_W, M_Z$ to $1\;\mathrm{TeV}$.  
**Companion artifacts:**
- Lean 4 module: `folio/quantum-observable-universe/lean/QOU/StandardModel/AtomicParityViolationMollerAndWeakRunningBridge.lean` (registered in `QOU.lean`; `0 sorry`, `0` custom axioms, `0 Matrix`, `0 [Field]`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, `0` `deriv`, `0` `s^2 = q`, `0` transcendental-boundary tokens)
- 110/85-dps certified producer: `computations/standard_model/apv_cesium_moller_and_weak_running_probe.py` (`with mp.workdps(110):` only, `probe-float64-guard --strict` CLEAN, zero `import math`, zero float64)
- 110/85-dps certified witness: `computations/standard_model/apv-cesium-moller-and-weak-running-bridge.witness.json` (`q0Anchor = "proton"`, `WORK_DPS = 110`, `OUT_DPS = 85`, `FLINT_DPS = 115`, `fitted_parameters = 0`, `selected = "none"`)

> **Register separation:** Per swarm coordination, this PR does not edit `folio/quantum-observable-universe/introduction/intro-named-choices.md` or any `*baseline*.json` file. All experimental measurements (Boulder $^{133}\mathrm{Cs}$ APV, SLAC E158, JLab Qweak, JLab PVDIS, LEP/SLD) are strictly isolated under `comparison_boundary_experimental` and never enter any assertion.

---

## 1. Proved Stage-T2 Algebraic Theorems

| Pillar | Proved Lean Theorems | Exact Mathematical Content |
|---|---|---|
| **Nuclear Weak Charges & Neutron Dominance** | `weak_charge_quark_sum_cleared`, `apv_isoscalar_linear_probe`, `apv_neutron_dominance_and_quarter_limit`, `apv_sensitivity_and_neutron_skin_shift` | Exact cleared quark-to-nucleus identity $-2[(2Z+N)(6 C_{1u}) + (Z+2N)(6 C_{1d})] = 6 \rho[Z(1 - 4s) - N]$; exact proton decoupling $Q_W(Z,N) = -\rho N$ at $4s = 1$; universal neutron dominance $Q_W(Z,N) \le -4\rho Z s < 0$ for every stable nucleus with $N \ge Z > 0$; exact isoscalar linear probe $Q_W(Z,Z) = -4\rho Z s$ (Mainz P2 $^{12}\mathrm{C}$); positive neutron-skin correction $0 < \Delta_{\mathrm{skin}} < -Q_W$ strictly reduces $|Q_W|$ without flipping sign. |
| **Møller $Q_W(e)$ & Near-$1/4$ Amplification** | `moller_qweak_exact_mirror_and_sign`, `moller_sensitivity_amplification_exact` | Exact proton–electron mirror $Q_W(p) + Q_W(e) = 0$; exact cleared logarithmic sensitivity $(1 - 4s)(\delta Q_W(e)\, s) = -(4s)(Q_W(e)\,\delta s)$; exact if-and-only-if amplification thresholds ($>12\times \iff 3 < 13s$, $>16\times \iff 4 < 17s$, $>20\times \iff 5 < 21s$, certified at QOU's `0.23851` MOLLER → `-20.76×` and `0.23845` E158 → `-20.64×`); strict monotonicity as $s \to \tfrac14^-$. |
| **$W$-Boson vs. Fermion Running Sign Reversal** | `weak_running_w_boson_vs_fermion_sign_reversal`, `erm_running_exact_monotonicity_below_mz` | Exact beta-coefficient sign reversal $b_2^{(W)} = -\tfrac{22}{3} < 0 < +4 = b_2^{(f)}$ (cleared: $-132 < 0 < 72$); below $M_W$, every active fermion set obeys `fermSlope12x < 0` (`3ℓ + 5q`: $-10(3 - 8s) < 0$), proving the monotonic low-energy upturn $\hat s^2(M_Z) < \hat s^2(Q) < \hat s^2(0) < \tfrac14$; above $M_W$, the $W$-boson loop $+132(1-s)$ flips the total SM slope to $66 s + 57 > 0$, proving the unique running minimum near $\mu \approx M_W$. |
| **Electroweak Boxes & SMEFT UV Bridge** | `marciano_sirlin_ww_box_proton_neutron_ratio`, `apv_smeft_custodial_uv_suppression_bridge` | Exact Fierz weight identity $4(2Z+N) - (Z+2N) = 7Z + 2N$ (`541` on $^{133}\mathrm{Cs}$, `826` on $^{208}\mathrm{Pb}$); in custodial SMEFT ($\Delta T = \Delta\rho = 0$), $|\Delta Q_W^{\mathrm{NP}}(Z, N)| \le 4 Z |\Delta s_{\mathrm{eff}}^2|$, suppressing QOU $M_{4C}$ UV shifts below $10^{-5}$ on $^{133}\mathrm{Cs}$ ($> 4 \times 10^4\times$ below Boulder APV uncertainty). |

---

## 2. Certified 110/85-dps Zero-Fit Predictions (`python-flint` + `mpmath` + `SymPy`)

All 6/6 assertions PASS (`max_mp_vs_flint_diff = 7.03e-110`, `max_flint_ball_radius = 1.17e-113`, proton-pinned $q_0$ agrees with `heavy-quark-unification-rg.witness.json` to `1.38e-85`).

### 2.1 Zero-Fit $\sin^2\hat\theta_W(Q)$ Running Curve ($Q = 0 \to M_W \to M_Z \to 1\;\mathrm{TeV}$)

| Benchmark Scale $Q$ | QOU Zero-Fit $\sin^2\hat\theta_W(Q)$ | Shift vs. $M_Z$ | Experimental Comparison Boundary (Post-hoc Only) | Pull ($\sigma$) |
|---|---:|---:|---|---:|
| **$Q = 0$ (static)** | `0.238646` (1L ERM) / `0.238657` (EFH-4L) | `+0.00740` (`+3.20%`) | PDG 2024 $\hat s^2(0) = 0.23863 \pm 0.00016$ | — |
| **$Q = 2.4\;\mathrm{MeV}$ ($^{133}\mathrm{Cs}$ APV)** | `0.238622` | `+0.00738` (`+3.19%`) | Boulder $^{133}\mathrm{Cs}$ APV (via $Q_W$ below) | — |
| **$Q = 75\;\mathrm{MeV}$ (JLab MOLLER)** | `0.238513` | `+0.00727` (`+3.14%`) | Projected JLab MOLLER ($\pm 0.00029$) | — |
| **$Q = 158\;\mathrm{MeV}$ (JLab Qweak)** | `0.238451` | `+0.00720` (`+3.12%`) | Qweak 2018: `0.2383 ± 0.0011` | `+0.14σ` |
| **$Q = 160\;\mathrm{MeV}$ (SLAC E158)** | `0.238449` | `+0.00720` (`+3.11%`) | SLAC E158: `0.2397 ± 0.0013` | `-0.96σ` |
| **$Q = 1.9\;\mathrm{GeV}$ (JLab PVDIS)** | `0.236631` | `+0.00538` (`+2.33%`) | JLab 6 GeV PVDIS: `0.2299 ± 0.0043` | `+1.57σ` |
| **$Q = M_W = 80.36\;\mathrm{GeV}$** | `0.231442` | `+0.00019` (`+0.08%`) | $W$-boson loop turnaround threshold | — |
| **$Q = M_Z = 91.19\;\mathrm{GeV}$** | `0.231247` ($\hat s^2$) / `0.231536` ($\sin^2\theta_{\mathrm{eff}}^\ell$, `#19025`) | `0.00000` (`0.00%`) | LEP/SLD $\sin^2\theta_{\mathrm{eff}}^\ell = 0.23153 \pm 0.00016$ | `+0.04σ` |
| **$Q = 1\;\mathrm{TeV}$ (UV $W$-loop active)** | `0.243285` | `+0.01204` (`+5.21%`) | Certifies exact $W$-boson slope sign reversal above $M_W$ | — |

### 2.2 Heavy-Atom & Electron Weak Charges (`selected = "none"`, 3 Transparent Arms)

| Target | Arm 1 (Tree + $\rho_{\mathrm{NC}}$ at QOU $\hat s^2(0)$) | Arm 2 (+ Exact 1L $WW + ZZ$ Boxes) | Arm 3 (+ $\gamma Z$ Box) | Arm 3 + `#18936` Neutron Skin | Experimental Boundary (Post-hoc Only) |
|---|---:|---:|---:|---:|---|
| **`^{133}Cs` ($Z=55, N=78$)** | `-75.550` | `-73.880` | **`-73.252`** | **`-73.071`** (`+0.181` skin) | Boulder/PDG 2024 `-72.82 ± 0.42` (`-0.60σ` w/ skin); DFG 2012 `-73.24 ± 0.43` (`-0.03σ` / `+0.39σ`) |
| **`^{208}Pb` ($Z=82, N=126$)** | `-122.353` | `-119.792` | **`-118.816`** | **`-118.180`** (`+0.636` skin) | PREX-2 / future Pb APV target |
| **`^{12}C` ($Z=6, N=6$, Mainz P2)** | `-5.731` | `-5.568` | **`-5.509`** | `-5.509` | Mainz P2 pure isoscalar target |
| **`^1H` ($Z=1, N=0$, Qweak)** | `+0.0454` | `+0.0654` | **`+0.0710`** | `+0.0710` | Qweak 2018 `+0.0719 ± 0.0045` (`-0.19σ`) |
| **`e^-` (JLab MOLLER, $75\;\mathrm{MeV}$)** | `-0.04598` | **`-0.04468`** (+CM96 box) | — | Amplification **`-20.76×`** | Projected MOLLER `±2.4%` (`±0.00029` on $\sin^2\theta_W$) |
| **`e^-` (SLAC E158, $160\;\mathrm{MeV}$)** | `-0.04623` | **`-0.04493`** (+CM96 box) | — | Amplification **`-20.64×`** | SLAC E158 `-0.0403 ± 0.0053` (`-0.87σ`) |

- **SMEFT UV Decoupling Check (`#19027`):** At QOU's lowest UV threshold $M_{4C} \approx 2.513 \times 10^6\;\mathrm{GeV}$ (custodial $\Delta T = 0$, $|\Delta S| \le 2.22 \times 10^{-6}$), $|\Delta Q_W^{\mathrm{NP}}(^{133}\mathrm{Cs})| \le 1.65 \times 10^{-6}$ ($> 2.5 \times 10^5\times$ below Boulder APV 1$\sigma$!).

---

## 3. Literature

1. **J. Erler and M. J. Ramsey-Musolf (2005).** "Weak mixing angle at low energies." *Phys. Rev. D* **72**, 073003 (`hep-ph/0409169`).
2. **J. Erler and R. Ferro-Hernández (2018).** "Weak Mixing Angle in the Thomson Limit." *JHEP* **03**, 196 (`arXiv:1712.09146`).
3. **W. J. Marciano and A. Sirlin (1983).** "On some general properties of the $O(\alpha)$ corrections to parity violation in atoms." *Phys. Rev. D* **27**, 552–556; **A. Czarnecki and W. J. Marciano (1996).** "Electroweak radiative corrections to polarized Møller scattering asymmetries." *Phys. Rev. D* **53**, 1066–1072.
4. **C. S. Wood et al. (Boulder Cs APV) (1997).** "Measurement of parity nonconservation and an anapole moment in cesium." *Science* **275**, 1759–1763; **V. A. Dzuba, J. C. Berengut, V. V. Flambaum, and B. Roberts (2012).** *Phys. Rev. Lett.* **109**, 203003 (`Q_W(^{133}Cs) = -72.58 ± 0.43` / revised `-73.24 ± 0.43`).
5. **P. L. Anthony et al. (SLAC E158) (2005).** "Precision measurement of the weak mixing angle in Møller scattering." *Phys. Rev. Lett.* **95**, 081601; **J. Benesch et al. (MOLLER Collaboration) (2014).** *arXiv:1411.4088*.
6. **D. Androić et al. (Qweak Collaboration) (2018).** *Nature* **557**, 207–211; **D. Wang et al. (JLab PVDIS) (2014).** *Nature* **506**, 67–70; **D. Becker et al. (Mainz P2) (2018).** *Eur. Phys. J. A* **54**, 208.
7. **S. J. Pollock, E. N. Fortson, and L. Wilets (1992).** *Phys. Rev. C* **46**, 2587; **C. J. Horowitz, S. J. Pollock, P. A. Souder, and R. Michaels (2001).** *Phys. Rev. C* **63**, 025501 (neutron-skin shift in APV).
8. **P. G. Blunden, W. Melnitchouk, and A. W. Thomas (2011).** *Phys. Rev. Lett.* **107**, 081801; **J. Erler and S. Su (2013).** *Prog. Part. Nucl. Phys.* **71**, 119–149; **S. Navas et al. (PDG 2024).** *Phys. Rev. D* **110**, 030001, Ch. 10.
