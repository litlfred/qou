# Reconciliation of Corpus `q`-Integer Conventions & `[CommRing R]` Bridge (`qou-qint`)

**Date:** 2026-11-28 · **Bean:** `qou-qint` (parent `qou-4cu3` / `qou-am5t`) · **Discipline:** `0 sorry`, `0` custom axioms, `0 Real.*`, `0 [Field]` / `0 field_simp` in new algebra, `#never-self-merge`.

## 1. Unifying `[CommRing R]` Formalization (`D1`–`D4`)

[`QOU/Core/QIntegerConventionBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/QIntegerConventionBridge.lean) formalizes all four derivations of [`2026-08-08-q-integer-convention-derived.md`](2026-08-08-q-integer-convention-derived.md) over **any `[CommRing R]`** (`0` `[Field]`, `0` `field_simp`, `0` `Real.*`):

| Route | Theorem | Statement (`[CommRing R]`) |
|---|---|---|
| **`D4`** ($\mathfrak{sl}_2$ symmetric weight sum) | `qIntBalUnit_eq_qIntBalHom`, `skein_mul_qIntBalUnit` | `∑_{m=0}^{k-1} q^{k - 1 - 2m} = ∑_{m=0}^{k-1} q^{k - 1 - m} (q⁻¹)^m`, and `(q - q⁻¹) · qIntBalUnit q k = q^k - (q⁻¹)^k` for `q : Rˣ` |
| **`D1`** (Laurent reparametrization) | `qIntBal_mul_pow_eq_qIntGeo_sq`, `qIntBalHom_mul_pow_eq_qIntGeo_sq` | `qIntBalUnit q k * q^{k-1} = qIntGeo (q^2) k` (plus 2-variable `q * qi = 1` version) |
| **`D2`** (Bar-even vs bar-covariant parity) | `qIntBalUnit_bar_invariant`, `qIntGeo_bar_covariant`, `qIntGeo_never_bar_invariant` | `qIntBalUnit q⁻¹ k = qIntBalUnit q k`, whereas `qIntGeo (q⁻¹) k = (q⁻¹)^{k-1} · qIntGeo q k`; over `[NoZeroDivisors R]` with `k ≥ 2`, `q^{k-1} ≠ 1`, `qIntGeo q k ≠ 0`, `qIntGeo` is **never** bar-invariant |
| **`D3`** (Hecke structure constant) | `hecke_balanced_iff_quadratic`, `hecke_unbalanced_iff_quadratic` | Over any noncommutative `R`-algebra `[Ring A] [Algebra R A]`, `(σ - q)(σ + q⁻¹) = 0 ↔ σ² = (q - q⁻¹) σ + 1` vs `(T - Q)(T + 1) = 0 ↔ T² = (Q - 1) T + Q` |
| **Corpus `[CommRing R]` bridges** | `tlRootOfUnity_qIntBal_eq_qIntBalUnit`, `groundRing_qInt_eq_qIntBalUnit` | Ties `TLRootOfUnity.qIntBal` (`Rˣ`) and `QOU.Archimedean.qInt` (`ℤ[q, q⁻¹]`) directly to `qIntBalUnit` |

## 2. Live `D2`/`D3`/`D4` Convention Bug Caught & Fixed

* **`QOU/MassTheory/BondChannelTzParity.lean` (`multipletWeight`):**
  - **Before:** Imported `HeckeTemperleyLieb.QIntegerFactorial` (`open QOU.MathlibExt`) inside a balanced Hecke file (`hq q = q - q⁻¹`) and defined the two-row isospin Wenzl quantum dimension `[2T+1]_q` as `qInt q (2 * tz.natAbs + 1)` — silently resolving bare `qInt` to **geometric** `1 + q + ⋯ + q^{2T}` (`QOU.MathlibExt.qInt`), which violates `D2` bar-evenness (`q ↦ q⁻¹`), `D3` (`hq = q - q⁻¹`), and `D4` (`U_q(sl₂)` multiplet dimension)!
  - **After:** Pointed `multipletWeight` to `QOU.QInteger.qIntBal q (2 * tz.natAbs + 1)` and proved `multipletWeight_bar_even : multipletWeight q⁻¹ tz = multipletWeight q tz`.

## 3. Complete Disambiguation of Bare `qInt` Declarations in `folio/quantum-observable-universe/lean/`

Every geometric bare `qInt` across the entire Lean library (`7` modules + `7` callers) is now explicitly named **`qIntGeo`**, and all `11` remaining non-excluded balanced bare `qInt` library modules (`+ 7` callers) are explicitly named **`qIntBal`** (`GroundRing.lean` and `QHookDimension.lean` are preserved per `qou-qint`'s `"Already CHECKED, do not re-open"` directive and bridged via `groundRing_qInt_eq_qIntBalUnit` and `QHookDimensionDiagram.qInt_eq_qIntBal`):

| Module | Old Name | `D1`/`D2` Audit Verdict | New Name & Canonical Bridge |
|---|---|---|---|
| `HeckeTemperleyLieb/QIntegerFactorial.lean` (+ 6 callers) | `qInt` | Unbalanced Hecke `(T-Q)(T+1)=0` Poincaré polynomial (`Q = q_bal^2` per `D1`/`D3`) & Jackson operator | `qIntGeo` (`qInt_eq_canonical`) |
| `QOU/FluidDynamics/surreal_enstrophy_finite_modes.lean` | `qInt` | Classical `q = 1 - ε → 1` infinitesimal limit (`[k]_1 = k` in both conventions) | `qIntGeo` (`qInt_eq_canonical_geo`) |
| `QOU/StandardModel/StokesConstantQDimCategoricity.lean` | `qInt` | Already checked in `qou-qint` (`Rename only`) | `qIntGeo` (`abbrev` of `QOU.QInteger.qIntGeo`) |
| `QOU/InformationTheory/QCollatz.lean` (+ `collatz_three_forms_bridge.lean`) | `qInt` | Skein-Collatz geometric `[3]_q^geo = q [2]_q^geo + 1` (`0`-instance class preserved) | `qIntGeo` (`qInt_eq_canonical`) |
| `QOU/Core/QGaussianMoments.lean` | `qInt` | Touchard–Riordan / Flajolet $q$-Hermite crossing polynomial in `ℤ[X]` | `qIntGeo` (`qIntGeo_eq_bridge`) |
| `QOU/MassTheory/LevelWeightOrder.lean`, `MuonLevelRatio.lean` | `qInt` | One-sided Jackson difference `1 - u^k = (1 - u)[k]_u^geo` at `u = q⁻¹` | `qIntGeo` (`qIntGeo_eq_canonical`) |
| `HeckeTemperleyLieb/CasimirShared.lean` | `QuantumSu2.qInt` | Classical `(q^n - 1)/(q - 1)` in `QuantumSu2` | `QuantumSu2.qIntGeo` |
| `HeckeTemperleyLieb/TLRootOfUnitySMatrixNondegenerate.lean` (+ 4 callers) | `qInt` | Division-free balanced Verlinde quantum dimension over `Rˣ` | `qIntBal` (`tlRootOfUnity_qIntBal_eq_qIntBalUnit`) |
| `BraidKnotOctonion/AJTrefoil.lean` (+ 3 callers) | `qInt` | Balanced colored-Jones `[k]_{w^2}^bal` (`v = w^2 = q`) | `qIntBal` (`qInt_eq_canonical`) |
| `HeckeTemperleyLieb/HabiroMagnitudeA3.lean` | `qInt` | Balanced finite Habiro factor | `qIntBal` (`qInt_eq_canonical`) |
| `MathlibExt/C1GevreyLinearCoeff.lean` | `qInt` | Balanced C1 Gevrey denominator `q - q⁻¹` | `qIntBal` (`qIntBal_eq_canonical` defeq) |
| `QOU/BraidsAndKnots/YLambdaQSchur.lean` | `qInt` | `abbrev` of `QOU.QInteger.qIntBalZ` | `qIntBal` |
| `QOU/MassTheory/B3ExtensiveCellSumCarrier.lean` | `qInt` | Balanced Laurent `[j]_q^bal` on `j ∈ {0,1,2,3}` | `qIntBal` (`qIntBal_eq_canonical`) |
| `QOU/MassTheory/MassComputationChainRoadmap.lean` | `qInt` | `abbrev` of `QOU.QInteger.qIntBal` | `qIntBal` |
| `QOU/Nuclear/SU4FourRowHankelNormalization.lean` | `qInt` | Balanced 4-row `SU(4)` `q`-Plancherel hook weights | `qIntBal` (`qIntBal_eq_canonical`) |
| `QOU/Nuclear/TowerFibreLaplacian.lean` | `qInt` | Balanced `ℤ`-indexed symmetric `q`-Euler eigenvalue | `qIntBal` (`qInt_eq_canonical`) |
| `QOU/StandardModel/T35TenLinchpinFromH3.lean` | `qInt` | Balanced homogeneous sum `[10]_q^bal` | `qIntBal` (`qInt_eq_canonical`) |
| `QOU/Transcendental/FluidDynamics/q_turbulence_spectrum.lean` | `qInt` | Balanced `ctx.q` Kolmogorov spectrum | `qIntBal` (`qInt_eq_canonical`) |
