# Wave 4 Audit: Non-Circular Muon–Proton `+211.206 ppb` Gap, Figure-Eight `4_1` A-Polynomial/Torsion, & `y_e(q)` Closure (2026-12-26)

- **Lean 4 Module:** [`QOU.MassTheory.MuonFigureEightAndYeClosureBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MuonFigureEightAndYeClosureBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Certified Probe:** [`computations/standard_model/muon_figure_eight_ye_closure_probe.py`](../../computations/standard_model/muon_figure_eight_ye_closure_probe.py)
- **Witness Artifact:** [`computations/standard_model/muon-figure-eight-ye-closure.witness.json`](../../computations/standard_model/muon-figure-eight-ye-closure.witness.json)
- **Untouched Protected Files:** `scripts/named-choices-baseline.json`, `intro-named-choices.md`, and `tools/qou-substrate/python/qou_substrate/constants.py` (`fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`).

> **Changed 2026-12-26.** The Lean module no longer takes the measured gap as a hypothesis. Its classification theorem
> (the former Theorem 5) is removed, and Theorem 4 and the master theorem now bound the terms themselves. The comparison table in item 3 is numerical and lives here and in the
> probe, not in Lean. See [`2026-12-26-muon-nonperturbative-sectors.md`](2026-12-26-muon-nonperturbative-sectors.md).

## 1. Exact Physics & Algebraic Findings (Owner Directive `#43`)

1. **Exact `(q_p, q_μ, q_α)` Elasticity Jacobian & Custodial `y_e(q)` VEV-Cancellation No-Go:**
   - From `y_e² N_v² R_p² = 2` and `y_μ = R_μ y_e`, ANY universal `σ = -1` custodial electroweak VEV rescaling (`v_weak ↦ s v_weak`, `ΔN_v / N_v`) rescales `y_e` and `y_μ` identically and **cancels out of `m_μ / m_e = y_μ / y_e`** over every `[CommRing R]`.
   - Exact Yukawa elasticities obey `E_{y_e} = -(E_{N_v} + E_p) > 0` (`E_{N_v}^{tree}(q_0) ≈ +4.90`, `E_p(q_0) ≈ -21.00`, hence `E_{y_e}^{tree}(q_0) ≈ +16.10 > 0`) and `E_{y_μ} - E_{y_e} = E_μ ≈ -18.19` (independent of `v_weak` and `R_p`).
   - Any single-parameter substrate shift `q_p → q_μ` (`+11.614 ppb`) that closes `δ_μ = +211.206 ppb` simultaneously forces opposite-sign breaks `δ_p < δ_μ < 0 < δ_α` (`δ_p · δ_α < 0`), shattering the `(q_α, q_p)` lock by `> 3,290×`.

2. **Exact Figure-Eight `4_1` A-Polynomial ↔ Jones `V_{4_1}(q)` Lock & Real-Root Obstruction:**
   - Over every `[CommRing R]` (`M · Mi = 1`, `L · Li = 1`, `q = M²`, `Q = q + qi - 2`):
     * Complete hyperbolic cusp double root: `A_{4_1}(1, L) = (L + 1)²`;
     * Exact longitude-departure lock: `A_{4_1}(M, L) · Li = M⁴ ((L + Li + 2) - Q(Q + 3))` with `V_{4_1}(q) - 1 = Q(Q + 3)` — proving that on `A_{4_1}(M, L) = 0`, `L + L⁻¹ + 2 = |Q|(|Q| + 3) = V_{4_1}(q) - 1` identically!
     * Exact discriminant factorization: `Δ_L(M) = -M⁸ Q (Q + 4)(Q + 3)(1 - Q) = -M⁸ h² (Q + 3)(1 - Q)`.
   - **Real-Root Obstruction:** For EVERY `M > 1` with `0 < Q < 1` (covering `1 < q < (3 + √5)/2 ≈ 2.618`, including `q_0`), `Δ_L(M) < 0` and `∀ L ∈ R, 0 < A_{4_1}(M, L)` — NO real longitude solves `A_{4_1}(M, L) = 0`! The complex unit-circle longitude `|L| = 1` has angle `θ_L ≈ 169.61°` and cusp departure `V_{4_1}(q_0) - 1 ≈ 3.281%` (**`155,343×` larger** than `+211.206 ppb`).

3. **Exhaustive Zero-Fit Mechanism Exclusion Table Around `+211.206 ppb`:**
   - **A-polynomial cusp deformation:** `32,809,336 ppb` (`155,343×` too large — EXCLUDED).
   - **2-loop DGLZ cusp torsion `S_2 = 11/(72 i √3)`:** `426,595 ppb` (`2,020×` too large — EXCLUDED).
   - **4-loop DGLZ `S_4`:** `+1,524.3 ppb` (`7.22×` too large, wrong sign — EXCLUDED).
   - **6-loop DGLZ `S_6`:** `-20.14 ppb` (`10.5×` too small — EXCLUDED).
   - **Hyperbolic instantons:** `e^{-Vol/ħ_q} = 1.27 ppb` (`166×` too small), `e^{-Vol/ln q_0} = 3.56 ppb` (`59×` too small) — EXCLUDED.
   - **Pure Dedekind `S`-dual instanton:** `e^{-π²/(6 ln q_0)} = 142.34 ppb` (`1.48×` short — EXCLUDED as standalone).
   - **QED/EW + HVP on-shell budget:** bare scalar-QED `π⁺π⁻` net `-13.7 ppb` (`15×` too small), QOU KSRF VMD net `-350.5 ppb` (`1.66×` too large), PDG GS net `-414.0 ppb` (`1.96×` too large) — EXCLUDED.
   - **Honest Verdict (`selected = "none"`, `fake_retirements = 0`):** No zero-fit perturbative QED/EW, HVP, DGLZ loop, A-polynomial cusp, or custodial `σ = -1` VEV mechanism closes the `+211.206 ppb` muon–proton gap; the residual remains honestly open and localized strictly to a non-perturbative/flavor-non-universal figure-eight muon readout or `μ`-vs-`e` Yukawa mechanism (`MuonFigureEightAndYeOpenPremise`, zero global instances).

## 2. Lean 4 Declaration Inventory (`QOU.MassTheory.MuonFigureEightAndYeClosureBridge`)

8 verified declarations (6 theorems + 2 constructive ordered-ring helper lemmas), plus 1 zero-instance `§3b-cond` premise structure (`MuonFigureEightAndYeOpenPremise`) and 4 algebraic definitions.
