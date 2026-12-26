# Reopened `N69` Non-Circular Audit & Narrowing: Central Conditional Expectation `E_Z` in `H_3(R, q)` (2026-12-26)

- **Lean 4.24.0 Module (Pure Stage `T2`):** [`folio/quantum-observable-universe/lean/QOU/StandardModel/N69CentralProjectionNonCircularBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/N69CentralProjectionNonCircularBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean); **12** public pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms, `0 [Field]`, `0 Matrix`, `0 ℝ/ℂ/ℚ`, `0 Classical`, zero global instances, `lean-best-practices-lint`: `critical=0, major=0, minor=0`).
- **105/95/85-dps Certified Probe & Witness:** [`computations/standard_model/n69_central_projection_noncircular_probe.py`](../../computations/standard_model/n69_central_projection_noncircular_probe.py) → `computations/standard_model/n69-central-projection-noncircular.witness.json` (`FLINT_DPS = 105`, `WORK_DPS = 95` via `with mp.workdps(WORK_DPS):`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `0` raw float64, `0 mp.quad`, `fitted_parameters = 0`, `fake_retirements = 0`, `selected = "none"`, `0` measurement-based pass/fail assertions, isolated `comparison_boundary_experimental` CODATA 2022 reference boundary).
- **N-Table Governance:** This PR intentionally does **not** edit `scripts/named-choices-baseline.json` or `folio/quantum-observable-universe/introduction/intro-named-choices.md` (to avoid cross-PR baseline conflicts). Exact `N69` narrowing is documented below for owner review.

---

## 1. The Two Fit-Audit Defects on Reopened `N69` (2026-12-25)

In [`docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md`](./2026-12-25-ntable-ftable-retirement-fit-audit.md), the earlier `N69` retirement (`N44AndN69AlgebraicClosures.lean`, §3–4) was reopened for two concrete structural defects:

1. **Defect #1 (Circular Restatement):** `h3_n69_plus_trace_uniquely_forces_n23_EZ` took both of `N69`'s chosen requirements (`Y ∈ Z(H_3)` and `τ(S Y) = τ(S X), τ(N Y) = τ(N X)`) as Lean hypotheses and proved `N69 ↔ E_Z`, restating `N69` rather than deriving `E_Z` from non-circular axioms.
2. **Defect #2 (Rank-2 Markov Trace Mod-`N` Non-Uniqueness):** `h3_n69_unique_eq_n23_EZ` gave uniqueness only modulo the prefactor `τ(S) τ(N) τ(M) [3]!`. On the register's cited rank-2 Jones–Ocneanu Markov trace `τ_{z_2}` (`[2]_q z_2 = q²`), `τ_{z_2}(N) = 0` identically, so trace-matching alone failed to pin `E_Z` modulo the alternating `(1,1,1)` block `N`.

---

## 2. Non-Circular Stage-`T2` Resolution (`fake_retirements = 0`)

| Theorem (`QOU.StandardModel.N69CentralProjectionNonCircularBridge`) | What Is Proved Over `[CommRing R]` / `[IsStrictOrderedRing R]` |
|---|---|
| `h3_mem_center_iff` | Exact center characterization: `Y ∈ Z(H_3) ↔ c_1 = c_2 ∧ c_3 = c_4 ∧ c_5 = c_1 + (q - q⁻¹) c_3`. |
| `h3_1d_blocks_absorb_all` | Exact 1D block absorption `S · X = χ_{(3)}(X) • S` and `N · X = χ_{(1,1,1)}(X) • N` for ALL `X ∈ H_3(R, q)` with zero trace input. |
| `h3_cleared_EZ_exact_universal_properties` | The factor `[2]_q` cancels identically from `[3]! E_Z^{can}`, giving the explicit polynomial map `h3ClearedEZ = 2 [3]_q E_Z^{can}` over `ℤ[q, q⁻¹]` that lands in `Z(H_3)`, fixes `Z(H_3)`, is `Z(H_3)`-bimodule linear, is tracial (`E(X Y) = E(Y X)`), preserves EVERY trace `τ` simultaneously against `Z(H_3)`, and maps `N1`'s photon vertex `V = s t⁻¹` to `[3]_q • (V + V⁻¹)`. |
| `h3_rank2_trace_only_nonuniqueness_counterexample` | **Formalizes Defect #2:** on `τ_{z_2}` (`(q² + 1) z_2 = q³`), `τ_{z_2}(a · N) = 0` for EVERY `a ∈ H_3`, so `Y' = Y + λ • N` stays central and matches `τ_{z_2}` against ALL `a ∈ H_3` for any `λ ∈ R`. |
| `h3_nontracial_zbimodule_counterexample` | Constructs `E_β^{cl}(X) = h3ClearedEZ(X) + β (X.c1 - X.c2) • M`: a genuine `Z(H_3)`-bimodule projection matching BOTH `S` and `N` traces for every `τ`, yet violating traciality (`E_β^{cl}(s) - E_β^{cl}(t) = 2 β • M`) and total trace preservation (`β τ(M)`). |
| `h3_noncircular_uniqueness_route_a_tracial_projection` | **Route A (Zero Trace Input!):** ANY `R`-linear tracial projection `E : H_3 → H_3` fixing `1, Z_V, S` with `E(X Y) = E(Y X)` uniquely satisfies `2 [3]_q • E(X) = h3ClearedEZ(X)` over EVERY `[CommRing R]` (zero trace hypothesis, zero `[2]_q` denominator, zero mod-`N` ambiguity), automatically deriving BOTH `N69` `(3)` and `(1,1,1)` trace clauses for every trace `τ`. |
| `h3_noncircular_uniqueness_route_b_zbimodule_and_rank2_trace` | **Route B (Fixes Defect #2 EVEN on Rank-2 `τ_{z_2}`!):** ANY `R`-linear `Z(H_3)`-bimodule projection `E : H_3 → Z(H_3)` (`E(1) = 1`, `E(z X) = z E(X)`) unconditionally locks BOTH 1D blocks `α_3(E X) = χ_{(3)}(X)` and `α_{111}(E X) = χ_{(1,1,1)}(X)` with zero trace input; adding ONE trace preservation `τ(E X) = τ(X)` forces `2 τ(M) [3]! • E(X) = τ(M) [2]_q • h3ClearedEZ(X)`. **`τ(N)` does not appear in the prefactor**, so `E = E_Z^{can}` is 100% unique even on rank-2 `τ_{z_2}`! |
| `h3_higher_rank_frobenius_nondegeneracy` | Proves exact cleared block traces and strict positivity for ALL `q > 0`: rank-2 `τ_{z_2}(N) = 0`, `[2]_q τ_{z_2}(S) = q³ (q² + q⁻²)[3]_q > 0`, `[2]_q τ_{z_2}(M) = 2 [3]_q > 0`; rank-3 `τ_{z_3}` has `[3]_q² τ_{z_3}(S) = q³ [2]_q (q² + q⁻²)[5]_q > 0`, `q³ [3]_q² τ_{z_3}(N) = [2]_q > 0`, `[3]_q² τ_{z_3}(M) = 2 [2]_q³ (q² + q⁻²) > 0` (all three strictly positive — full Frobenius non-degeneracy); standard unimodular `τ_{std}` has `(1, 1, 2 [2]_q) > 0`. |
| `h3_cleared_EZ_woronowicz_star_and_complete_positivity` | Proves Woronowicz `*`-invariance `h3ClearedEZ(X*) = (h3ClearedEZ(X))*` and exact algebraic SOS complete positivity on all three blocks: `χ_{(3)}(X* X) = χ_{(3)}(X)² ≥ 0`, `χ_{(1,1,1)}(X* X) = χ_{(1,1,1)}(X)² ≥ 0`, and `[2]_q² χ_{(2,1)}(X* X) = A_{11}² + A_{22}² + [3]_q (C_{12}² + C_{21}²) ≥ 0`. |
| `h4_ambient_center_obstruction_exact` | Certifies the exact `n = 4` ambient `Z(H_4)` vs `Z(H_3)` obstruction (`5 + 9 + 2 = 16`, `5 + 3 = 8`, `5 F_2 = -3`, `F_2 = -3/5 < 0`). |
| `n69_noncircular_master_capstone` & `nonvacuous_n69_int` | Master `§3b-cond` capstone over `N69ElectronVertexReadoutPremise` (zero global instances) + constructive `Int` non-vacuity at `q = 1`. |

---

## 3. Exact `N69` Narrowing & Honest Scope Boundary (`fake_retirements = 0`)

- **Status:** **Narrowed (Honest `§3b-cond` Operational Readout Premise — NOT silently retired).**
- **What is now unconditionally derived without circularity:**
  - Neither of `N69`'s old chosen `(3)` and `(1,1,1)` trace-matching clauses is an independent assumption: BOTH are automatically forced by either traciality (Route A, zero trace input) or `Z(H_3)`-bimodule linearity (Route B, zero trace input).
  - The rank-2 Markov trace mod-`N` ambiguity (Audit Defect #2) is completely eliminated by Route B because `[2]_q τ_{z_2}(M) = 2 [3]_q > 0` pins the unique `(2,1)` block while `Z(H_3)`-bimodule absorption pins both 1D blocks `(3)` and `(1,1,1)` directly.
  - Full Frobenius non-degeneracy holds on rank-3 colour `τ_{z_3}` and standard `τ_{std}`, and `E_Z^{can}` is Woronowicz `*`-invariant and algebraically completely positive (4-term SOS) for every `q > 0`.
- **What remains as the minimal honest operational premise (`N69ElectronVertexReadoutPremise`):**
  1. **Subsystem localization to `H_3 ⊂ H_n`:** the electron–photon vertex is localized to the 3-strand electron subalgebra via Markov conditional expectation `E_n : H_n → H_3` (projecting to ambient `Z(H_4)` gives `F_2 = -3/5 ≠ 0`).
  2. **Operational charge-part readout on `H_3`:** the charge readout `E : H_3 → Z(H_3)` is an `R`-linear conditional expectation satisfying either braid-conjugacy traciality (Route A) or `Z(H_3)`-bimodule linearity + single-trace preservation for any trace with `τ(M)` regular (Route B, including rank-2 `τ_{z_2}`).
  3. **Tree-level boundary:** `N69` derives tree-level Dirac form factors `F_1 = 1, F_2 = 0` (`g_0 = 2`); loop-level QED anomalous magnetic moment `a_e` is outside `N69`.
