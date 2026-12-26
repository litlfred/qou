import QOU.Core.HyperbolicVolume.TruncatedCorners
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Corner
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Lorentz

/-!
# The volume of the truncated tetrahedron as a sum over boundary triangles: `ae_ne_off`

A step of `Body.lean`.

Archimedean step: T3 ae_ne_off
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain TruncatedRegions

variable {K : Fin 4 → ℝ × ℂ × ℝ} {w : Fin 4 → Fin 4 → ℝ}

/-- The planes `xᵢ = ∑ aᵢⱼ xⱼ` have volume zero. -/
theorem ae_ne_off (hw : ∀ i j, lin (w i) (K j) = if j = i then 1 else 0) (a : Fin 4 → Fin 4 → ℝ) :
    ∀ᵐ p ∂H3.vol, ∀ i, lin (w i) (liftH p) ≠ off a (fun j => lin (w j) (liftH p)) i := by
  rw [ae_all_iff]
  intro i
  set v : Fin 4 → ℝ := fun m => w i m - ∑ j, if j = i then 0 else a i j * w j m with hv
  have e : ∀ Y, lin v Y = lin (w i) Y - off a (fun j => lin (w j) Y) i := by
    intro Y
    simp only [lin, v, off, Fin.sum_univ_four]
    split_ifs <;> ring
  have h0 : v ≠ 0 := by
    intro h
    have h1 := e (K i)
    rw [h, hw, if_pos rfl, off, Finset.sum_eq_zero] at h1
    · simp [lin] at h1
    · intro j _
      split_ifs with hj
      · rfl
      · rw [hw, if_neg (Ne.symm hj), mul_zero]
  filter_upwards [compl_mem_ae_iff.2 (vol_lin_null h0)] with p hp h
  exact hp (show lin v (liftH p) = 0 by rw [e, h, sub_self])

end QOU.HyperbolicVolume.TruncatedTetrahedron
