# Wave 5 Audit: Complete Charged-Lepton Triad `(m_e, m_μ, m_τ)` — Koide `Q = 2/3`, `q`-Deformed Exclusion, & Correlated `μ–τ` Residual Bridge (2026-12-26)

- **Lean 4 Module:** [`QOU.MassTheory.ChargedLeptonTriadKoideAndTauBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/ChargedLeptonTriadKoideAndTauBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Certified Probe:** [`computations/standard_model/charged_lepton_triad_koide_tau_probe.py`](../../computations/standard_model/charged_lepton_triad_koide_tau_probe.py)
- **Witness Artifact:** [`computations/standard_model/charged-lepton-triad-koide-tau.witness.json`](../../computations/standard_model/charged-lepton-triad-koide-tau.witness.json)
- **Untouched Protected Files:** `scripts/named-choices-baseline.json`, `intro-named-choices.md`, and `tools/qou-substrate/python/qou_substrate/constants.py` (`fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`).

## 1. Exact Algebraic & Physics Findings

1. **Exact Cleared `[CommRing R]` Charged-Lepton Koide `Q = 2/3` Cone, Discriminant, & Universal `11/3` Heavy-Branch Lower Bound:**
   - Over every `[CommRing R]`, `3(s_e² + s_μ² + s_τ²) - 2(s_e + s_μ + s_τ)² = ((s_e - s_μ)² + (s_μ - s_τ)² + (s_τ - s_e)²) - (s_e + s_μ + s_τ)² = s_τ² - 4(s_e + s_μ) s_τ + (s_e² - 4 s_e s_μ + s_μ²)`, with discriminant `Δ_τ = 12(s_e² + 4 s_e s_μ + s_μ²) > 0` for all `s_e, s_μ > 0`.
   - For all `0 < s_e, s_μ`, any heavy-branch solution (`2(s_e + s_μ) < s_τ`) obeys the universal bound **`11(s_e + s_μ) < 3 s_τ`**.

2. **Exact Cleared Elasticity Jacobian, `m_τ/m_μ` Anti-Tilt, & Universal `(9, 6√3)` Sensitivity Lock:**
   - The implicit Jacobian entries of `koideQuad = 0` coincide identically as polynomials with the linear Koide weights `W_τ = s_τ(s_τ - 2 s_e - 2 s_μ)`, `-W_μ = s_μ(2 s_e + 2 s_τ - s_μ)`, `-W_e = s_e(2 s_μ + 2 s_τ - s_e)`, giving `E_{τ,μ} + E_{τ,e} = 1`, `9/10 < E_{τ,μ} < 1` for `14 s_e < s_μ` (exact at `q_0`: `E_{τ,μ} = 0.912419`, `E_{τ,e} = 0.087581`), and `m_τ/m_μ` elasticity `E_{τ/μ, μ} = -E_{τ,e} = -0.087581` (opposite sign and `10.4×` suppressed!).
   - **Universal Sensitivity Lock:** Over every strictly ordered commutative ring, EVERY distinct heavy-branch Koide triple obeys **`9 < ∂(ln m_τ)/∂Q = 3 e_1² / W_τ < 6√3 ≈ 10.3923`** (exact at `q_0`: `9.968435`).
   - Across the `+211.206 ppb` muon–proton gap (`#19683`), exact Koide transmits `+192.708 ppb` (`+0.342 keV = +0.0038σ` of PDG 2024 `±90 keV`) to `m_τ/m_e` (`1776.969370 MeV` vs `1776.969027 MeV`, both `+0.43σ` from PDG 2024 `1776.93 ± 0.09 MeV`) and `-18.498 ppb` to `m_τ/m_μ` (`16.818061`).

3. **General `q`-Deformed Koide `Q = N/D` Monotonicity & Strict Exclusion of `Q_piv(q)`, `O(h²)`, `O(ħ_q²)`, `O(h⁴)`, `O(ħ_q⁴)`:**
   - For ANY `Q_1 < Q_2 < 1` on `[1/2, 1)`, the heavy-branch root is strictly monotone (`s_1 < s_2`, `s_1² < s_2²`), while `Q = 1` is impossible on the positive cone and `Q = 1/3` has negative discriminant off `s_e = s_μ`.
   - For pivotal `TL_3(q)` / `U_q(sl_2)` Koide `Q_piv(q) = (q² + 1)²/(3(q⁴ + 1))`, we prove `Q_piv(q) - 2/3 = -h²/(3(h² + 2)) < -5/1000` for all `q > 1.1` (exact at `q_0`: `-0.0071286`), forcing `m_τ(Q_piv(q_0)) = 1655.228 MeV` (**`-121.74 MeV` = `-1,352σ` EXCLUDED!**).
   - Every canonical `O(h²)` (`±258 MeV`, `2,867σ`), `O(ħ_q²)` (`±58.0 MeV`, `644σ`), `O(h⁴)` (`±11.3 MeV`, `125σ`), and `O(ħ_q⁴)` (`±0.57 MeV`, `6.3σ`) Koide deformation is decisively excluded by PDG 2024, confirming exact untwisted `Q = 2/3` (`N5`) against all naive finite-`q` drifts.

4. **Correlated `μ–τ` Flavor-Non-Universal Rank-2 Decomposition & Honest Open Premise (`selected = "none"`, `fake_retirements = 0`):**
   - Arbitrary `(ε_e, ε_μ, ε_τ)` decomposes canonically into uniform scale (exact invariant), tangential Koide-preserving mode (`d_τ = E_{τ,μ} d_μ`, `W_τ(d_τ - d_μ) = W_e d_μ`), and orthogonal Koide-breaking mode (`dQ`).
   - The `+211.206 ppb` muon gap induces `ΔQ = -1.93 × 10⁻⁸` (`0.88%` of `|Q_exp - 2/3| = 2.20 × 10⁻⁶`) and `0.342 keV` on `m_τ` (`0.0038σ`), proving the muon–proton gap and current `m_τ` uncertainty are cleanly decoupled while isolating the remaining microscopic flavor-non-universal premise in zero-instance `ChargedLeptonTriadFlavorPremise`.

## 2. Lean 4 Declaration Inventory (`QOU.MassTheory.ChargedLeptonTriadKoideAndTauBridge`)

11 verified declarations (8 theorems + 3 constructive ordered-ring helper lemmas), plus 1 zero-instance `§3b-cond` premise structure (`ChargedLeptonTriadFlavorPremise`) and 6 algebraic definitions.
