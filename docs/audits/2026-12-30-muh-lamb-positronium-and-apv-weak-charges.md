# Muonic Hydrogen `2S-2P` Lamb Shift, Positronium `1S` HFS, and Low-$Q^2$ Parity-Violating Weak Charges ($Q_W(p)$, $Q_W(e)$, $Q_W({}^{133}\mathrm{Cs})$)

**Date:** 2026-12-30  
**Lean Module (Stage T2, `v4.35.0`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/MuonicHydrogenPositroniumAndWeakChargeBridge.lean`  
**Producer:** `computations/standard_model/muh_lamb_positronium_and_apv_weak_charges_probe.py`  
**Witness:** `computations/standard_model/muh-lamb-positronium-and-apv-weak-charges.witness.json`  
**Precision & Hygiene:** `115` compute dps / `85` output dps, dual FLINT `arb` + `mpmath` (`max_abs_diff = 1.56 × 10⁻¹⁰³`), peak-adapted GL-48/64 (`1.51 × 10⁻³⁹`), `13/13` exact SymPy Stage-T2 checks, `0` raw `float64`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`.

---

## 1. Executive Summary

Combining QOU's zero-fit Form-C fine-structure constant (`1/α₀ = 137.0359991737`), `#21768` Koszul-screened muon mass ratio (`m_μ/m_e = 206.76828279`), `#21783` coupled proton mass ratio, `#21815` bag-free proton charge radii, `#21767`/`#21778`/`#21793` electroweak gauge couplings (`α̂⁻¹(M_Z) = 127.95332`, `sin²θ̂_W(M_Z) = 0.23131561`, `M_W = 80.36525 GeV`), and `#21813` zero-fit flavor-separated hadronic spectral density (`K1` Sakurai `8π` and `K2` `q`-Koszul `3[2]_q/[3]_q` at `#21804` `m_ρ = 775.311 MeV`) yields three independent low-energy precision tests:

1. **Muonic Hydrogen `2S-2P` Lamb Shift (`CREMA: 202.3706(23) meV`):**
   - Exact Tier-1 QOU LO finite-size slope `C_FS^(LO)(μp) = α₀⁴ m_r(μp)³ / (12 (ħc)²) = 5.197453 meV/fm²` (`C_FS^(full) = 5.227403 meV/fm²` with Tier-2 radiative finite-size `+0.02995 meV/fm²`).
   - **Arm `R1_QOU_4Compton_21815`** (`r_E^p = 4 ħc / m_p = 0.841236 fm`): **`ΔE_L(μp) = 202.36748 meV` (`-1.35σ` vs CREMA)** — **`98.5×` closer** to CREMA than legacy pre-muonic CODATA-2014 (`r_p = 0.8751 fm → 202.06365 meV`, `-133.45σ`).
   - **Arm `R2_QOU_WeinbergVMD_21815`** (`r_E^p = 0.837818 fm`): **`ΔE_L(μp) = 202.39748 meV` (`+11.69σ` vs CREMA)** — `11.4×` closer than CODATA-2014, confirming that the sub-0.4% gap between bag-free Weinberg chiral VMD and CREMA (`r_p^(CREMA) = 0.840881 fm`) is resolved at the `0.003 fm` level.
2. **Positronium `1S` Hyperfine Splitting (Pure-QED Test of Form-C `1/α₀`):**
   - Zero hadronic, muon-mass, or nuclear-radius dependence.
   - Exact Tier-1 `7/12 = 1/3 + 1/4` LO splitting `204.386630 GHz`, plus analytic `O(α)` Karplus–Klein (`-1.005497 GHz`), `O(α² ln(1/α))` Caswell–Lepage (`+0.019125 GHz`), `O(α³ ln²(1/α))` Karshenboim (`-0.000918 GHz`), and quarantined Tier-2 non-log NRQED shifts (`-0.007650 GHz`, CMY99 / KP00 / Baker 2014) yields **`Δν_HFS(Ps 1S) = 203.3916909 GHz`**, matching the Baker et al. (2014) SM benchmark (`203.39169(41) GHz`) to `0.00094 MHz` (Form-C vs CODATA-2022 shift `< 0.01 kHz`) and sitting squarely between Mills/Ritter (`203.38910(74) GHz`) and Ishida 2014 (`203.3942(21) GHz`).
3. **Low-$Q^2$ Running $\sin^2\hat{\theta}_W(0)$ & Parity-Violating Weak Charges (Zero External $e^+e^-$ or Lattice Inputs):**
   - Integrating Erler–Ramsey-Musolf (2005) piecewise RGE from `M_Z → 0` with exact `W`-boson threshold matching (`u(M_W^-) = u(M_W^+) - 1/(6π)`, `s²(M_W^-) = 1 - (u^+/u^-)(1 - s²(M_W^+))`), `#21813` `K1`/`K2` `ρ/ω/φ` flavor-separated `γZ` sum rules (`λ_1(ρ) = 1/2, λ_1(ω) = 0, λ_1(φ) = 3/4`), and exact 1-loop MS-bar–OS light-quark matching at `m_c` closes the round-trip `1/α(M_Z) → 1/α(0)` to within **`0.024%–0.028%`** (`u_0 = 137.068–137.075` vs Form-C `137.036`) and predicts:

| Observable | QOU `K2` (`q`-Koszul) | QOU `K1` (Sakurai `8π`) | Experiment / Benchmark | Tension (`K2` / `K1`) |
| :--- | :---: | :---: | :---: | :---: |
| $\sin^2\hat{\theta}_W(0)$ | `0.238865` (`κ̂ = 1.03264`) | `0.238853` (`κ̂ = 1.03258`) | EFHK24 LQCD `0.238792(18)` / $e^+e^-$ `0.238716(15)` | `+7.3 × 10⁻⁵` / `+6.1 × 10⁻⁵` vs LQCD |
| $Q_W(p)$ (`Qweak`, `1.16 GeV`) | **`0.07040`** | **`0.07045`** | JLab `Q_weak` `0.0719 ± 0.0045` | **`-0.33σ` / `-0.32σ`** |
| $Q_W(p)$ (`E = 0`, `P2` target) | `0.06920` | `0.06925` | `P2` target `±0.0010` | Ready for `P2` test |
| $Q_W(e)$ (`MOLLER`) | **`-0.04687`** | **`-0.04692`** | SLAC `E158` `-0.0403 ± 0.0053` | **`-1.24σ` / `-1.25σ`** |
| $Q_W({}^{133}\mathrm{Cs})$ (`Z=55, N=78`) | **`-73.32`** | **`-73.32`** | Wood 1997 / PDG 2024 `-72.82 ± 0.42` | **`-1.19σ` / `-1.19σ`** |

---

## 2. Tier Classification (Tier-1 Pure QOU vs Tier-2 Quarantined Continuum Bridges)

- **Tier-1 (Pure Algebraic / Zero-Fit QOU):**
  - All 16 Lean `v4.35.0` theorems in `MuonicHydrogenPositroniumAndWeakChargeBridge.lean` over arbitrary `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` warnings, `lean-best-practices-lint 0/0/0`):
    - Exact tree-level weak charge `Q_W(Z, N; s) = Z(1 - 4 s) - N`, vanishing of `Q_W(p)` and `Q_W(e)` at `4 s = 1`, exact GUT-to-low-`Q²` sign flip (`8 s_U = 3 ∧ 4 s_0 < 1 ⇒ Q_W(p; s_U) < 0 ∧ 0 < Q_W(p; s_0)`), sensitivity slopes `-4`, `+4`, and `Q_W(^{133}Cs) = -23 - 220 s`.
    - Exact cleared Erler–Ramsey-Musolf `W`-threshold matching identity `u_- (s_+ - s_-) = c (1 - s_+)` proving strict downward decoupling `s_- < s_+`.
    - Generic `SU(r_V)` vector-meson nonet `γZ` numerator polynomial `7 r_V² - 6 r_V + 3`, specializing at `r_V = 3` to exact `(u, d) ↔ (ρ, ω)` (`λ_1 = 9/20`) and `(u, d, s) ↔ (ρ, ω, φ)` (`λ_1 = 1/2`) quark–hadron `γZ` duality.
    - Exact muonic-hydrogen `2S-2P` strict antitone monotonicity in `r_p` and Positronium `7/12 = 1/3 + 1/4` + quartic `α⁴` monotonicity.
  - Zero-fit QOU constants: `q0`, Form-C `1/α₀`, `#21768` `m_μ/m_e`, `#21783` `m_p/m_e`, `#21815` `r_p(4 ħc/m_p)`, `#21804` `m_ρ`, `#21767` `α̂⁻¹(M_Z)`, `#21778` `sin²θ̂_W(M_Z)`, `#21793` `M_W`, and LO `C_FS^(LO)(μp)` + Positronium `7/12` LO splitting.
- **Tier-2 (Explicitly Quarantined Continuum Bridges):**
  - Antognini et al. (2013) higher-order bound-state QED (`E_QED = 206.0336(15) meV`, `δC_FS^rad = +0.02995 meV/fm²`) and hadronic two-photon exchange (`E_TPE = +0.0332(20) meV`).
  - Perturbative NRQED radiative shifts in Positronium `1S` HFS (`O(α)`–`O(α³)`, non-log CMY99 / KP00 / Baker 2014 shifts).
  - Continuum chiral VMD-GS hadronic spectral integral (`qou-d0g7` remains honestly open) and 1-loop/2-loop EW radiative/box terms (`ρ_NC`, `□_WW`, `□_ZZ`, `□_γZ(E)`, `Q_W(n) = -0.9888`).

---

## Literature

1. A. Antognini et al. (CREMA Collaboration), *Proton Structure from the Measurement of 2S-2P Transition Frequencies of Muonic Hydrogen*, Science **339** (2013) 417–420; *Theory of the 2S-2P Lamb shift and 2S hyperfine splitting in muonic hydrogen*, Ann. Phys. **331** (2013) 127–145.
2. R. Pohl et al. (CREMA Collaboration), *The size of the proton*, Nature **466** (2010) 213–216.
3. C. Peset and A. Pineda, *The two-photon exchange contribution to muonic hydrogen from chiral perturbation theory*, Nucl. Phys. B **887** (2014) 69–111; Eur. Phys. J. A **51** (2015) 156.
4. R. Karplus and A. Klein, *Electrodynamic Displacement of Atomic Energy Levels. III. The Hyperfine Structure of Positronium*, Phys. Rev. **87** (1952) 848–858.
5. W. E. Caswell and G. P. Lepage, *O(α² ln(α⁻¹)) corrections in positronium: Hyperfine splitting and decay rate*, Phys. Rev. A **20** (1979) 36–43.
6. S. G. Karshenboim, *New logarithmic contributions in muonium and positronium*, JETP **76** (1993) 541–546.
7. A. Czarnecki, K. Melnikov, and A. Yelkhovsky, *Positronium Hyperfine Splitting: Analytical Value at O(m α⁶)*, Phys. Rev. Lett. **82** (1999) 311–314.
8. B. A. Kniehl and A. A. Penin, *Order α⁷ ln(1/α) Contribution to Positronium Hyperfine Splitting*, Phys. Rev. Lett. **85** (2000) 5094–5097.
9. M. Baker, P. Marquard, A. A. Penin, J. Piclum, and M. Steinhauser, *Hyperﬁne Splitting in Positronium to O(α⁷ m_e): One Photon Annihilation Contribution*, Phys. Rev. Lett. **112** (2014) 120407.
10. G. S. Adkins, D. B. Cassidy, and J. Pérez-Ríos, *Precision spectroscopy of positronium: Testing bound-state QED theory and the search for physics beyond the Standard Model*, Phys. Rep. **975** (2022) 1–61.
11. A. P. Mills and G. H. Bearman, Phys. Rev. Lett. **34** (1975) 246; M. W. Ritter et al., Phys. Rev. A **30** (1984) 1331; A. Ishida et al., Phys. Lett. B **734** (2014) 338–344.
12. J. Erler and M. J. Ramsey-Musolf, *Weak mixing angle at low energies*, Phys. Rev. D **72** (2005) 073003 (`hep-ph/0409169`).
13. J. Erler, R. Ferro-Hernández, and S. Kuberski, *Theory Driven Evolution of the Weak Mixing Angle*, Phys. Rev. Lett. **133** (2024) 171801 (`arXiv:2406.16691`).
14. D. Androić et al. (Qweak Collaboration), *Precision measurement of the weak charge of the proton*, Nature **557** (2018) 207–211.
15. P. L. Anthony et al. (SLAC E158 Collaboration), *Precision Measurement of the Weak Mixing Angle in Møller Scattering*, Phys. Rev. Lett. **95** (2005) 081601.
16. C. S. Wood et al., *Measurement of Parity Nonconservation and an Anapole Moment in Cesium*, Science **275** (1997) 1759–1763.
17. S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110** (2024) 030001.
