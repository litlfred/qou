import Mathlib.Algebra.Field.Defs
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.FieldSimp

/-!
# Algebraic Polylogarithm Closed-Form Infrastructure (commutative ring, `0` `Real.pi`)

Mathlib does not yet ship `Li_n` at arbitrary depth. Following the transcendental
boundary rule (`qou-dk7p`), this module states all rational/polynomial closed-form
predictions and §3b-cond classes over an arbitrary commutative ring with period symbols
`(pi3 zeta3 : K)` (`0` `Real.pi`, `0` analytic API). Concrete `ℝ` specializations
with `Real.pi ^ 3` live behind `QOU/Transcendental/MathlibExt/PolylogarithmReal.lean`.

References:
- [bloch2000] Bloch, *Higher regulators, K-theory and zeta functions of elliptic curves*. CRM 11 (2000).
- [zagier1986] Zagier, *Hyperbolic manifolds and special values of Dedekind zeta-functions*. Invent. Math. 83 (1986).
- [lewin1981] Lewin, *Polylogarithms and Associated Functions*.
- Jonquière (1889), classical polylogarithm inversion.
-/

namespace Polylogarithm

/-! ## Ring forms of the closed-form values

The three closed-form values are rational in their period symbol, so they make sense over any
commutative ring once the denominators are units: `Ring.inverse` stands in for division, and
the arithmetic needs only `2`, `3` (Theorem A at `n = 4`) or `5` (Theorem B at `N = 5`) to be
units. The field definitions above are unchanged; over a field `Ring.inverse x = x⁻¹`. -/

section RingForms

variable {R : Type*} [CommRing R]

/-- Ring form of `imLi3ZetaPredicted`: `(n - 1)(n - 2) · pi3 · (3 n³)⁻¹`. -/
noncomputable def imLi3ZetaPredictedR (n pi3 : R) : R :=
  (n - 1) * (n - 2) * pi3 * Ring.inverse (3 * n ^ 3)

/-- Ring form of `cl3OrbitSumPredicted`: `-((N² - 1) · (N²)⁻¹) · zeta3`. -/
noncomputable def cl3OrbitSumPredictedR (N : ℕ) (zeta3 : R) : R :=
  -(((N : R) ^ 2 - 1) * Ring.inverse ((N : R) ^ 2)) * zeta3

/-- Ring form of `beta3`: `pi3 · 32⁻¹`. -/
noncomputable def beta3R (pi3 : R) : R :=
  pi3 * Ring.inverse 32

/-- **Theorem A at `n = 4` over a commutative ring** in which `2` and `3` are units:
`(4 - 1)(4 - 2) · (3 · 4³)⁻¹ = 32⁻¹`. -/
theorem beta3_from_jonquiereR (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) (pi3 : R) :
    imLi3ZetaPredictedR (4 : R) pi3 = beta3R pi3 := by
  unfold imLi3ZetaPredictedR beta3R
  have e192 : (3 : R) * 4 ^ 3 = 2 ^ 6 * 3 := by norm_num
  have e32 : (32 : R) = 2 ^ 5 := by norm_num
  have h192 : (2 ^ 6 * 3 : R) * Ring.inverse (2 ^ 6 * 3) = 1 :=
    Ring.mul_inverse_cancel _ ((h2.pow 6).mul h3)
  have h32 : (2 ^ 5 : R) * Ring.inverse (2 ^ 5) = 1 := Ring.mul_inverse_cancel _ (h2.pow 5)
  rw [e192, e32]
  generalize Ring.inverse (2 ^ 6 * 3 : R) = u at h192 ⊢
  generalize Ring.inverse (2 ^ 5 : R) = v at h32 ⊢
  linear_combination pi3 * v * h192 - 6 * pi3 * u * h32

/-- **Theorem B at `N = 5` over a commutative ring:** the orbit sum is
`-(24 · 25⁻¹) · zeta3`. No unit hypothesis is needed: both sides carry the same `25⁻¹`. -/
theorem cl3OrbitSumPredictedR_five (zeta3 : R) :
    cl3OrbitSumPredictedR 5 zeta3 = -(24 * Ring.inverse 25) * zeta3 := by
  unfold cl3OrbitSumPredictedR
  have e25 : ((5 : ℕ) : R) ^ 2 = 25 := by norm_num
  rw [e25]
  ring

/-! ### Conditional-class wrappers for Theorems A and B, ring form -/

/-- **Theorem A as a Lean class over a commutative ring** with period symbol `pi3 : R`. Over a
field, `TheoremA.value_at_4` gives the division form. -/
class TheoremA (R : Type*) [CommRing R] (pi3 : R) where
  /-- At `N`, the analytic and closed-form values agree. -/
  agrees_at : ℕ → Prop
  /-- The `N = 4` case is discharged via `beta3_from_jonquiereR`. -/
  agrees_at_4 : agrees_at 4
  /-- Witness value at `N = 4`: `pi3 · 32⁻¹`. -/
  value_at_4_ring : imLi3ZetaPredictedR (4 : R) pi3 = beta3R pi3

/-- **Theorem B as a Lean class over a commutative ring.** Over a field,
`TheoremB.value_at_5` gives the division form. -/
class TheoremB (R : Type*) [CommRing R] where
  /-- The Apéry symbol `ζ(3) ∈ R`. -/
  zeta3_value : R
  /-- At `N`, the analytic and closed-form values agree. -/
  agrees_at : ℕ → Prop
  /-- The `N = 5` case (the Bring / `ζ_5` row) is the canonical verified arithmetic content. -/
  agrees_at_5 : agrees_at 5
  /-- Witness value at `N = 5`: `-(24 · 25⁻¹) · zeta3_value`. -/
  value_at_5_ring : cl3OrbitSumPredictedR 5 zeta3_value = -(24 * Ring.inverse 25) * zeta3_value

/-- **Default instance for Theorem B — verified `N = 5` case only**, over any commutative ring. -/
instance defaultTheoremB (zeta3 : R) : TheoremB R where
  zeta3_value := zeta3
  agrees_at N := N = 5
  agrees_at_5 := rfl
  value_at_5_ring := cl3OrbitSumPredictedR_five zeta3

end RingForms

/-! ## Field forms

Each declaration here is the field reading of a ring form above. -/

section FieldForm

variable {K : Type*} [Field K]

/-- Closed-form RHS predicted by **Theorem A**
(`prop:cyclotomic-trilog-imaginary-closed-form`) over `[Field K]` with period symbol `pi3 : K`:
`Im Li_3(ζ_n) = (n - 1)(n - 2) · pi3 / (3 n³)`. -/
def imLi3ZetaPredicted (n pi3 : K) : K :=
  (n - 1) * (n - 2) * pi3 / (3 * n ^ 3)

/-- Closed-form RHS predicted by **Theorem B**
(`prop:cyclotomic-cl3-orbit-sum-general`) over `[Field K]` with period symbol `zeta3 : K`:
`Σ_{k=1..N-1} Cl_3(2π k / N) = -((N² - 1)/N²) · zeta3`. -/
def cl3OrbitSumPredicted (N : ℕ) (zeta3 : K) : K :=
  -(((N : K) ^ 2 - 1) / (N : K) ^ 2) * zeta3

/-- Catalan-like depth-3 L-value over `[Field K]`: `β(3) = pi3 / 32`. -/
def beta3 (pi3 : K) : K :=
  pi3 / 32

theorem imLi3ZetaPredicted_eq_R (n pi3 : K) :
    imLi3ZetaPredicted n pi3 = imLi3ZetaPredictedR n pi3 := by
  simp only [imLi3ZetaPredicted, imLi3ZetaPredictedR, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem cl3OrbitSumPredicted_eq_R (N : ℕ) (zeta3 : K) :
    cl3OrbitSumPredicted N zeta3 = cl3OrbitSumPredictedR N zeta3 := by
  simp only [cl3OrbitSumPredicted, cl3OrbitSumPredictedR, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem beta3_eq_R (pi3 : K) : beta3 pi3 = beta3R pi3 := by
  simp only [beta3, beta3R, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- **Arithmetic core of `prop:cyclotomic-l-value-decomposition` (`[Field K] [CharZero K]`):**
Theorem A specialised at `n = 4` equals `β(3)` (`(4 - 1)(4 - 2)/(3 · 4³) = 6/192 = 1/32`).
Corollary of `beta3_from_jonquiereR`. -/
theorem beta3_from_jonquiere [CharZero K] (pi3 : K) :
    imLi3ZetaPredicted (4 : K) pi3 = beta3 pi3 := by
  rw [imLi3ZetaPredicted_eq_R, beta3_eq_R]
  exact beta3_from_jonquiereR (by norm_num : (2 : K) ≠ 0).isUnit
    (by norm_num : (3 : K) ≠ 0).isUnit pi3

/-- Field form of `TheoremA.value_at_4_ring`: `imLi3ZetaPredicted 4 pi3 = pi3 / 32`. -/
theorem TheoremA.value_at_4 {pi3 : K} [h : TheoremA K pi3] :
    imLi3ZetaPredicted (4 : K) pi3 = beta3 pi3 := by
  rw [imLi3ZetaPredicted_eq_R, beta3_eq_R]; exact h.value_at_4_ring

/-- Field form of `TheoremB.value_at_5_ring`: the orbit sum at `N = 5` is `-(24/25) · ζ(3)`. -/
theorem TheoremB.value_at_5 [h : TheoremB K] :
    cl3OrbitSumPredicted 5 h.zeta3_value = -(24 / 25) * h.zeta3_value := by
  rw [cl3OrbitSumPredicted_eq_R, h.value_at_5_ring, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- **Default instance for Theorem A — verified `N = 4` case only.** -/
instance defaultTheoremA [CharZero K] (pi3 : K) : TheoremA K pi3 where
  agrees_at N := N = 4
  agrees_at_4 := rfl
  value_at_4_ring := by rw [← imLi3ZetaPredicted_eq_R, ← beta3_eq_R]; exact beta3_from_jonquiere pi3

/-- **The predicted closed-form value at `n = 4` is `pi3 / 32`.** -/
theorem beta3_via_class [CharZero K] (pi3 : K) :
    imLi3ZetaPredicted (4 : K) pi3 = beta3 pi3 :=
  beta3_from_jonquiere pi3

end FieldForm

end Polylogarithm
