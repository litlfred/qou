import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2

/-!
# The entries of `SU(2)` are real-linear functions of the first row

Archimedean step: T3 SU2Sphere.entry_eq
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

/-- The entries of `u`, as real-linear functions of its first row. -/
noncomputable def entryMap (i j : Fin 2) : ℂ² →L[ℝ] ℂ :=
  let p : Fin 2 → ℂ² →L[ℝ] ℂ := fun i => (EuclideanSpace.proj (𝕜 := ℂ) i).restrictScalars ℝ
  let c : ℂ →L[ℝ] ℂ := Complex.conjCLE
  if i = 0 then p j else if j = 0 then -(c.comp (p 1)) else c.comp (p 0)

theorem entry_eq (u : SU₂) (i j : Fin 2) : u.1 i j = entryMap i j (homeo u : ℂ²) := by
  fin_cases i <;> fin_cases j
  · rfl
  · rfl
  · exact (isSU2.mem u).2
  · exact (isSU2.mem u).1

end SU2Sphere
