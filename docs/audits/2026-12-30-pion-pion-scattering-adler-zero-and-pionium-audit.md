# Audit & Preregistration: Pion–Pion Scattering (`a_0^0`, `a_0^2` Weinberg `7 : -2` Law), Exact Adler Zero, `NA48/2` Cusp & `DIRAC` Pionium (`A_{2π}`) Lifetime, & `f_0(500)` / $\sigma$-Meson Chiral Threshold Audit

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m18-pipi-adler-pionium-2026-12-30`
- **Mission:** Pion–Pion Scattering, Adler Zero, Pionium Lifetime, & `f_0(500)` Chiral Threshold Audit (Mission 18)
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Clean Integration & Extension:** Connects merged `origin/main` witnesses `#21807` (`f_π`, `m_π`), `#21818` (`m_ρ`, `m_σ`), `#21837` (`α`), and `weinberg-sum-rules-and-dgmly-pion-splitting-bridge.witness.json` (`Δm_π`), cleanly extending `PionAnomalyDecaysAndScatteringBridge` without duplicating theorems by proving the exact Adler-zero Goldstone decoupling & threshold crossing theorem, exact chiral unitarity saturation $2 s_{\mathrm{unit}} = 16\pi f_\pi^2 + m_\pi^2$, and exact Deser–Trueman pionium lifetime scaling $\tau(A_{2\pi}) \propto (a_0^0 - a_0^2)^{-2}$, and certifying all observables at 105-dps dual-engine precision (`0` quadrature calls).
- **Open Workitems (Honest Non-Retirement):** No open workitems are retired (`fake_retirements = 0`); Tier-2 Colangelo–Gasser–Leutwyler (2001) 2-loop Roy-equation shifts (`Δ_CGL`), `NA48/2` cusp & $K_{e4}$ inputs, `DIRAC` pionium isospin/radiative correction `δ_A = 0.058`, and Caprini–Colangelo–Leutwyler $f_0(500)$ pole are explicitly quarantined via zero-global-instance Lean premises.

## Literature

Prior work in the repository and published external physics literature checked before derivation:

1. **Frozen upstream witnesses landed on `origin/main`:**
   - `#21807` (`computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json`): `f_π = 92.9656 MeV`, `m_π = 139.57039 MeV`.
   - `#21818` (`computations/standard_model/chiral-weinberg-and-chromomagnetic-bridge.witness.json`): Koszul `m_ρ = 775.311 MeV`, bare `m_σ = 537.808 MeV`, `m_ρ/√[2]_q = 546.740 MeV`.
   - `#21837` (`computations/standard_model/lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json`): `α^{-1} = 137.035999`, proton anchor `q_0`.
   - `computations/standard_model/weinberg-sum-rules-and-dgmly-pion-splitting-bridge.witness.json`: electromagnetic pion mass splitting `Δm_π = 4.59359 MeV` (`m_{π^0} = 134.9768 MeV`).

2. **External published physics literature (Comparison Boundary & Theoretical Foundations):**
   - **Weinberg `7 : -2` Law & Exact Adler Zero:**
     - S. Weinberg, Phys. Rev. Lett. **17**, 616 (1966).
     - S. L. Adler, Phys. Rev. **137**, B1022 (1965).
   - **1-Loop & 2-Loop ChPT / Roy Equations & `f_0(500)` Pole:**
     - J. Gasser and H. Leutwyler, Ann. Phys. **158**, 142 (1984) (1-loop NLO $\pi\pi$ scattering lengths with $\bar\ell_1, \bar\ell_2, \bar\ell_3, \bar\ell_4$).
     - G. Colangelo, J. Gasser, and H. Leutwyler, Nucl. Phys. B **603**, 125 (2001) (2-loop NNLO + Roy equations: $a_0^0 = 0.220 \pm 0.005$, $a_0^2 = -0.0444 \pm 0.0010$, $a_0^0 - a_0^2 = 0.265 \pm 0.004$).
     - I. Caprini, G. Colangelo, and H. Leutwyler, Phys. Rev. Lett. **96**, 132001 (2006) ($f_0(500)/\sigma$ Roy pole $\sqrt{s_\sigma} = (441^{+16}_{-8}) - i(272^{+9}_{-12.5})\;\mathrm{MeV}$).
   - **Deser–Trueman Pionium Lifetime (`DIRAC`) & `NA48/2` Cusp / $K_{e4}$:**
     - S. Deser, M. L. Goldberger, K. Baumann, and W. Thirring, Phys. Rev. **96**, 774 (1954); T. L. Trueman, Nucl. Phys. **26**, 57 (1961); J. Gasser, V. E. Lyubovitskij, A. Rusetsky, and A. Gall, Phys. Rev. D **64**, 016008 (2001) ($\delta_A = 0.058 \pm 0.012$).
     - J. R. Batley et al. (`NA48/2` Collaboration), Eur. Phys. J. C **64**, 589 (2009); Eur. Phys. J. C **70**, 635 (2010): $a_0^0 = 0.2210 \pm 0.0047$, $a_0^2 = -0.0429 \pm 0.0044$, $a_0^0 - a_0^2 = 0.2639 \pm 0.0020$.
     - B. Adeva et al. (`DIRAC` Collaboration), Phys. Lett. B **704**, 24 (2011): $\tau(A_{2\pi}) = (3.15^{+0.28}_{-0.26}) \times 10^{-15}\;\mathrm{s}$.

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`PionPionScatteringAdlerZeroAndPioniumBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PionPionScatteringAdlerZeroAndPioniumBridge.lean).

1. **§1 Exact Weinberg `7 : -2` S-Wave Law (`[CommRing R]` / `[IsStrictOrderedRing R]`):** Proves `2 a_0^0 + 7 a_0^2 = 0`, strict sign opposition `a_0^2 < 0 < a_0^0`, `32 π f_π² (a_0^0 - a_0^2) = 9 m_π²`, and `7 (a_0^0 - a_0^2) = 9 a_0^0`.
2. **§2 Exact Adler-Zero Goldstone Decoupling & Chiral Unitarity Crossing (`[CommRing R]`):** Proves $f_\pi^2 A(s) = s - m_\pi^2$ vanishes identically at $s = m_\pi^2$, gives $f_\pi^2 A(4 m_\pi^2) = 3 m_\pi^2$ and $f_\pi^2 A(0) = -m_\pi^2$, and hits `Re t_0^0 = 1/2` at $2 s_{\mathrm{unit}} = 16\pi f_\pi^2 + m_\pi^2$.
3. **§3 Deser–Trueman Pionium (`A_{2π} → π⁰π⁰`) Quadratic Lifetime Scaling (`[CommRing R]` / `[IsStrictOrderedRing R]`):** Proves exact quadratic width scaling `(a0_2 - a2_2)² Γ_1 = (a0_1 - a2_1)² Γ_2` and strict lifetime shortening `τ_2 < τ_1` whenever `0 < a0_1 - a2_1 < a0_2 - a2_2`.
4. **§4 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`).**

## Preregistered Falsification Assertions (105-dps Output, Dual FLINT 150 dps + mpmath 140 dps, Zero Quadrature)

1. `sympy_stage_t2_zero_defects`: All exact polynomial Stage-`T2` defects equal `0`.
2. `dual_engine_flint_vs_mpmath_under_1e120`: Max absolute discrepancy `< 1e-120` across all certified quantities (`0` quadrature calls).
3. `weinberg_seven_to_minus_two_exact`: `|2 a_0^0 + 7 a_0^2| < 1e-135`, `a_0^2 < 0 < a_0^0`, and `|7(a_0^0 - a_0^2) - 9 a_0^0| < 1e-135`.
4. `chpt_loop_ladder_and_na48_cgl_match`: Zero-fit QOU LO (`a_0^0 = 0.1569, a_0^2 = -0.0448, diff = 0.2018`) → 1-loop Gasser–Leutwyler (`0.1975, -0.0441, 0.2416`) → 2-loop CGL Roy benchmark (`0.220, -0.0444, 0.265`) tracks the exact chiral-log convergence onto `NA48/2` (`0.2210 ± 0.0047, -0.0429 ± 0.0044, 0.2639 ± 0.0020`).
5. `dirac_pionium_lifetime_discrimination`: Deser–Trueman pionium lifetime shifts from `5.27 × 10⁻¹⁵ s` (LO bare, `+7.58σ` above DIRAC) / `4.98 × 10⁻¹⁵ s` (LO+rad, `+6.55σ`) to `3.48 × 10⁻¹⁵ s` (1-loop GL+rad, `+1.17σ`) to `2.89 × 10⁻¹⁵ s` (CGL 2-loop+rad, `-1.00σ` vs DIRAC `3.15^{+0.28}_{-0.26} × 10⁻¹⁵ s`), proving DIRAC directly detects chiral-log enhancement at `> 6.5σ`.
6. `f0_500_chiral_unitarity_threshold`: QOU chiral unitarity scale `√s_unit = 476.4 MeV` and `#21818` bare `m_σ = 537.8 MeV` bracket the Caprini–Colangelo–Leutwyler `f_0(500)` pole (`Re √s_σ = 441 MeV`, `|√s_σ| = 518.1 MeV`) inside PDG 2024's `400–550 MeV` window.
7. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
