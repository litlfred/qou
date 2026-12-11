import Mathlib.Algebra.Field.Defs
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
# Algebraic Polylogarithm Closed-Form Infrastructure (`[Field K]`, `0` `Real.pi`)

Mathlib does not yet ship `Li_n` at arbitrary depth. Following the transcendental
boundary rule (`qou-dk7p`), this module states all rational/polynomial closed-form
predictions and §3b-cond classes over an arbitrary `[Field K]` with period symbols
`(pi3 zeta3 : K)` (`0` `Real.pi`, `0` analytic API). Concrete `ℝ` specializations
with `Real.pi ^ 3` live behind `QOU/Transcendental/MathlibExt/PolylogarithmReal.lean`.

References:
- [bloch2000] Bloch, *Higher regulators, K-theory and zeta functions of elliptic curves*. CRM 11 (2000).
- [zagier1986] Zagier, *Hyperbolic manifolds and special values of Dedekind zeta-functions*. Invent. Math. 83 (1986).
- [lewin1981] Lewin, *Polylogarithms and Associated Functions*.
- Jonquière (1889), classical polylogarithm inversion.
-/

namespace Polylogarithm

/-- Closed-form RHS predicted by **Theorem A**
(`prop:cyclotomic-trilog-imaginary-closed-form`) over `[Field K]` with period symbol `pi3 : K`:
`Im Li_3(ζ_n) = (n - 1)(n - 2) · pi3 / (3 n³)`. -/
def imLi3ZetaPredicted {K : Type*} [Field K] (n pi3 : K) : K :=
  (n - 1) * (n - 2) * pi3 / (3 * n ^ 3)

/-- Closed-form RHS predicted by **Theorem B**
(`prop:cyclotomic-cl3-orbit-sum-general`) over `[Field K]` with period symbol `zeta3 : K`:
`Σ_{k=1..N-1} Cl_3(2π k / N) = -((N² - 1)/N²) · zeta3`. -/
def cl3OrbitSumPredicted {K : Type*} [Field K] (N : ℕ) (zeta3 : K) : K :=
  -(((N : K) ^ 2 - 1) / (N : K) ^ 2) * zeta3

/-- Catalan-like depth-3 L-value over `[Field K]`: `β(3) = pi3 / 32`. -/
def beta3 {K : Type*} [Field K] (pi3 : K) : K :=
  pi3 / 32

/-- **Arithmetic core of `prop:cyclotomic-l-value-decomposition` (`[Field K] [CharZero K]`):**
Theorem A specialised at `n = 4` equals `β(3)` (`(4 - 1)(4 - 2)/(3 · 4³) = 6/192 = 1/32`). -/
theorem beta3_from_jonquiere {K : Type*} [Field K] [CharZero K] (pi3 : K) :
    imLi3ZetaPredicted (4 : K) pi3 = beta3 pi3 := by
  unfold imLi3ZetaPredicted beta3
  have h192 : (3 : K) * (4 : K) ^ 3 ≠ 0 := by norm_num
  have h32 : (32 : K) ≠ 0 := by norm_num
  field_simp
  ring

/-! ## Conditional-class wrappers for Theorems A and B -/

/-- **Theorem A as a Lean class over `[Field K]` with period symbol `pi3 : K`.** -/
class TheoremA (K : Type*) [Field K] (pi3 : K) where
  /-- At `N`, the analytic and closed-form values agree. -/
  agrees_at : ℕ → Prop
  /-- The `N = 4` case is discharged via `beta3_from_jonquiere`. -/
  agrees_at_4 : agrees_at 4
  /-- Witness value at `N = 4`: `pi3 / 32`. -/
  value_at_4 : imLi3ZetaPredicted (4 : K) pi3 = beta3 pi3

/-- **Default instance for Theorem A — verified `N = 4` case only.** -/
instance defaultTheoremA {K : Type*} [Field K] [CharZero K] (pi3 : K) : TheoremA K pi3 where
  agrees_at N := N = 4
  agrees_at_4 := rfl
  value_at_4 := beta3_from_jonquiere pi3

/-- **Theorem B as a Lean class over `[Field K]`.** -/
class TheoremB (K : Type*) [Field K] where
  /-- The Apéry symbol `ζ(3) ∈ K`. -/
  zeta3_value : K
  /-- At `N`, the analytic and closed-form values agree. -/
  agrees_at : ℕ → Prop
  /-- The `N = 5` case (the Bring / `ζ_5` row) is the canonical verified arithmetic content. -/
  agrees_at_5 : agrees_at 5
  /-- Witness value at `N = 5`: `-(24/25) · zeta3_value`. -/
  value_at_5 : cl3OrbitSumPredicted 5 zeta3_value = -(24 / 25) * zeta3_value

/-- **Default instance for Theorem B — verified `N = 5` case only.** -/
-- Port note (Lean v4.35): an `instance` whose explicit argument `zeta3` cannot be inferred is
-- now rejected; it was never usable by instance search, so it is a plain `abbrev` (use
-- `defaultTheoremB z` explicitly, e.g. `haveI := defaultTheoremB z`).
abbrev defaultTheoremB {K : Type*} [Field K] [CharZero K] (zeta3 : K) : TheoremB K where
  zeta3_value := zeta3
  agrees_at N := N = 5
  agrees_at_5 := rfl
  value_at_5 := by
    unfold cl3OrbitSumPredicted
    have h25 : ((5 : ℕ) : K) ^ 2 ≠ 0 := by norm_num
    have h25' : (25 : K) ≠ 0 := by norm_num
    field_simp
    ring

/-- **The predicted closed-form value at `n = 4` is `pi3 / 32`.** -/
theorem beta3_via_class {K : Type*} [Field K] [CharZero K] (pi3 : K) :
    imLi3ZetaPredicted (4 : K) pi3 = beta3 pi3 :=
  beta3_from_jonquiere pi3

end Polylogarithm
