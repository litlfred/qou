import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSymmetry.ConePerm
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSymmetry.ConeSignEqZero
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSymmetry.ConeSignSmul
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSymmetry.ConeSignSwap
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSymmetry.MemConeIff

/-!
# Signed cones: symmetry and scaling

The other steps are in the modules of `ConeSymmetry/`, one theorem in each.

Archimedean step: T3 ae_coneSign_cocycle
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **The cocycle identity for all five-tuples** out of a finite family on one side of a
hyperplane. -/
theorem ae_coneSign_cocycle {ι : Type*} [Finite ι] {W : ι → ℝ × ℂ × ℝ} {y : Fin 4 → ℝ}
    (hs : ∀ k, 0 < lin y (W k)) : ∀ᵐ p ∂H3.vol, ∀ a b c d e : ι,
      coneSign ![W b, W c, W d, W e] p - coneSign ![W a, W c, W d, W e] p +
        coneSign ![W a, W b, W d, W e] p - coneSign ![W a, W b, W c, W e] p +
        coneSign ![W a, W b, W c, W d] p = 0 := by
  simp only [ae_all_iff]
  intro a b c d e
  have h := sum_coneSign_faces (X := ![W a, W b, W c, W d, W e]) (y := y) (by
    intro k; fin_cases k <;> simp [hs])
  filter_upwards [h] with p hp
  rw [Fin.sum_univ_five] at hp
  have e0 : (![W a, W b, W c, W d, W e] ∘ Fin.succAbove 0) = ![W b, W c, W d, W e] := by
    funext i; fin_cases i <;> rfl
  have e1 : (![W a, W b, W c, W d, W e] ∘ Fin.succAbove 1) = ![W a, W c, W d, W e] := by
    funext i; fin_cases i <;> rfl
  have e2 : (![W a, W b, W c, W d, W e] ∘ Fin.succAbove 2) = ![W a, W b, W d, W e] := by
    funext i; fin_cases i <;> rfl
  have e3 : (![W a, W b, W c, W d, W e] ∘ Fin.succAbove 3) = ![W a, W b, W c, W e] := by
    funext i; fin_cases i <;> rfl
  have e4 : (![W a, W b, W c, W d, W e] ∘ Fin.succAbove 4) = ![W a, W b, W c, W d] := by
    funext i; fin_cases i <;> rfl
  rw [e0, e1, e2, e3, e4] at hp
  norm_num at hp
  linarith

end QOU.HyperbolicVolume
