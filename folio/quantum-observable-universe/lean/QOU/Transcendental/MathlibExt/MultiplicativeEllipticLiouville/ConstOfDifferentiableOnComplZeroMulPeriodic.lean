import QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.DSlope
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding.AnnulusDivisorSumEqZero

/-!
# `MultiplicativeEllipticLiouville`, step 8 of 8: `const_of_differentiableOn_compl_zero_mul_periodic`

Split from `QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 const_of_differentiableOn_compl_zero_mul_periodic
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open ArgumentPrincipleAnnulus
open EllipticAnnulusWinding
namespace MultiplicativeEllipticLiouville

/-- **Multiplicative Liouville's first theorem on `ℂ*`:** any holomorphic function on `ℂ \ {0}`
invariant under `z ↦ p * z` (`1 < ‖p‖`) is constant on `ℂ \ {0}`. -/
theorem const_of_differentiableOn_compl_zero_mul_periodic {f : ℂ → ℂ} {p : ℂ}
    (hp : 1 < ‖p‖) (hf : DifferentiableOn ℂ f {(0 : ℂ)}ᶜ)
    (hper : ∀ z : ℂ, z ≠ 0 → f (p * z) = f z) {z : ℂ} (hz : z ≠ 0) :
    f z = f 1 := by
  have hp_ne : p ≠ 0 := by
    intro h; rw [h, norm_zero] at hp; linarith
  set K : Set ℂ := closedAnnulus 1 ‖p‖ with hKdef
  have hK0 : K ⊆ {(0 : ℂ)}ᶜ := by
    intro w hw h0
    have := (mem_closedAnnulus.mp hw).1
    rw [h0, norm_zero] at this
    linarith
  have hKne : K.Nonempty := ⟨1, mem_closedAnnulus.mpr ⟨by simp, by simpa using hp.le⟩⟩
  obtain ⟨z₀, -, hz₀max⟩ :=
    (isCompact_closedAnnulus 1 ‖p‖).exists_isMaxOn hKne (hf.continuousOn.mono hK0).norm
  have hnorm : ∀ w : ℂ, w ≠ 0 → ‖f w‖ ≤ ‖f z₀‖ := by
    intro w hw
    obtain ⟨k, hk⟩ := exists_zpow_mem_closedAnnulus hp hw
    rw [← mul_periodic_zpow hp_ne hper (-k) hw]
    exact hz₀max hk
  set g : ℂ → ℂ := fun u => f (Complex.exp u) with hgdef
  have hgd : Differentiable ℂ g := fun u =>
    (hf.differentiableAt (isOpen_compl_singleton.mem_nhds (Complex.exp_ne_zero u))).comp u
      Complex.differentiable_exp.differentiableAt
  have hgbdd : Bornology.IsBounded (Set.range g) := by
    refine Metric.isBounded_closedBall (x := (0 : ℂ)) (r := ‖f z₀‖) |>.subset ?_
    rintro _ ⟨u, rfl⟩
    rw [mem_closedBall, dist_zero_right]
    exact hnorm (Complex.exp u) (Complex.exp_ne_zero u)
  have heq : g (Complex.log z) = g 0 := hgd.apply_eq_apply_of_bounded hgbdd (Complex.log z) 0
  simpa [hgdef, Complex.exp_log hz] using heq
end MultiplicativeEllipticLiouville
