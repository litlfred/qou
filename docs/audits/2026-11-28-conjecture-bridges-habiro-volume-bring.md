# Conjecture-Audit Bridges Across `qou-j5ch` (Habiro/Jet/GS), `qou-n4nr` (Hyperbolic Volumes & GPC), and `qou-gwte` (Bring/Tetraplectic Geometry)

**Date:** `2026-11-28`  
**Epic / Sub-Epics:** `qou-s028` / `qou-j5ch` (`P2.HABIRO`), `qou-n4nr` (`P2.VOL`), `qou-gwte` (`P2.BRING`)  
**Lean Modules Added (`0 sorry`, `0` custom axioms, `0` `[Field]`/`field_simp` binders, `0` `Real.*` tokens):**
1. [`QOU/BraidsAndKnots/HabiroJetGsFiltrationBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/HabiroJetGsFiltrationBridge.lean)
2. [`QOU/Core/HyperbolicVolumeAndPeriodConjectureBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/HyperbolicVolumeAndPeriodConjectureBridge.lean)
3. [`QOU/BringsSurface/BringTetraplecticMotivicBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/BringTetraplecticMotivicBridge.lean)

---

## 1. Sub-Epic `qou-j5ch` (`P2.HABIRO`: Habiro / Jet / Gröbner–Shirshov Filtration)

| Child Bean / Carrier | Status & Scope Rule | Discharged / Upgraded Algebraic Bridge (`HabiroJetGsFiltrationBridge.lean`) |
|---|---|---|
| `qou-af6z` (completed) / `QCalculus.HabiroTailFactor` + `FourOneQZeilbergerBarParity` | `[CommRing R]`, `0 Real.*` | `habiroFactor_jet_square_eq` & `habiroFourOneTerm_eq_pow_mul_quotient` prove exact `((q : R) - 1) ^ (2 * m)` divisibility of the `m`-th bilateral `4₁` Habiro summand over every `[CommRing R]`. |
| Ohtsuki–Vassiliev `(q - 1)`-adic jet convergence vs Gevrey-2 resurgent divergence (`cj8c` / `qou-j5ch`) | `[CommRing R]`, `PowerSeries R` (`q = 1 + X`) | `habiroFourOneTerm_oneAddX_vanish_below` + `habiroFourOneTerm_jetFiltration_depth_ge` place `T_m(1 + X)` at depth `≥ 2m` in `QOU.Core.Error.jetFiltration R`; `ohtsuki_jet_coeff_stabilizes` proves exact truncation stabilization `[X^n] J_{M₁}(4₁; 1 + X) = [X^n] J_{M₂}(4₁; 1 + X)` for `n < 2 M₁, 2 M₂`; `habiroFourOneTerm_oneAddX_leading_coeff` proves `[X^{2m}] T_m(1 + X) = (-1)^m (m!)^2`, and `not_isEisensteinJet_habiroBorelAltExp` proves `¬ IsEisensteinJet` on the Borel-divided alternating exponential series via `CategoricalPolyJets.not_isEisensteinJet`. |
| Bilateral `q = -1` root-of-unity collapse vs `HabiroCollapse` | `[CommRing R]` | `kashaevFourOneSum_at_neg_one` proves `kashaevFourOneSum (-1 : Rˣ) M = 5` for every `M ≥ 2` (`1 + 4 = 5` vs unilateral `a₀ + 2 a₁` in `HabiroCollapse.map_habiro_expansion`). |
| `conj:jet-prefix-gb-filtration` (`qou-z9ws`) & `cj151` (`jet_filtered_knot_factor`) | §3b conjecture stays open (Rule 13a); `[CommRing R]` algebra proved | `DescendingGsFiltration` formalizes descending `R`-submodule filtrations, exact symbol-map kernel `gsSymbolProj_eq_zero_iff` (`σ_k(x) = 0 ↔ x ∈ J^{k+1}`), width-1 alignment `threeStrand_stratum_width_one` (`(k - 3) + 1 = k - 2` for `k ≥ 3`), and division-free `ClearedGsPrefixEval` over `[CommRing R]` (`clearedGsPrefixEval_eq_of_unit_dimRes` under `IsLeftRegular Z_q(s)` + `not_clearedGsPrefixEval_singleton_mismatch`). |

---

## 2. Sub-Epic `qou-n4nr` (`P2.VOL`: Volume Conjecture, `StagedCut`s, & Grothendieck Period Conjecture)

| Child Bean / Carrier | Status & Scope Rule | Discharged / Upgraded Algebraic & Motivic Bridge (`HyperbolicVolumeAndPeriodConjectureBridge.lean`) |
|---|---|---|
| `qou-r75d` (Whitehead `4G`) & `qou-2szo` (Borromean `8G` / `4₁`) constructive cuts | `0 Real.*`, `algDegree = 1` over `ℚ` | `catalanPairStagedCut`, `whiteheadCatalanStagedCut` (`4G`), and `borromeanCatalanStagedCut` (`8G`) provide certified monotone/antitone `StagedCut`s with exact `2 : 1` octahedron commensurability (`borromean_eq_two_whitehead_staged_cut`) and `IsW2HyperbolicClass` membership; `canonical_knot_cuts_refined_by_catalan_cuts` proves strict interval refinement inside `fourOneCut` (`N = 4`), `whiteheadCut` (`N = 6`), and `borromeanCut` (`N = 10`) from `AllOrdersSaddleAndGenericKnotCuts`. |
| All-orders Poincaré saddle commensurability (`AllOrdersSaddleAndGenericKnotCuts`) | `0 Real.*` over `ℚ` | `poincareAllOrdersJet_commensurate_slope_eq` proves constructively that bounded rational commensurability `|L₂ N - (m L₁ N + d₀)| ≤ C / N` between two `PoincareAllOrdersJet` sequences forces `V₂ = m V₁`. |
| `qou-cfxs` (Hyperbolic volume & Kashaev-slope independence under §3b `GrothendieckPeriodConjecture`) | §3b conditional on `[GrothendieckPeriodConjecture]`, `[CommRing A] [Algebra ℚ A]`, `0 [Field]` | `gpc_whitehead_and_borromean_periods_independent` proves `AlgebraicIndependent ℚ` for both `(π, Vol(4₁), 4G, Vol(5₂))` and `(π, Vol(4₁), 8G, Vol(5₂))` alongside `¬ AlgebraicIndependent ℚ ![4G, 8G]`; `gpc_kashaev_slopes_algIndependent_and_transcendental` proves via `(2 X₀)^{3 D}` homogenization in `MvPolynomial (Fin 4) ℚ` (zero `[Field]`!) that the Kashaev slopes `(s41, sW, s52) = (Vol(4₁)/(2π), 2G/π, Vol(5₂)/(2π))` satisfy `AlgebraicIndependent ℚ ![piVal, s41, sW, s52]`, individual `Transcendental ℚ`, and `LinearIndependent ℚ ![1, s41, sW, s52]`. |
| `qou-zynz` (Graded volume-tower closure exclusion at roots of unity) | `[CommRing A] [Algebra ℚ A]` | `gpc_excludes_finite_height_rat_tower_at_root_of_unity` combines `ClosedAbove Φ H` (`GradedVolumeTowerFiltration`) with `transcendental_ne_aeval_root_of_unity` to exclude any finite-height rational tower evaluated at `ζ^n = 1` from equalling `vol41`, `vol52`, or `s41, sW, s52`. |

---

## 3. Sub-Epic `qou-gwte` (`P2.BRING`: Bring / Tetraplectic Geometry & `(SC5)` Motivic Filtration)

| Child Bean / Carrier | Status & Scope Rule | Discharged / Upgraded Algebraic & Motivic Bridge (`BringTetraplecticMotivicBridge.lean`) |
|---|---|---|
| **`qou-oqpc` (`Universal triangulation B1: Δ(2,4,5) traces lie in ℤ[φ]`)** | **Mathematical theorem universally proved (`0 sorry`, arbitrary `[CommRing R]`)** | `mul_add_mul_comm_fin2` proves characteristic-free polarized Cayley–Hamilton `S U + U S = tr(U) S + tr(S) U + (tr(S U) - tr(S) tr(U)) 1`, giving `delta245_u_mul_s` (`D.U * D.S = D.r • 1 + D.φ • D.S - D.S * D.U`) and a total `ℤ/2ℤ`-graded quaternion-order state machine `wordState` on `{1, U, S, S U}` over `ℤ[φ]`: proves `trace_evalDeltaWord_sEven_mem_zphi` (`tr(w) ∈ ℤ[φ]` for **every** `S`-even word), `trace_evalDeltaWord_sOdd_mem_r_zphi` (`tr(w) ∈ r · ℤ[φ]` for **every** `S`-odd word), and `trace_sq_evalDeltaWord_mem_zphi` (`tr(w)^2 ∈ ℤ[φ]` for **every** word in `⟨S, U⟩`). |
| `{5, 4}` Flag–Plancherel–`(SC5)` Motivic Unification (`MotivicPeriodFiltration` + `TetraplecticYoungStateSum` + `BringFourValentUqLatticeGauge`) | `0 sorry`, `0 Real.*` | `bring_tetraplectic_motivic_unification` unifies `4 V = 20 (-χ) = |S₅| = ∑_{i < 7} (f^{λ_i})^2 = 120`, `∑ f^{λ_i} = 26`, and `bringGenus = 4 = f^{(4,1)}` with `borelKRank ⟨2, 0⟩ 2 = 0`, `borelKRank ⟨2, 0⟩ 3 = 2`, and non-CM `50a1`/`50a2` `j`-invariant non-integrality (`galoisDim = 4 > 2`). |
| `AgsBrBringHamiltonianSpec` (`BringFourValentUqLatticeGauge`) & `qou-p49y` (`g = 4` partition-decay extremality) | `ℚ`, `0 Real.*` (open `g = 4` selection rule stays open per Rule 13a) | `truncatedAgsBrBringSpec` + `agsBrBringHigherSpinTail_uniform_ceiling` prove the uniform all-`N` geometric ceiling `(q^6 - 1) * higherSpinTail < 1` for `q > 1`, and `bring_genus4_extremal_partition_decay` proves `agsBrTruncatedZ 4 q (N + 2) < agsBrTruncatedZ 3 q (N + 2) < agsBrTruncatedZ 2 q (N + 2)`. |
| All-`k` Tetraplectic `PowerSeries R` Closed Form (`TetraplecticProductRecurrence` / `qou-5843`) | `[CommRing R]`, `PowerSeries R` | `tetraplectic_powerSeries_all_k_closed_form` proves `(∏_{j < k} (1 - q^{2(j+1)})) * coeff k P = q^{k^2} * coeff 0 P` for all `k : ℕ` from `(1 + q X) P(q² X) = P(X)`. |
