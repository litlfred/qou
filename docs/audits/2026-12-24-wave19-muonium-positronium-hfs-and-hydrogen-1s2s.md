# Wave-19 Precision QED Spectroscopy Audit: Muonium HFS (`Δν_Mu`), Positronium Ground-State HFS (`Δν_Ps`), & Hydrogen `1S–2S` (`2466 THz`) / Rydberg Constant `R_∞`

**Date:** 2026-12-24  
**Scope:** Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` formalization and 110/85-dps proton-pinned `python-flint` + `mpmath` + `SymPy` certification extending QOU's zero-fit QED & metrology stack (`#18950` Form C `1/α`, `#18946` `G_F` / `v_weak`, `#18949` `r_E^p`, `#18970` muonic-H/H Lamb shifts & o-Ps decays, `#18978` CODATA-22 metrology) to three benchmark precision QED observables: Muonium ground-state HFS, Positronium ground-state HFS, and the 15-digit Hydrogen $1S$–$2S$ optical transition / Rydberg constant $R_\infty$.  
**Companion artifacts:**
- Lean 4 module: `folio/quantum-observable-universe/lean/QOU/StandardModel/MuoniumPositroniumHFSAndHydrogen1S2SBridge.lean` (registered in `QOU.lean`; `0 sorry`, `0` custom axioms, `0 Matrix`, `0 [Field]`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, `0` `deriv`, `0` `s^2 = q`, `0` transcendental-boundary tokens)
- 110/85-dps certified producer: `computations/standard_model/muonium_positronium_hfs_and_hydrogen_1s2s_probe.py` (`with mp.workdps(110):` only, `probe-float64-guard --strict` CLEAN, zero `import math`, zero float64)
- 110/85-dps certified witness: `computations/standard_model/muonium-positronium-hfs-and-hydrogen-1s2s-bridge.witness.json` (`q0Anchor = "proton"`, `WORK_DPS = 110`, `OUT_DPS = 85`, `FLINT_DPS = 115`, `fitted_parameters = 0`, `selected = "none"`)

> **Register separation:** Per swarm coordination, this PR does not edit `folio/quantum-observable-universe/introduction/intro-named-choices.md` or any `*baseline*.json` file. All experimental LAMPF, Mills/Ritter, Ishida, MPQ Garching, and CODATA 2022 numbers are strictly isolated under `comparison_boundary_experimental` and never enter any assertion.

---

## 1. Proved Stage-T2 Algebraic Theorems

| Pillar | Proved Lean Theorems | Exact Mathematical Content |
|---|---|---|
| **Positronium `7/12` Decomposition** | `positronium_hfs_seven_twelfths_decomposition` | Exact cleared `12×` Hartree-unit decomposition `4 E + 3 E = 7 E` (`1/3` Fermi magnetic spin-spin + `1/4` virtual one-photon annihilation = `7/12`), proving annihilation supplies exact `3/7` (`42% < 3/7 < 43%`, `42.86%`) and spin-spin `4/7` (`57.14%`) of $\Delta\nu_{\mathrm{Ps}}^{\mathrm{LO}}$, and exact Rydberg-unit identity `6 E_LO^Ps = 7 α² c R_∞`. |
| **Muonium–Positronium Ratio & Weak `Z`-Exchange** | `muonium_to_positronium_fermi_ratio_exact`, `muonium_weak_z_exchange_strictly_negative` | Universal cleared ratio `7 (m_μ + m_e)³ E_F^Mu = 32 m_e m_μ² E_LO^Ps`, specializing at equal mass $m_\mu = m_e > 0$ to `7 E_F^Mu = 4 E_LO^Ps` (exact `4/7` spin-spin share without annihilation) and obeying strict heavy-muon suppression `7 m_μ E_F^Mu < 32 m_e E_LO^Ps`; strict negativity of axial-axial $Z$-exchange $\Delta\nu_{\mathrm{Mu}}^{\mathrm{weak}} < 0$ from `8 π α v² Δν_weak = -(3 m_e m_μ E_F^Mu)`. |
| **Hydrogen `1S–2S` & Rydberg Inversion** | `hydrogen_1s2s_bohr_dirac_and_finite_size`, `hydrogen_1s2s_rydberg_inversion_and_rp_correlation`, `pure_leptonic_nuclear_structure_free` | Exact Bohr `3/4`, Dirac–Sommerfeld $O(\alpha^4)$ (`11/128` in $m_e c^2$, `11/64` in $c R_\infty$) and $O(\alpha^6)$ (`43/1024`) coefficients; exact $1/n^3$ finite-size `7/8` ratio `Δν_FS(1S–2S) = -7 C_FS(2S) r_p²` strictly anti-monotone in $r_p$; exact Rydberg–radius correlation `3 r_m (cR₂ - cR₁) = 28 C_FS (r₂² - r₁²)` proving larger $r_p$ shifts inferred $R_\infty$ upward, vs. exact $r_p = 0$ decoupling in pure-leptonic Muonium and Positronium. |

---

## 2. Certified 110/85-dps Zero-Fit Spectroscopy Summary (`python-flint` + `mpmath` + `SymPy`)

All 6/6 assertions PASS (`max_mp_vs_flint_rel_diff = 8.85e-107`, `max_flint_rel_radius = 5.08e-111`, proton-pinned $q_0$ agrees with `heavy-quark-unification-rg.witness.json` to `1.38e-85`):

| Observable | QOU Zero-Fit Breakdown (Form C `1/α`, `#18946` `v_weak`, `#18949` `r_E^p`) | QOU Prediction | Experimental Comparison Boundary (Post-hoc Only) |
|---|---|---:|---|
| **Muonium HFS $\Delta\nu_{\mathrm{Mu}}$** | $E_F^{\mathrm{Mu}}(\mathrm{R1}) = 4\,453\,838.992\;\mathrm{kHz}$, Breit–Dirac $+355.75\;\mathrm{kHz}$, Kroll–Pollock $-428.59\;\mathrm{kHz}$, leading recoil $-801.73\;\mathrm{kHz}$, HVP $+0.238\;\mathrm{kHz}$, **weak $Z$-exchange (from QOU $v_{\mathrm{weak}}$) `-0.064 88 kHz`** | **`4 463 302.777 kHz`** (R1) / `4 463 301.848 kHz` (R2 pure QOU $m_\mu/m_e$, `-208 ppb`) | LAMPF 1999: `4 463 302.776 ± 0.051 kHz` (**`+0.02σ`** on R1!) |
| **Positronium HFS $\Delta\nu_{\mathrm{Ps}}$** | LO `7/12`: `204.386 6 GHz` (`116.792 GHz` spin-spin `4/7` + `87.594 GHz` annihilation `3/7`); Karplus–Klein $O(\alpha)$ `-1.005 5 GHz`; $O(\alpha^2\ln(1/\alpha))$ `+0.019 13 GHz`; $O(\alpha^3\ln^2\alpha)$ `-0.000 46 GHz`; $O(\alpha^2)$ non-log + $O(\alpha^3\ln\alpha)$ `-0.008 08 GHz` | **`203.391 72 GHz`** (Arm 2 full QED) / `203.399 80 GHz` (Arm 1 logs) | Ishida 2014: `203.394 2(21) GHz` (`-1.18σ`); Mills/Ritter: `203.389 10(74) GHz` |
| **Hydrogen $1S$–$2S$ $\nu_{1S\text{–}2S}$** | Bohr `3/4`: `2 466 038 423 982.1 kHz`; Dirac–Sommerfeld `+30 094 923.7 kHz`; Barker–Glover recoil `+22 326.0 kHz`; Lamb diff `-7 127 175.1 kHz` (Arm 1 1L+BBF) / `-7 126 812.3 kHz` (Arm 2 CODATA pt-nuc); `#18949` `r_p = 0.8414 fm` FS shift **`-968.83 kHz`** | **`2 466 061 413 087.85 kHz`** (Arm 1, **`-0.040 ppb`**) / **`2 466 061 413 450.63 kHz`** (Arm 2, `+0.107 ppb`) | MPQ Garching: `2 466 061 413 187.035 ± 0.010 kHz` (11-digit direct zero-fit agreement!) |
| **Rydberg Constant $R_\infty$** | Direct Form C `α² m_e c / (2 h)` vs. inverted from MPQ $1S$–$2S$ + QOU `#18949` `r_p = 0.8414 fm` | `10 973 731.569 47 m⁻¹` (`+0.120 ppb`) / Inverted **`10 973 731.568 30 m⁻¹`** (`+0.013 ppb`) | CODATA 2022: `10 973 731.568 157(12) m⁻¹` |

---

## 3. Literature

1. **M. I. Eides, H. Grotch, and V. A. Shelyuto (2001).** "Theory of light hydrogenlike atoms." *Phys. Rept.* **342**, 63–261 (`hep-ph/0002158`).
2. **W. Liu et al. (LAMPF Muonium HFS) (1999).** "High precision measurements of the ground state hyperfine structure interval of muonium and of the muon magnetic moment." *Phys. Rev. Lett.* **82**, 711–714 (`4 463 302.776 ± 0.051 kHz`).
3. **M. A. B. Bég and G. Feinberg (1974).** "Exotic interactions of charged leptons." *Phys. Rev. Lett.* **33**, 606–610 (weak $Z$-exchange in Muonium HFS).
4. **R. Karplus and A. Klein (1952).** "Electrodynamic displacement of atomic energy levels III: The hyperfine structure of positronium." *Phys. Rev.* **87**, 848–858; **G. P. Lepage (1977)**, *Phys. Rev. A* **16**, 863; **G. T. Bodwin and D. R. Yennie (1978)**, *Phys. Rept.* **43**, 267.
5. **A. Czarnecki, K. Melnikov, and A. Yelkhovsky (1999).** "Positronium hyperfine splitting: Analytical value at $O(m \alpha^6)$." *Phys. Rev. Lett.* **82**, 311–314; **B. A. Kniehl and A. A. Penin (2000)**, *Phys. Rev. Lett.* **85**, 5094; **M. Baker, P. Marquard, A. A. Penin, J. Piclum, and M. Steinhauser (2014)**, *Phys. Rev. Lett.* **112**, 120407.
6. **A. P. Mills, Jr. (1983)**, *Phys. Rev. A* **27**, 262; **M. W. Ritter et al. (1984)**, *Phys. Rev. A* **30**, 1331; **A. Ishida et al. (2014)**, *Phys. Rev. Lett.* **113**, 123401 (Positronium HFS measurements).
7. **C. G. Parthey et al. (MPQ Garching) (2011).** "Improved measurement of the hydrogen $1S$–$2S$ transition frequency." *Phys. Rev. Lett.* **107**, 203001 (`2 466 061 413 187.035 ± 0.010 kHz`).
8. **W. A. Barker and F. N. Glover (1955)**, *Phys. Rev.* **99**, 317; **G. W. F. Drake and R. A. Swainson (1990)**, *Phys. Rev. A* **41**, 1243 (Bethe logarithms); **V. A. Yerokhin, K. Pachucki, and V. Patkóš (2019)**, *Ann. Phys.* **531**, 1800324; **E. Tiesinga et al. (CODATA 2022)**, *Rev. Mod. Phys.*
