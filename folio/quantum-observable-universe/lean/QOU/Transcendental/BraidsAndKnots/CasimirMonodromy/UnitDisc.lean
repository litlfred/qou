import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpSquare
import QOU.Transcendental.MathlibExt.ConvergentSeries.Unit
import BraidKnotOctonion.RowsBaseChange

/-!
# Quantum factorials are units on a small disc

`exists_unit_disc`: the quantum factorial `[k]!` for `q = e^{4πih}` has the value `k!` at `h = 0`, so it is a unit in the convergent power series on a small disc.

Archimedean step: T3 `exists_unit_disc`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2 QOU.BraidsAndKnots.CasimirFlatness

variable {m n : ℕ}

/-- On a small disc the quantum factorials up to `[k]!` are units. -/
theorem exists_unit_disc (k : ℕ) : ∃ (r : ℝ) (hr : 0 < r), ∀ l ≤ k, IsUnit (qfactOf (sS r hr.le ^ 2) (siS r hr.le ^ 2) l) := by
  have h0 : coeff 0 (qfactOf (sS 1 zero_le_one ^ 2) (siS 1 zero_le_one ^ 2) k).1 ≠ 0 := by
    have h1 : ‖(0 : ℂ)‖ ≤ 1 := by simp
    have h2 : ev zero_le_one h1 (qfactOf (sS 1 zero_le_one ^ 2) (siS 1 zero_le_one ^ 2) k) = coeff 0 (qfactOf (sS 1 zero_le_one ^ 2) (siS 1 zero_le_one ^ 2) k).1 := by
      refine (tsum_eq_single 0 fun n hn => by rw [zero_pow hn, mul_zero]).trans ?_
      rw [pow_zero, mul_one]
    have h3 : sC (2 * 0) = 1 := by rw [sC, mul_zero, zero_mul, Complex.exp_zero]
    rw [← h2]
    change (ev zero_le_one h1 : Conv 1 zero_le_one →+* ℂ) _ ≠ 0
    rw [map_qfactOf, map_pow, map_pow]
    change qfactOf (ev zero_le_one h1 _ ^ 2) (ev zero_le_one h1 _ ^ 2) k ≠ 0
    rw [(ev_sS _ _).1, (ev_sS _ _).2, h3, inv_one, one_pow, qfactOf]
    exact Finset.prod_ne_zero_iff.2 fun i _ => by
      rw [QOU.SchurWeyl.PolyGl.qintOf_at_one]; exact_mod_cast i.succ_ne_zero
  obtain ⟨r, hr, hle, hu⟩ := exists_isUnit one_pos _ h0
  refine ⟨r, hr, fun l hl => isUnit_of_dvd_unit (Finset.prod_dvd_prod_of_subset _ _ _ (Finset.range_subset_range.2 hl)) ?_⟩
  have h4 := map_qfactOf (res zero_le_one hr.le hle : Conv 1 zero_le_one →+* Conv r hr.le) (sS 1 zero_le_one ^ 2) (siS 1 zero_le_one ^ 2) k
  rw [map_pow, map_pow] at h4
  change _ = qfactOf (sS r hr.le ^ 2) (siS r hr.le ^ 2) k at h4
  rw [← qfactOf, ← h4]
  exact hu

end KZHolonomy
