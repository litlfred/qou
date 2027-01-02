# Deep Reduction of the 3 Top-Level N-Table Root Choices (`N28`, `N47`, `N18`): Forced Algebra vs. Minimal Irreducible 5-Atom Kernel

**Date:** `2026-12-30`  
**Lean File:** [`TopLevelNTableRootChoicesN28N47N18ReductionBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/TopLevelNTableRootChoicesN28N47N18ReductionBridge.lean)  
**Dual-Engine Probe:** [`top_level_ntable_root_choices_n28_n47_n18_reduction_probe.py`](../../computations/standard_model/top_level_ntable_root_choices_n28_n47_n18_reduction_probe.py)  
**Stamped Witness:** [`top-level-ntable-root-choices-n28-n47-n18-reduction.witness.json`](../../computations/standard_model/top-level-ntable-root-choices-n28-n47-n18-reduction.witness.json)  
**Honesty Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `numerical_quadrature_calls = 0`; `intro-named-choices.md` untouched; all three roots (`N28`, `N47`, `N18`) and `F26` stay honestly active/OPEN.

---

## 1. Executive Summary — `3` Top-Level Roots → Exact `5`-Atom Irreducible Kernel

`folio/meqou-foundations/introduction/intro-named-choices.md` (line 71) identifies the top of QOU's entire open-question hierarchy as **three root choices**: **`N28`** (coframe soldering), **`N47`** (nuclear length unit), and **`N18`** (mass-tower extensivity). Integrating `#22040` (`D = 4` spacetime & `A_4^*` isotropy), `#21875` (`N_cal = 3`), `#22014` (`r_V = 3` unification & Witten parity), `#21902`, and `#21927`, this closure proves in pure Stage-`T2` Lean `v4.35.0` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`) **exactly which sub-clauses of each root are algebraically forced** and proves **constructive algebraic obstructions** isolating the **exact minimal irreducible kernel of `2 + 1 + 2 = 5` atomic premises**:

| Top-Level Root | Algebraically Forced Sub-Clauses (`0` Free Choices) | Constructive Obstruction Proved in Lean `v4.35.0` | Minimal Irreducible Atomic Kernel (`2 + 1 + 2 = 5`) |
|---|---|---|---|
| **`N28`** *(Coframe Soldering)* | `D = 4` fivefold spacetime lock (`#22040`), `A_4^*` quartic isotropy `(7-d, 1) = (3, 1)` (`c_s^2 = 1/6`), Lorentzian metric invariance across all `16` diagonal sign flips `s_a = ±1`, compact `SU_q(2)` spatial isotropy (`#21902`), and torsion-free Holst elimination (`R_Holst = 0` kills Barbero–Immirzi `1/γ`). | `E_+ = (1, 1, 1, 1)` and `E_- = (1, -1, 1, 1)` induce the **identical Lorentzian metric** `(1, -1, -1, -1)` while having strictly opposite orientation `det(E_+) = +1 ≠ -1 = det(E_-)` (`n28_coframe_orientation_z2_metric_invariance_and_obstruction`). | **`2` atoms:** (`N28-A`) $\mathbb{Z}_2$ coframe orientation sign `det(E) = ±1`; (`N28-B`) overall gravity soldering scale $\kappa$ (`F26`, OPEN). |
| **`N47`** *(Nuclear Length $\bar\lambda_\pi$)* | Clause (1) two-strand multiplicative range halving `2 a = λ_π` (`n47_two_strand_multiplicative_range_forced`), plus exact closed-form 3D pair-density `r^2 e^{-r/a}` moment ladder: `r_mode = 2a`, `r_mean = 3a`, `r_rms = 2√3 a`, `Var = 3a^2 > 0`, skewness `μ_3 = 6a^3 > 0`. | Same 3D density & same `a = λ_π/2` admit strictly separated spacings `0 < 4a^2 < 9a^2 < 12a^2` and FCC saturation densities `n_mode / n_mean = 27/8 = 3.375` (`0.500` vs `0.148 fm⁻³` at `λ_π = 1.4138 fm`) and `n_mean / n_rms = 8/(3√3) ≈ 1.540` (`n47_3d_pair_density_moment_ladder_and_obstruction`). | **`1` atom:** (`N47-A`) discrete estimator selector (`d = ⟨r⟩ = 3a` mean over `2a` mode / `2√3 a` RMS) for physical FCC nuclear spacing. |
| **`N18`** *(Mass-Tower Extensivity)* | Color rank `r_V = 3` (`#22014`), confining calibration count `N_cal = 3 ↔ k_conf = 1 ∧ m_irr = 1` (`#21875`), and **Clause (1) sign lock** `λ = q - q⁻¹ > 0 ↔ q > 1` (`0` free choices remaining in Clause (1)!). | **Clause (2):** For ANY invertible Hecke generator `(σ - q)(σ + q⁻¹) = 0` with `q > 1`, `σ^2 - 1 = h σ ≠ 0` strictly (`q_0^2 - 1 = 0.23205 > 0`), so Hecke braiding NEVER reduces to a scalar flip `τ^2 = 1` (`n18_clause2_hecke_never_scalar_flip_obstruction`). **Clause (3):** Cocycle defect `(1+x_1 K)(1+x_2 K) - (1+x_1 x_2 K)(1+K) = -K(1-x_1)(1-x_2) < 0` (`-0.22523` at `m=0, x=1/2`). | **`2` atoms:** (`N18-A`) Clause (2) scalar-flip level independence; (`N18-B`) Clause (3) piece-by-piece prime-link additivity. |

---

## 2. Certified Dual-Engine `128/120/85`-dps Values at Proton-Anchored $q_0$

- **Proton-anchored $q_0$:** `q_0 = 1.10997858275...`, `h(q_0) = 0.2090603516...`, `|Q(q_0)| = 0.0108968666...`.
- **`N47` 3D Pair-Density FCC Saturation Comparison (Isolated Empirical Context at $\bar\lambda_\pi = 1.4138\;\mathrm{fm}$):**
  - Mean spacing `d = 3a = (3/2) λ_π`: `n_FCC(mean) = 0.1483 fm⁻³` (closely tracking empirical nuclear saturation `n_0 ≈ 0.16 fm⁻³`),
  - Mode spacing `d = 2a = λ_π`: `n_FCC(mode) = 0.5005 fm⁻³` (`27/8 = 3.375×` denser — completely overshoots `n_0`!),
  - RMS spacing `d = 2√3 a = √3 λ_π`: `n_FCC(rms) = 0.0963 fm⁻³` (`1.540×` too dilute).
- **`N18` Clause (2) & Clause (3) Obstruction Amplitudes at $q_0$:**
  - Clause (2) Hecke non-involution gaps: `|σ_+^2 - 1| = q_0^2 - 1 = 0.23205245... > 0`, `|σ_-^2 - 1| = 1 - q_0^{-2} = 0.18834625... > 0`.
  - Clause (3) vacuum-normalized slot cocycle defect at `m = 0` (`K_0 = q_0^{-1}`) and `x_1 = x_2 = 1/2`: `-K_0 / 4 = -0.22522957... < 0`.

---

## Literature

- **A. Palatini (1919):** *Deduzione invariantiva delle equazioni gravitazionali dal principio di Hamilton*, Rend. Circ. Mat. Palermo **43**, 203–212 (1919).
- **S. Holst (1996):** *Barbero's Hamiltonian derived from a generalized Hilbert–Palatini action*, Phys. Rev. D **53**, 5966–5969 (1996).
- **P. Ehrenfest (1917):** *In what way does it become manifest in the fundamental laws of physics that space has three dimensions?*, Proc. Amsterdam Acad. **20**, 200–209 (1917).
- **V. F. R. Jones (1987):** *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. **126**, 335–388 (1987).
- **N. D. Cook (2010):** *Models of the Atomic Nucleus* (2nd ed., FCC close-packed nuclear lattice geometry and saturation density), Springer (2010).
- **S. Navas et al. (Particle Data Group) (2024):** *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).
- **QOU Cross-References:** `folio/meqou-foundations/introduction/intro-named-choices.md` (lines 8, 12, 13, 71), merged PR `#21875` (`GeneralQouCalibrationCountBridge`), merged PR `#21902` (`N69N28N47ActiveNTableClosureBridge`), open PR `#21927` (Active N-Table Wave 2), open PR `#22014` (`GenericQOUGaugeUnificationWeinbergAndStabilityBridge`), and open PR `#22040` (`GenericQOUAdStarIsotropyAndD4SpacetimeBridge`).
