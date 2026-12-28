import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.IntegralSolution
import QOU.Transcendental.QCalculus.ExtendedBloch.NeumannProposition25

/-!
# The value of the Rogers dilogarithm on the class of a triangulation

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeRogers`.

Archimedean step: T3 rogers_extendedClass
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing ExtendedBloch

variable {n : ℕ}

/-- **The class of an ideal triangulation** in the extended pre-Bloch group: the sum of the symbols
`[zᵢ; −pᵢ, qᵢ]` of the tetrahedra. -/
noncomputable def extendedClass (z : Fin n → ℂ) (hz : ∀ i, 0 < (z i).im) (p q : Fin n → ℤ) : PreBloch :=
  ∑ i, PreBloch.of (Cover.mk (principal (z i) (fun e => (hz i).ne' (by rw [e, zero_im])) (fun e => (hz i).ne' (by rw [e, one_im]))) (-p i) (q i))

/-- **The Rogers dilogarithm on the class of a triangulation** is the sum in Neumann's formula. -/
theorem rogers_extendedClass (z : Fin n → ℂ) (hz : ∀ i, 0 < (z i).im) (p q : Fin n → ℤ) :
    cls (simplicialSum (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) z - n * (Real.pi ^ 2 / 6)) = (extendedClass z hz p q).rogers := by
  have hz0 : ∀ i, z i ≠ 0 := fun i e => (hz i).ne' (by rw [e, zero_im])
  have hz1 : ∀ i, z i ≠ 1 := fun i e => (hz i).ne' (by rw [e, one_im])
  have e : simplicialSum (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) z - n * (Real.pi ^ 2 / 6) =
      ∑ i, (rogersP (principal (z i) (hz0 i) (hz1 i)) +
        Real.pi * I / 2 * ((-p i : ℤ) * log (1 - z i) + (q i : ℤ) * log (z i)) - (Real.pi : ℂ) ^ 2 / 6) := by
    rw [sum_sub_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, simplicialSum]
    refine congrArg (· - _) (sum_congr rfl fun i _ => ?_)
    have hn : z i ∈ QOU.MathlibExt.notCut := by
      exact QOU.MathlibExt.mem_notCut_iff.2 (Or.inl (hz i).ne')
    have : rogersP (principal (z i) (hz0 i) (hz1 i)) = rogers (z i) := by
      unfold rogersP dilogP rogers
      exact congrArg (1 / 2 * log (z i) * log (1 - z i) + ·) (if_pos hn)
    rw [this]
    push_cast
    ring
  rw [e, map_sum, extendedClass, map_sum]
  exact sum_congr rfl fun i _ => (FreeAbelianGroup.lift_apply_of _ _).symm

end QOU.HyperbolicVolume.Neumann
