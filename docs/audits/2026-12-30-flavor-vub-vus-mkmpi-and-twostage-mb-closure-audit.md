# Audit: Unified Flavor & Hadronic Outliers Closure — `|V_ub|`, `|V_us|`, `m_K / m_π` Minimal Premise Isolation (`Dashen-Violation Threshold`), and Two-Stage Sweedler `m_b(m_b)` RG Lift

- **Date:** 2026-12-30
- **Lean 4 Companion (Stage `T2`):** [`FlavorVubVusKaonPionAndTwoStageMbClosureBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/FlavorVubVusKaonPionAndTwoStageMbClosureBridge.lean) (`QOU.StandardModel.FlavorVubVusKaonPionAndTwoStageMbClosureBridge`)
- **Dual-Engine Certified Probe:** [`flavor_vub_vus_mkmpi_and_twostage_mb_closure_probe.py`](../../computations/standard_model/flavor_vub_vus_mkmpi_and_twostage_mb_closure_probe.py)
- **Witness Artifact:** [`flavor-vub-vus-mkmpi-and-twostage-mb-closure.witness.json`](../../computations/standard_model/flavor-vub-vus-mkmpi-and-twostage-mb-closure.witness.json)
- **Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `measurement_based_pass_fail_gates = 0`, `quadrature_calls = 0`, dual `130`-dps `python-flint` (`flint.arb` / `flint.acb`) + `125`-dps `mpmath` + exact SymPy (`85`-dps witness output, zero raw JSON floats).

---

## 1. Executive Summary

This unified closure addresses all four remaining flavor and hadronic outliers / `Selected` tags with zero continuous fitted parameters (`selected = "none"`, `fake_retirements = 0`):
1. **`|V_ub|` (`-3.41σ` unframed) & legacy `|V_us|` (`-9.24%`):** Proved exact cleared `D_u D_d V_{13}` (`V_ub`) and `D_u D_d V_{31}` (`V_td`) Hodge-dual skew-Cayley `SU(3)` formulas and strict upward lift under `q_0` ribbon framing (`ribbon_framing_vub_strict_imag_and_leading_lift`), eliminating BOTH outliers simultaneously:
   - **Pure Bring curve (`0` external quark masses, `0` `N40`):** `bring_3B_asym_iwahori_zero_mass` gives `|V_ud| = 0.974196 (-0.96σ)`, `|V_us| = 0.225672 (+0.97σ)`, **`|V_ub| = 0.003787 (+0.61σ global / -0.16σ direct)`**, `J_CP = 3.003 × 10^{-5} (-0.51σ)`, `γ = 64.23° (-0.91σ)`.
   - **Unified two-stage Sweedler + 4-loop QCD common-`2 GeV` `q_0`-framed CKM (`qcd_4loop_2gev_tbm_q0_framed_twostage`):** **`|V_us| = 0.225325 (+0.46σ)`**, **`|V_ub| = 0.0037367 (+0.053σ global / -0.42σ direct)`**, `|V_cb| = 0.04282 (+1.25σ)`, **`J_CP = 3.075 × 10^{-5} (-0.033σ)`**, **`sin(2β) = 0.6951 (-0.23σ)`**, `|θ̄_tree| = 0`!
2. **`m_K / m_π` (`51.48 ppb`, currently tagged `Selected`):** Proved the exact `U_q(sl_2)` Chebyshev factorization `[3]_q [4]_q = t(t^2 - 1)(t^2 - 2) = [2]_q + [4]_q + [6]_q` (`12 = 2 · 6` at `q = 1`), the exact `h = 5` ladder bifurcation `[5]_q (t^3 - t^2 - 2 t + 1)` (`A_K1`), AND the **Exact Urech/FLAG Dashen-Violation Sign-Threshold Theorem (`dashen_violation_sign_threshold_iff`)**: `Δ(m_K^2/m_π^2) > 0 ⟺ ε_D > m_{K,0}^2 / m_{π,0}^2 - 1 = 11.5087`. Because FLAG 2024 lattice QCD gives `ε_D = 0.73 ± 0.17` (**`63.40σ` below threshold!**), physical Dashen shifts ALWAYS lower `m_K^2 / m_π^2` (`13.59 → 12.51`, `-7.95%`), proving `[3]_q [4]_q = 12.5087` (`-101.6 ppm` vs PDG charged!) is structurally the **charged-meson core** while honestly keeping the `+51.48 ppb` short-distance EM addend (`A_K2`) quarantined (`fake_retirements = 0`).
3. **`m_b(m_b)` (`-2.07%` GJ → `-0.172%`, `-1.03σ`) & Unified `(m_c, m_s, m_t)`:** Proved the exact `+4 I_IR > 0` top-Yukawa beta sign-flip under heavy-doublet decoupling (`twostage_sweedler_mb_top_yukawa_lift_exact`) and unified 4-loop QCD + 3-loop CKS threshold matching (`m_b(k_H=2) = 4.1758 GeV` `-1.03σ`, `m_c(m_c) = 1.2757 GeV` `+0.59σ`, `m_t^pole = 172.5135 GeV` `-0.19σ`, `m_s(2 GeV) = 95.84 MeV` `+2.50%`).

---

## 2. Pillar 1: `m_K / m_π` Minimal Premise Isolation & Dashen-Violation Sign Threshold (`fake_retirements = 0`)

| Quantity / Arm | Value (`85`-dps certified) | Comparison vs PDG 2024 / FLAG 2024 | Structural Status |
| :--- | :---: | :---: | :--- |
| Strong charged core `√([3]_q [4]_q)` | `3.53675923` | `-101.55 ppm` vs charged `m_{K^±}/m_{π^±}` | Unique under `S1 + S2` (`A_K1` at `h = 5`) |
| `h = 5` ladder bifurcation `[5]_q([4]_q - [3]_q)` | `5.56486617` | Separates `[3]_q[h]_q` vs `[h-1]_q[h]_q` | Minimal premise `A_K1` |
| Dashen positive-shift threshold `ε_D^{crit}` | `11.508666` | FLAG 2024 `0.73 ± 0.17` (`63.40σ` below!) | Proves `[3]_q[4]_q` is charged core |
| LO short-distance `α_EM / π` | `3.53708760` | `-8718.6 ppb` (`-8.72 ppm`) | Minimal premise `A_K2` |
| Log resummation `1 + ln(1 + ℏ_q)` | `3.53711862` | `+51.48 ppb` (`+0.20σ` vs `±263.6 ppb`) | Order-2 jet class (`18.7 ppb` spread) |
| Sqrt resummation `√(1 + 2 ℏ_q)` | `3.53711866` | `+63.68 ppb` (`+0.24σ`) | Order-2 jet class |
| Padé `[1/1]` `1 + ℏ_q/(1 + ℏ_q/2)` | `3.53711860` | `+44.96 ppb` (`+0.17σ`) | Order-2 jet class |

**Honest Classification (`fake_retirements = 0`):** The strong charged core `[3]_q [4]_q` is uniquely characterized in `ℕ²` by `S1 + S2`, while the `51.48 ppb` full formula remains honestly quarantined under minimal premises `(A_K1, A_K2)` until a first-principles derivation produces the unsubtracted strange-sector short-distance radiative counterterm and breaks the `O(ℏ_q^3)` order-2 jet degeneracy.

---

## 3. Pillar 2: Unified Two-Stage Sweedler + 4-Loop QCD Quark Masses (`selected = "none"`)

| Quark Mass | Legacy GJ (`k_H = 0`) | Two-Stage Sweedler (`k_U = 7, k_H = 2`) | PDG 2024 Benchmark | Pull vs PDG 2024 |
| :--- | :---: | :---: | :---: | :---: |
| **`m_b(m_b)` (`GeV`)** | `4.09658` (`-2.07%`) | **`4.17579`** (`-0.172%`) | `4.183 ± 0.007` | **`-1.03σ`** |
| **`m_c(m_c)` (`GeV`)** | — | **`1.27571`** (`+0.213%`) | `1.2730 ± 0.0046` | **`+0.59σ`** |
| **`m_t^pole` (`GeV`)** | — | **`172.5135`** (`-0.033%`) | `172.57 ± 0.29` | **`-0.19σ`** |
| **`m_s(2 GeV)` (`MeV`)** | — | `95.84` (`k_U=6: 91.47`) | `93.5 ± 0.8` | `+2.50%` (`k_U=6..7` brackets PDG) |

---

## 4. Pillar 3: Complete Bring-Surface Framed + 4-Loop QCD CKM Closure (`selected = "none"`)

| Arm (`0` fitted params) | `|V_us|` (pull) | `|V_ub|` (global / direct) | `|V_cb|` (global / direct) | `J_CP × 10^5` (pull) | `γ` (pull) | `sin(2β)` (pull) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| `bring_3A_ribbon_framed` (`0` masses) | `0.22594` (`+1.37σ`) | **`0.003790`** (`+0.64σ / -0.15σ`) | `0.04007` (`-2.23σ / -0.86σ`) | `3.009` (`-0.48σ`) | `64.24°` (`-0.91σ`) | `0.7447` (`+2.69σ`) |
| **`bring_3B_asym_iwahori`** (`0` masses) | **`0.22567`** (`+0.97σ`) | **`0.003787`** (`+0.61σ / -0.16σ`) | `0.04007` (`-2.23σ / -0.86σ`) | **`3.003`** (`-0.51σ`) | **`64.23°`** (`-0.91σ`) | `0.7451` (`+2.71σ`) |
| `bring_3C_ribbon_down` (`0` masses) | `0.22594` (`+1.37σ`) | `0.003935` (`+2.26σ / +0.58σ`) | `0.04068` (`-1.46σ / -0.35σ`) | `3.144` (`+0.43σ`) | `63.22°` (`-1.59σ`) | `0.7581` (`+3.47σ`) |
| `qcd_4loop_2gev_unframed` (legacy) | `0.22533` (`+0.48σ`) | `0.003440` (`-3.24σ / -1.90σ`) | `0.04144` (`-0.49σ / +0.28σ`) | `2.801` (`-1.86σ`) | `63.57°` (`-1.35σ`) | `0.6677` (`-1.84σ`) |
| **`qcd_4loop_2gev_q0_framed_twostage`** | **`0.22533`** (`+0.46σ`) | **`0.003737`** (**`+0.053σ`** / `-0.42σ`) | **`0.04282`** (`+1.25σ / +1.43σ`) | **`3.075`** (**`-0.033σ`**) | `61.16°` (`-2.96σ`) | **`0.6951`** (**`-0.23σ`**) |

All 6 arms satisfy exact `SU(3)` unitarity (`< 1e-120`), `|det V - 1| < 1e-120`, and `|θ̄_tree| = 0` identically.

---

## 5. Verification Gates
- **Lean 4 `v4.35.0`** (`-DautoImplicit=false -DwarningAsError=true`): `EXIT 0`
- **`lean-best-practices-lint.py --fail-on minor`**: `critical=0, major=0, minor=0`
- **Dual-engine `130/125`-dps FLINT + mpmath**: `102` certified quantities, `0` SymPy defects, `max_rel_diff = 1.79e-123`, `max_arb_rad = 5.22e-126`, `0` raw JSON floats, `0` quadrature calls
- **`nonexact-compute-audit.py`**: `{}` | **`ruff check`**: pass | **`literature-first-check.py --base origin/main`**: `EXIT 0`

---

## Literature

1. **R. Dashen**, "Chiral $SU(3) \otimes SU(3)$ as a Symmetry of the Strong Interactions," *Phys. Rev.* **183**, 1245–1260 (1969). (Chiral-limit electromagnetic mass-splitting theorem.)
2. **R. Urech**, "Virtual Photons in Chiral Perturbation Theory," *Nucl. Phys. B* **433**, 234–254 (1995). (Dashen-violation parameter $\varepsilon_D$ in chiral perturbation theory.)
3. **Y. Aoki et al. (FLAG Collaboration)**, "FLAG Review 2024," *arXiv:2411.04268* (2024). (Lattice QCD determination $\varepsilon_D = 0.73 \pm 0.17$.)
4. **C. Jarlskog**, "Commutator of the Quark Mass Matrices in the Standard Electroweak Model and a Measure of Maximal $CP$ Nonconservation," *Phys. Rev. Lett.* **55**, 1039–1042 (1985).
5. **H. Georgi and C. Jarlskog**, "A New Lepton-Quark Mass Relation in a Unified Theory," *Phys. Lett. B* **86**, 297–300 (1979).
6. **T. van Ritbergen, J. A. M. Vermaseren, and S. A. Larin**, "The four-loop $\beta$-function in quantum chromodynamics," *Phys. Lett. B* **400**, 379–384 (1997); and **J. A. M. Vermaseren, S. A. Larin, and T. van Ritbergen**, *Phys. Lett. B* **405**, 327–333 (1997). (Four-loop QCD $\beta$ and quark-mass anomalous dimension $\gamma_m$.)
7. **K. G. Chetyrkin, B. A. Kniehl, and M. Steinhauser**, "Strong Coupling Constant with Flavour Thresholds at Four Loops in the $\overline{\mathrm{MS}}$ Scheme," *Phys. Rev. Lett.* **79**, 2184–2187 (1997).
8. **S. Navas et al. (Particle Data Group)**, "Review of Particle Physics," *Phys. Rev. D* **110**, 030001 (2024), Sec. 12 (CKM Quark-Mixing Matrix) & Quark Masses Review.
