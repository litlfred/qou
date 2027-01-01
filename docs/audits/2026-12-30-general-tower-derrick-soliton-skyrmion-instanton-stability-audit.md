# Audit: General Tower Pillar T18 — Derrick Scaling No-Go, Soliton / Skyrmion / Monopole / Instanton Stability (`E_2 + E_4`), & Homotopy Defect Atlas (`d = 1..6`)

- **Date:** 2026-12-30
- **Lean Bridge (`v4.35.0`, Stage-`T2`):** `folio/quantum-observable-universe/lean/QOU/Foundations/GeneralTowerDerrickSolitonSkyrmionInstantonStabilityBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Certified Probe:** `computations/standard_model/general_tower_derrick_soliton_skyrmion_instanton_stability_probe.py`
- **Certified Witness:** `computations/standard_model/general-tower-derrick-soliton-skyrmion-instanton-stability.witness.json`
- **Policy Invariants:** `sm_assumptions = "0"`, `selected = "none"`, `fitted_parameters = "0"`, `fake_retirements = "0"`, `quadrature_calls = "0"`, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha`.

---

## Executive Summary

Launching **General Tower Pillar T18** with **zero `3+1D` or Standard-Model assumptions up front**, we formalize dynamical soliton stability across every spatial rung **`d = 1..6`** (`D = d + 1 = 2..7`) in pure Stage-`T2` Lean `v4.35.0` and certify all topological BPS & virial invariants at `128/120/85`-dps:

1. **§1 Exact `d`-Dimensional Derrick Scaling No-Go Theorem (`derrick_pure_scalar_nogo_and_1d_kink_balance`):**
   - Under `x ↦ λ x`, `E_{2k}(λ) = λ^{2k - d} E_{2k}`.
   - For pure scalar fields (`E_0 + E_2`), `d = 1` attains stable kink virial balance `E_2 = E_0` (`E''(1) = 2 E_0 > 0`, cleared AM-GM `(λ E_2 + λ⁻¹ E_0)^2 ≥ 4 E_0 E_2`), whereas for EVERY `d ≥ 2` the virial slope `(2 - d) E_2 - d E_0 < 0` strictly (**Derrick 1964 No-Go: zero stable pure-scalar solitons in any `d ≥ 2`**).
2. **§2 Unique `d = 3` `E_2 + E_4` Soliton Stabilization Window (`unique_e2_e4_soliton_stabilization_window_d3`, `d3_skyrmion_global_minimum_and_d5_unconditional_collapse`):**
   - Adding 4-derivative Skyrme / `F²` Yang–Mills energy `E_4(λ) = λ^{4 - d} E_4`, opposite-sign virial exponents hold **if and only if `d = 3`**:
     $$(2 - d < 0 \;\wedge\; 0 < 4 - d) \iff d = 3.$$
   - At **`d = 3`**, `E(λ) = λ⁻¹ E_2 + λ E_4` obeys exact cleared AM-GM `(λ⁻¹ E_2 + λ E_4)^2 ≥ 4 E_2 E_4` with strict global minimum at `λ_*^2 E_4 = E_2` and positive curvature `E''(1) = 2 E_2 > 0` — stabilizing **Skyrmion baryons (`π_3(S^3) = ℤ`), 3D Faddeev–Hopfions (`π_3(S^2) = ℤ`), and 't Hooft–Polyakov monopoles (`π_2(G/H) = ℤ`)**. At `(E_2, E_4) = (q_0, q_0^{-1})`, the unrelaxed virial excess equals `N64`'s bulk gap identically: `E(1) - E_min = [2]_{q_0} - 2 = |Q|(q_0) = 0.01089687`.
   - At **`d = 4`** (`D = 4` Euclidean), `4 - 4 = 0` yields **exact 4D BPST Yang–Mills instanton conformal invariance** (`S_BPST = 8 π² / g² = 2 π / α_tree = 859.6856` at Bring `q_0`, `log10(e^{-S}) = -373.36`).
   - At **`d ≥ 5`**, BOTH `2 - d < 0` and `4 - d < 0` — **all localized `E_0 + E_2 + E_4` solitons unconditionally collapse to zero size**.
3. **§3 Exact Bogomol'nyi BPS Completion & Homotopy Defect Codimension Atlas (`bogomolnyi_bps_completion_and_saturation`, `homotopy_defect_codimension_atlas_d1_to_d6`):**
   - Proves exact BPS/anti-BPS completions `a^2 + b^2 = (a ∓ b)^2 ± 2 a b ≥ ± 2 a b` with saturation iff `a = ± b` over every ordered commutative ring, and certifies the full `codim(π_k) = k + 1` defect atlas across `d = 1..6`.

---

## Complete `d = 1..6` Derrick Scaling & Homotopy Defect Atlas

| `d` | `D` | `E_0` exp | `E_2` exp | `E_4` exp | Pure Scalar? | `E_2+E_4` Stable? | `0D` Soliton Homotopy | Dynamical Soliton Regime |
|---:|---:|---:|---:|---:|---:|---:|---|---|
| `1` | `2` | `-1` | `+1` | `+3` | **`1`** | `0` | `π_0(M)` (`codim=1`) | Stable `ϕ^4` kink (`E_2 = E_0`, BPS `E = 4/3`) |
| `2` | `3` | `-2` | `0` | `+2` | `0` | `0` | `π_1(M)` (`codim=2`) | `E_2` scale-invariant BP `O(3)` lumps (`4π = 12.5664`); `E_4 + E_0` ANO vortices (`2π = 6.2832`) |
| **`3`** | **`4`** | **`-3`** | **`-1`** | **`+1`** | **`0`** | **`1`** | **`π_2(M)` (`codim=3`) & `π_3(S^3,S^2)`** | **UNIQUE `E_2+E_4` window: Skyrmions (`12π² = 118.4353`), Hopfions (`|Q_H|^{3/4}`), 't Hooft–Polyakov monopoles (`4π`)** |
| `4` | `5` | `-4` | `-2` | `0` | `0` | `0` | `π_3(G)` (`codim=4`) | Exact `4D` BPST instanton conformal invariance (`4-4=0`, `S_E = 859.6856` at `q_0`); `E_2` shrinks |
| `5` | `6` | `-5` | `-3` | `-1` | `0` | `0` | `π_4(M)` (`codim=5`) | Total `E_0 + E_2 + E_4` collapse (`2-d = -3 < 0, 4-d = -1 < 0`) |
| `6` | `7` | `-6` | `-4` | `-2` | `0` | `0` | `π_5(M)` (`codim=6`) | Total `E_0 + E_2 + E_4` collapse (`2-d = -4 < 0, 4-d = -2 < 0`) |

---

## Honest Tier-2 Quarantine (`fake_retirements = 0`)
- Continuum variational existence and Sobolev bounds — Palais' principle of symmetric criticality (1979), Esteban (1986) `B = 1` Skyrmion minimizer existence, and Vakulenko–Kapitansky (1979) `E ≥ c |Q_H|^{3/4}` Hopfion lower bound — are explicitly quarantined in `GeneralTowerSolitonExistencePremise`.

## Verification Gates
- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `EXIT 0` (`6` theorems + `1` zero-global-instance Tier-2 quarantine premise).
- **`lean-best-practices-lint --fail-on minor`:** `critical=0, major=0, minor=0`; forbidden tokens `0` hits.
- **`nonexact-compute-audit`:** `{"python": {}, "lean": {}}`; **`ruff check`:** PASS.
- **Dual-engine witness (`11` pairs, `7/7` assertions):** `max_rel_diff = 7.621e-119`, `max_rel_arb_rad = 4.513e-128`, `5/5` SymPy Stage-`T2` identities (`0` defects), `0` raw JSON floats, `0` quadratures, strict 2-step `commitSha == scriptCommitSha`.

---

## Literature

1. Derrick, G. H. (1964), *Comments on nonlinear wave equations as models for elementary particles*, J. Math. Phys. **5**, 1252–1254.
2. Skyrme, T. H. R. (1961), *A non-linear field theory*, Proc. R. Soc. A **260**, 127–138.
3. Bogomol'nyi, E. B. (1976), *The stability of classical solutions*, Sov. J. Nucl. Phys. **24**, 449–454; Prasad, M. K., & Sommerfield, C. M. (1975), Phys. Rev. Lett. **35**, 760–762.
4. 't Hooft, G. (1974), *Magnetic monopoles in unified gauge theories*, Nucl. Phys. B **79**, 276–284; Polyakov, A. M. (1974), JETP Lett. **20**, 194–195.
5. Belavin, A. A., Polyakov, A. M., Schwartz, A. S., & Tyupkin, Y. S. (1975), *Pseudoparticle solutions of the Yang–Mills equations*, Phys. Lett. B **59**, 85–87.
6. Faddeev, L., & Niemi, A. J. (1997), *Stable knot-like structures in classical field theory*, Nature **387**, 58–61; Vakulenko, A. F., & Kapitansky, L. V. (1979), Dokl. Akad. Nauk SSSR **246**, 840–842.
7. Manton, N., & Sutcliffe, P. (2004), *Topological Solitons*, Cambridge University Press.
8. Palais, R. S. (1979), *The principle of symmetric criticality*, Comm. Math. Phys. **69**, 19–30; Esteban, M. J. (1986), *A direct variational approach to Skyrme's model for meson fields*, Comm. Math. Phys. **105**, 571–591.
