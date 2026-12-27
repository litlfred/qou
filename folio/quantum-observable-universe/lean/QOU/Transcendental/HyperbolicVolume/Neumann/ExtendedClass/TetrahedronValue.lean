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

theorem ne_zero_of_im_pos {z : ℂ} (hz : 0 < z.im) : z ≠ 0 := fun e => hz.ne' (by rw [e, zero_im])

theorem ne_one_of_im_pos {z : ℂ} (hz : 0 < z.im) : z ≠ 1 := fun e => hz.ne' (by rw [e, one_im])

/-- **The class of an ideal triangulation** in the extended pre-Bloch group: the sum of the symbols
`[zᵢ; −pᵢ, qᵢ]` of the tetrahedra. -/
noncomputable def extendedClass (z : Fin n → ℂ) (hz : ∀ i, 0 < (z i).im) (p q : Fin n → ℤ) : PreBloch :=
  ∑ i, PreBloch.of (Cover.mk (principal (z i) (ne_zero_of_im_pos (hz i)) (ne_one_of_im_pos (hz i))) (-p i) (q i))

/-- **The complex volume from one symbol for each tetrahedron.** For an integral solution `p`, `q` of Neumann's equation, `i (Vol + i CS)` is the value of
the Rogers dilogarithm on the class of the triangulation, with the lengths of the added geodesics, modulo `π²/6`. -/
theorem Surgery.exists_eq_rogers (M : Surgery B) {p q : Fin n → ℤ} (hc : IsSolution h B.l B.m (fun i => (p i : ℂ)) fun i => (q i : ℂ))
    {x : ℝ} (hx : IsChernSimons M.Γ x) : ∃ X : ℂ, cls X = (extendedClass M.tiling.shape M.mem.1 p q).rogers ∧ ∃ k : ℤ,
      I * (M.vol + x * I) = X - Real.pi * I / 2 * ∑ j, M.lam j + k * (Real.pi ^ 2 / 6) := by
  obtain ⟨k, hk⟩ := M.exists_eq_of_integral hc hx
  refine ⟨simplicialSum (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) M.tiling.shape - n * (Real.pi ^ 2 / 6), ?_, n - k, ?_⟩
  · have e : simplicialSum (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) M.tiling.shape - n * (Real.pi ^ 2 / 6) =
        ∑ i, (rogersP (principal (M.tiling.shape i) (ne_zero_of_im_pos (M.mem.1 i)) (ne_one_of_im_pos (M.mem.1 i))) +
          Real.pi * I / 2 * ((-p i : ℤ) * log (1 - M.tiling.shape i) + (q i : ℤ) * log (M.tiling.shape i)) - (Real.pi : ℂ) ^ 2 / 6) := by
      rw [sum_sub_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, simplicialSum]
      refine congrArg (· - _) (sum_congr rfl fun i _ => ?_)
      have hn : M.tiling.shape i ∈ QOU.MathlibExt.notCut := by
        exact QOU.MathlibExt.mem_notCut_iff.2 (Or.inl (M.mem.1 i).ne')
      have : rogersP (principal (M.tiling.shape i) (ne_zero_of_im_pos (M.mem.1 i)) (ne_one_of_im_pos (M.mem.1 i))) = rogers (M.tiling.shape i) := by
        unfold rogersP dilogP rogers
        exact congrArg (1 / 2 * log (M.tiling.shape i) * log (1 - M.tiling.shape i) + ·) (if_pos hn)
      rw [this]
      push_cast
      ring
    rw [e, map_sum, extendedClass, map_sum]
    exact sum_congr rfl fun i _ => (FreeAbelianGroup.lift_apply_of _ _).symm
  · rw [hk]
    push_cast
    linear_combination (-simplicialSum (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) M.tiling.shape + k * (Real.pi ^ 2 / 6)) * I_sq

end QOU.HyperbolicVolume.Neumann
