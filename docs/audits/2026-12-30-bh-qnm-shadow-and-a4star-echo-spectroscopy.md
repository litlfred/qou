# Black-Hole Ringdown Quasinormal Modes (`GW150914`), Kerr Shadow / Photon-Sphere Geometry (`EHT M87*` & `Sgr A*`), and Discrete $A_4^*$ Horizon Echo Spectroscopy Audit

**Date:** 2026-12-30
**Status:** Stage-`T2` Lean `v4.35.0` formalization + 115/85-dps dual-engine (`python-flint` + `mpmath` + `SymPy`) certified witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`).
**Honest `F26` Verdict:** **`F26` (`G_N / M_Pl`) remains OPEN** — strong-field Kerr photon-sphere shadows, `LIGO GW150914` ringdown QNMs, and discrete $A_4^*$ horizon spectroscopy test general-relativistic strong-field geometry and horizon-area quantization, but do not derive the dimensionless UV bridge $\bar M_{\mathrm{Pl}} / M_{\mathrm{GUT}}$ (per `#21859` and `#21872`).

---

## 1. Executive Summary & Architectural Separation

Building directly on `#21885` ($A_4^*$ horizon entropy & `GW150914` area theorem), `#21897` ($A_4^*$ fourth-order dispersion & `GW170817`), and `#21778` (Super-K-allowed `SO(10)` $M_{\mathrm{GUT}}$ scales and `q_0`), this audit formalizes and dual-engine certifies three strong-field black-hole spectroscopy regimes under a strict zero-fit contract (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`):

| Pillar | Stage-`T2` Algebraic Core (`[CommRing R]` / `[LinearOrder R]`) | Dual-Engine Zero-Fit Result (`115/85`-dps) | Descriptive Empirical Comparison (`comparison_boundary_experimental`) |
| --- | --- | --- | --- |
| **1. Kerr Shadow & Photon Sphere** | `b_c² = 27 M²`, `(D θ_sh)² = 108 M²`; Kerr cubic `r(r - 3M)² - 4Ma²`; extremal `(r - M)²(r - 4M)`; strict sign separation `r_+ ∈ (M, 3M)`, `r_- ∈ (3M, 4M)` | `M87*`: $d_{\mathrm{sh}} = 39.6881\,\mu\mathrm{as}$; `Sgr A*`: $d_{\mathrm{sh}} = 52.1046\,\mu\mathrm{as}$ (GRAVITY 2019); Kerr `χ=0.69`: $r_+ = 2.0319 M$, $r_- = 3.7159 M$, $W = 10.0593 M$ | `EHT M87*` 2019 `42 ± 3 μas` (`-0.77σ`); `EHT Sgr A*` 2022 `51.8 ± 2.3 μas` (`+0.13σ`) |
| **2. Ringdown QNMs** | Eikonal Lyapunov lock `λ_c = Ω_c`, `27 M² Ω_c² = 1`, `(2n + 1)ω_R = (2ℓ + 1)ω_I` (`ℓ=2, n=0 ⇒ ω_R = 5 ω_I`) | Schwarzschild eikonal `ω_R/ω_I = 5`; `GW150914` (`68.8 M_sun, χ=0.69`) BCW: $f_{220} = 249.268\,\mathrm{Hz}$, $\tau_{220} = 4.1439\,\mathrm{ms}$ (eikonal $2\Omega_+ \to 261.92\,\mathrm{Hz}$) | Exact Leaver `0.37367/0.08896 = 4.200`; `LIGO GW150914` `251 ± 8 Hz` (`-0.22σ`), `4.0 ± 0.3 ms` (`+0.48σ`) |
| **3. $A_4^*$ Bekenstein–Mukhanov & Echoes** | First-Law lock `32πGM ω_BM = 4α_S c³ ↔ 8πGM ω_BM = α_S c³`; `[2]_q > 2`, `[3]_q > 3` (`q ≠ 1`) ⇒ strict blueshift `ω_cl < ω_q`; `Δt(a_GUT) < Δt(ℓ_Pl)` & `Δt_Schw < Δt_Kerr` | QOU `[2]_{q_0}` blueshift **`+0.7839%`** (`12.953 → 13.054 Hz` Schw; `198.87 → 198.96 Hz` Kerr $m=2$); `[3]_{q_0}` **`+1.3165%`**; `GW150914` Kerr echo delay **`0.1490 s`** ($\ell_{\mathrm{Pl}}$) vs **`0.1373 s`** (`Bidoublet_100` $a_{\mathrm{GUT}}$) | Echoes unconfirmed in LVK O1–O3; `~11.8 ms` Planck-vs-GUT split is a falsifiable 3G detector target |

All mathematical assertions test only pure symbolic identities, dual-engine `FLINT 384-bit` vs `mpmath 115-dps` parity (`max_rel_diff = 6.450 × 10⁻¹¹⁴`), Kerr cubic root residuals (`max_res = 6.345 × 10⁻¹¹⁵`), and exact algebraic orderings.

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization

Module: `folio/quantum-observable-universe/lean/QOU/Gravity/BlackHoleQNMShadowAndA4StarEchoBridge.lean`, registered in `folio/quantum-observable-universe/lean/QOU.lean`.

All theorems are proved field-free over `[CommRing R]` or `[LinearOrder R] [IsStrictOrderedRing R]`, with zero global instances, compiled locally with `lean -DautoImplicit=false -DwarningAsError=true` (`EXIT 0`) and `lean-best-practices-lint --fail-on minor` (`0/0/0`).

### 2.1 Schwarzschild Photon Sphere & Eikonal QNM Lock (`Section 1`)
- **`schwarzschild_critical_impact_sq`:** From `(r_ph - 2M) b_c² = r_ph³` at `r_ph = 3M` (`M > 0`), `b_c² = 27 M²`.
- **`schwarzschild_eikonal_omega_lyapunov_lock`:** From `b_c² = 27 M²`, `Ω_c b_c = 1`, `λ_c² = Ω_c²` (`Ω_c, λ_c > 0`), `λ_c = Ω_c ∧ 27 M² Ω_c² = 1`.
- **`schwarzschild_eikonal_quality_ratio` & `schwarzschild_eikonal_l2_n0_ratio`:** Exact eikonal WKB ratio `(2n + 1) ω_R = (2ℓ + 1) ω_I`, specializing at `ℓ = 2, n = 0` to `ω_R = 5 ω_I`.
- **`schwarzschild_shadow_diameter_cleared`:** `(D θ_sh)² = 108 M²`.

### 2.2 Equatorial Kerr Photon-Sphere Cubic (`Section 2`)
For `kerrPhotonCubic M a r = r (r - 3M)² - 4 M a²`:
- **`kerrPhotonCubic_schwarzschild`:** Vanishes at `a = 0, r = 3M`.
- **`kerrPhotonCubic_extremal_factor` & `kerrPhotonCubic_extremal_roots`:** Exact extremal (`a = M`) factorization `(r - M)² (r - 4M)` locking `r_+ = M` and `r_- = 4M`.
- **`kerrPhotonCubic_subextremal_sign_separation`:** For every sub-extremal spinning black hole (`0 < a < M`), `kerrPhotonCubic M a M > 0`, `kerrPhotonCubic M a (3M) < 0`, `kerrPhotonCubic M a (4M) > 0`, isolating `r_+ ∈ (M, 3M)` and `r_- ∈ (3M, 4M)`.

### 2.3 Bekenstein–Mukhanov Spectroscopy & $A_4^*$ Echo Delay (`Section 3`)
- **`bekenstein_mukhanov_area_entropy_lock`:** Exact First-Law equivalence `32 π G M ω_BM = α_A c³ ↔ 8 π G M ω_BM = α_S c³` for `α_A = 4 α_S` (resolving area-step `4 ln d` vs entropy-step `ln d` cleanly).
- **`q_integer_two_strictly_gt_two` & `q_integer_three_strictly_gt_three`:** Pure `[LinearOrder R] [IsStrictOrderedRing R]` proof that `[2]_q > 2` and `[3]_q > 3` for all `0 < q ≠ 1`.
- **`bekenstein_mukhanov_q_blueshift`:** Strict blueshift `ω_cl < ω_q` of QOU `[2]_{q_0}` / `[3]_{q_0}` absorption lines over classical `2` / `3`.
- **`echo_delay_mono_in_log_ratio` & `kerr_echo_delay_spin_amplification`:** Shorter Planck cell spacing (`L_GUT < L_Pl`) produces a strictly longer echo delay `Δt(a_GUT) < Δt(ℓ_Pl)`, and Kerr spin (`0 < s_χ < 1`, `2 s_χ Δt_Kerr = (s_χ + 1) Δt_Schw`) strictly lengthens the echo delay `Δt_Schw < Δt_Kerr`.

---

## 3. Dual-Engine `115/85`-dps Quantitative Census (`selected = "none"`)

Certified witness: `computations/standard_model/bh-qnm-shadow-and-a4star-echo.witness.json` produced by `computations/standard_model/bh_qnm_shadow_and_a4star_echo_probe.py`.

- **Cross-Engine Parity (13 observables, FLINT 384-bit vs mpmath 115-dps):** $\max |\Delta_{\mathrm{rel}}| = 6.450 \times 10^{-114}$.
- **Kerr Equatorial Photon-Sphere & Shadow Width Census ($\max|\text{cubic residual}| = 6.345 \times 10^{-115}$):**

| Dimensionless Spin $\chi = a/M$ | Prograde $r_+^{\mathrm{ph}}/M$ | Retrograde $r_-^{\mathrm{ph}}/M$ | $b_+/M$ | $b_-/M$ | Equatorial Shadow Width $W/M$ |
| --- | --- | --- | --- | --- | --- |
| `0.00` (Schwarzschild) | `3.00000` | `3.00000` | `+5.19615` | `-5.19615` | `10.39230` ($2\sqrt{27}$) |
| `0.50` | `2.34730` | `3.53209` | `+4.09627` | `-6.13816` | `10.23442` |
| `0.69` (`GW150914`) | `2.03188` | `3.71589` | `+3.58632` | `-6.47299` | `10.05931` |
| `0.90` | `1.55785` | `3.91027` | `+2.84442` | `-6.83232` | `9.67674` |
| `1.00` (Extremal) | `1.00000` | `4.00000` | `+2.00000` | `-7.00000` | `9.00000` |

- **EHT Shadows (Schwarzschild $d_{\mathrm{sh}} = 2\sqrt{27}\,GM/(c^2 D)$):**
  - **`M87*`** ($M = 6.5 \times 10^9 M_\odot$, $D = 16.8\,\mathrm{Mpc}$): **`39.6881 μas`** (`-0.77σ` vs EHT 2019 `42 ± 3 μas`).
  - **`Sgr A*`** (GRAVITY 2019 $M = 4.154 \times 10^6 M_\odot$, $D = 8.178\,\mathrm{kpc}$): **`52.1046 μas`** (`+0.13σ` vs EHT 2022 `51.8 ± 2.3 μas`); EHT 2022 nominal ($4.0 \times 10^6 M_\odot$, $8.15\,\mathrm{kpc}$): **`50.3453 μas`**.
- **LIGO `GW150914` Ringdown QNMs ($\ell = 2, m = 2, n = 0$):**
  - At $(M_{\mathrm{det}} = 68.8\,M_\odot, \chi_f = 0.69)$: Berti–Cardoso–Will $M\omega_R = 0.530743$, $M\omega_I = 0.081777$, $Q_{220} = 3.24508$, **`f_220 = 249.268 Hz`** (`-0.22σ` vs `251 ± 8 Hz`), **`τ_220 = 4.1439 ms`** (`+0.48σ` vs `4.0 ± 0.3 ms`); eikonal prograde $2\Omega_+ \to 261.917\,\mathrm{Hz}$.
  - At $(M_{\mathrm{det}} = 67.6\,M_\odot, \chi_f = 0.67)$: **`f_220 = 249.838 Hz`**, **`τ_220 = 4.0348 ms`**.
- **Bekenstein–Mukhanov Spectroscopy Census (`GW150914` $M_{\mathrm{det}} = 68.8\,M_\odot$, $\chi_f = 0.69$, `q_0 = 1.10997858...`, `[2]_{q_0} = 2.01089687`, `[3]_{q_0} = 3.04370621`):**

| Area-Quantum Arm (`selected = "none"`) | $\alpha_A = 4 \ln d$ | Schw. $f_{\mathrm{BM}}$ (Hz) | Kerr $m=0$ (Hz) | Kerr $m=2$ (Hz) | Shift vs Classical |
| --- | --- | --- | --- | --- | --- |
| Classical `d = 2` (`4 ln 2`) | `2.77259` | `12.9529` | `10.8776` | `198.8707` | baseline |
| QOU `[2]_{q_0}` (`4 ln [2]_{q_0}`) | `2.79432` | `13.0545` | `10.9629` | `198.9560` | **`+0.7839%`** |
| Classical Hod `d = 3` (`4 ln 3`) | `4.39445` | `20.5299` | `17.2406` | `205.2337` | baseline |
| QOU `[3]_{q_0}` (`4 ln [3]_{q_0}`) | `4.45230` | `20.8002` | `17.4676` | `205.4607` | **`+1.3165%`** |

- **`GW150914` Horizon Echo Delay Census ($r_s = 203.184\,\mathrm{km}$, Kerr spin factor $\frac{1 + 1/\sqrt{1-\chi^2}}{2} = 1.19079$):**

| Membrane Spacing $\ell_{\mathrm{cell}}$ (`selected = "none"`) | $\ell_{\mathrm{cell}}$ (m) | Schw. Coord $\Delta t$ (s) | Kerr Coord $\Delta t$ (s) | Kerr Proper $\Delta t$ (s) | $\Delta t_{\mathrm{Kerr,coord}} / \tau_{220}$ |
| --- | --- | --- | --- | --- | --- |
| Planck $\ell_{\mathrm{Pl}}$ | $1.61626 \times 10^{-35}$ | `0.12516` | `0.14903` | `0.30031` | `35.96` |
| `#21778` `HiggsPair_010` GUT | $5.55082 \times 10^{-33}$ | `0.11724` | `0.13961` | `0.28146` | `33.69` |
| `#21778` `Bidoublet_100` GUT | $2.39205 \times 10^{-32}$ | `0.11526` | `0.13725` | `0.27674` | `33.12` |
| `#21778` `Doublet_110` GUT | $4.05504 \times 10^{-32}$ | `0.11455` | `0.13640` | `0.27504` | `32.92` |

---

## 4. Honest Open-Boundary Accounting

- **`fake_retirements = 0`:** `F26` (`G_N / M_Pl`) remains honestly OPEN. Strong-field EHT shadows and `LIGO GW150914` ringdown QNMs verify consistency with Kerr GR, while Bekenstein–Mukhanov quantum-group blueshifts (`+0.7839%` / `+1.3165%`) and `O(0.11–0.30 s)` near-horizon echo delays remain falsifiable targets for next-generation gravitational-wave observatories rather than confirmed detections.
- **Continuum-bridge caveat:** The Stage-`T2` Lean theorems certify cleared polynomial and order identities over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`. Mapping the discrete Reeb-clock / $A_4^*$ horizon microstates to near-horizon reflectivity remains an open Tier-2 dynamical calculation.

---

## Literature

1. **E. W. Leaver**, *"An analytic representation for the quasi-normal modes of Kerr black holes"*, *Proc. R. Soc. Lond. A* **402**, 285–298 (1985) — exact Schwarzschild fundamental QNM $M\omega_{220} = 0.37367 - 0.08896\,i$.
2. **J. M. Bardeen, W. H. Press, and S. A. Teukolsky**, *"Rotating Black Holes: Locally Nonrotating Frames, Energy Extraction, and Scalar Synchrotron Radiation"*, *The Astrophysical Journal* **178**, 347–370 (1972) — equatorial Kerr photon-sphere cubic $r(r - 3M)^2 - 4 M a^2 = 0$.
3. **J. M. Bardeen**, *"Timelike and Null Geodesics in the Kerr Metric"*, in *Black Holes (Les Houches)*, Gordon & Breach (1973) — exact Kerr shadow critical impact parameters $b_\pm$ and extremal width $9M$.
4. **E. Berti, V. Cardoso, and C. M. Will**, *"On gravitational-wave spectroscopy of massive black holes with the space interferometer LISA"*, *Physical Review D* **73**, 064030 (2006), gr-qc/0512160 — Table VIII Kerr $\ell=2, m=2, n=0$ QNM analytic fits.
5. **V. Cardoso, A. S. Miranda, E. Berti, H. Witek, and V. T. Zanchin**, *"Geodesic stability, Lyapunov exponents, and quasinormal modes"*, *Physical Review D* **79**, 064016 (2009), arXiv:0812.1806 — eikonal QNM / photon-sphere Lyapunov lock $\omega_R = (\ell + \tfrac{1}{2})\Omega_c$, $\omega_I = (n + \tfrac{1}{2})\lambda_c$.
6. **J. D. Bekenstein and V. F. Mukhanov**, *"Spectroscopy of the quantum black hole"*, *Physics Letters B* **360**, 7–12 (1995), gr-qc/9505012 — discrete horizon area spectrum $\Delta A = 4(\ln k)\ell_{\mathrm{Pl}}^2$ and fundamental absorption line.
7. **S. Hod**, *"Bohr's Correspondence Principle and the Area Spectrum of Quantum Black Holes"*, *Physical Review Letters* **81**, 4293–4296 (1998), gr-qc/9812002 — asymptotic QNM $\ln 3$ area quantum.
8. **V. Cardoso, E. Franzin, and P. Pani**, *"Is the Gravitational-Wave Ringdown a Probe of the Event Horizon?"*, *Physical Review Letters* **116**, 171101 (2016), arXiv:1602.07309 — post-merger gravitational-wave echo delay $\Delta t_{\mathrm{echo}} \sim 4M \ln(r_s / \ell_{\mathrm{cell}})$.
9. **LIGO Scientific Collaboration and Virgo Collaboration**, *"Observation of Gravitational Waves from a Binary Black Hole Merger"* (`GW150914`), *Physical Review Letters* **116**, 061102 (2016), arXiv:1602.03837; *"Tests of General Relativity with GW150914"*, *PRL* **116**, 221101 (2016) — ringdown $f_{220} = 251 \pm 8\,\mathrm{Hz}$, $\tau_{220} = 4.0 \pm 0.3\,\mathrm{ms}$.
10. **Event Horizon Telescope Collaboration**, *"First M87 Event Horizon Telescope Results. I & VI"*, *ApJL* **875**, L1 & L6 (2019) — $d_{\mathrm{sh}}(\mathrm{M87^*}) = 42 \pm 3\,\mu\mathrm{as}$.
11. **Event Horizon Telescope Collaboration**, *"First Sagittarius A* Event Horizon Telescope Results. I & VI"*, *ApJL* **930**, L12 & L17 (2022) — $d_{\mathrm{sh}}(\mathrm{Sgr\,A^*}) = 51.8 \pm 2.3\,\mu\mathrm{as}$; GRAVITY Collaboration, *A&A* **625**, L10 (2019).
12. **QOU Upstream Witnesses & Audits:** `#21778` (`so10-heavy-threshold-and-weinberg-alphas-closure.witness.json`), `#21859` (`F26` dimensional transmutation), `#21872` (4D $A_4^*$ Regge–Hilbert vs Wilson action), `#21885` ($A_4^*$ horizon entropy & Hawking bounds), `#21897` (PPN, binary pulsars, & `GW170817` $A_4^*$ dispersion).
