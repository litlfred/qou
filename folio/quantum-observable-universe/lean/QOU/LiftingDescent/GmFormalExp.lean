import QOU.LiftingDescent.GmFormalLog
import MathlibExt.RingTheory.DividedPowers.ExpLog
import Mathlib.RingTheory.PowerSeries.WellKnown

/-!
# The formal exponential of `G_m`: divided-power `[CommRing A]` form first, `ℚ`-algebra isomorphism second (`qou-a2ea`)

1. **Divided-power exponential over any commutative ring (`section DividedPowerGmExp`, `0` `1/n!` denominators):**
   Let `A` be any commutative ring carrying a divided-power structure `hI : DividedPowers I` on an
   ideal `I`, and let `a ∈ I`. The formal `G_m` exponential of `a X` is
   `gmExpDP hI a := hI.exp a = ∑_{n ≥ 0} γ_n(a) Xⁿ ∈ A⟦X⟧`, requiring **zero factorial division**:
   * `constantCoeff_gmExpDP`: `constantCoeff (gmExpDP hI a) = 1` (`gmExpDP hI a ∈ 1 + X A⟦X⟧`);
   * `gmExpDP_zero`, `gmExpDP_add`, `gmExpDP_mul_neg`, `gmExpDPUnit`: `(I, +) → (1 + X A⟦X⟧, ×)` is
     a group homomorphism over **every** `[CommRing A]`;
   * `derivative_gmExpDP`: `d/dX (gmExpDP hI a) = a · gmExpDP hI a`;
   * `gmExpDP_eq_rescale_exp`: over any `[Algebra ℚ A]`, `gmExpDP hI a = rescale a (exp A)`.

2. **`ℚ`-algebra isomorphism `(1 + t K⟦t⟧, ×) ≃ (t K⟦t⟧, +)`:**
   `GmFormalLog.lean` proves that `formalLog f = ∫ f′/f` is a homomorphism. Over `[CommRing K] [Algebra ℚ K]`
   (§7c; a field of characteristic `0` is the special case),
   this file supplies the general inverse `gmExp h` solving `E′ = h′ E`, `E(0) = 1`, proves
   `formalLog_gmExp`, `formalLog_injective`, `gmExp_formalLog`, `gmExp_add`, `gmExp_C_mul_X`, and
   bridges `gmExp (C a * X)` and `formalLog` directly to `hI.exp a` (`gmExp_C_mul_X_eq_dpow_exp`,
   `formalLog_dpow_exp`) as well as the associator exponential `exp(t/2)` (`coeff_gmExp_half`,
   stated with the factorial multiplied through, never inverted).

Pure algebra: formal power series over commutative rings, no measured values.
-/

namespace FormalGroups.GmLog

open PowerSeries

/-! ### 1. Divided-power exponential `exp(a X) = hI.exp a` over any `[CommRing A]` (`qou-a2ea`) -/

section DividedPowerGmExp

variable {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)

/-- **Divided-power formal `G_m` exponential** of `a X` over an arbitrary commutative ring `A`:
`gmExpDP hI a = hI.exp a = ∑_{n ≥ 0} γ_n(a) Xⁿ`, requiring zero `1/n!` denominators. -/
noncomputable abbrev gmExpDP (a : A) : PowerSeries A := hI.exp a

/-- Constant coefficient of `gmExpDP hI a` is `1` whenever `a ∈ I`. -/
theorem constantCoeff_gmExpDP {a : A} (ha : a ∈ I) :
    constantCoeff (gmExpDP hI a) = 1 := by
  rw [← coeff_zero_eq_constantCoeff_apply, gmExpDP, DividedPowers.exp, coeff_mk, hI.dpow_zero ha]

/-- `gmExpDP hI 0 = 1`. -/
theorem gmExpDP_zero : gmExpDP hI 0 = 1 :=
  DividedPowers.exp_zero hI

/-- **Group homomorphism `(I, +) → (1 + X A⟦X⟧, ×)` over `[CommRing A]`:**
`exp((a + b) X) = exp(a X) · exp(b X)` with no division by `n!`. -/
theorem gmExpDP_add {a b : A} (ha : a ∈ I) (hb : b ∈ I) :
    gmExpDP hI (a + b) = gmExpDP hI a * gmExpDP hI b :=
  hI.exp_add ha hb

/-- Multiplicative inverse law `exp(a X) · exp(−a X) = 1` over `[CommRing A]`. -/
theorem gmExpDP_mul_neg {a : A} (ha : a ∈ I) :
    gmExpDP hI a * gmExpDP hI (-a) = 1 :=
  DividedPowers.exp_mul_exp_neg hI ha

/-- Explicit unit in `(PowerSeries A)ˣ` represented by `gmExpDP hI a` for `a ∈ I`. -/
noncomputable def gmExpDPUnit {a : A} (ha : a ∈ I) : (PowerSeries A)ˣ where
  val := gmExpDP hI a
  inv := gmExpDP hI (-a)
  val_inv := gmExpDP_mul_neg hI ha
  inv_val := by
    have hneg : -a ∈ I := I.neg_mem ha
    have h := gmExpDP_mul_neg hI hneg
    rwa [neg_neg] at h

/-- **Formal differential equation over `[CommRing A]`:** `d/dX (gmExpDP hI a) = a · gmExpDP hI a`. -/
theorem derivative_gmExpDP {a : A} (ha : a ∈ I) :
    d⁄dX (gmExpDP hI a) = C a * gmExpDP hI a :=
  DividedPowers.derivative_exp hI ha

/-- **`ℚ`-algebra specialization (`qou-a2ea`):** when `A` is a `ℚ`-algebra, `gmExpDP hI a` coincides
with Mathlib's `rescale a (PowerSeries.exp A) = ∑ aⁿ Xⁿ / n!`. -/
theorem gmExpDP_eq_rescale_exp [Algebra ℚ A] {a : A} (ha : a ∈ I) :
    gmExpDP hI a = rescale a (PowerSeries.exp A) :=
  DividedPowers.exp_eq_rescale_exp hI ha

end DividedPowerGmExp

/-! ### 2. `ℚ`-algebra isomorphism `(1 + t K⟦t⟧, ×) ≃ (t K⟦t⟧, +)` -/

noncomputable section

variable {K : Type*} [CommRing K] [Algebra ℚ K]

local instance hasUniqueDiv_of_rat_exp : HasUniqueDiv K := HasUniqueDiv.of_module_rat K

attribute [local instance] noZeroSMulDivisors_nat

/-! #### Derivative zero means constant; `log` is injective on `1 + t K⟦t⟧` -/

theorem eq_C_of_derivative_eq_zero {f : K⟦X⟧} (h : d⁄dX f = 0) : f = C (constantCoeff f) := by
  apply derivative.ext
  · rw [h, derivative_C]
  · rw [constantCoeff_C]

omit [Algebra ℚ K] in
theorem mul_inverse_eq_one {f : K⟦X⟧} (hf : IsUnit (constantCoeff f)) :
    f * Ring.inverse f = 1 :=
  Ring.mul_inverse_cancel f (PowerSeries.isUnit_iff_constantCoeff.mpr hf)

omit [Algebra ℚ K] in
theorem isUnit_constantCoeff_inverse {g : K⟦X⟧} (hg : IsUnit (constantCoeff g)) :
    IsUnit (constantCoeff (Ring.inverse g)) := by
  rw [QOU.MassTheory.EnergyReadingTower.constantCoeff_ringInverse]; exact hg.ringInverse

theorem formalLog_inv {g : K⟦X⟧} (hg : IsUnit (constantCoeff g)) :
    formalLog (Ring.inverse g) = -formalLog g := by
  have h := formalLog_mul hg (isUnit_constantCoeff_inverse hg)
  rw [mul_inverse_eq_one hg, formalLog_one] at h
  linear_combination -h

/-- **`log` is injective on series with constant term `1`.** -/
theorem formalLog_injective {f g : K⟦X⟧} (hf : constantCoeff f = 1) (hg : constantCoeff g = 1)
    (h : formalLog f = formalLog g) : f = g := by
  have hf0 : IsUnit (constantCoeff f) := by rw [hf]; exact isUnit_one
  have hg0 : IsUnit (constantCoeff g) := by rw [hg]; exact isUnit_one
  have hgi := isUnit_constantCoeff_inverse hg0
  set u := f * Ring.inverse g with hu
  have hu1 : constantCoeff u = 1 := by
    rw [hu, map_mul, QOU.MassTheory.EnergyReadingTower.constantCoeff_ringInverse, hf, hg,
      Ring.inverse_one, mul_one]
  have hu0 : IsUnit (constantCoeff u) := by rw [hu1]; exact isUnit_one
  have hlog : formalLog u = 0 := by
    rw [hu, formalLog_mul hf0 hgi, formalLog_inv hg0, h, add_neg_cancel]
  have hd : d⁄dX u = 0 := by
    have h1 := derivative_formalLog u
    rw [hlog, map_zero] at h1
    have h2 : d⁄dX u = d⁄dX u * Ring.inverse u * u := by
      rw [mul_assoc, mul_comm (Ring.inverse u) u, mul_inverse_eq_one hu0, mul_one]
    rw [h2, ← h1, zero_mul]
  have huC := eq_C_of_derivative_eq_zero hd
  rw [hu1, map_one] at huC
  calc f = f * Ring.inverse g * g := by
        rw [mul_assoc, mul_comm (Ring.inverse g) g, mul_inverse_eq_one hg0, mul_one]
    _ = g := by rw [← hu, huC, one_mul]

/-! #### The exponential, coefficient by coefficient -/

/-- Coefficients of `exp h`: `e₀ = 1`, `(n+1) e_{n+1} = Σ_{i ≤ n} (h′)_i e_{n−i}`; the `1/(n+1)`
acts through the `ℚ`-algebra structure. -/
def expCoeff (h : K⟦X⟧) : ℕ → K
  | 0 => 1
  | n + 1 => ((n + 1 : ℕ) : ℚ)⁻¹ •
      ∑ i ∈ Finset.range (n + 1), coeff i (d⁄dX h) * expCoeff h (n - i)
decreasing_by omega

/-- **The formal exponential** of `G_m`. -/
def gmExp (h : K⟦X⟧) : K⟦X⟧ := mk (expCoeff h)

theorem constantCoeff_gmExp (h : K⟦X⟧) : constantCoeff (gmExp h) = 1 := by
  rw [← coeff_zero_eq_constantCoeff_apply, gmExp, coeff_mk, expCoeff]

theorem isUnit_constantCoeff_gmExp (h : K⟦X⟧) : IsUnit (constantCoeff (gmExp h)) := by
  rw [constantCoeff_gmExp]; exact isUnit_one

/-- **`exp h` solves `E′ = h′ E`.** -/
theorem derivative_gmExp (h : K⟦X⟧) : d⁄dX (gmExp h) = d⁄dX h * gmExp h := by
  ext n
  rw [coeff_derivative, gmExp, coeff_mk, expCoeff, coeff_mul,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, natCast_succ_mul_inv_smul]
  simp only [coeff_mk]

theorem formalLog_gmExp {h : K⟦X⟧} (h0 : constantCoeff h = 0) : formalLog (gmExp h) = h := by
  apply derivative.ext
  · rw [derivative_formalLog, derivative_gmExp, mul_assoc,
      mul_inverse_eq_one (isUnit_constantCoeff_gmExp h), mul_one]
  · rw [constantCoeff_formalLog, h0]

/-- **`exp (log f) = f`** on `1 + t K⟦t⟧`. -/
theorem gmExp_formalLog {f : K⟦X⟧} (hf : constantCoeff f = 1) : gmExp (formalLog f) = f :=
  formalLog_injective (constantCoeff_gmExp _) hf (formalLog_gmExp (constantCoeff_formalLog f))

/-- **Uniqueness of `exp h`:** a series `E` with constant term `1` and `E′ = h′ E` is `gmExp h`,
for `h` with constant term `0`. (Its logarithm has constant term `0` and derivative `h′`, so it is
`h`; then `E = exp (log E) = exp h`.) -/
theorem eq_gmExp_of_derivative {h E : K⟦X⟧} (h0 : constantCoeff h = 0)
    (hE0 : constantCoeff E = 1) (hE : d⁄dX K E = d⁄dX K h * E) : E = gmExp h := by
  have hlog : formalLog E = h := by
    apply derivative.ext
    · rw [derivative_formalLog, hE, mul_assoc,
        mul_inverse_eq_one (by rw [hE0]; exact isUnit_one), mul_one]
    · rw [constantCoeff_formalLog, h0]
  rw [← hlog, gmExp_formalLog hE0]

/-- **`exp` is a homomorphism `G_a → G_m`.** -/
theorem gmExp_add {h₁ h₂ : K⟦X⟧} (h₁0 : constantCoeff h₁ = 0) (h₂0 : constantCoeff h₂ = 0) :
    gmExp (h₁ + h₂) = gmExp h₁ * gmExp h₂ := by
  apply formalLog_injective (constantCoeff_gmExp _)
  · rw [map_mul, constantCoeff_gmExp, constantCoeff_gmExp, mul_one]
  · rw [formalLog_mul (isUnit_constantCoeff_gmExp h₁) (isUnit_constantCoeff_gmExp h₂),
      formalLog_gmExp h₁0, formalLog_gmExp h₂0,
      formalLog_gmExp (by rw [map_add, h₁0, h₂0, add_zero])]

/-! #### `exp (a t)` bridges `gmExpDP hI a` to Mathlib's `rescale a (exp K)` and `exp(t/2)` -/

theorem derivative_rescale_exp (a : K) :
    d⁄dX (rescale a (exp K)) = C a * rescale a (exp K) := by
  have e : ∀ n : ℕ, coeff (n + 1) (exp K) * ((n : K) + 1) = coeff n (exp K) := by
    intro n
    rw [coeff_exp, coeff_exp, show ((n : K) + 1) = algebraMap ℚ K ((n : ℚ) + 1) by simp,
      ← map_mul]
    congr 1
    rw [Nat.factorial_succ, Nat.cast_mul, one_div, one_div, mul_inv,
      mul_comm ((((n + 1 : ℕ)) : ℚ))⁻¹, mul_assoc, Nat.cast_succ,
      inv_mul_cancel₀ (by positivity), mul_one]
  ext n
  rw [coeff_derivative, coeff_C_mul, coeff_rescale, coeff_rescale, pow_succ, mul_assoc,
    mul_assoc, e n]
  ring

theorem constantCoeff_rescale_exp (a : K) : constantCoeff (rescale a (exp K)) = 1 := by
  rw [← coeff_zero_eq_constantCoeff_apply, coeff_rescale, coeff_exp]; simp

theorem formalLog_rescale_exp (a : K) : formalLog (rescale a (exp K)) = C a * X := by
  apply derivative.ext
  · rw [derivative_formalLog, derivative_rescale_exp, mul_assoc,
      mul_inverse_eq_one (by rw [constantCoeff_rescale_exp]; exact isUnit_one), mul_one,
      Derivation.leibniz, derivative_C, derivative_X, smul_eq_mul, smul_zero, add_zero, mul_one]
  · rw [constantCoeff_formalLog, map_mul, constantCoeff_X, mul_zero]

/-- **`exp (a t) = Σ aⁿ tⁿ/n!`.** -/
theorem gmExp_C_mul_X (a : K) : gmExp (C a * X) = rescale a (exp K) := by
  rw [← formalLog_rescale_exp a, gmExp_formalLog (constantCoeff_rescale_exp a)]

/-- **Bridge to `gmExpDP` (`qou-a2ea`):** for any divided-power ideal `(I, hI)` on `K` and `a ∈ I`,
`gmExp (C a * X)` equals the divided-power exponential `gmExpDP hI a = hI.exp a`. -/
theorem gmExp_C_mul_X_eq_dpow_exp {I : Ideal K} (hI : DividedPowers I) {a : K} (ha : a ∈ I) :
    gmExp (C a * X) = gmExpDP hI a :=
  (gmExp_C_mul_X a).trans (gmExpDP_eq_rescale_exp hI ha).symm

/-- **`formalLog (hI.exp a) = a X`** for any divided-power structure `hI` on `K` and `a ∈ I`. -/
theorem formalLog_dpow_exp {I : Ideal K} (hI : DividedPowers I) {a : K} (ha : a ∈ I) :
    formalLog (gmExpDP hI a) = C a * X := by
  rw [gmExpDP_eq_rescale_exp hI ha, formalLog_rescale_exp]

/-- **The associator exponential is the `G_m` point with logarithm `t/2`:** the coefficients `e_k`
of `exp(t/2)` satisfy `2ᵏ k! · e_k = 1`, the coefficients of `expHalfTrunc`. The factorial is
multiplied through, never inverted (divided-power discipline). -/
theorem coeff_gmExp_half (k : ℕ) :
    ((2 ^ k * k.factorial : ℕ) : K) * coeff k (gmExp (C (algebraMap ℚ K (1 / 2)) * X)) = 1 := by
  rw [gmExp_C_mul_X, coeff_rescale, coeff_exp, ← map_pow, ← map_natCast (algebraMap ℚ K),
    ← map_mul, ← map_mul, ← map_one (algebraMap ℚ K)]
  congr 1
  push_cast
  rw [div_pow, one_pow, one_div, one_div, ← mul_inv, mul_comm (2 ^ k : ℚ), mul_inv_cancel₀
    (by positivity)]

/-- **`prop:gm-formal-exponential`, items 1–3.** (1) over any commutative ring `A` with a
divided-power ideal `(I, γ)`: `exp_γ(aX)` has constant term `1`, is additive in `a ∈ I` and solves
`E′ = aE`; (2) over a `ℚ`-algebra `K`, for `h` with constant term `0`, `exp h` has constant term
`1` and solves `E′ = h′E`, it is the only such series, `log (exp h) = h`, and `exp (log f) = f`
for `f` with constant term `1`; (3) `exp (a t) = exp_γ(a t)` for every divided-power ideal of `K`
containing `a`, by the uniqueness in (2): both sides have constant term `1` and solve `E′ = aE`. -/
theorem gm_formal_exponential {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I) :
    ((∀ a ∈ I, constantCoeff (gmExpDP hI a) = 1) ∧
      (∀ a ∈ I, ∀ b ∈ I, gmExpDP hI (a + b) = gmExpDP hI a * gmExpDP hI b) ∧
      (∀ a ∈ I, d⁄dX A (gmExpDP hI a) = C a * gmExpDP hI a)) ∧
    ((∀ h : K⟦X⟧, constantCoeff h = 0 →
        constantCoeff (gmExp h) = 1 ∧ d⁄dX K (gmExp h) = d⁄dX K h * gmExp h ∧
        (∀ E : K⟦X⟧, constantCoeff E = 1 → d⁄dX K E = d⁄dX K h * E → E = gmExp h) ∧
        formalLog (gmExp h) = h) ∧
      (∀ f : K⟦X⟧, constantCoeff f = 1 → gmExp (formalLog f) = f)) ∧
    (∀ {J : Ideal K} (hJ : DividedPowers J) {a : K}, a ∈ J → gmExp (C a * X) = gmExpDP hJ a) :=
  ⟨⟨fun _ ha => constantCoeff_gmExpDP hI ha, fun _ ha _ hb => gmExpDP_add hI ha hb,
      fun _ ha => derivative_gmExpDP hI ha⟩,
    ⟨fun _ h0 => ⟨constantCoeff_gmExp _, derivative_gmExp _,
        fun _ hE0 hE => eq_gmExp_of_derivative h0 hE0 hE, formalLog_gmExp h0⟩,
      fun _ hf => gmExp_formalLog hf⟩,
    @fun _ hJ a ha => (eq_gmExp_of_derivative (h := C a * X) (by simp)
      (constantCoeff_gmExpDP hJ ha) (by
        rw [derivative_gmExpDP hJ ha, Derivation.leibniz, derivative_C, derivative_X]
        simp)).symm⟩

end

end FormalGroups.GmLog
