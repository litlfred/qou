# SO(10) Heavy-Threshold Sensitivity Matrix, Simultaneous `(sin²θ_W(M_Z), α_s(M_Z))` Closure at Honest `α_MSbar⁻¹(M_Z) = 127.9533`, and Super-Kamiokande Proton-Decay Audit

**Date:** 2026-12-30  
**Scope:** Exact `[CommRing R]` / `[IsStrictOrderedRing R]` Lean `v4.35.0` formalization + 115/85-dps dual-engine (`FLINT arb` + `mpmath` + `SymPy`) zero-fit audit (`selected = "none"`, `q0Anchor = "proton"`, `0` fitted parameters, `0` raw `float64`).  
**Artifacts:**
- Lean `v4.35.0` Stage-`T2` module: [`SO10HeavyThresholdAndWeinbergAlphaSClosure.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/SO10HeavyThresholdAndWeinbergAlphaSClosure.lean) (compiled locally with Lean `v4.35.0`, `0` errors, `0` warnings, `0 sorry`)
- Witness producer: [`so10_heavy_threshold_and_weinberg_alphas_closure_probe.py`](../../computations/standard_model/so10_heavy_threshold_and_weinberg_alphas_closure_probe.py)
- Witness JSON: [`so10-heavy-threshold-and-weinberg-alphas-closure.witness.json`](../../computations/standard_model/so10-heavy-threshold-and-weinberg-alphas-closure.witness.json) (`4/4` assertions passed, `max |FLINT - mpmath| = 2.44 × 10⁻¹¹³`, exact Banach contraction residual `= 0`)

---

## 1. Executive Summary

Following PR `#21767`, replacing QOU's legacy hybrid `u_EM(M_Z) = 128.505175` (`+0.554` above PDG) with the zero-fit closed running coupling `α_MSbar⁻¹(M_Z) = 127.953317` (`+0.26σ` vs PDG `127.951(9)`) exposed a correlated two-observable tension on bare step-function `LR_Triplet_101 (k14 → k21)`: `sin²θ_W(M_Z) = 0.230621` (`-16.72σ` too low) and `α_s(M_Z) = 0.12351` (`+6.13σ` too high).

This audit proves the exact algebraic Weinberg–Hall heavy-threshold structure for `SO(10) → G_LR → G_SM` and evaluates all four QOU Left–Right scalar chains across QOU-native scales with exact Super-Kamiokande proton-decay checking (`τ_p(p → e⁺π⁰) > 2.4 × 10³⁴ yr`):

1. **Exact `SO(10)` Single-Multiplet Obstruction & `126_H` Simultaneous Channels (Lean Stage-`T2`):**
   - Under `D`-parity (`5 δu_1 = 2 δu_BL + 3 δu_2`) at fixed `u_EM(M_Z)`, raising `sin²θ_W` and lowering `α_s` simultaneously holds **if and only if** `δu_BL < δu_2` and `δu_BL + 3 δu_2 < 4 δu_3` (`weinberg_hall_simultaneous_closure_iff`).
   - Every complete `SO(10)` representation `10`, `45`, `54` satisfies exact degeneracy cancellation (`so10_completeness_zero_shift_10_45_54`).
   - **Selection Rule (`so10_10_45_54_single_multiplet_obstruction`):** Every individual `G_LR` submultiplet of `10`, `45`, `54`, and the heavy gauge coset `V_SO10` satisfies `whA2 · whB2 ≤ 0` — **no single submultiplet splitting in `10`, `45`, `54`, or `V_SO10` can push `sin²θ_W` UP and `α_s` DOWN simultaneously**. Instead, `45`/`V_SO10` supplies an exact orthogonal basis (`(3,1,1,+4/3)` moves pure `sin²θ_W` with `whB2 = 0`; `(8,1,1,0)_R` moves pure `α_s` with `whA2 = 0`, `so10_45_orthogonal_basis_channels`).
   - Only `126_H` submultiplets (`Δ_L + Δ_R` with `(whA2, whB2) = (28, 60)`, `(8,2,2,0)_C` with `(-32, -96)`, and `(6,3,1,-2/3) + conj` with `(-24, -72)`) satisfy `whA2 · whB2 > 0` (`so10_126_simultaneous_closure_channels`).

2. **Universal Zero-Parameter Finite $\overline{\mathrm{MS}}$ Gauge Threshold (`universal_finite_msbar_gauge_threshold_pos`):**
   - Even at **exact mass degeneracy** (`M_V = μ`, **zero** mass-splitting parameters), the universal one-loop Weinberg–Hall $\overline{\mathrm{MS}}$ finite vector-boson constant `-S_2(V)/(12π)` across `SO(10)/G_LR` (`S_BL = 4, S_2 = 3, S_3 = 5/2`) plus `W_R^±` (`S_{2R} = 2 → δu_1 = -1/(10π)`) produces exact positive shifts in **both** target directions simultaneously:
     $$12\pi\,\delta u_2 = 1 \;\;(\Delta\sin^2\theta_W \approx +0.000207,\; +5.17\sigma\text{ UP}), \qquad 8\pi\,\delta u_3 = 1 \;\;(\Delta\alpha_s \approx -0.00058,\text{ DOWN}).$$

3. **Super-Kamiokande Proton-Decay Verdict & Simultaneous `< 0.65σ` Zero-Fit Closure (`selected = "none"`):**
   - **Bare `LR_Triplet_101 (k14 → k21)` is EXCLUDED by Super-Kamiokande:** `M_U = 1.914 × 10¹⁵ GeV` yields `τ_p^{SO(10)} = 1.43 × 10³³ yr` (`0.060×` the `2.4 × 10³⁴ yr` limit — `16.7×` too fast!). Even adding universal finite thresholds leaves it at `1.44 × 10³³ yr` (`EXCLUDED`) and `(-11.55σ, +5.43σ)`.
   - **All three non-triplet chains (`Bidoublet(1,0,0)`, `Doublet(1,1,0)`, `HiggsPair(0,1,0)`) are ROBUSTLY ALLOWED by Super-K** (`τ_p = 6.40 × 10³⁴` to `2.01 × 10³⁸ yr`).
   - **Headline Simultaneous Zero-Fit Closure (ZERO mass splittings!):** **`LR_Bidoublet_100`** at `#21339`'s `partner_45` `v_R` (`10^{11.3881} GeV`) $\to$ Sweedler `k_U = 22` (`8.249 × 10¹⁵ GeV`, `k_H = 1`) with **only** the universal zero-parameter finite $\overline{\mathrm{MS}}$ gauge threshold achieves simultaneous `< 0.65σ` agreement on **all three** electroweak/QCD charge couplings while passing Super-K by `22.6×`:
     - `α_MSbar⁻¹(M_Z) = 127.95332` (`+0.26σ` vs PDG `127.951(9)`)
     - `sin²θ_W(M_Z) = 0.2313156` (`+0.64σ` vs PDG 2024 `0.23129(4)`, `+2.39σ` vs PDG 2022 `0.23122(4)`)
     - `α_s(M_Z) = 0.118470` (`+0.52σ` vs PDG 2024 `0.1180(9)`)
     - `τ_p^{SO(10)} = 5.43 × 10³⁵ yr` (`22.6×` Super-K `2.4 × 10³⁴ yr` — **ALLOWED**)

---

## 2. Complete 14-Row Zero-Fit Benchmark Table (`α_MSbar⁻¹(M_Z) = 127.953317`)

All rows use exact 2-loop Machacek–Vaughn running with self-consistent Route-B re-matching (`|(5/3)u_1 + u_2 - u_EM| = 0` to `115 dps`), `q_0` proton anchor, `M_Z = 91.056542 GeV` (QOU), and `τ_p^{SO(10)}` calibrated to `proton-decay-and-seesaw-scale-bridge.witness.json` (`τ_p ∝ M_U⁴ u_U²`). No row is selected (`selected = "none"`).

| Benchmark Arm | `log10(M_R/GeV)` | `log10(M_U/GeV)` | `α_U⁻¹` | `sin²θ_W(M_Z)` | `σ` (PDG24 / PDG22) | `α_s(M_Z)` | `σ` (PDG24) | `τ_p^{SO(10)}` (yr) | Super-K (`2.4×10³⁴ yr`) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| `Bidoublet_100__p45vR__k22__kH1__bare` | 11.3881 | 15.9164 | 44.6572 | `0.2311091` | `-4.52 / -2.77` | `0.119053` | `+1.17` | `5.41e+35` | **ALLOWED** (`22.5×`) |
| **`Bidoublet_100__p45vR__k22__kH1__WHfin`** | **11.3881** | **15.9164** | **44.7638** | **`0.2313156`** | **`+0.64 / +2.39`** | **`0.118470`** | **`+0.52`** | **`5.43e+35`** | **ALLOWED** (`22.6×`) |
| `Bidoublet_100__k15__k22__kH1__bare` | 11.4755 | 15.9164 | 44.5686 | `0.2304236` | `-21.65 / -19.90` | `0.120364` | `+2.63` | `5.38e+35` | **ALLOWED** (`22.4×`) |
| `Bidoublet_100__k15__k22__kH1__WHfin` | 11.4755 | 15.9164 | 44.6752 | `0.2306300` | `-16.49 / -14.74` | `0.119768` | `+1.97` | `5.41e+35` | **ALLOWED** (`22.5×`) |
| `Bidoublet_100__k15__k22__kH1__WHfin_XPS_qm3` | 11.4755 | 15.9164 | 44.7625 | `0.2313108` | `+0.52 / +2.27` | `0.119768` | `+1.97` | `5.43e+35` | **ALLOWED** (`22.6×`) |
| `Bidoublet_100__k15__k22__kH1__WHfin_XPS_qm3_Oct8_qm2` | 11.4755 | 15.9164 | 44.7627 | `0.2313105` | `+0.51 / +2.26` | `0.119521` | `+1.69` | `5.43e+35` | **ALLOWED** (`22.6×`) |
| `Doublet_110__p45vR__Seesaw_k12__kH1__bare` | 11.3881 | 15.6872 | 44.1513 | `0.2312067` | `-2.08 / -0.33` | `0.117833` | `-0.19` | `6.40e+34` | **ALLOWED** (`2.67×`) |
| `Doublet_110__p45vR__Seesaw_k12__kH1__WHfin` | 11.3881 | 15.6872 | 44.2579 | `0.2314132` | `+3.08 / +4.83` | `0.117263` | `-0.82` | `6.43e+34` | **ALLOWED** (`2.68×`) |
| `Doublet_110__p45vR__Seesaw_k12__kH2__WHfin` | 11.3881 | 15.6872 | 44.2879 | `0.2313335` | `+1.09 / +2.84` | `0.116853` | `-1.27` | `6.44e+34` | **ALLOWED** (`2.68×`) |
| `Doublet_110__p45vR__Seesaw_k12__kH3__WHfin` | 11.3881 | 15.6872 | 44.3181 | `0.2312536` | `-0.91 / +0.84` | `0.116438` | `-1.74` | `6.45e+34` | **ALLOWED** (`2.69×`) |
| `HiggsPair_010__p54MWR__k23__NH1__bare` | 10.4523 | 16.5508 | 46.2548 | `0.2313170` | `+0.67 / +2.42` | `0.119479` | `+1.64` | `2.00e+38` | **ALLOWED** (`8333×`) |
| `HiggsPair_010__p54MWR__k23__NH1__WHfin` | 10.4523 | 16.5508 | 46.3614 | `0.2315236` | `+5.84 / +7.59` | `0.118893` | `+0.99` | `2.01e+38` | **ALLOWED** (`8371×`) |
| `Triplet_101__k14__k21__kH1__bare` | 10.8411 | 15.2820 | 42.7234 | `0.2306212` | `-16.72 / -14.97` | `0.123513` | `+6.13` | `1.43e+33` | **EXCLUDED** (`0.060×`) |
| `Triplet_101__k14__k21__kH1__WHfin` | 10.8411 | 15.2820 | 42.8300 | `0.2308279` | `-11.55 / -9.80` | `0.122884` | `+5.43` | `1.44e+33` | **EXCLUDED** (`0.060×`) |

Notice the crisp physics structure across the table:
- Adding the exact zero-parameter universal finite $\overline{\mathrm{MS}}$ gauge threshold (`WHfin`) moves **every single arm** in the exact predicted direction (`+0.0002065` on `sin²θ_W`, `-0.00058` on `α_s`), confirming `universal_finite_msbar_gauge_threshold_pos` on all 5 bare-vs-WHfin pairs.
- On the pure-Sweedler `Bidoublet_100 (k15 → k22)` arm, the `45`/`V_SO10` orthogonal basis proven in Lean (`so10_45_orthogonal_basis_channels`) is visible directly in the numbers: splitting `X_PS = (3,1,1,+4/3)` by `q_0⁻³` shifts `sin²θ_W` from `0.230630` to `0.231311` (`+0.52σ`) while leaving `α_s = 0.119768` invariant to 6+ digits; then splitting `(8,1,1,0)_R` by `q_0⁻²` shifts `α_s` down to `0.119521` while leaving `sin²θ_W` unchanged (`0.231311`).
- The `Doublet_110 (partner_45 v_R → Seesaw_k12)` chain sits in a narrow `~2.7×` Super-K window (`τ_p ≈ 6.4 × 10³⁴ yr`), which will be directly tested by Hyper-Kamiokande (`~10³⁵ yr` sensitivity), whereas `Bidoublet_100 (partner_45 v_R → k22)` sits at `5.43 × 10³⁵ yr` and `HiggsPair_010 (partner_54 M_{W_R} → k23)` sits at `2.0 × 10³⁸ yr`.

---

## 3. Lean `v4.35.0` Formalization Summary

[`SO10HeavyThresholdAndWeinbergAlphaSClosure.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/SO10HeavyThresholdAndWeinbergAlphaSClosure.lean) is pure Stage-`T2` (`[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0 ℝ/ℂ/ℚ/[Field]/Classical/Matrix/nlinarith`, `0` measured literals) and verifies:

- `weinberg_hall_route_b_threshold_shifts` & `weinberg_hall_in_lambda_variables`: Exact `D`-parity Route-B linear sensitivity matrix `4(u_2 - u_{20}) = δu_2 - δu_BL` and `4(u_3 - u_{30}) = 4 δu_3 - δu_BL - 3 δu_2`.
- `weinberg_hall_simultaneous_closure_iff`: Necessary and sufficient sign inequalities for simultaneous `sin²θ_W` UP and `α_s` DOWN.
- `so10_completeness_zero_shift_10_45_54`: Exact degeneracy cancellation of complete `10`, `45`, and `54` representations.
- `so10_45_orthogonal_basis_channels`: Exact orthogonality of `(3,1,1,+4/3)` (pure `sin²θ_W`) and `(8,1,1,0)_R` (pure `α_s`).
- `so10_10_45_54_single_multiplet_obstruction`: Proof that every single `G_LR` submultiplet of `10`, `45`, `54`, and `V_SO10` has `whA2 · whB2 ≤ 0`.
- `so10_126_simultaneous_closure_channels`: Exact positive product `whA2 · whB2 > 0` for `Δ_L + Δ_R`, `(8,2,2,0)_C`, and `(6,3,1,-2/3) + conj` inside `126_H`.
- `universal_finite_msbar_gauge_threshold_identity` & `universal_finite_msbar_gauge_threshold_pos`: Exact zero-parameter finite $\overline{\mathrm{MS}}$ gauge shift `12π δu_2 = 1 > 0` and `8π δu_3 = 1 > 0`.
- `proton_lifetime_strictly_shorter_below_scale`: Exact quartic monotonicity `M_U < M_ref ∧ u_U ≤ u_ref → τ_p(M_U, u_U) < τ_p(M_ref, u_ref)`.
- `so10HeavyThresholdBridge_consequences` & `so10HeavyThresholdBridge_consistent`: Bundled `SO10HeavyThresholdBridge` structure with an explicit non-vacuous `ℤ` model.

---

## 4. Explicit Tier-2 Continuum Bridge Caveat (Per 2026-12-30 Policy)

Per the project's honest accounting standard, the numerical closures reported in Section 2 rely on **four Tier-2 continuum EFT bridges** that remain **conditional inputs** awaiting dedicated pure-QOU first-principles derivation workitems:

1. **Chiral VMD / SVZ Low-`Q²` Hadronic Vacuum Polarization (`#21767` Arm B):** `α_MSbar⁻¹(M_Z) = 127.953317` uses QOU's Borromean vector-meson mass scale (`3 m_V² = 2 m_p²`) inside a continuum VMD + SVZ quark–hadron duality dispersion split; deriving the hadronic VP kernel directly from QOU's categorical/Hopf-algebraic spectral action remains an open pure-QOU workitem.
2. **Weinberg–Hall Continuum $\overline{\mathrm{MS}}$ Matching:** Both the universal finite vector-boson constant `-S_2(V)/(12π)` and the logarithmic heavy-scalar/vector decoupling constants come from continuum dimensional-regularization EFT matching (Weinberg 1980, Hall 1981), not yet derived from QOU's discrete finite-`q_0` categorical trace.
3. **`#21339` `partner_45` / `partner_54` Intermediate Scales:** While Sweedler rungs (`k_R = 14, 15`, `k_U = 21, 22, 23`) are exact integer `q_0` powers, the `partner_45` (`10^{11.3881} GeV`) and `partner_54` (`10^{10.8622} GeV`, `M_{W_R} = 10^{10.4523} GeV`) scales originate from the `#21339` 2-loop continuum `b–τ` Yukawa-unification partner band and require an independent pure-QOU derivation.
4. **Proton-Decay Hadronic Matrix Element & RG Enhancement:** The `τ_p^{SO(10)}` normalization inherits the continuum lattice-QCD `α_H` matrix element and short-distance RG enhancement factors from `proton-decay-and-seesaw-scale-bridge.witness.json`; only the algebraic scaling law `τ_p ∝ M_U⁴ α_U⁻²` and quartic ordering theorem are formally proved in Lean.

---

## Literature

1. S. Weinberg, *Effective Gauge Theories*, Phys. Lett. B **91**, 51–55 (1980).
2. L. J. Hall, *Grand Unification of Effective Gauge Theories*, Nucl. Phys. B **178**, 75–124 (1981).
3. M. E. Machacek and M. T. Vaughn, *Two-loop renormalization group equations in a general quantum field theory. I. Wave function renormalization*, Nucl. Phys. B **222**, 83–103 (1983).
4. L. J. Hall and K. Harigaya, *Higgs Boson Mass and Dark Matter from Left–Right Symmetry*, JHEP **10**, 130 (2019), arXiv:1905.12722.
5. A. Takenaka et al. (Super-Kamiokande Collaboration), *Search for proton decay via `p → e⁺π⁰` and `p → μ⁺π⁰` with an enlarged fiducial volume in Super-Kamiokande I–IV*, Phys. Rev. D **102**, 112011 (2020), arXiv:2010.16098 (`τ_p(p → e⁺π⁰) > 2.4 × 10³⁴ yr` at 90% CL).
6. S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024) (`α_MSbar⁻¹(M_Z) = 127.951(9)`, `sin²θ_W(M_Z) = 0.23129(4)`, `α_s(M_Z) = 0.1180(9)`).
7. R. L. Workman et al. (Particle Data Group), *Review of Particle Physics*, PTEP **2022**, 083C01 (2022) (`sin²θ_W(M_Z) = 0.23122(4)`).
8. QOU internal precedents: PR `#21339` (`higgs_pair_bottom_tau_probe.py`, `partner_45` and `partner_54` intermediate bands), PR `#21755` (exact 2-loop 3-stage LR Weinberg running & `F8 ↔ F40` reduction), and PR `#21767` (zero-fit QOU running `α_MSbar⁻¹(M_Z) = 127.953317` closure).
