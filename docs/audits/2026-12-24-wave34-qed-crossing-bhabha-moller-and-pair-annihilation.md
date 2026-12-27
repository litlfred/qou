# Lean Wave 34 Audit — Exact QED Mandelstam Crossing Symmetry, Universal 90° Perfect-Square Ratios & LEP-2 Two-Photon Annihilation Cutoff Bounds

- **Date:** 2026-12-24
- **Stage-`T2` Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/QEDCrossingBhabhaMollerAndAnnihilationBridge.lean`
- **Certified Producer:** `computations/standard_model/qed_crossing_bhabha_moller_and_annihilation_probe.py`
- **Certified Witness:** `computations/standard_model/qed-crossing-bhabha-moller-and-annihilation-bridge.witness.json`
- **Parameter Budget:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"` (zero free parameters; uses QOU's Form C Bloch $B_3$ fine-structure constant $\alpha(0)$ directly from proton-pinned $q_0$).

---

## 1. Executive Summary

Wave 34 completes the precision pure-QED scattering and crossing-symmetry suite alongside Wave 33 ($e^+e^- \to \mu^+\mu^-$ $\gamma$–$Z$ interference, `#19055`) and the Euler–Heisenberg / Klein–Nishina / Breit–Wheeler bridge (`#19045`):

1. **Unified Mandelstam Quartic Factorization & Exact Crossing Symmetry (Pure `[CommRing R]` Lean):**
   On the ultra-relativistic Mandelstam hyperplane $s + t + u = 0$, the spin-averaged unpolarized squared amplitudes (in units of $2 e^4$) of **Møller scattering** ($e^-e^- \to e^-e^-$) and **Bhabha scattering** ($e^+e^- \to e^+e^-$) satisfy exact $s \leftrightarrow u$ crossing (`bhabha_eq_moller_su_crossing`), identical-fermion $t \leftrightarrow u$ exchange symmetry (`moller_tu_exchange_symmetry`), and the **identical quartic factorization**:
   $$2 t^2 u^2 M_{\mathrm{M\o ller}} = (s^2 + t^2 + u^2)^2 = 2 s^2 t^2 M_{\mathrm{Bhabha}},$$
   immediately forcing strict positivity $M_{\mathrm{M\o ller}} > 0$, $M_{\mathrm{Bhabha}} > 0$, the exact kinematic crossing ratio
   $$u^2 M_{\mathrm{M\o ller}}(s, t, u) = s^2 M_{\mathrm{Bhabha}}(s, t, u),$$
   and the exact interference sign dichotomy in physical $s > 0, t < 0, u < 0$ kinematics: **constructive** $t$–$u$ interference ($+2 s^2 t u > 0$) in Møller versus **destructive** $s$–$t$ interference ($+2 u^2 s t < 0$) in Bhabha.

2. **Exact Universal $90^\circ$ Perfect-Square QED Ratios (`36 : 9 : 4 : 1` = `6² : 3² : 2² : 1²`):**
   At $\theta = 90^\circ$ ($t = u = -s/2$), all four flagship $2 \to 2$ QED processes lock into an exact sequence of perfect-square integers (certified over arbitrary ordered commutative rings in `qed_ninety_degree_universal_square_ratios`):

   | QED Process | Squared Amplitude $M(90^\circ)$ | Raw Ratio to $\mu^+\mu^-$ | Identical-Particle Factor | Measurable $d\sigma/d\Omega|_{90^\circ}$ Ratio |
   | :--- | :---: | :---: | :---: | :---: |
   | Møller $e^-e^- \to e^-e^-$ | $18$ | **$36 = 6^2$** | $1/2$ | **$18$** |
   | Bhabha $e^+e^- \to e^+e^-$ | $9/2$ | **$9 = 3^2$** | $1$ | **$9$** |
   | Pair annihilation $e^+e^- \to \gamma\gamma$ | $2$ | **$4 = 2^2$** | $1/2$ | **$2$** |
   | Dimuon $e^+e^- \to \mu^+\mu^-$ | $1/2$ | **$1 = 1^2$** | $1$ | **$1$** |

   Note the exact $4\times$ enhancement of raw Møller over Bhabha at $90^\circ$ ($M_{\mathrm{M\o ller}}/M_{\mathrm{Bhabha}} = (s/u)^2 = 4$, reduced to $2\times$ in the half-sphere differential cross section after the identical-electron factor $1/2$), arising directly from the $+8$ constructive vs $-1$ destructive interference term.

3. **Double Sensitivity Optimization at $90^\circ$ for Dimension-8 QED Cutoff Searches:**
   - By exact AM–GM (`pair_annihilation_minimum_at_ninety_degrees`), $t u (M_{\gamma\gamma} - 2) = (t - u)^2 \ge 0$, so the pure-QED pair-annihilation background is **uniquely minimized at $\theta = 90^\circ$** ($M_{\gamma\gamma} \ge 2$).
   - Simultaneously (`qed_cutoff_angular_maximality_at_ninety_degrees`), the unique $SU(2)_L \times U(1)_Y$-invariant dimension-8 QED cutoff modification $\frac{d\sigma}{d\Omega} = \left(\frac{d\sigma}{d\Omega}\right)_{\mathrm{QED}}\bigl(1 \pm \frac{s^2}{2\Lambda_\pm^4}(1 - \cos^2\theta)\bigr)$ has angular weight $1 - c^2 \in [0, 1]$ **uniquely maximized at $c = 0$ ($\theta = 90^\circ$)**.

4. **Exact Closed-Form Finite-$m_e$ Dirac Pair Annihilation Across All Three Energy Regimes (120-dps `flint.arb` + 105-dps `mpmath`, Zero Quadrature):**
   Using QOU's proton-pinned Form C Bloch $B_3$ fine-structure constant $\alpha(0)^{-1} = 137.03599917370$ (`-0.157σ` vs CODATA 2022 `137.035999177(21)`):
   - **LEP-2 Collider Regime (`182.7–206.6 GeV`, pure $\alpha(0)$ since both photons are on-shell with zero tree-level $Z$ exchange):**
     - `182.7 GeV`: $\sigma(|\cos\theta| < 0.90) = 7.979589\;\mathrm{pb}$, $\sigma(|\cos\theta| < 0.96) = 11.44310\;\mathrm{pb}$, $\sigma_{4\pi} = 95.91395\;\mathrm{pb}$.
     - `188.6 GeV`: $\sigma(|\cos\theta| < 0.90) = 7.488144\;\mathrm{pb}$, $\sigma(|\cos\theta| < 0.96) = 10.73834\;\mathrm{pb}$, $\sigma_{4\pi} = 90.23966\;\mathrm{pb}$.
     - `199.5 GeV`: $\sigma(|\cos\theta| < 0.90) = 6.692244\;\mathrm{pb}$, $\sigma(|\cos\theta| < 0.96) = 9.596989\;\mathrm{pb}$, $\sigma_{4\pi} = 81.01610\;\mathrm{pb}$.
     - `206.6 GeV`: $\sigma(|\cos\theta| < 0.90) = 6.240178\;\mathrm{pb}$, $\sigma(|\cos\theta| < 0.96) = 8.948704\;\mathrm{pb}$, $\sigma_{4\pi} = 75.75687\;\mathrm{pb}$.
     - Against LEP-2 EWWG (`Phys. Rept. 532 (2013) 119`) 95% CL bounds ($\Lambda_+ > 431\;\mathrm{GeV}$, $\Lambda_- > 339\;\mathrm{GeV}$, $m_{e^*} > 366\;\mathrm{GeV}$), the maximum $90^\circ$ dimension-8 QED deviation at $\sqrt{s} = 206.6\;\mathrm{GeV}$ is bounded to **$+2.64\%$** ($\Lambda_+$), **$-6.90\%$** ($\Lambda_-$), and **$+5.09\%$** ($m_{e^*}$).
   - **Relativistic Breit–Wheeler Detailed Balance (`#19045` Bridge):** Exact identity $2\beta^2 \sigma(e^+e^- \to \gamma\gamma) = \sigma(\gamma\gamma \to e^+e^-)$ verified to `< 10⁻¹⁰⁶` relative precision at both $\sqrt{s} = 2\;\mathrm{MeV}$ ($\beta = 0.8594$) and all four LEP-2 energies.
   - **Non-Relativistic Dirac (1930) Threshold & Parapositronium Decay:** At $\beta = 10^{-4}$, $\sigma v_{\mathrm{rel}} / (\pi r_e^2) = 1.00000001000$ (exact $1 + \beta^2$ threshold expansion). Feeding QOU's Form C $\alpha(0)$ into Dirac's threshold width + 1-loop Harris–Brown (1957) + 2-loop leading-log QED yields $\Gamma(p\text{-Ps} \to 2\gamma) = 7.989459\;\mathrm{ns}^{-1}$ versus Al-Ramadhan & Gidley (`7.9909 ± 0.0017 ns⁻¹`), a zero-fit pull of **`-0.848σ`**.

---

## 2. Formal Lean 4.24.0 Theorem Ledger (`QEDCrossingBhabhaMollerAndAnnihilationBridge.lean`)

All 29 theorems (plus 4 helper `def`s) are pure Stage-`T2` over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` with `0 sorry`, `0` custom axioms (`propext` / `Quot.sound` only), `0` `ℝ`/`ℂ`/`ℚ`/`[Field]`/`Matrix`/`Classical`, `0` transcendental-boundary hits, and `0/0/0` linter findings:

1. `bhabha_eq_moller_su_crossing` — exact $s \leftrightarrow u$ crossing between Bhabha and Møller cleared numerators.
2. `moller_tu_exchange_symmetry` — exact $t \leftrightarrow u$ identical-fermion exchange symmetry.
3. `mandelstam_sum_of_squares_identity` — $s^2 + t^2 + u^2 = 2(t^2 + tu + u^2)$ on $s + t + u = 0$.
4. `moller_cleared_num_quartic_factorization` — $2 \cdot \mathrm{mollerClearedNum}(s,t,u) = (s^2+t^2+u^2)^2$.
5. `bhabha_cleared_num_quartic_factorization` — $2 \cdot \mathrm{bhabhaClearedNum}(s,t,u) = (s^2+t^2+u^2)^2$.
6. `moller_amplitude_quartic_identity` — cleared $2 t^2 u^2 M_{\mathrm{M\o ller}} = (s^2+t^2+u^2)^2$.
7. `bhabha_amplitude_quartic_identity` — cleared $2 s^2 t^2 M_{\mathrm{Bhabha}} = (s^2+t^2+u^2)^2$.
8. `moller_bhabha_exact_crossing_ratio` — exact kinematic ratio $u^2 M_{\mathrm{M\o ller}} = s^2 M_{\mathrm{Bhabha}}$.
9. `mandelstam_quadratic_invariant_pos` — strict positivity $s^2 + t^2 + u^2 > 0$.
10. `moller_amplitude_pos` & `bhabha_amplitude_pos` — strict positivity $M_{\mathrm{M\o ller}} > 0$ and $M_{\mathrm{Bhabha}} > 0$.
11. `moller_bhabha_interference_sign_dichotomy` — constructive Møller ($2 s^2 t u > 0$) vs destructive Bhabha ($2 u^2 s t < 0$) interference.
12. `moller_at_ninety_degrees`, `bhabha_at_ninety_degrees`, `pair_annihilation_at_ninety_degrees`, `dimuon_at_ninety_degrees` — exact $90^\circ$ values `18`, `9/2`, `2`, `1/2`.
13. `qed_ninety_degree_universal_square_ratios` — all 6 exact pairwise ratios of **`36 : 9 : 4 : 1`** (`6^2 : 3^2 : 2^2 : 1^2`).
14. `qed_ninety_degree_identical_particle_diff_xsec_ratios` — all 6 exact measurable differential cross-section ratios **`18 : 9 : 2 : 1`**.
15. `pair_annihilation_amgm_gap` & `pair_annihilation_minimum_at_ninety_degrees` — exact AM–GM lower bound $M_{\gamma\gamma} \ge 2$ with equality iff $t = u$ ($90^\circ$).
16. `dimuon_minimum_at_ninety_degrees` — exact lower bound $2 M_{\mu\mu} \ge 1$ with equality iff $t = u$ ($90^\circ$).
17. `dirac_annihilation_threshold_and_ul_limits` & `dirac_annihilation_ninety_degree_velocity_bound` — exact finite-$m_e$ Dirac threshold ($b=0 \implies 2$), ultra-relativistic ($b=1 \implies 2(1+c^2)/(1-c^2)$), and $90^\circ$ velocity envelope $2 \le N(b, 0) \le 3$.
18. `pair_annihilation_breit_wheeler_detailed_balance` — exact sub-luminal ordering $\sigma_{\mathrm{BW}} < 2 \sigma_{e^+e^- \to \gamma\gamma}$ from $2\beta^2 \sigma_{e^+e^- \to \gamma\gamma} = \sigma_{\mathrm{BW}}$.
19. `qed_cutoff_angular_maximality_at_ninety_degrees` & `qed_cutoff_deviation_strict_suppression` — $0 \le 1 - c^2 \le 1$ uniquely maximized at $c = 0$, and strict $1/\Lambda^4$ suppression.
20. `nonvacuity_int_ninety_degree_witness`, `nonvacuity_int_off_ninety_witness`, and `wave34_qed_crossing_and_annihilation_capstone_package`.

---

## 3. Literature & Experimental References

1. **P. A. M. Dirac**, "On the annihilation of electrons and protons", *Proc. Cambridge Phil. Soc.* **26** (1930) 361–375 (original $e^+e^- \to 2\gamma$ annihilation cross section and threshold limit $\sigma v_{\mathrm{rel}} = \pi r_e^2$).
2. **C. Møller**, "Zur Theorie des Durchgangs schneller Elektronen durch Materie", *Ann. Phys.* **406** (1932) 531–585.
3. **H. J. Bhabha**, "The scattering of positrons by electrons with exchange on Dirac's theory of the positron", *Proc. Roy. Soc. Lond. A* **154** (1936) 195–206.
4. **V. B. Berestetskii, E. M. Lifshitz, and L. P. Pitaevskii**, *Quantum Electrodynamics* (Course of Theoretical Physics, Vol. 4, 2nd ed., Pergamon, 1982), §81 (Møller & Bhabha) and §88 (Two-photon pair annihilation, Eq. 88.9 & 88.11).
5. **M. E. Peskin and D. V. Schroeder**, *An Introduction to Quantum Field Theory* (Addison-Wesley, 1995), Ch. 5.
6. **I. Harris and L. M. Brown**, "Radiative corrections to pair annihilation", *Phys. Rev.* **105** (1957) 1656–1661.
7. **A. H. Al-Ramadhan and D. W. Gidley**, "New precision measurement of the decay rate of singlet positronium", *Phys. Rev. Lett.* **72** (1994) 1632–1635 ($\Gamma(p\text{-Ps}) = 7.9909 \pm 0.0017\;\mathrm{ns}^{-1}$).
8. **OPAL Collaboration** (G. Abbiendi et al.), "Multi-photon production in $e^+e^-$ collisions at $\sqrt{s} = 181\text{–}209\;\mathrm{GeV}$", *Eur. Phys. J. C* **26** (2003) 331–344 (`arXiv:hep-ex/0210016`) and *Phys. Lett. B* **465** (1999) 303 (`arXiv:hep-ex/9907064`).
9. **ALEPH, DELPHI, L3, OPAL & LEP Electroweak Working Group** (S. Schael et al.), "Electroweak Measurements in Electron-Positron Collisions at W-Boson-Pair Energies at LEP", *Phys. Rept.* **532** (2013) 119–244 (`arXiv:1302.3415`, QED cutoff limits $\Lambda_+ > 431\;\mathrm{GeV}$, $\Lambda_- > 339\;\mathrm{GeV}$, $m_{e^*} > 366\;\mathrm{GeV}$ at 95% CL).
10. **P. J. Mohr, D. B. Newell, B. N. Taylor, and E. Tiesinga**, "CODATA Recommended Values of the Fundamental Physical Constants: 2022", *Rev. Mod. Phys.* **97** (2025) 025002 ($\alpha(0)^{-1} = 137.035999177(21)$).
