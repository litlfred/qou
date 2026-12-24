import QOU.Transcendental.Knot.MilnorSmooth.Count.Defs

/-!
# As many maxima as minima: `maxNum_eq`

Part of `QOU.Transcendental.Knot.MilnorSmooth.Count`.

Archimedean step: T3 `maxNum_eq`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {v : ℝ → V} {u : V}

lemma maxNum_eq (hper : Function.Periodic v 1) (a : ℝ) :
    maxNum v u = {t | t ∈ Ico a (a + 1) ∧ ⟪u, v t⟫ = 0 ∧ ⟪u, deriv v t⟫ < 0}.ncard := by
  have hP : Function.Periodic (fun t => ⟪u, v t⟫ = 0 ∧ ⟪u, deriv v t⟫ < 0) 1 := fun t => by
    simp only [hper t, periodic_deriv hper t]
  rw [← hP.ncard_Ico one_pos 0 a, maxNum, maxSet, zero_add]

end QOU.Transcendental.Knot.MilnorSmooth
