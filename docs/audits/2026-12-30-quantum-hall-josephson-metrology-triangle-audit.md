# Audit & Preregistration: Quantum Metrology Triangle (`R_K = h/e²`, `K_J = 2e/h`, `K_J² R_K h = 4`), Vacuum Impedance–Fine-Structure Lock (`Z_0 = 2 α R_K`), Integer/Fractional (`ν = 1/(2m+1)`) Quantum Hall Topological Invariance, & QOU `α` Precision Cross-Check (`Rb` vs `Cs` Recoil vs Electron `g-2`)

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m19-qmt-qhe-josephson-2026-12-30`
- **Mission:** Quantum Metrology Triangle, Quantum Hall Invariance, & `α`-Recoil Precision Cross-Check (Mission 19)
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Clean Extension & Disjointness:** Strictly disjoint from `#21813` (electron `g-2`), `#21839` (`α` crossing), and cleanly extends landed `QuantumHallJosephsonAndImpedanceBridge` and `QuantumMetrologyAndAlphaRecoilBridge` without duplicating theorems by proving the exact linearized QMT triangle-closure defect identity `(1 + δ_J)(1 + δ_K)(1 + δ_S) - 1 = (δ_J + δ_K + δ_S) + O(δ²)`, exact graphene-vs-GaAs Hall universality cancellation, and exact cleared `1/2` atom-recoil error-transfer identity `2 d_α + d_α² = d_r`, while certifying all SI 2019 quantum standards, Laughlin/Jain plateaus, QOU `Z_0 = 2 α R_K` across Forms A, B, C (`#21857`), and the `5.5σ` `Rb` vs `Cs` recoil tension at 105-dps dual-engine precision (`0` quadrature calls).
- **Open Workitems (Honest Non-Retirement):** No open workitems are retired (`fake_retirements = 0`); Tier-2 SI 2019 exact constants, CODATA 2022, `Morel+2020` `Rb` vs `Parker+2018` `Cs` recoil, `Fan+2023` electron `g-2`, and `PTB/NIST/LNE` graphene-vs-GaAs `R_K` universality are explicitly quarantined via zero-global-instance Lean premises.

## Literature

Prior work in the repository and published external physics literature checked before derivation:

1. **Frozen upstream witnesses landed on `origin/main`:**
   - `#21857` (`computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json`): QOU proton-anchored `q_0` and `α^{-1}` Forms A (`137.0359993132`), B (`137.0359991269`), and C (`137.0359991737`).
   - `#21813` (`computations/standard_model/electron-ge2-and-koszul-mrho-hvp.witness.json`): Form C `α^{-1}` sub-ppb electron `g-2` lock.
   - `#21837` (`computations/standard_model/lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json`): QOU proton anchor `q_0` & Form C `α^{-1}`.

2. **External published physics literature (Comparison Boundary & Theoretical Foundations):**
   - **Quantum Hall Effect, Josephson Effect, & Topological Protection:**
     - K. von Klitzing, G. Dorda, and M. Pepper, Phys. Rev. Lett. **45**, 494 (1980).
     - B. D. Josephson, Phys. Lett. **1**, 251 (1962).
     - D. J. Thouless, M. Kohmoto, M. P. Nightingale, and M. den Nijs (TKNN), Phys. Rev. Lett. **49**, 405 (1982).
     - R. B. Laughlin, Phys. Rev. Lett. **50**, 1395 (1983).
   - **SI 2019, Quantum Metrology Triangle, & Graphene/GaAs Universality:**
     - BIPM, *The International System of Units (SI)*, 9th edition (2019): exact $h = 6.62607015 \times 10^{-34}\;\mathrm{J\cdot s}$, $e = 1.602176634 \times 10^{-19}\;\mathrm{C}$, $c = 299\,792\,458\;\mathrm{m/s}$.
     - E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), Rev. Mod. Phys. (2024): $\alpha^{-1} = 137.035999177(21)$, $Z_0 = 376.730313412(59)\;\Omega$.
     - H. Scherer and H. W. Schumacher, Ann. Phys. (Berlin) **531**, 1800371 (2019) (QMT closure review; $|\Delta_{\mathrm{QMT}}| \le 1.6 \times 10^{-7}$).
     - R. Ribeiro-Palau et al. (LNE/PTB), Nature Nanotech. **10**, 965 (2015); F. Lafont et al., Nature Commun. **6**, 6806 (2015) (graphene vs GaAs `R_K` universality $|\Delta R_K / R_K| \le 8.6 \times 10^{-11}$).
   - **Precision `α` Determinations (`Rb` vs `Cs` Recoil & Electron `g-2`):**
     - L. Morel, Z. Yao, P. Cladé, and S. Guellati-Khélifa, Nature **588**, 61 (2020): $\alpha^{-1}_{\mathrm{Rb}} = 137.035999206(11)$.
     - R. H. Parker, C. Yu, W. Zhong, B. Estey, and H. Müller, Science **360**, 191 (2018): $\alpha^{-1}_{\mathrm{Cs}} = 137.035999046(27)$ (`5.49σ` tension vs `Rb`!).
     - X. Fan, T. G. Myers, B. A. D. Sukra, and G. Gabrielse, Phys. Rev. Lett. **130**, 071801 (2023): $\alpha^{-1}_{g-2} = 137.035999166(15)$.

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`QuantumHallJosephsonMetrologyTriangleBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/QuantumHallJosephsonMetrologyTriangleBridge.lean).

1. **§1 Exact QMT Closure, Vacuum-Impedance Lock, & Linearized Closure Defect (`[CommRing R]` / `[IsStrictOrderedRing R]`):** Proves `K_J² R_K h = 4`, `e² μ_0 c = 2 α h`, and exact polynomial defect expansion `(1 + δ_J)(1 + δ_K)(1 + δ_S) - 1 = (δ_J + δ_K + δ_S) + (δ_J δ_K + δ_J δ_S + δ_K δ_S + δ_J δ_K δ_S)`.
2. **§2 Integer (`ν = n`) & Laughlin Fractional (`ν = 1/(2m+1)`) Hall Quantization & Material Universality:** Proves `n R_H(n) = R_K`, `R_H(1/3) = 3 R_K`, `R_H(1/5) = 5 R_K`, strict ordering `0 < R_H(n) < R_K < R_H(1/3) < R_H(1/5)` for `1 < n`, and sample-independent universality `R_1 = R_2`.
3. **§3 Exact `α`-Recoil `1/2` Error-Transfer Identity (`[CommRing R]`):** Proves `2 R_∞ m_atom r_0 (2 d_α + d_α² - d_r) = 0`.
4. **§4 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`).**

## Preregistered Falsification Assertions (105-dps Output, Dual FLINT 160 dps + mpmath 150 dps, Zero Quadrature)

1. `sympy_all_four_stage_t2_ring_defects_zero`: All four exact polynomial Stage-`T2` defects equal `0`.
2. `flint_160dps_vs_mpmath_150dps_cross_engine_agreement_below_1e_minus_135`: Max relative discrepancy across all `73` certified quantities is `8.666e-141` (`< 1e-135`, `0` quadrature calls).
3. `si2019_qmt_closure_exact`: `|K_J² R_K h - 4| = 0e-159 < 1e-135`, `|K_J Φ_0 - 1| < 1e-135`, `|G_0 R_K - 2| < 1e-135`, exact `R_K = 25812.80745930451... Ω`, `K_J = 483597.848416984... GHz/V`.
4. `laughlin_jain_qhe_ladder_and_z0_lock`: Exact `R_H(1/3) = 3 R_K`, `R_H(1/5) = 5 R_K`, `R_H(2/5) = (5/2) R_K`, strict 8-plateau ordering (`ν = 4, 2, 1, 2/3, 2/5, 1/3, 1/5, 1/7`), exact `Z_0 = 2 α R_K` & `μ_0 ε_0 c² = 1`, exact nonlinear recoil transfer `d_r = 2 d_α + d_α²`, and exact QMT closure defect polynomial expansion (`linear / nonlinear > 10⁹`).
5. **Isolated Experimental Comparison Boundary (strictly outside assertions):**
   - QOU Form C (`α⁻¹ = 137.03599917370`, `Z_0 = 376.7303134206 Ω`) sits at `+0.145σ` (`+0.0228 ppb`) vs CODATA 2022 `Z_0` (`376.730313412 ± 0.000000059 Ω`), `-0.157σ` vs CODATA 2022 `α⁻¹`, and `+0.513σ` vs Fan+2023 electron `g-2`.
   - Exact `Morel+2020 (Rb)` vs `Parker+2018 (Cs)` experimental recoil tension is `+5.488σ` (`+1.168 ppb` in `α⁻¹`, `-2.335 ppb` in `h/m_atom`), with QOU Form C strictly inside the `[Cs, Rb]` bracket (`-2.937σ` vs `Rb`, `+4.729σ` vs `Cs`).
6. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
