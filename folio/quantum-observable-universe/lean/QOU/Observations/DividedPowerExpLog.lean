import MathlibExt.RingTheory.DividedPowers.ExpLog

/-!
# The divided-power exponential and logarithm, as one statement

Formalisation of `thm:divided-power-exp-log`, assembled from the sorry-free lemmas of
`MathlibExt.RingTheory.DividedPowers.ExpLog` (on Mathlib's `DividedPowers`):
`exp_mul_exp_neg`, `coeff_oneSubExpNeg`, `exp_mul_oneSubExpNeg`,
`mul_oneSubExpNeg_sq_eq_iff`, `derivative_exp`, `pdLog_ode`.

-- Ref: [berthelot1974] Berthelot, Cohomologie cristalline des schémas de caractéristique p > 0, LNM 407 (1974)
-/

namespace QOU.AppendixSurreals.DividedPowerExpLog

open PowerSeries DividedPowers

variable {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)

/-- **`thm:divided-power-exp-log`.** For `a, h ∈ I` and `q = exp_γ(aX)`:
1. `q · exp_γ(−aX) = 1`;
2. `1 − q⁻¹ = Σ_{n ≥ 1} (−1)^{n+1} γ_n(a) Xⁿ` and `q (1 − q⁻¹) = q − 1`;
3. `M (1 − q⁻¹)² = V ↔ M (q − 1)² = V q²` for all `V, M ∈ A`;
4. `d/dX q = a q` and `(1 − hX) · d/dX L_γ(h) = h`. -/
theorem divided_power_exp_log {a h : A} (ha : a ∈ I) (hh : h ∈ I) :
    hI.exp a * hI.exp (-a) = 1 ∧
    (∀ n : ℕ, coeff n (oneSubExpNeg hI a) =
        if n = 0 then 0 else (-1) ^ (n + 1) * hI.dpow n a) ∧
    hI.exp a * oneSubExpNeg hI a = hI.exp a - 1 ∧
    (∀ V M : A, C M * oneSubExpNeg hI a ^ 2 = C V ↔
        C M * (hI.exp a - 1) ^ 2 = C V * hI.exp a ^ 2) ∧
    d⁄dX A (hI.exp a) = C a * hI.exp a ∧
    (1 - C h * X) * d⁄dX A (pdLog hI h) = C h :=
  ⟨exp_mul_exp_neg hI ha, coeff_oneSubExpNeg hI ha, exp_mul_oneSubExpNeg hI ha,
    mul_oneSubExpNeg_sq_eq_iff hI ha, derivative_exp hI ha, pdLog_ode hI hh⟩

end QOU.AppendixSurreals.DividedPowerExpLog
