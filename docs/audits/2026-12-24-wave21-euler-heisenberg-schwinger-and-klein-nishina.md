# Wave-21 Strong-Field & Nonlinear QED Audit: Schwinger Critical Fields (`E_S, B_S`), Euler–Heisenberg Effective Action (`4:7` Vacuum Birefringence & `973/(10125π)` Light-by-Light Scattering), Klein–Nishina & Breit–Wheeler Threshold

**Date:** 2026-12-24  
**Scope:** Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` formalization and 110/85-dps proton-pinned `python-flint` + `mpmath` + `SymPy` certification uniting QOU's zero-fit QED stack (`#18950` Form C `1/α`, `#18978` SI 2019 metrology `m_e, r_e, σ_T`, `#18960` `a_e`, `#19039` leptonic QED spectroscopy) across strong-field vacuum breakdown, nonlinear Euler–Heisenberg QED, Compton scattering, and two-photon pair creation.  
**Companion artifacts:**
- Lean 4 module: `folio/quantum-observable-universe/lean/QOU/StandardModel/EulerHeisenbergSchwingerAndKleinNishinaBridge.lean` (registered in `QOU.lean`; `0 sorry`, `0` custom axioms, `0 Matrix`, `0 [Field]`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, `0` `deriv`, `0` `s^2 = q`, `0` transcendental-boundary tokens)
- 110/85-dps certified producer: `computations/standard_model/euler_heisenberg_schwinger_and_klein_nishina_probe.py` (`with mp.workdps(110):` only, `probe-float64-guard --strict` CLEAN, zero `import math`, zero float64)
- 110/85-dps certified witness: `computations/standard_model/euler-heisenberg-schwinger-and-klein-nishina-bridge.witness.json` (`q0Anchor = "proton"`, `WORK_DPS = 110`, `OUT_DPS = 85`, `FLINT_DPS = 115`, `fitted_parameters = 0`, `selected = "none"`)

> **Register separation:** Per swarm coordination, this PR does not edit `folio/quantum-observable-universe/introduction/intro-named-choices.md` or any `*baseline*.json` file. All observational benchmarks (magnetar SGR 1806–20, PVLAS birefringence limits, ATLAS/CMS UPC Pb–Pb light-by-light observations) are strictly isolated under `comparison_boundary_experimental` and never enter any assertion.

---

## 1. Proved Stage-T2 Algebraic Theorems

| Pillar | Proved Lean Theorems | Exact Mathematical Content |
|---|---|---|
| **Euler–Heisenberg `4 : 7` Vacuum Birefringence** | `euler_heisenberg_four_seven_birefringence` | From cleared `90 π B_S² δn_∥ = 7 α B²` and `90 π B_S² δn_⊥ = 4 α B²`, proves exact `4 δn_∥ = 7 δn_⊥` (`7/4` ratio), exact Cotton–Mouton difference `30 π B_S² (δn_∥ - δn_⊥) = α B²`, and strict ordering `0 < δn_⊥ < δn_∥` for every `B ≠ 0`. |
| **`139`-Helicity Factorization & `973 / (10125 π)` Light-by-Light Scattering** | `mandelstam_massless_quartic_identity`, `euler_heisenberg_139_helicity_and_973_over_10125` | Proves exact massless Mandelstam quartic identity `(s² + t² + u²)² = 2 (s⁴ + t⁴ + u⁴)` and CM factor `2 (s² + t² + u²) = s² (3 + cos²θ)`; exact 16-helicity factorization yielding `(c₁ + c₂)² + 2(c₁ - c₂)² = 139` at spinor QED `(4, 7)`; and exact angular-integration reduction `139 * 112 / (180² * 5) = 973 / 10125` (`973 = 139 × 7`, `10125 = 45² × 5`). |
| **Klein–Nishina Suppression & Breit–Wheeler Threshold** | `klein_nishina_taylor_strict_suppression`, `breit_wheeler_pair_threshold` | Proves exact sum-of-squares certificate `133 (10 - knCubic10x x) = x ((133 x - 26)² + 1984)`, proving the cubic Klein–Nishina Taylor approximant lies strictly below Thomson (`< 1`) for EVERY `x > 0`; proves exact Breit–Wheeler threshold `4 m_e² ≤ 4 ω₁ ω₂ ↔ m_e² ≤ ω₁ ω₂` and unique threshold minimization at head-on collision `cos θ = -1`. |
| **Schwinger Critical Fields & Magnetar Supercriticality** | `schwinger_critical_field_and_magnetar_supercriticality` | Proves exact `E_S = c B_S` from cleared `e ℏ E_S = m_e² c³`, `e ℏ B_S = m_e² c²`, plus supercritical amplification `20 B_S < B → 400 B_S² < B²`. |

---

## 2. Certified 110/85-dps Strong-Field & Nonlinear QED Summary (`python-flint` + `mpmath` + `SymPy`)

All 6/6 assertions PASS (`max_mp_vs_flint_rel_diff < 1e-100`, `max_flint_rel_radius < 1e-105`, proton-pinned $q_0$ agrees with `heavy-quark-unification-rg.witness.json` to `1.38e-85` and Thomson $\sigma_T$ agrees with `#18978` to `< 1e-84`):

1. **Schwinger Critical Fields & Instanton Pair Production:**
   - $E_S = 1.323\,285\,5 \times 10^{18}\;\mathrm{V/m}$, $B_S = 4.414\,005\,0 \times 10^{9}\;\mathrm{T}$ (`4.414 × 10^{13} G`).
   - Magnetar SGR 1806–20 ($B \sim 10^{11}\;\mathrm{T}$): $B / B_S = 22.655 > 20$, $(B/B_S)^2 = 513.26 > 400$.
   - Exact Schwinger instanton rate $\tilde\Gamma(\eta) = \frac{\eta^2}{4\pi^3} \mathrm{Li}_2(e^{-\pi/\eta})$ certified to 110 dps at $\eta = E/E_S \in \{0.1, 0.5, 1, 2, 10\}$ (`1.83 × 10⁻¹⁸` at $\eta = 0.1$ → `3.50 × 10⁻¹` at $\eta = 10$).
2. **Euler–Heisenberg `4 : 7` Vacuum Birefringence & Light-by-Light Cross Section:**
   - $\Delta n = \delta n_\parallel - \delta n_\perp = \frac{\alpha}{30\pi}(B/B_S)^2$: `3.974 × 10⁻²²` at $B = 10\;\mathrm{T}$ (PVLAS / BMV / VMB@CERN), `3.974 × 10⁻²⁰` at $B = 100\;\mathrm{T}$, `7.743 × 10⁻⁵` at $B = B_S$; exact $\delta n_\parallel / \delta n_\perp = 7/4$.
   - Low-energy $\gamma\gamma \to \gamma\gamma$: $\sigma_{\gamma\gamma}(\omega) = \frac{973}{10125\pi}\alpha^2 r_e^2 (\omega/m_e)^6 = 1.2935 \times 10^{-7}\;\mathrm{b} \times (\omega/m_e)^6$ (`7.3 × 10⁻⁴² b` at $1\;\mathrm{eV}$, `7.3 × 10⁻¹⁸ b` at $10\;\mathrm{keV}$, `2.021 nb` at $\omega = 0.5\,m_e$).
3. **Klein–Nishina Compton Cross Section ($\sigma_T = 665.2459\;\mathrm{mb}$):**
   - Strictly decreasing: `663.919 mb` ($x = 0.001$), `652.275 mb` ($x = 0.01$), `559.956 mb` ($x = 0.1$), `286.540 mb` ($x = 1$), `81.665 mb` ($x = 10$), `14.310 mb` ($x = 100$), `2.022 mb` ($x = 1000$).
4. **Breit–Wheeler Pair Production ($\gamma\gamma \to e^+e^-$):**
   - Exact certified peak: $\beta_* = 0.701\,316\,59$, $\omega_*/m_e = 1.402\,819\,77$ ($\sqrt{s}_* = 2.805\,639\,55\,m_e$), $\sigma_{\mathrm{BW}}^{\max} / \sigma_T = 0.255\,639\,56$ (`170.063 mb`).
   - EBL attenuation for a $1\;\mathrm{TeV}$ $\gamma$-ray: head-on threshold $\omega_{\mathrm{EBL}} = 0.2611\;\mathrm{eV}$ ($\lambda = 4.748\;\mu\mathrm{m}$), peak absorption at $\omega_{\mathrm{EBL}} = 0.5139\;\mathrm{eV}$ ($\lambda = 2.413\;\mu\mathrm{m}$).

---

## 3. Literature

1. **W. Heisenberg and H. Euler (1936).** "Folgerungen aus der Diracschen Theorie des Positrons." *Z. Phys.* **98**, 714–732; **H. Euler and B. Kockel (1935)**, *Naturwiss.* **23**, 246.
2. **J. Schwinger (1951).** "On Gauge Invariance and Vacuum Polarization." *Phys. Rev.* **82**, 664–679.
3. **R. Karplus and M. Neuman (1951).** "The Scattering of Light by Light." *Phys. Rev.* **83**, 776–784 (`973 / (10125 π)` low-energy cross section).
4. **O. Klein and Y. Nishina (1929).** "Über die Streuung von Strahlung durch freie Elektronen nach der neuen relativistischen Quantendynamik von Dirac." *Z. Phys.* **52**, 853–868.
5. **G. Breit and J. A. Wheeler (1934).** "Collision of Two Light Quanta." *Phys. Rev.* **46**, 1087–1091.
6. **G. V. Dunne (2004).** "Heisenberg–Euler Effective Lagrangians: Basics and Extensions." *Ian Kogan Memorial Collection*, `hep-th/0406216`; **V. B. Berestetskii, E. M. Lifshitz, and L. P. Pitaevskii (1982)**, *Quantum Electrodynamics*, §127.
7. **ATLAS Collaboration (2019)**, *Phys. Rev. Lett.* **123**, 052001 (`78 ± 15 nb` UPC Pb–Pb light-by-light); **CMS Collaboration (2019)**, *Phys. Lett. B* **797**, 134826; **PVLAS Collaboration (2020)**, *Phys. Rept.* **871**, 1–74; **V. M. Kaspi and A. M. Beloborodov (2017)**, *Annu. Rev. Astron. Astrophys.* **55**, 261 (magnetar SGR 1806–20).
