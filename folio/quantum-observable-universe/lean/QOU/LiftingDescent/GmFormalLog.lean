import QOU.MassTheory.EnergyReadingTower

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The formal logarithm of `G_m`: a homomorphism `(1 + t K⟦t⟧, ×) → (t K⟦t⟧, +)`

Over a `ℚ`-algebra `K` (a commutative ring in which every positive integer is a unit; §7c, in
place of a field of characteristic `0`) the formal group `Ĝ_m` is isomorphic to `Ĝ_a` by the
logarithm. This file builds the logarithm from the invariant differential and proves it is a
group homomorphism on the `K⟦t⟧`-points of `Ĝ_m`, i.e. on series with constant term `1`.

* `integ`: formal integration, `t ↦ tⁿ⁺¹/(n+1)`, with `d/dt ∘ integ = id` (`derivative_integ`).
* `formalLog f := integ (f′ · f⁻¹)` with `f⁻¹ = Ring.inverse f`, constant term `0`.
* `formalLog_mul`: **`log(fg) = log f + log g`** for `f, g` with unit constant term. This is
  the formal-group statement that `log` is a homomorphism `G_m → G_a`.
* `formalLog_one`, `formalLog_pow`: `log 1 = 0`, `log(fⁿ) = n log f`.
* `invLogDeriv_eq`: `(1 + t) d/dt log f = invLogDeriv f`, so the energy series of
  `QOU.MassTheory.EnergyReadingTower` is the invariant derivative of the formal logarithm.
* `coeff_formalLog_one_add_X`: `log(1 + t) = Σ_{k ≥ 1} (−1)^{k+1} tᵏ / k`.

Pure algebra: `log` here is a power series, not the analytic function. No measured values.
-/

namespace FormalGroups.GmLog

open PowerSeries

noncomputable section

variable {K : Type*} [CommRing K] [Algebra ℚ K]

/-- Formal integration with zero constant term: `tⁿ ↦ tⁿ⁺¹/(n+1)`, the `1/(n+1)` acting
through the `ℚ`-algebra structure. -/
def integ (f : K⟦X⟧) : K⟦X⟧ := mk fun n => if n = 0 then 0 else (n : ℚ)⁻¹ • coeff (n - 1) f

/-- A `ℚ`-algebra has no `ℕ`-torsion (the ring-level form of characteristic `0`). -/
theorem noZeroSMulDivisors_nat : NoZeroSMulDivisors ℕ K :=
  ⟨fun {n a} h => by
    by_cases hn : n = 0
    · exact Or.inl hn
    · right
      have e : ((n : ℚ)⁻¹ * n) • a = 0 := by rw [mul_smul, Nat.cast_smul_eq_nsmul ℚ, h, smul_zero]
      rwa [inv_mul_cancel₀ (by exact_mod_cast hn), one_smul] at e⟩

attribute [local instance] noZeroSMulDivisors_nat

/-- A `ℚ`-algebra has unique division by positive integers. -/
local instance hasUniqueDiv_of_rat : HasUniqueDiv K := HasUniqueDiv.of_module_rat K

/-- Every positive integer is a unit of a `ℚ`-algebra. -/
theorem isUnit_natCast_succ (n : ℕ) : IsUnit ((n + 1 : ℕ) : K) := by
  rw [← map_natCast (algebraMap ℚ K)]
  exact (isUnit_iff_ne_zero.mpr (by positivity)).map _

theorem constantCoeff_integ (f : K⟦X⟧) : constantCoeff (integ f) = 0 := by
  rw [← coeff_zero_eq_constantCoeff_apply, integ, coeff_mk, if_pos rfl]

/-- `(n + 1) · ((n + 1)⁻¹ • a) = a` in a `ℚ`-algebra. -/
theorem natCast_succ_mul_inv_smul (n : ℕ) (a : K) :
    (((n + 1 : ℕ) : ℚ)⁻¹ • a) * ((n : K) + 1) = a := by
  have e : ((n : K) + 1) = algebraMap ℚ K ((n + 1 : ℕ) : ℚ) := by push_cast; simp
  rw [e, mul_comm, ← Algebra.smul_def, smul_smul, mul_inv_cancel₀ (by positivity), one_smul]

theorem derivative_integ (f : K⟦X⟧) : d⁄dX (integ f) = f := by
  ext n
  rw [coeff_derivative, integ, coeff_mk, if_neg (Nat.succ_ne_zero n), Nat.add_sub_cancel]
  exact natCast_succ_mul_inv_smul n _

/-- **The formal logarithm** `log f = ∫ f′ f⁻¹`, with `f⁻¹ = Ring.inverse f`. -/
def formalLog (f : K⟦X⟧) : K⟦X⟧ := integ (d⁄dX f * Ring.inverse f)

theorem constantCoeff_formalLog (f : K⟦X⟧) : constantCoeff (formalLog f) = 0 :=
  constantCoeff_integ _

theorem derivative_formalLog (f : K⟦X⟧) :
    d⁄dX (formalLog f) = d⁄dX f * Ring.inverse f :=
  derivative_integ _

/-- **`log` is a homomorphism `G_m → G_a`.** -/
theorem formalLog_mul {f g : K⟦X⟧} (hf : IsUnit (constantCoeff f))
    (hg : IsUnit (constantCoeff g)) :
    formalLog (f * g) = formalLog f + formalLog g := by
  apply derivative.ext
  · rw [map_add, derivative_formalLog, derivative_formalLog, derivative_formalLog,
      Derivation.leibniz, Ring.mul_inverse_rev, smul_eq_mul, smul_eq_mul]
    have hf' := Ring.mul_inverse_cancel f ((PowerSeries.isUnit_iff_constantCoeff).mpr hf)
    have hg' := Ring.mul_inverse_cancel g ((PowerSeries.isUnit_iff_constantCoeff).mpr hg)
    linear_combination (d⁄dX g * Ring.inverse g) * hf' + (d⁄dX f * Ring.inverse f) * hg'
  · rw [map_add, constantCoeff_formalLog, constantCoeff_formalLog, constantCoeff_formalLog,
      add_zero]

theorem formalLog_one : formalLog (1 : K⟦X⟧) = 0 := by
  apply derivative.ext
  · rw [derivative_formalLog, Derivation.map_one_eq_zero, zero_mul, map_zero]
  · rw [constantCoeff_formalLog, map_zero]

theorem formalLog_pow {f : K⟦X⟧} (hf : IsUnit (constantCoeff f)) (n : ℕ) :
    formalLog (f ^ n) = (n : K⟦X⟧) * formalLog f := by
  induction n with
  | zero => simp [formalLog_one]
  | succ n ih =>
    have hfn : IsUnit (constantCoeff (f ^ n)) := by rw [map_pow]; exact hf.pow n
    rw [pow_succ, formalLog_mul hfn hf, ih]
    push_cast; ring

/-- **The energy series is the invariant derivative of the formal logarithm.** -/
theorem invLogDeriv_eq (f : K⟦X⟧) :
    QOU.MassTheory.EnergyReadingTower.invLogDeriv f = (1 + X) * d⁄dX (formalLog f) := by
  rw [derivative_formalLog, QOU.MassTheory.EnergyReadingTower.invLogDeriv, mul_assoc]

omit [Algebra ℚ K] in
/-- `(1 + t)⁻¹ = Σ (−1)ⁿ tⁿ`. -/
theorem inverse_one_add_X : Ring.inverse (1 + X : K⟦X⟧) = mk fun n => (-1 : K) ^ n := by
  have hu : IsUnit (1 + X : K⟦X⟧) := by
    rw [PowerSeries.isUnit_iff_constantCoeff]; simp
  have hmul : (1 + X : K⟦X⟧) * mk (fun n => (-1 : K) ^ n) = 1 := by
    ext n
    rcases n with _ | n
    · simp
    · rw [add_mul, one_mul, map_add, coeff_succ_X_mul, coeff_mk, coeff_mk, coeff_one,
        if_neg (Nat.succ_ne_zero n), pow_succ]
      ring
  rw [← mul_one (Ring.inverse _), Ring.inverse_mul_eq_iff_eq_mul _ _ _ hu, hmul]

/-- **`log(1 + t) = Σ_{k≥1} (−1)^{k+1} tᵏ/k`.** -/
theorem coeff_formalLog_one_add_X (k : ℕ) (hk : k ≠ 0) :
    coeff k (formalLog (1 + X : K⟦X⟧)) = algebraMap ℚ K ((-1) ^ (k + 1) / k) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk
  rw [formalLog, integ, coeff_mk, if_neg hk, Nat.succ_sub_one, map_add,
    Derivation.map_one_eq_zero, PowerSeries.derivative_X, zero_add, one_mul,
    inverse_one_add_X, coeff_mk, Algebra.smul_def, div_eq_inv_mul, map_mul]
  push_cast
  rw [pow_succ, pow_succ]
  ring

end

end FormalGroups.GmLog
