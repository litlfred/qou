import CompactQuantumMetrics.OqSU2ModularNakayama
import MathlibExt.QuantumSL2.Contraction

/-!
# The generators of `O_q(SU(2))` satisfy the relations of quantum `SL₂`
-/

set_option autoImplicit false

open MathlibExt.QuantumSL2

namespace QOU.AlgebraicSubstrate.OqSU2

/-- The generators of `O_q(SU(2))`, mapped to an algebra `H`, satisfy the relations of quantum `SL₂`. -/
theorem rel_of_algHom {R H : Type*} [CommRing R] [Ring H] [Algebra R H] {q : Rˣ} (π : OqSU2 R q →ₐ[R] H) :
    Rel q (π (α q)) (π (β q)) (π (γ q)) (π (δ q)) where
  ab := by rw [← map_mul, rel_ab, map_smul, map_mul]
  ac := by rw [← map_mul, rel_ag, map_smul, map_mul]
  bd := by rw [← map_mul, rel_bd, map_smul, map_mul]
  cd := by rw [← map_mul, rel_gd, map_smul, map_mul]
  bc := by rw [← map_mul, rel_bg, map_mul]
  ad := by rw [← map_mul, ← map_mul, ← map_smul, ← map_one π, ← map_add, ← sub_eq_iff_eq_add.1 (rel_det_left q)]
  da := by rw [← map_mul, ← map_mul, ← map_smul, ← map_one π, ← map_add, ← sub_eq_iff_eq_add.1 (rel_det_right q)]

end QOU.AlgebraicSubstrate.OqSU2
