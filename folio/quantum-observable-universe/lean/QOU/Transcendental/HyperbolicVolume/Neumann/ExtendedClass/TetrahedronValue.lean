import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.RogersExtendedClass
import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.IntegralSolution
import QOU.Transcendental.QCalculus.ExtendedBloch.NeumannProposition25

/-!
# The class of a surgery in the extended Bloch group, step 3 of 9: `Surgery.exists_eq_rogers`

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeRogers`.

Archimedean step: T3 Surgery.exists_eq_rogers
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing ExtendedBloch

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} [Fintype ι] {B : Cusps h ι}

/-- **The complex volume from one symbol for each tetrahedron.** For an integral solution `p`, `q` of Neumann's equation, `i (Vol + i CS)` is the value of
the Rogers dilogarithm on the class of the triangulation, with the lengths of the added geodesics, modulo `π²/6`. -/
theorem Surgery.exists_eq_rogers (M : Surgery B) {p q : Fin n → ℤ} (hc : IsSolution h B.l B.m (fun i => (p i : ℂ)) fun i => (q i : ℂ))
    {x : ℝ} (hx : IsChernSimons M.Γ x) : ∃ X : ℂ, cls X = (extendedClass M.tiling.shape M.mem.1 p q).rogers ∧ ∃ k : ℤ,
      I * (M.vol + x * I) = X - Real.pi * I / 2 * ∑ j, M.lam j + k * (Real.pi ^ 2 / 6) := by
  obtain ⟨k, hk⟩ := M.exists_eq_of_integral hc hx
  refine ⟨simplicialSum (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) M.tiling.shape - n * (Real.pi ^ 2 / 6),
    rogers_extendedClass _ _ _ _, n - k, ?_⟩
  rw [hk]
  push_cast
  linear_combination (-simplicialSum (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) M.tiling.shape + k * (Real.pi ^ 2 / 6)) * I_sq

end QOU.HyperbolicVolume.Neumann
