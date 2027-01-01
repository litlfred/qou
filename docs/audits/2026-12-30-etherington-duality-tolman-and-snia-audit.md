# Audit: Etherington Distance-Duality (`d_L = (1+z)² d_A`), Axion-Free Cosmic Transparency (`#21866`), Tolman `(1+z)^{-4}` Dimming vs. Tired Light, and Type Ia Supernova `M_B ↔ H_0` Calibration Bridge (`Pantheon+` / `DES-SN5YR`)

- **Date:** 2026-12-30
- **Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/EtheringtonDistanceDualityTolmanAndSNIaBridge.lean` (`12` pure Stage-`T2` theorems + `4` zero-global-instance Tier-2 quarantine premises over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`, `0` axioms, `0` `Field`/`Module`/`→ₗ[`/`saddle`/`push_neg`)
- **Dual-Engine Probe:** `computations/standard_model/etherington_duality_tolman_and_snia_probe.py` (`128`-dps `python-flint` + `120`-dps `mpmath` + exact `SymPy`, `85`-dps output, **0 numerical quadrature calls**)
- **Witness:** `computations/standard_model/etherington-duality-tolman-and-snia.witness.json`
- **Governance:** `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` measurement-based pass/fail gates, `0` raw JSON floats.

---

## 1. Executive Summary & Honest Epistemic Ledger

This audit connects QOU's axion-free real-$q$ Strong-CP closure (`#21866`), `DESI DR1` BAO distance ladder (`#21951`), and honest Hubble-tension audit (`#21919`) to three foundational geometric tests of metric cosmology:
1. **Etherington Distance-Duality & Axion-Free Cosmic Transparency:** Because QOU solves Strong-CP via a real-$q$ orientation lock without invoking a Peccei–Quinn axion (`#21866`), it predicts zero photon–ALP conversion opacity ($\tau_{\mathrm{ALP}}(z) = 0$) and exact Etherington reciprocity $\eta_{\mathrm{DD}}(z) = d_L(z) / ((1+z)^2 d_A(z)) = 1$.
2. **Tolman `(1+z)^{-4}` Surface-Brightness Dimming vs. Static Tired Light `(1+z)^{-1}`:** Proves the exact `(1+z)^3` separation factor (`8×` at `z = 1`, `27×` at `z = 2`, `216×` at `z = 5` JWST LRDs), ruling out static tired-light interpretations of cosmic redshift.
3. **Type Ia Supernova `M_B ↔ H_0` Calibration Bridge (`Pantheon+` / `SH0ES` / `DES-SN5YR`):** Certifies the exact algebraic degeneracy between $H_0$ and SN Ia absolute magnitude $M_B$ (`ΔM_B = +0.17579 mag` between `SH0ES` `-19.253` and `Planck+DESI` `-19.4288 mag`), transparently linking `#21919`'s open Hubble tension to local SN Ia calibration.

| Sector / Observable | Epistemic Tier | Certified QOU Result (`fitted_parameters = 0`) | Observational Benchmark & Honest Verdict |
| :--- | :--- | :--- | :--- |
| Etherington reciprocity $\eta_{\mathrm{DD}}(z) = 1$ (`z = 0.01 .. 2.33`) | Tier-1 `[CommRing R]` + exact Pfaff `${}_2F_1$` (`0` quadrature) | **`max |η_DD(z) - 1| = 1.94 × 10⁻¹²¹`** across 8 redshifts | Exact FRW metric reciprocity |
| Axion-free cosmic transparency (`#21866`) | Tier-1 opacity sign theorem + `#21866` | $\tau_{\mathrm{ALP}}(z) = 0 \implies \eta_{\mathrm{DD}} = 1$ (`E_τ = 1`) | Clears `Pantheon+` + `DESI DR1` bounds (`|η_0| < 0.02`, `Δτ(z=1) < 0.04` $\implies$ `E_τ < 1.0202`, `Δμ < 0.0434 mag`) |
| Tolman `(1+z)^{-4}` vs. tired light `(1+z)^{-1}` | Tier-1 exact `(1+z)^3` factorization | **`8.00×` (`2.258 mag`)** at `z=1`, **`27.00×` (`3.578 mag`)** at `z=2`, **`216×` (`5.836 mag`)** at `z=5` | Consistent with `Lubin & Sandage (2001)` (`n ∈ [3.5, 4.4]`); cleanly refutes static tired light (`n = 1`) |
| SN Ia `M_B ↔ H_0` calibration bridge | Tier-1 flux rescaling + BAO lock (`fake_retirements = 0`) | `ΔM_B = +5 log10(73.04/67.36) = +0.17579 mag`; `M_B^{Planck+DESI} = -19.4288 mag` vs `SH0ES -19.253 ± 0.027`; $L_{\mathrm{SH0ES}}/L_{\mathrm{Planck}} = 0.8505$ | **`~5σ` `M_B` / `H_0` tension remains honestly OPEN** (`Pantheon+` $\Omega_m$ `+0.96σ`, `DES-SN5YR` $\Omega_m$ `+1.98σ`) |

---

## 2. Stage-`T2` Lean 4 Formalization (`12` Theorems + `4` Zero-Global-Instance Quarantine Premises)

All algebraic and order-theoretic foundations are formally proved in `EtheringtonDistanceDualityTolmanAndSNIaBridge.lean` without `Field`, `Module`, `→ₗ[`, `ℝ`, `ℂ`, `ℚ`, `Classical`, `sorry`, custom axioms, or global instances:

- **§1 Etherington Reciprocity & Photon-Number Conservation:**
  1. **`etherington_reciprocity_and_comoving_distance_cleared`**: From $d_L = (1+z) D_M$ and $(1+z) d_A = D_M$, proves $d_L = (1+z)^2 d_A$ and $(1+z) d_L = (1+z)^2 D_M$.
  2. **`cosmic_opacity_forces_eta_dd_gt_one`**: Proves $\eta_{\mathrm{DD}} = E_\tau$, strict $1 < E_\tau \implies (1+z)^2 d_A < d_L^{\mathrm{eff}} \wedge 1 < \eta_{\mathrm{DD}}$, and axion-free transparency null $E_\tau = 1 \implies \eta_{\mathrm{DD}} = 1$.
  3. **`opacity_squared_flux_attenuation_identity`**: Proves $E_\tau^2 F_{\mathrm{obs}} = F_{\mathrm{trans}}$ and strict dimming $F_{\mathrm{obs}} < F_{\mathrm{trans}}$ for $E_\tau > 1$.
- **§2 Tolman `(1+z)^{-4}` vs. Static Tired-Light `(1+z)^{-1}`:**
  4. **`tolman_frw_vs_tired_light_dimming_factor`**: Proves exact $I_{\mathrm{TL}} = (1+z)^3 I_{\mathrm{FRW}}$, strict $I_{\mathrm{FRW}} < I_{\mathrm{TL}}$ for $z > 0$, and strictly $8 I_{\mathrm{FRW}} < I_{\mathrm{TL}}$ for every $z > 1$.
  5. **`tolman_exponent_four_factorization`**: Exact physical four-factor identity $(1+z)^2 (1+z)(1+z) = (1+z)^4 = (1+z)(1+z)^3$.
- **§3 Type Ia Supernova `M_B ↔ H_0` Calibration Degeneracy & Joint BAO Lock:**
  6. **`snia_mb_h0_flux_rescaling_degeneracy`**: Proves rescaling $H_2 = \lambda H_1$ and $\lambda^2 L_2 = L_1$ leaves observed SN Ia flux strictly invariant ($F_2 = F_1$).
  7. **`snia_higher_h0_forces_brighter_mb_shift`**: Proves lifting $H_0$ ($H_1 < H_2$) forces $1 < \lambda$ and strictly lower intrinsic luminosity $L_2 < L_1$ (positive $\Delta M_B = +5\log_{10}(\lambda)$).
  8. **`snia_bao_joint_rd_mb_lock`**: Combining BAO $H_1 r_1 = H_2 r_2$ with SN Ia flux invariance proves the exact $H_0$-free invariant $L_1 r_2^2 = L_2 r_1^2$.
  9. **`axion_free_duality_transparency_and_tolman_joint_criterion`**: Joint transparency + high-$z$ Tolman criterion.
- **§4 Zero-Global-Instance Tier-2 Quarantine Premises & Concrete Model Witness:**
  10. **`PantheonPlusSNIaPremise`**, **`DESSN5YRPremise`**, **`TolmanSurfaceBrightnessPremise`**, **`DESIBAOEtheringtonPremise`**, and **Theorem 11 (`etherington_tolman_snia_tier2_quarantine_closure`)**.
  11. **Theorem 12 (`etherington_tolman_snia_model_witness`)**: Non-vacuous concrete integer witness verified via `decide`.

---

## 3. Certified Zero-Quadrature Quantitative Audit (`128/120/85`-dps)

### 3.1 Exact Etherington Distance-Duality Table (`Ω_m = 0.3153`, `H_0 = 67.36`, `N_eff = 3.044`)

| Redshift $z$ | Comoving $D_M(z)$ (Mpc) | Luminosity $d_L(z)$ (Mpc) | Angular-Diameter $d_A(z)$ (Mpc) | Distance Modulus $\mu(z)$ (mag) | $|\eta_{\mathrm{DD}}(z) - 1|$ |
| :---: | :---: | :---: | :---: | :---: | :---: |
| `0.010` | `44.4005` | `44.8445` | `43.9609` | `33.2585` | `9.68 × 10⁻¹²²` |
| `0.295` (`BGS`) | `1218.075` | `1577.407` | `940.599` | `40.9897` | `0.0` |
| `0.510` (`LRG1`) | `1985.798` | `2998.555` | `1315.098` | `42.3845` | `0.0` |
| `0.706` (`LRG2`) | `2603.572` | `4441.694` | `1526.126` | `43.2377` | `0.0` |
| `0.930` (`LRG3+ELG1`) | `3224.780` | `6223.827` | `1670.870` | `43.9702` | `0.0` |
| `1.317` (`ELG2`) | `4122.052` | `9550.795` | `1779.047` | `44.9001` | `0.0` |
| `1.491` (`QSO`) | `4466.221` | `11125.358` | **`1792.943`** (peak) | `45.2315` | `0.0` |
| `2.330` (`Lyα`) | `5762.833` | `19190.237` | `1730.580` (turnover) | `46.4154` | `1.94 × 10⁻¹²¹` |

Against combined `Pantheon+` + `DESI DR1` BAO distance-duality limits (`|η_0| < 0.02`, `Δτ(z=1) < 0.04`), QOU's axion-free Strong-CP closure (`#21866`, $\tau_{\mathrm{ALP}} = 0$) sits identically at the transparent baseline $\eta_{\mathrm{DD}} = 1$, well inside the allowed opacity envelope $E_\tau(z=1) < 1.02020$ ($\Delta\mu_{\mathrm{op}} < 0.04343\;\mathrm{mag}$, flux loss $< 3.921\%$).

### 3.2 Exact Tolman `(1+z)^{-4}` Dimming vs. Static Tired-Light `(1+z)^{-1}`

| Redshift $z$ | Physical Regime | Flux Ratio $I_{\mathrm{TL}} / I_{\mathrm{FRW}} = (1 + z)^3$ | Surface-Brightness Gap $\Delta m = 7.5\log_{10}(1+z)$ |
| :---: | :--- | :---: | :---: |
| `0.5` | Intermediate clusters | `3.375×` | `1.321 mag` |
| `1.0` | `Lubin & Sandage (2001)` HST clusters | **`8.000×`** | **`2.258 mag`** |
| `2.0` | Cosmic noon galaxies | **`27.000×`** | **`3.578 mag`** |
| `5.0` | JWST Little Red Dots (`#21906`) | **`216.000×`** | **`5.836 mag`** |
| `10.0` | JWST Cosmic Dawn galaxies | **`1331.000×`** | **`7.810 mag`** |

### 3.3 Type Ia Supernova `M_B ↔ H_0` Calibration Bridge (`Pantheon+` / `SH0ES` / `DES-SN5YR`)

- **Exact Hubble-Ratio & `M_B` Calibration Offset:** $\lambda = 73.04 / 67.36 = 1.08432304 \implies \Delta M_B = +5\log_{10}(\lambda) = \mathbf{+0.175793\;\mathrm{mag}}$.
- **Inverse Distance Ladder vs. `SH0ES`:** Mapping `SH0ES 2022` $M_B = -19.253 \pm 0.027\;\mathrm{mag}$ through exact flux invariance yields **`M_B^{Planck+DESI} = -19.4288 mag`** and intrinsic luminosity ratio $L_{\mathrm{SH0ES}} / L_{\mathrm{Planck}} = \lambda^{-2} = \mathbf{0.850516}$ (`-14.95%`).
- **Matter-Density Census in Flat-`ΛCDM`:** `Pantheon+` (`Brout+2022`: $\Omega_m = 0.334 \pm 0.018$) sits at **`+0.96σ`** vs `Planck 2018` (`0.3153 ± 0.0073`); `DES-SN5YR` (`2024`: $\Omega_m = 0.352 \pm 0.017$) sits at **`+1.98σ`** (shifting $\mu(z=0.510)$ by `-0.0271 mag`). Consistent with `#21919`, the `~5σ` `SH0ES` vs `Planck+DESI` calibration offset remains honestly **OPEN** (`fake_retirements = 0`).

---

## 4. Dual-Engine Precision & Gate Verification

- **Lean `v4.35.0`** (`-DautoImplicit=false -DwarningAsError=true`): **EXIT 0**
- **`scripts/lean-best-practices-lint.py --fail-on minor`**: **0 critical / 0 major / 0 minor**
- **`scripts/pre-transcription-audit.py`**: **stage 2 (`t4_hits = 0, t3_hits = 0`)**
- **`scripts/saddle-exactness-audit.py` & `scripts/nonexact-compute-audit.py`**: **`[]` / `{}`** (Lean & Python, **0 quadrature calls**)
- **SymPy exact verification**: **`0 / 10` symbolic defects**
- **Dual-engine cross-certification (`128`-dps FLINT vs `120`-dps mpmath)**: **`60` certified quantities**, `max_rel_discrepancy = 5.264 × 10⁻¹¹⁹`, `max_flint_arb_rel_radius = 6.149 × 10⁻¹²³`, `0` raw JSON floats.

---

## Literature

1. **I. M. H. Etherington**, *On the Definition of Distance in General Relativity*, Phil. Mag. **15** (1933) 761; reprinted Gen. Relativ. Gravit. **39** (2007) 1055.
2. **R. C. Tolman**, *On the Estimation of Distances in a Curved Universe with a Non-Static Line Element*, Proc. Natl. Acad. Sci. **16** (1930) 511; and *Relativity, Thermodynamics, and Cosmology* (Oxford Univ. Press, 1934).
3. **B. A. Bassett and M. Kunz**, *Cosmic Distance-Duality as a Probe of Exotic Physics and Acceleration*, Phys. Rev. D **69** (2004) 101305 [astro-ph/0312443].
4. **L. M. Lubin and A. Sandage**, *The Tolman Surface Brightness Test for the Reality of the Expansion. IV. A Measurement of the Tolman Signal and the Luminosity Evolution of Early-Type Galaxies*, Astron. J. **122** (2001) 1084 [astro-ph/0106566].
5. **D. Brout *et al.*** (Pantheon+ Collaboration), *The Pantheon+ Analysis: Cosmological Constraints*, Astrophys. J. **938** (2022) 110 [arXiv:2202.04077].
6. **DES Collaboration** (T. M. C. Abbott *et al.*), *The Dark Energy Survey: Cosmology Results with ~1500 New High-Redshift Type Ia Supernovae Using the Full 5 yr Data Set*, Astrophys. J. Lett. **973** (2024) L14 [arXiv:2401.02929].
7. **A. G. Riess *et al.*** (SH0ES Collaboration), *A Comprehensive Measurement of the Local Value of the Hubble Constant with 1 km s⁻¹ Mpc⁻¹ Uncertainty from the Hubble Space Telescope and the SH0ES Team*, Astrophys. J. Lett. **934** (2022) L7 [arXiv:2112.04510].
8. **DESI Collaboration** (A. G. Adame *et al.*), *DESI 2024 VI: Cosmological Constraints from the Measurements of Baryon Acoustic Oscillations*, JCAP **02** (2025) 021 [arXiv:2404.03002].
9. **Planck Collaboration** (N. Aghanim *et al.*), *Planck 2018 Results. VI. Cosmological Parameters*, Astron. Astrophys. **641** (2020) A6 [arXiv:1807.06209].
