# Pure-QOU Discrete `q_0`-Ladder Vacuum Polarization (`qou-d0g7` Audit), Generic `SU(r_V) × SU(r_W)` Pullback, and Downstream Electroweak Precision Closure (`M_W`, `M_Z`, `hat_rho`, `Delta_r`, `rho_0`, `Gamma_Z`)

**Date:** 2026-12-30  
**Scope:** Pure Stage-`T2` (`[CommRing R]` / `[IsStrictOrderedRing S]`) Lean `v4.35.0` formalization + 115/85-dps dual-engine (`FLINT arb` + `mpmath` + `SymPy`) zero-fit audit (`selected = "none"`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` raw `float64`).  
**Artifacts:**
- Lean `v4.35.0` Stage-`T2` module: [`DiscreteVacuumPolarizationAndEwpoClosure.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/DiscreteVacuumPolarizationAndEwpoClosure.lean) (compiled locally with Lean `v4.35.0`: **0 errors, 0 warnings, 0 `sorry`**)
- Witness producer: [`discrete_vp_qou_d0g7_and_ewpo_closure_probe.py`](../../computations/standard_model/discrete_vp_qou_d0g7_and_ewpo_closure_probe.py)
- Witness JSON: [`discrete-vp-qou-d0g7-and-ewpo-closure.witness.json`](../../computations/standard_model/discrete-vp-qou-d0g7-and-ewpo-closure.witness.json) (`4/4` assertions passed, `max |FLINT - mpmath| = 6.14 × 10⁻¹⁰⁶`, Sirlin/custodial residuals `0e-104`)

---

## 1. Executive Summary

This audit couples two closely linked precision-charge questions while maintaining a strict separation between **Tier-1 unconditional QOU ring algebra** and **Tier-2 conditional continuum EFT bridges**:

1. **Generic `SU(r_V) × SU(r_W)` Pullback & Pure-QOU Discrete `q_0`-Ladder Attack on `qou-d0g7`:**
   - **Tier-1 Lean `v4.35.0`:** Proves for arbitrary fundamental-strand ranks `(r_V, r_W)` and generation count `N_gen`:
     - Anomaly-free per-generation charge-squared trace `12 r_V Σ_Q(r_V, r_W) = r_W (r_W - 1)[r_V²(r_W + 1) + 2 r_V(2 r_W - 1) + 3(r_W - 1)]`, pulling back for weak doublets (`r_W = 2`) to `2 r_V Σ_Q(r_V) = (r_V + 1)²` (`= 8/3` at SM `r_V = 3`) and active top-decoupled trace `4 r_V Σ_active = (2 N_gen - 1)(r_V + 1)²` (`= 80` at `(3,3)`, i.e. `20/3`).
     - Exact generic cancellation of the 1-loop on-shell-to-$\overline{\mathrm{MS}}$ fermion threshold constant `5(2 N_gen - 1)(r_V + 1)²/(36 r_V)` (`= 100/27` at SM) against `-5/6` inside on-shell fermion vacuum polarization (`generic_os_to_msbar_five_ninths_cancellation`).
     - **Generic `SU(2) × SU(r_V)` `Z`-Width Global Minimum = GUT Mixing Angle (`generic_su2_su_rV_z_width_gut_minimum`):** For EVERY `(r_V, N_gen)` with `2 N_gen - 1 > 0`, BOTH the complete-generation and top-decoupled active `Z`-width polynomials complete the square at the exact GUT angle `s_* = r_V / (2(r_V + 1))` (`= 3/8` at `r_V = 3`):
       $$W_{\mathrm{act,cleared}}(r_V, N_{\mathrm{gen}}, s) = (2 N_{\mathrm{gen}} - 1)\big(2(r_V + 1)s - r_V\big)^2 + r_V\big(2 N_{\mathrm{gen}}(r_V + 2) - r_V\big).$$
   - **Honest `qou-d0g7` Quantitative Verdict (`0` fake retirements):** Using ONLY QOU's discrete step `(2/(3π)) ln q_0 = 0.0221418`, pure 1-loop discrete `q_0`-ladder running captures **`88.2%–97.8%`** of the full `9.083` running drop (`137.036 → 127.953`), with leptons `99.78%` closed. However, at QOU's 3-strand Borromean valence mass `m_p/3 = 312.8 MeV` (+ `(1 + α_s/π)`), a residual deficit of **`+0.459` in `u_EM` (`+0.00331` in `Δα_had^{(5)}`, `68.0%` of `#21767`'s VMD `ρ/ω/φ` peak `0.004865`)** remains — and feeding that bare discrete `Δα_had^{(5)} = 0.024318` into `M_W` pushes `M_W` up by **`+62.7 MeV` to `80.4280 GeV` (`+4.42σ` too high!)**. Thus `qou-d0g7` CANNOT be fake-retired by bare partonic `q_0`-rung counting; closing it requires deriving the low-`Q²` `ρ`-channel spectral weight directly from QOU's Borromean/chiral action.

2. **Downstream Electroweak Precision Closure at `#21767` + `#21778` (`Bidoublet_100`) + `#21747` (`v_weak`):**
   - **Unified Custodial `hat_rho` Lock (`N12` + `Bidoublet_100`, ZERO imported `hat_rho`):**
     $$\hat\rho_{\mathrm{QOU}} = \frac{\cos^2\theta_W^{N12}}{1 - \hat{s}_Z^2(\text{Bidoublet\_100})} = 1.0102013 \quad (\mathbf{+0.13\sigma}\text{ vs PDG 2024 } 1.01019 \pm 0.00009).$$
   - **LEP-`M_Z`-anchored Full 1L Passarino–Veltman + 2L/3L QCD + vdBH 2L EW + CHJ Resummation (Arm E1):**
     - `M_W = 80.36525 GeV` (**`-0.30σ`** vs PDG 2024 `80.3692(133) GeV`, **`+0.33σ`** vs world ex-CDF `80.360(16) GeV`, **`-7.26σ`** vs CDF-II `80.4335(94) GeV`)
     - `M_W / M_Z = 0.881314`, `s_W²(OS) = 0.223286`, `Δr = 0.036254`, `ρ_0^{tree} = 1`
     - `sin²θ_eff^ℓ = 0.231606` (**`+0.47σ`** vs PDG `0.23153(16)`)
     - `Γ_Z (2L ρ_ℓ = 1.00501) = 2.49345 GeV` (**`-0.89σ`** vs PDG `2.4955(23) GeV`), `Γ_ℓℓ = 83.964 MeV` (`-0.25σ`), `Γ_inv = 500.15 MeV` (`+0.77σ`), `R_ℓ = 20.740` (`-1.08σ`), `R_b = 0.21659` (`+0.45σ`)
   - **Non-Circular Pure-QOU Closure (Arm E2, ZERO external `M_Z`!):**
     - `M_Z = 91.1623 GeV` (`-0.0282%` = `-282 ppm` vs LEP `91.1880 GeV`, **`5.1×` closer to LEP** than legacy two-stage `91.0565 GeV`), `M_W = 80.3328 GeV` (`-2.73σ` PDG24, `-1.70σ` ex-CDF), `Γ_Z = 2.49133 GeV` (`-1.81σ`).

---

## 2. Pillar 1 — Pure-QOU Discrete `q_0`-Ladder VP Scan (`qou-d0g7` Budget)

Reference target: `#21767` Arm B `α_MSbar⁻¹(M_Z) = 127.953317` (`+0.26σ` vs PDG `127.951(9)`), `Δα_had^{(5)} = 0.0276253` (of which low-`Q²` VMD `ρ/ω/φ` is `0.0048653`), total drop `Δu_tot = α(0)⁻¹ - α_MSbar⁻¹(M_Z) = 9.08268`. Discrete step: `(2/(3π)) ln q_0 = 0.022141789`.

| Discrete `q_0`-Ladder Arm (`selected = "none"`) | `u_MSbar(M_Z)` (cont rung) | `u_MSbar(M_Z)` (int rung) | Implied `Δα_had^{(5)}` | Share of `Δu_tot` | Residual `δu_EM` vs `#21767` | Residual `δΔα / Δα_VMD` |
|---|---:|---:|---:|---:|---:|---:|
| `D1`: IR = `m_p` (`938.3 MeV`), bare 1L | `129.0236` | `129.0004` | `0.019859` | `88.22%` | `+1.0703` | `1.596×` |
| `D2`: IR = `m_V = √(2/3) m_p` (`766.1 MeV`), bare 1L | `128.9375` | `128.9118` | `0.020487` | `89.16%` | `+0.9842` | `1.467×` |
| `D3`: IR = `m_p / 3` (`312.8 MeV`, Borromean valence), bare 1L | `128.5573` | `128.5576` | `0.023262` | `93.35%` | `+0.6040` | `0.897×` |
| `D4`: IR = `m_p / 3` + `(1 + α_s/π)` | `128.4127` | `128.4134` | `0.024318` | `94.94%` | `+0.4593` | `0.680×` |
| `D5`: IR = `2 m_π` (`u,d`), `m_K` (`s`) + `(1 + α_s/π)` | `128.4044` | `128.4057` | `0.024378` | `95.03%` | `+0.4511` | `0.668×` |
| `D6`: IR = `m_π` (`u,d`), `m_K` (`s`), bare 1L | `128.3042` | `128.2918` | `0.025109` | `96.14%` | `+0.3509` | `0.517×` |
| `D7`: IR = `m_π` (`u,d`), `m_K` (`s`) + `(1 + α_s/π)` | `128.1500` | `128.1377` | `0.026234` | `97.83%` | `+0.1967` | `0.286×` |

Strict monotonicity `D1 > D2 > D3 > D6` (`m_p > m_V > m_p/3 > m_π`) certifies Lean Theorem 3 (`discrete_q0_ladder_vp_monotonicity`).

---

## 3. Pillar 2 — Downstream Electroweak Precision Closure (`#21767` + `#21778` + `#21747`)

| Arm (`selected = "none"`) | `M_Z` (GeV) | `M_W` (GeV) | `σ` (`M_W` vs PDG24 / ex-CDF / CDF-II) | `Δr` | `Γ_Z` (GeV, `2L ρ_ℓ`) |
|---|---:|---:|---|---:|---:|
| **`E1`: LEP `M_Z` + PV–CHJ (`#21767` + `#21778`)** | `91.1880` | **`80.36525`** | **`-0.30σ` / `+0.33σ` / `-7.26σ`** | `0.036254` | **`2.49345` (`-0.89σ`)** |
| `E2`: Non-circular pure-QOU (NO external `M_Z`) | `91.16227` (`-0.0282%`) | `80.33284` | `-2.73σ` / `-1.70σ` / `-10.71σ` | `0.036287` | `2.49133` (`-1.81σ`) |
| `E3`: Analytical 1L Sirlin + 2L/3L QCD (LEP `M_Z`) | `91.1880` | `80.34666` | `-1.69σ` / `-0.83σ` / `-9.24σ` | `0.037356` | — |
| `E4`: Discrete `q_0` IR=`m_p/3` (`D4`, no VMD `ρ`) | `91.1880` | `80.42797` (`+62.7 MeV`) | **`+4.42σ`** / `+4.25σ` / `-0.59σ` | `0.032946` | — |
| `E5`: Radiative Sandwich (`QED < E1 < E4 < Tree`) | `91.1880` | `79.965 < 80.365 < 80.428 < 80.939` | Strict inequality verified (Lean Thm 7) | — | — |

---

## 4. Explicit Tier-1 vs Tier-2 Boundary & Conditional Inputs

- **Tier-1 Unconditional QOU Algebra (Lean `v4.35.0`, `0 sorry`):** Generic `SU(r_V) × SU(r_W)` charge-squared trace `T_Q(r_V, r_W)` & doublet pullback `2 r_V Σ_Q = (r_V + 1)²`, generic `(r_V, N_gen)` `OS → MSbar` `5/9` cancellation, generic `SU(2) × SU(r_V)` `Z`-width global minimum at `s_* = r_V/(2(r_V + 1))`, discrete `q_0`-ladder IR monotonicity, custodial `hat_rho` lock, Sirlin hadronic-VP monotonicity, and non-circular `(M_W, M_Z)` algebraic closure.
- **Tier-2 Conditional Continuum Bridges (Awaiting Pure-QOU Derivation Workitems):**
  1. **`qou-d0g7` (OPEN):** Low-`Q²` `ρ/ω/φ` VMD spectral weight (`Δα_vmd_light = 0.004865`, `δu_EM ≈ 0.67`) and SVZ quark–hadron duality in `#21767` Arm B.
  2. **Continuum EW Radiative Loops:** 1-loop Passarino–Veltman self-energies, 2L/3L QCD `Δρ` (Djouadi–Verzegnassi, Kniehl, CKS), vdBH 2L EW `Δρ`, CHJ resummation, and 2-loop `Z`-pole `ρ_ℓ = 1.00501` / `s_eff² - ŝ_Z² = +0.00029`.
  3. **Upstream `#21339`/`#21778` Continuum Scales:** `partner_45 v_R` (`10^{11.3881} GeV`) and Weinberg–Hall continuum finite $\overline{\mathrm{MS}}$ gauge constant used to obtain `Bidoublet_100` `(ŝ_Z², α_s)`.

---

## Literature

1. A. Sirlin, *Radiative corrections in the `SU(2)_L × U(1)` theory: A simple renormalization framework*, Phys. Rev. D **22**, 971–981 (1980).
2. M. Veltman, *Limit on mass differences in the Weinberg model*, Nucl. Phys. B **123**, 89–99 (1977).
3. G. Degrassi, S. Fanchiotti, and A. Sirlin, *Relations between the on-shell and $\overline{\mathrm{MS}}$ frameworks and the `m_W`–`m_Z` interdependence*, Nucl. Phys. B **351**, 49–69 (1991).
4. M. Consoli, W. Hollik, and F. Jegerlehner, *The effect of the top quark on the `M_W`–`M_Z` interdependence and possible decoupling of heavy fermions from low-energy physics*, Phys. Lett. B **227**, 167–170 (1989).
5. A. Djouadi and C. Verzegnassi, *Virtual very heavy top effects in LEP/SLC precision measurements*, Phys. Lett. B **195**, 265–271 (1987); B. A. Kniehl, Nucl. Phys. B **347**, 86–104 (1990); K. G. Chetyrkin, J. H. Kühn, and M. Steinhauser, Phys. Lett. B **351**, 331–338 (1995).
6. J. J. van der Bij and F. Hoogeveen, *Two-loop correction to weak-interaction parameters due to a heavy fermion doublet*, Nucl. Phys. B **283**, 477–492 (1987).
7. M. Steinhauser, *Leptonic contribution to the effective electromagnetic coupling constant up to three loops*, Phys. Lett. B **429**, 158–161 (1998).
8. S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024); T. Aaltonen et al. (CDF Collaboration), *High-precision measurement of the `W` boson mass with the CDF II detector*, Science **376**, 170–176 (2022).
9. QOU internal precedents: PR `#21747` (custodial `v_weak`), PR `#21767` (zero-fit running `α_MSbar⁻¹(M_Z) = 127.953317`), PR `#21778` (`SO(10)` `Bidoublet_100` simultaneous `(sin²θ_W, α_s)` closure), and `n12_electroweak_torus_link_and_mw_probe.py` (1-loop PV + CHJ framework).
