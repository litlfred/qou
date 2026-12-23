import QOU.Transcendental.HyperbolicVolume.Cone
import QOU.Transcendental.HyperbolicVolume.Shape
import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDConj
import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDInv
import QOU.Transcendental.BraidKnotOctonion.BlochWignerPositive
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Ideal tetrahedra with four finite vertices: `vol_idealTet_infty_flat`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FourVertex`.

Archimedean step: T3 `vol_idealTet_infty_flat`
-/

open MeasureTheory Set Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

/-- **A flat tetrahedron has volume zero**: when its three finite vertices are collinear. -/
theorem vol_idealTet_infty_flat {u1 u2 u3 : ℂ} (h12 : u1 ≠ u2)
    (hκ : cross (u2 - u1) (u3 - u1) = 0) :
    H3.vol (idealTet ![none, some u1, some u2, some u3]) = 0 := by
  have hsub : idealTet ![none, some u1, some u2, some u3] ⊆
      {p : H3 | cross (u2 - u1) (p.z - u1) = 0} := by
    intro p hp
    rw [mem_idealTet_infty] at hp
    obtain ⟨μ0, _, a, _, b, _, c, _, _, hz, hs⟩ := hp
    have hzr : p.z.re = a * u1.re + b * u2.re + c * u3.re := by rw [hz]; simp
    have hzi : p.z.im = a * u1.im + b * u2.im + c * u3.im := by rw [hz]; simp
    obtain rfl : a = 1 - b - c := by linarith
    rw [cross_eq] at hκ
    show cross (u2 - u1) (p.z - u1) = 0
    rw [cross_eq]
    simp only [sub_re, sub_im, hzr, hzi] at hκ ⊢
    linear_combination c * hκ
  refine measure_mono_null hsub ?_
  rw [H3.vol, H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply]
  have hM : H3.coords '' {p : H3 | cross (u2 - u1) (p.z - u1) = 0} ⊆
      {w : ℂ | cross (u2 - u1) (w - u1) = 0} ×ˢ (univ : Set ℝ) := by
    rintro _ ⟨p, hp, rfl⟩; exact ⟨hp, trivial⟩
  refine measure_mono_null hM ?_
  have h0 : (volume.prod volume : Measure (ℂ × ℝ))
      ({w : ℂ | cross (u2 - u1) (w - u1) = 0} ×ˢ (univ : Set ℝ)) = 0 := by
    rw [Measure.prod_prod, volume_line (sub_ne_zero.2 h12.symm), zero_mul]
  exact withDensity_absolutelyContinuous _ _ h0

end QOU.HyperbolicVolume
