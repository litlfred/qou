import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic.TendstoQPochDiag

/-!
# `JacobiTripleProductAnalytic`, step 2 of 6: `qBinom_eq`

One archimedean step per module; the overview is in `JacobiTripleProductAnalytic.lean`.

Archimedean step: T2 qBinom_eq
-/

set_option autoImplicit false

namespace MathlibExt.JacobiTripleProductAnalytic

open Filter Topology Finset MathlibExt.QEulerSeries MathlibExt.JacobiTripleProduct
open MathlibExt.QPochhammerTheta (qPochInf jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable tri)
open QOU.Core.QGammaTower (cPoch)

variable {q : ℂ}

theorem qBinom_eq (hq : ‖q‖ < 1) {m k : ℕ} (hk : k ≤ m) :
    qBinom q m k = qPochDiag q m * (qPochDiag q k)⁻¹ * (qPochDiag q (m - k))⁻¹ := by
  have h1 := qBinom_mul_qPochDiag_left q m k hk
  have h2 := qPochDiag_split q (Nat.sub_le m k)
  rw [Nat.sub_sub_self hk, ← h1] at h2
  have hne : ∀ n, qPochDiag q n ≠ 0 := fun n =>
    prod_ne_zero_iff.mpr fun i _ => one_sub_pow_ne_zero hq i
  have a := hne k
  have b := hne (m - k)
  rw [h2]; field_simp

end MathlibExt.JacobiTripleProductAnalytic
