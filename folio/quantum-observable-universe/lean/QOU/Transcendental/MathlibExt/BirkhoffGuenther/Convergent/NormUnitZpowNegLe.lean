import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Convergent.ConvergentSingle

/-!
# The scalar equation of the Birkhoff–Guenther reduction: `norm_unit_zpow_neg_le`

A step of `Convergent`.

Archimedean step: T2 norm_unit_zpow_neg_le
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open Filter Topology

variable {R E : Type*} [NormedCommRing R] [NormedAddCommGroup E] [Module R E] [IsBoundedSMul R E]

theorem norm_unit_zpow_neg_le (q : Rˣ) (n : ℕ) (x : E) :
    ‖((q ^ (-(n : ℤ)) : Rˣ) : R) • x‖ ≤ ‖(↑q⁻¹ : R)‖ ^ n * ‖x‖ := by
  rw [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
  rcases n with _ | n
  · simp
  · exact (norm_smul_le _ _).trans (by gcongr; exact norm_pow_le' _ n.succ_pos)

end MathlibExt.BirkhoffGuenther
