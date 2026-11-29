/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Division-Free `[CommRing R]` Heat-Kernel `c₃` & Seed-Freedom Bridges for `ϑ_K` (`qou-8vt2`)

Supplies the pure-algebraic `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
core for `[critical] qou-8vt2` (*DEFINE `ϑ_K`*), keeping `0` `Real.*` imports and `0` `[Field]`
binders outside `QOU/Transcendental/`:

1. **§1 — Cleared `N = 2` (Depth-1) Hecke-JM Heat-Kernel `c₃` Polynomial & Exact Bar-Oddness:**
   At `N = 2` (`q = t^2`), `HeckeTemperleyLieb.QHeatKernelModeSet` shows `(2)` and `(1, 1)` share
   the unique distinct bracket eigenvalue `g_(2)(q) = (q - q⁻¹)^2`, so `QHeatKernelRecursion`
   has depth `d = 1` with `r_(2)(t) = (t^2 - 1) t⁻¹ (t^2 - t⁻²)^2 = (t^2 - 1)^3 (t^2 + 1)^2 / t^5`.
   Multiplying by the structural `k = 2` ladder seed `c₂ = -1` clears to:
   - `depthOneRateCleared t = (t^2 - 1)^3 * (t^2 + 1)^2`
   - `depthOneC3Cleared t = -(t^2 - 1)^3 * (t^2 + 1)^2`
   Over any `[CommRing R]`, for every unit `t : Rˣ`, `depthOneC3Unit t = depthOneC3Cleared t * (t⁻¹)^5`
   is **strictly bar-odd** (`depthOneC3Unit t⁻¹ = -depthOneC3Unit t`) and vanishes to order 3 in
   `q - 1` at `t = ±1`.

2. **§2 — Ordered-Ring Magnitude Bound on Depth-1 `c₃` (`|c₃^{(N=2)}| ≤ 81 / 1024` for `1 < t, 4 t² ≤ 5`):**
   Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, whenever `1 < t` and
   `4 * t^2 ≤ 5` (holding at the proton pin `q_0^(p) ≈ 1.10998 < 1.25`),
   `-81 ≤ 1024 * depthOneC3Cleared t` and `depthOneC3Cleared t < 0`. Combined in
   `QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal` with `Vol(4₁) ≥ 2`, this proves
   `ϑ_K^2 < 0` at `N = 2`, structurally excluding the depth-1 truncation and forcing `N ≥ 3` (`d ≥ 2`).

3. **§3 — General-Depth (`d ≥ 2`, `N ≥ 3`) Seed-Freedom & Affine `S_leak ↔ c₃` Reparametrisation:**
   Proves over `[CommRing R] [IsDomain R]` that in `c₃ = a₁ * (-1) + a₂ * c₁` (`N = 3`, `d = 2`), any
   `a₂ ≠ 0` makes `c₁ ↦ c₃(c₁)` strictly injective (`depthTwoC3_injective_in_seed`), quantifying why
   the single structural seed `c₂ = -1` underdetermines `c₃` (and hence `ϑ_K`) at `N ≥ 3`.

-- Ref: [ram1997] A. Ram, Invent. Math. 127 (1997), 527–546.
-- Ref: [neumann-zagier1985] W. D. Neumann, D. Zagier, Topology 24 (1985), 307–332.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ThetaKHeatKernelDefinitionAndC3Bridge

/-! ## §1. Cleared `N = 2` (Depth-1) Heat-Kernel `c₃` & Exact `[CommRing R]` Bar-Oddness -/

/-- Cleared `N = 2` (`d = 1`) recursion rate numerator `t^5 * r_(2)(t) = (t^2 - 1)^3 * (t^2 + 1)^2`. -/
def depthOneRateCleared {R : Type*} [CommRing R] (t : R) : R :=
  (t ^ 2 - 1) ^ 3 * (t ^ 2 + 1) ^ 2

/-- Cleared `N = 2` (`d = 1`) heat-kernel `c₃` numerator `t^5 * c₃^{(N=2)}(t) = -(t^2 - 1)^3 * (t^2 + 1)^2`
from `c₃ = a₁ * c₂` with `a₁ = r_(2)` and structural seed `c₂ = -1`. -/
def depthOneC3Cleared {R : Type*} [CommRing R] (t : R) : R :=
  -depthOneRateCleared t

/-- Unit-parameterized `N = 2` (`d = 1`) heat-kernel `c₃(t) = -(t^2 - 1)^3 (t^2 + 1)^2 t⁻⁵` over `[CommRing R]`. -/
def depthOneC3Unit {R : Type*} [CommRing R] (t : Rˣ) : R :=
  depthOneC3Cleared (t : R) * (((t⁻¹ : Rˣ) : R) ^ 5)

/-- Vanishing at the classical point `q = 1` (`t = ±1`). -/
theorem depthOneC3Cleared_at_pm_one {R : Type*} [CommRing R] :
    depthOneC3Cleared (1 : R) = 0 ∧ depthOneC3Cleared (-1 : R) = 0 := by
  unfold depthOneC3Cleared depthOneRateCleared
  constructor <;> ring

/-- **Exact `[CommRing R]` bar-oddness of `depthOneC3Unit` (`t ↦ t⁻¹` negates `c₃^{(N=2)}`).** -/
theorem depthOneC3Unit_bar_odd {R : Type*} [CommRing R] (t : Rˣ) :
    depthOneC3Unit t⁻¹ = -depthOneC3Unit t := by
  unfold depthOneC3Unit depthOneC3Cleared depthOneRateCleared
  rw [inv_inv]
  have h1 : (t : R) * ((t⁻¹ : Rˣ) : R) = 1 := Units.mul_inv t
  have hsub : (((t⁻¹ : Rˣ) : R) ^ 2 - 1) * (t : R) ^ 2 = -((t : R) ^ 2 - 1) := by
    calc (((t⁻¹ : Rˣ) : R) ^ 2 - 1) * (t : R) ^ 2
        = ((t : R) * ((t⁻¹ : Rˣ) : R)) ^ 2 - (t : R) ^ 2 := by ring
      _ = 1 - (t : R) ^ 2 := by rw [h1, one_pow]
      _ = -((t : R) ^ 2 - 1) := by ring
  have hadd : (((t⁻¹ : Rˣ) : R) ^ 2 + 1) * (t : R) ^ 2 = (t : R) ^ 2 + 1 := by
    calc (((t⁻¹ : Rˣ) : R) ^ 2 + 1) * (t : R) ^ 2
        = ((t : R) * ((t⁻¹ : Rˣ) : R)) ^ 2 + (t : R) ^ 2 := by ring
      _ = (t : R) ^ 2 + 1 := by rw [h1, one_pow]; ring
  calc -((((t⁻¹ : Rˣ) : R) ^ 2 - 1) ^ 3 * (((t⁻¹ : Rˣ) : R) ^ 2 + 1) ^ 2) * (t : R) ^ 5
      = -((((t⁻¹ : Rˣ) : R) ^ 2 - 1) ^ 3 * (((t⁻¹ : Rˣ) : R) ^ 2 + 1) ^ 2) * (t : R) ^ 5 *
          ((t : R) * ((t⁻¹ : Rˣ) : R)) ^ 5 := by rw [h1, one_pow, mul_one]
    _ = -(((((t⁻¹ : Rˣ) : R) ^ 2 - 1) * (t : R) ^ 2) ^ 3 *
          ((((t⁻¹ : Rˣ) : R) ^ 2 + 1) * (t : R) ^ 2) ^ 2 * ((t⁻¹ : Rˣ) : R) ^ 5) := by ring
    _ = -((-((t : R) ^ 2 - 1)) ^ 3 * ((t : R) ^ 2 + 1) ^ 2 * ((t⁻¹ : Rˣ) : R) ^ 5) := by
          rw [hsub, hadd]
    _ = -(-(((t : R) ^ 2 - 1) ^ 3 * ((t : R) ^ 2 + 1) ^ 2) * ((t⁻¹ : Rˣ) : R) ^ 5) := by ring

/-! ## §2. Ordered-Ring Sign & Magnitude Bounds on `depthOneC3Cleared` -/

/-- Over `[IsStrictOrderedRing R]`, for `1 < t` and `4 * t^2 ≤ 5` (holding at `q_0^(p) ≈ 1.10998`),
`depthOneC3Cleared t` is strictly negative yet tiny: `-81 ≤ 1024 * depthOneC3Cleared t ∧ depthOneC3Cleared t < 0`. -/
theorem depthOneC3Cleared_bounds_of_subquarter
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (t : R) (ht1 : 1 < t) (ht5 : 4 * t ^ 2 ≤ 5) :
    depthOneC3Cleared t < 0 ∧ -81 ≤ 1024 * depthOneC3Cleared t := by
  have ht2_gt1 : 1 < t ^ 2 := by nlinarith
  have hd_pos : 0 < t ^ 2 - 1 := by linarith
  have hs_pos : 0 < t ^ 2 + 1 := by positivity
  have hrate_pos : 0 < depthOneRateCleared t := by
    unfold depthOneRateCleared
    positivity
  have h4d : 4 * (t ^ 2 - 1) ≤ 1 := by linarith
  have h4s : 4 * (t ^ 2 + 1) ≤ 9 := by linarith
  have hd3 : (4 * (t ^ 2 - 1)) ^ 3 ≤ (1 : R) ^ 3 :=
    pow_le_pow_left₀ (by positivity) h4d 3
  have hs2 : (4 * (t ^ 2 + 1)) ^ 2 ≤ (9 : R) ^ 2 :=
    pow_le_pow_left₀ (by positivity) h4s 2
  have hprod : (4 * (t ^ 2 - 1)) ^ 3 * (4 * (t ^ 2 + 1)) ^ 2 ≤ (1 : R) ^ 3 * (9 : R) ^ 2 :=
    mul_le_mul hd3 hs2 (by positivity) (by norm_num)
  have hexp : 1024 * depthOneRateCleared t ≤ 81 := by
    unfold depthOneRateCleared
    calc 1024 * ((t ^ 2 - 1) ^ 3 * (t ^ 2 + 1) ^ 2)
        = (4 * (t ^ 2 - 1)) ^ 3 * (4 * (t ^ 2 + 1)) ^ 2 := by ring
      _ ≤ (1 : R) ^ 3 * (9 : R) ^ 2 := hprod
      _ = 81 := by norm_num
  unfold depthOneC3Cleared
  exact ⟨neg_lt_zero.mpr hrate_pos, by linarith⟩

/-! ## §3. Depth-2 (`N = 3`, `d = 2`) Seed-Freedom & `S_leak ↔ c₃` Reparametrisation -/

/-- Two-mode (`d = 2`, `N = 3`) recursion formula `c₃ = a₁ * c₂ + a₂ * c₁` at structural seed `c₂ = -1`. -/
def depthTwoC3FromSeed {R : Type*} [CommRing R] (a₁ a₂ c₁ : R) : R :=
  -a₁ + a₂ * c₁

/-- **Seed-underdetermination at depth `d = 2` (`N = 3`, `qou-8vt2`).**
Over any integral domain `[CommRing R] [IsDomain R]`, whenever `a₂ ≠ 0`, distinct `k = 1` seeds
`c₁ ≠ c₁'` produce distinct `c₃` values, proving that `c₂ = -1` alone does not pin `c₃` at `N ≥ 3`. -/
theorem depthTwoC3_injective_in_seed {R : Type*} [CommRing R] [IsDomain R]
    {a₁ a₂ : R} (ha₂ : a₂ ≠ 0) {c₁ c₁' : R}
    (heq : depthTwoC3FromSeed a₁ a₂ c₁ = depthTwoC3FromSeed a₁ a₂ c₁') :
    c₁ = c₁' := by
  unfold depthTwoC3FromSeed at heq
  have hsub : a₂ * (c₁ - c₁') = 0 := by linear_combination heq
  exact sub_eq_zero.mp ((mul_eq_zero.mp hsub).resolve_left ha₂)

/-- Exact `[CommRing R]` affine `S_leak` decomposition `S_leak = c₃ + volK ↔ c₃ = S_leak - volK`. -/
theorem sleak_eq_iff_c3_eq {R : Type*} [CommRing R] (sleak c₃ volK : R) :
    sleak = c₃ + volK ↔ c₃ = sleak - volK :=
  ⟨fun h => by rw [h]; ring, fun h => by rw [h]; ring⟩

end QOU.Nuclear.ThetaKHeatKernelDefinitionAndC3Bridge
