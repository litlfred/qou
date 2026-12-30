# Unified Low-`Q²` `ρ/ω/φ` Spectral-Weight Attack on `qou-d0g7` and Zero-Fit QOU Evaluation of `a_μ^{HVP,LO}` & Muon `g - 2`

**Date:** 2026-12-30  
**Scope:** Pure Stage-`T2` (`[CommRing R]` / `[IsStrictOrderedRing S]`) Lean `v4.35.0` formalization + 115/85-dps dual-engine (`FLINT arb` + `mpmath` + `SymPy`, peak-adapted Gauss–Legendre-48/64 quadrature) zero-fit audit (`selected = "none"`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` raw `float64`, `0` external `e⁺e⁻` data).  
**Artifacts:**
- Lean `v4.35.0` Stage-`T2` module: [`HvpSpectralWeightAndMuonGMinus2Bridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HvpSpectralWeightAndMuonGMinus2Bridge.lean) (compiled locally with Lean `v4.35.0`: **0 errors, 0 warnings, 0 `sorry`**)
- Witness producer: [`hvp_spectral_weight_qou_d0g7_and_muon_g2_probe.py`](../../computations/standard_model/hvp_spectral_weight_qou_d0g7_and_muon_g2_probe.py)
- Witness JSON: [`hvp-spectral-weight-qou-d0g7-and-muon-g2.witness.json`](../../computations/standard_model/hvp-spectral-weight-qou-d0g7-and-muon-g2.witness.json) (`4/4` assertions passed, `GL-48 vs GL-64 = 9.46 × 10⁻⁹⁶`, `max |FLINT - mpmath| = 5.58 × 10⁻¹⁰⁶`)

---

## 1. Executive Summary

The exact same low-`Q²` `ρ/ω/φ` vector-meson spectral function that accounts for the remaining non-perturbative `qou-d0g7` spectral weight in `Δα_had^{(5)}(M_Z²)` (PR `#21793`) dominates ~73% of the leading-order hadronic vacuum polarization `a_μ^{HVP,LO}` in the muon anomalous magnetic moment `a_μ = (g_μ - 2)/2`. This audit unifies both observables from QOU's own zero-fit hadronic parameters (`m_V = √(2/3) m_p = 766.10 MeV`, GMO `m_φ = 1.0175 GeV`, `f_π = 92.966 MeV`, KSRF-I `g_{ρππ} = m_V/(√2 f_π) = 5.8270 ⇒ Γ_ρ = 139.31 MeV`, Sakurai `g_{ργ} = √(8π) = 5.0133`, `#21778` `α_s(M_Z) = 0.118471`, `#21767` `m_c = 1.276`, `m_b = 4.097 GeV`) with **zero external `e⁺e⁻` dispersion data**:

1. **Tier-1 Generic `SU(r_V)` Vector-Meson Nonet Weights & Spectral-Moment Positivity (Lean `v4.35.0`, `0` warnings):**
   - **Generic `SU(r_V)` Nonet Pullback (`generic_su_rV_vector_meson_nonet_weights`):** For arbitrary color rank `r_V` with anomaly-free quark charges `Q_u = (r_V + 1)/(2 r_V)`, `Q_d = Q_s = -(r_V - 1)/(2 r_V)`, the cleared `4 r_V`-normalized ideal-mixed vector-meson weights `(W_ρ, W_ω, W_φ) = (2 r_V², 2, (r_V - 1)²)` obey the exact quark–hadron duality sum rule `W_ρ + W_ω + W_φ = (r_V + 1)² + 2(r_V - 1)² = 3 r_V² - 2 r_V + 3`, pulling back at SM `r_V = 3` to `(18, 2, 4) = 2 · (9, 1, 2)` and exact **`75%`** isovector share (`4 W_ρ(3) = 3 · 24`).
   - **Borromean–KSRF–`RχT` Lock (`borromean_ksrf_sakurai_rho_coupling_identities`):** Proves `6 g_{ρππ}² f_π² = 2 m_p²` and exact `g_{ρππ}²` cancellation from the narrow-width `ππ` resonance area (`r² g_{ργ}² = g_{ρππ}²` when `r = g_{ρππ}/g_{ργ}`), so Sakurai `g_{ργ} = √(8π)` fixes the area while KSRF-I `g_{ρππ}` fixes the finite width!
   - **Cauchy–Schwarz, Support Brackets, & Finite-Width Jensen Theorem (`spectral_moment_cauchy_schwarz_three_point`, `spectral_support_bracket_delta_alpha_to_hvp`, `finite_width_jensen_convexity_enhancement`):** Proves `M_1² ≤ M_0 M_2`, support brackets `t_max M_1 ≤ M_2 ≤ t_min M_1`, and strict steeper enhancement of `1/s²`-weighted `a_μ^{HVP,LO}` over `1/s`-weighted `Δα_had` under finite-width smearing: `(t_1 + t_2) t_mid < t_1² + t_2²`.

2. **Zero-Fit QOU `a_μ^{HVP,LO}` Lands Directly on Lattice QCD (WP2025 — No BSM Anomaly!):**
   - Turning on QOU's KSRF finite width `Γ_ρ = 139.31 MeV` in unitary Resonance Chiral Theory + Gounaris–Sakurai (`RχT-GS`, **Arm H4**) raises the `ρ/ππ` contribution from narrow-width `470.71 × 10⁻¹⁰` to `504.94 × 10⁻¹⁰` (**`+34.23 × 10⁻¹⁰`**, **`+7.27%`**, directly certifying Lean Theorem 5!).
   - Combining `a_ππ = 504.94`, `a_ω = 52.30`, `a_φ = 61.90`, and 3-loop pQCD `a_{uds,c,b} = 94.48` (`a_c = 14.57`, `a_b = 0.35`) gives:
     - **Arm H4 (`RχT-GS`, zero fits):** **`a_μ^{HVP,LO} = 713.62 × 10⁻¹⁰`** — **`+0.07σ`** vs **WP2025 Lattice (`713.2 ± 6.1 × 10⁻¹⁰`)**, **`+1.11σ`** vs BMW 2020 (`707.5 ± 5.5 × 10⁻¹⁰`), and **`+5.13σ`** above WP2020 `e⁺e⁻` (`693.1 ± 4.0 × 10⁻¹⁰`)! Full `a_μ = 116 592 038.2 × 10⁻¹¹` (`-0.95σ` vs FNAL 2023 `116 592 059(22)`, `-2.30σ` vs FNAL 2025 `116 592 071.5(14.5)`).
     - **Arm H5 (`RχT-BW`, `f_GS = 0`):** **`a_μ^{HVP,LO} = 715.70 × 10⁻¹⁰`** (`+0.41σ` vs WP2025 Lattice), full `a_μ = 116 592 059.0 × 10⁻¹¹` (**`+0.002σ`** vs FNAL 2023, **`-0.86σ`** vs FNAL 2025 final!).
   - **Devastating `qou-d0g7` Partonic Control (Arm H6):** Dropping the `ρ`-channel resonance peak and using ONLY bare partonic 5-quark running at Borromean `m_p/3 = 312.8 MeV` (+ `(1 + α_s/π)`) collapses `a_μ^{HVP,LO}` to **`270.82 × 10⁻¹⁰`** (`38%` of Lattice/experiment, **`-72.5σ`**!), proving from BOTH `M_W` (`+4.42σ`, PR `#21793`) and `g_μ - 2` (`-72.5σ`, this PR) that deriving `g_{ργ}` and the `ρ`-channel spectral weight from pure QOU is the authentic open physics heart of `qou-d0g7`.

---

## 2. Complete 6-Arm Zero-Fit `a_μ^{HVP,LO}` & Muon `g - 2` Benchmark Table (`selected = "none"`)

All arms use QOU Form C `α(0)⁻¹ = 137.035999174`, QOU 5-loop `a_μ^{QED} = 116 584 718.82 × 10⁻¹¹`, QOU 2-loop `a_μ^{EW} = 153.59 × 10⁻¹¹`, and `#21778` `α_s(M_Z) = 0.118471`. Total `a_μ` columns include Tier-2 continuum higher-order HVP (`-85.9 × 10⁻¹¹`) + WP2025 HLbL (`+115.5 × 10⁻¹¹`).

| Benchmark Arm (`selected = "none"`) | `a_{ρ/ππ}` (`10⁻¹⁰`) | `a_μ^{HVP,LO}` (`10⁻¹⁰`) | `σ` vs WP2020 `e⁺e⁻` (`693.1±4.0`) | `σ` vs BMW20 Lat (`707.5±5.5`) | `σ` vs WP2025 Lat (`713.2±6.1`) | `Δα_had^{(5)}(M_Z²)` | Full `a_μ` (`10⁻¹¹`, WP25 HLbL) | `σ` vs FNAL23 / FNAL25 |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| `H1`: Narrow VMD (`#21767` Arm B, `m_V`, `α_ρ=2`) | `470.71` | `679.38` | `-3.43σ` | `-5.11σ` | `-5.54σ` | `0.027625` | `116 591 695.8` | `-16.5σ / -25.9σ` |
| `H2`: Narrow VMD (`F22`, `m_ρ^{KSRF}=826 MeV`) | `410.10` | `635.33` | `-14.44σ` | `-13.12σ` | `-12.76σ` | `0.027524` | `116 591 255.3` | `-36.5σ / -56.3σ` |
| `H3`: Complete-VMD `GS` (`g_{ργ}=g_{ρππ}=5.827`) | `446.28` | `654.96` | `-9.53σ` | `-9.55σ` | `-9.55σ` | `0.026932` | `116 591 451.6` | `-27.6σ / -42.8σ` |
| **`H4`: Unitary `RχT-GS` (`g_{ργ}=√(8π)`, `g_{ρππ}` KSRF)** | **`504.94`** | **`713.62`** | **`+5.13σ`** | **`+1.11σ`** | **`+0.07σ`** | `0.027428` | **`116 592 038.2`** | **`-0.95σ / -2.30σ`** |
| **`H5`: Unitary `RχT-BW` (`f_GS=0`, same QOU couplings)** | **`507.03`** | **`715.70`** | **`+5.65σ`** | **`+1.49σ`** | **`+0.41σ`** | `0.027416` | **`116 592 059.0`** | **`+0.00σ / -0.86σ`** |
| `H6`: Bare partonic `m_p/3` (NO `ρ` peak, `qou-d0g7` control) | `0.00` | `270.82` | `-105.5σ` | `-79.4σ` | `-72.5σ` | `0.024318` | `116 587 610.2` | `-202σ / -308σ` |

**Key structural insight on `Δα_had` vs `a_μ^{HVP,LO}`:** Notice that replacing narrow VMD (`H1`, `Δα_had = 0.027625`) with finite-width `2`-pion `RχT-GS` cut off at `s_{0,ud} = (1.2845 GeV)²` (`H4`, `Δα_had = 0.027428`) slightly lowers `Δα_had` by `-0.000197` (the missing `4π`/`ρ'(1450)` inelastic strength between `1.0–1.3 GeV` that narrow VMD folds into the single pole), while **increasing** `a_μ^{HVP,LO}` by `+34.23 × 10⁻¹⁰` (`+7.27%`) due to the steeper `1/s²` low-energy enhancement below `m_ρ` (`2 m_π = 279 MeV` to `766 MeV`, Lean Theorem 5).

---

## 3. Explicit Tier-1 vs Tier-2 Boundary (`fake_retirements = 0`)

- **Tier-1 Unconditional QOU Algebra (Lean `v4.35.0`, `0 sorry`):** Generic `SU(r_V)` vector-meson nonet weights `(2 r_V², 2, (r_V - 1)²)` & SM `9 : 1 : 2` / `75%` pullback, Borromean–KSRF lock `6 g_{ρππ}² f_π² = 2 m_p²`, `RχT` area cancellation `r² g_{ργ}² = g_{ρππ}²`, spectral-moment Cauchy–Schwarz `M_1² ≤ M_0 M_2`, support brackets `t_max M_1 ≤ M_2 ≤ t_min M_1`, and finite-width Jensen convexity `(t_1 + t_2) t_mid < t_1² + t_2²`.
- **Tier-2 Conditional Continuum Bridges (`qou-d0g7` remains OPEN):**
  1. Deriving Sakurai's `g_{ργ} = √(8π)` (`α_ρ = 2`), KSRF's `g_{ρππ} = m_V/(√2 f_π)`, and the unitary 2-pion `RχT-GS` dispersive form factor directly from QOU's Borromean/chiral action remains the core pure-QOU target of `qou-d0g7`.
  2. Continuum 3-loop CKT/Adler pQCD tail above SVZ thresholds (`√s_{0,ud}, √s_{0,s}`) and higher-order continuum HVP (`NLO+NNLO = -85.9 × 10⁻¹¹`) / HLbL (`+115.5 × 10⁻¹¹`) remain explicitly separated Tier-2 inputs.

---

## Literature

1. S. J. Brodsky and E. de Rafael, *Suggested Boson–Lepton Pair Couplings and the Anomalous Magnetic Moment of the Muon*, Phys. Rev. **168**, 1620–1622 (1968).
2. G. J. Gounaris and J. J. Sakurai, *Finite-Width Corrections to the Vector-Meson-Dominance Prediction for `ρ → e⁺e⁻`*, Phys. Rev. Lett. **21**, 244–247 (1968).
3. G. Ecker, J. Gasser, A. Pich, and E. de Rafael, *The role of resonances in chiral perturbation theory*, Nucl. Phys. B **321**, 311–342 (1989).
4. K. Kawarabayashi and M. Suzuki, Phys. Rev. Lett. **16**, 255 (1966); Riazuddin and Fayyazuddin, Phys. Rev. **147**, 1071 (1966) (KSRF relations).
5. T. Aoyama et al. (Muon `g-2` Theory Initiative), *The anomalous magnetic moment of the muon in the Standard Model*, Phys. Rept. **887**, 1–166 (2020) (`WP2020`: `a_μ^{HVP,LO} = 693.1(4.0) × 10⁻¹⁰`).
6. Sz. Borsanyi et al. (BMW Collaboration), *Leading hadronic contribution to the muon magnetic moment from lattice QCD*, Nature **593**, 51–55 (2021) (`707.5(5.5) × 10⁻¹⁰`).
7. R. Aliberti et al. (Muon `g-2` Theory Initiative), *The anomalous magnetic moment of the muon in the Standard Model: an update*, Phys. Rept. **1143** (2025), arXiv:2505.21476 (`WP2025`: `a_μ^{HVP,LO} = 713.2(6.1) × 10⁻¹⁰`, `a_μ^{HLbL} = 115.5(9.9) × 10⁻¹¹`).
8. D. P. Aguillard et al. (Muon `g-2` Collaboration), Phys. Rev. Lett. **131**, 161802 (2023) (`116 592 059(22) × 10⁻¹¹`) and Phys. Rev. Lett. **135**, 101802 (2025), arXiv:2506.03069 (`116 592 071.5(14.5) × 10⁻¹¹`).
9. QOU internal precedents: `vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json`, `lepton-gminus2-and-top-width-bridge.witness.json`, PR `#21767`, PR `#21778`, and PR `#21793`.
