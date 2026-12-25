# Wave-23 Vacuum Energy & Dispersion Audit: Precision Casimir Force (`-π²ℏc/(240 d⁴)`), Exact `ζ(-3) = 1/120` / `B_4 = -1/30` Regularization, Finite-`T` Lifshitz Crossover, & Casimir–Polder `1/R⁷` Retarded Potential

**Date:** 2026-12-24  
**Scope:** Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` formalization and 110/85-dps proton-pinned `python-flint` + `mpmath` + `SymPy` certification uniting QOU's zero-fit QED vacuum & SI 2019 metrology stack (`#18950` Form C `1/α`, `#18978` `ℏc, a_0`, `#19045` Euler–Heisenberg QED vacuum) across the electromagnetic Casimir effect, Boyer repulsion, finite-temperature Lifshitz crossover, and retarded Casimir–Polder dispersion forces.  
**Companion artifacts:**
- Lean 4 module: `folio/quantum-observable-universe/lean/QOU/StandardModel/CasimirForceZetaRegularizationAndPolderBridge.lean` (registered in `QOU.lean`; `0 sorry`, `0` custom axioms, `0 Matrix`, `0 [Field]`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, `0` `deriv`, `0` `s^2 = q`, `0` transcendental-boundary tokens)
- 110/85-dps certified producer: `computations/standard_model/casimir_force_zeta_regularization_and_polder_probe.py` (`with mp.workdps(110):` only, `probe-float64-guard --strict` CLEAN, zero `import math`, zero float64)
- 110/85-dps certified witness: `computations/standard_model/casimir-force-zeta-regularization-and-polder-bridge.witness.json` (`q0Anchor = "proton"`, `WORK_DPS = 110`, `OUT_DPS = 85`, `FLINT_DPS = 115`, `fitted_parameters = 0`, `selected = "none"`)

> **Register separation:** Per swarm coordination, this PR does not edit `folio/quantum-observable-universe/introduction/intro-named-choices.md` or any `*baseline*.json` file. All experimental Casimir benchmarks (Lamoreaux 1997, Mohideen–Roy 1998, Bressi et al. 2002) are strictly isolated under `comparison_boundary_experimental` and never enter any assertion.

---

## 1. Proved Stage-T2 Algebraic Theorems

| Pillar | Proved Lean Theorems | Exact Mathematical Content |
|---|---|---|
| **Euler–Maclaurin `ζ(-3) = 1/120` & EM Casimir Law** | `euler_maclaurin_b4_zeta_neg3_and_casimir_denominators`, `casimir_em_doubling_and_energy_pressure_relation` | From `30 B_4 = -1` and `4 ζ(-3) = -B_4`, proves `120 ζ(-3) = 1` and exact Casimir denominators (`720 = 6·120`, `240 = 2·120`, `1440 = 2·720`, `480 = 2·240`); proves `d P_EM = 3 E_EM`, exact EM 2-polarization doubling `P_EM = 2 P_sc < P_sc < 0`, and exact `16×` inverse-quartic doubling suppression (`16 P_EM(2d) = P_EM(d)`). |
| **Boyer `7/8` Repulsion & PFA Sphere–Plate** | `boyer_repulsive_seven_eighths_ratio`, `casimir_pfa_sphere_plate_relation` | Proves exact Boyer mixed-BC ratio `8 P_Boyer = -7 P_Cas` and strict repulsion `P_Cas < 0 < P_Boyer < -P_Cas`; proves exact PFA sphere–plate identities `F_PFA = 2 π R E_Cas`, `3 F_PFA = 2 π R d P_Cas`, and `3 A F_PFA = 2 π R d F_par`. |
| **Finite-`T` Lifshitz Enhancement & Classical `ζ(3)` Limit** | `casimir_thermal_low_T_enhancement_and_classical_limit` | Proves the exact Brown–Maclay (1969) low-`T` Stefan–Boltzmann cavity-subtraction identity `3 π⁴ P_lowT = (3 π⁴ + ξ⁴) P_0` (`ξ ℏc = 2 π d k_B T`), certifying strict finite-`T` enhancement `P_lowT < P_0 < 0` and strict attraction of the classical `ζ(3)` high-`T` limit `4 π d³ P_cl = -ζ(3) k_B T < 0`. |
| **Casimir–Polder `1/R⁷` & Hydrogen `2 α_H = 9 a_0³`** | `casimir_polder_retarded_and_hydrogen_polarizability` | Proves `V_EE < 0 < V_EM` (`-23/(4π)` vs. Feinberg–Sucher `+7/(4π)` repulsive cross term, `23 V_EM = -14 V_EE` at equal polarizabilities), and exact hydrogen `2 α_H = 9 a_0³` substitution yielding `16 π R⁷ V_HH = -1863 ℏc a_0⁶` (`23 × 81 = 1863`). |

---

## 2. Certified 110/85-dps Casimir, Lifshitz & Casimir–Polder Summary (`python-flint` + `mpmath` + `SymPy`)

All 6/6 assertions PASS (`max_mp_vs_flint_rel_diff < 1e-105`, `max_flint_rel_radius < 1e-108`, proton-pinned $q_0$ agrees with `heavy-quark-unification-rg.witness.json` to `1.38e-85`):

1. **Zero-Temperature & Room-Temperature ($T = 300\;\mathrm{K}$, $\lambda_T = 1.21482\;\mu\mathrm{m}$) Parallel-Plate Casimir Pressure:**
   - **$d = 0.5\;\mu\mathrm{m}$:** $P_0 = -20.802\;\mathrm{mPa}$, $P_{300\mathrm{K}} = -20.804\;\mathrm{mPa}$ (`+0.010%` thermal boost, matching $1 + \frac{1}{3}(\xi/\pi)^4$ to `< 1e-17`!).
   - **$d = 1.0\;\mu\mathrm{m}$:** $P_0 = -1.300\,126\;\mathrm{mPa}$ ($\mathcal{E}_0 = -0.4334\;\mathrm{nJ/m}^2$, Boyer repulsive $+1.137\,610\;\mathrm{mPa}$, scalar $-0.650\,063\;\mathrm{mPa}$), $P_{300\mathrm{K}} = -1.3022\;\mathrm{mPa}$ (`+0.16%`).
   - **$d = 3.0\;\mu\mathrm{m}$:** $P_0 = -0.016\,051\;\mathrm{mPa}$, $P_{300\mathrm{K}} = -0.017\,931\;\mathrm{mPa}$ (`+11.71%` thermal crossover!).
   - **$d = 10.0\;\mu\mathrm{m}$:** $P_{300\mathrm{K}} / P_{\mathrm{cl}} = 1.000\,02$ (pure classical $-\frac{\zeta(3) k_B T}{4\pi d^3}$ asymptote to `< 20 ppm`!).
2. **Proximity Force Approximation (PFA) Benchmarks:**
   - Lamoreaux (1997, $R = 11.3\;\mathrm{cm}, d = 1.0\;\mu\mathrm{m}$): $F_{\mathrm{PFA}} = -0.3077\;\mathrm{nN}$.
   - Mohideen–Roy (1998, $R = 98\;\mu\mathrm{m}, d = 0.1\;\mu\mathrm{m}$): $F_{\mathrm{PFA}} = -266.85\;\mathrm{pN}$.
3. **Casimir–Polder $1/R^7$ Retarded Potential for Hydrogen ($\alpha_H = \frac{9}{2} a_0^3$):**
   - Exact London-to-Casimir–Polder retardation crossover: $R_{\mathrm{ret}} = \frac{1863}{16\pi\alpha C_6^{\mathrm{H\text{--}H}}} a_0 = 781.50\,a_0 = 41.355\;\mathrm{nm}$, cleanly separating short-range London ($R = 10\;\mathrm{nm}$) from retarded Casimir–Polder ($R = 50, 100\;\mathrm{nm}$).

---

## 3. Literature

1. **H. B. G. Casimir (1948).** "On the attraction between two perfectly conducting plates." *Proc. Kon. Ned. Akad. Wetensch.* **51**, 793–795.
2. **H. B. G. Casimir and D. Polder (1948).** "The Influence of Retardation on the London–van der Waals Forces." *Phys. Rev.* **73**, 360–372.
3. **E. M. Lifshitz (1956)**, *Sov. Phys. JETP* **2**, 73; **L. S. Brown and G. J. Maclay (1969)**, *Phys. Rev.* **184**, 1272 (exact finite-`T` Matsubara sum & low-`T` Stefan–Boltzmann duality).
4. **T. H. Boyer (1974).** "Van der Waals forces and zero-point energy for dielectric and permeable materials." *Phys. Rev. A* **9**, 2078–2084 (`+7/8` repulsive mixed-BC Casimir force).
5. **G. Feinberg and J. Sucher (1970).** "General Theory of the van der Waals Interaction: A Model-Independent Approach." *Phys. Rev. A* **2**, 2395 (`23/(4π)` electric vs. `7/(4π)` magnetic-electric repulsive cross term).
6. **S. K. Lamoreaux (1997)**, *Phys. Rev. Lett.* **78**, 5; **U. Mohideen and A. Roy (1998)**, *Phys. Rev. Lett.* **81**, 4549; **G. Bressi, G. Carugno, R. Onofrio, and G. Ruoso (2002)**, *Phys. Rev. Lett.* **88**, 041804 (`-1.22 ± 0.18 mPa μm⁴` parallel-plate measurement).
7. **A. Dalgarno and J. T. Lewis (1955)**, *Proc. R. Soc. A* **233**, 70 (`α_H = 9/2 a_0^3`); **Z.-C. Yan, J. F. Babb, A. Dalgarno, and G. W. F. Drake (1996)**, *Phys. Rev. A* **54**, 2824 (`C_6^{H-H} = 6.4990267054 a.u.`); **M. Bordag, G. L. Klimchitskaya, U. Mohideen, and V. M. Mostepanenko (2009)**, *Advances in the Casimir Effect*, Oxford University Press.
