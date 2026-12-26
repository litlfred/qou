import QOU.Transcendental.Knot.MilnorSmooth.LowerBound

/-!
# The turning speed of a unit tangent: `unitT_smul`

Part of `QOU.Transcendental.Knot.MilnorSmooth.UnitTangent`.

Archimedean step: T3 `unitT_smul`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma unitT_smul {a : ℝ → ℝ} {g : ℝ → V} {t : ℝ} (ha : 0 < a t) :
    unitT (fun s => a s • g s) t = unitT g t := by
  simp only [unitT, norm_smul, Real.norm_of_nonneg ha.le, smul_smul]
  congr 1
  rw [mul_inv, mul_right_comm, inv_mul_cancel₀ ha.ne', one_mul]

end QOU.Transcendental.Knot.MilnorSmooth
