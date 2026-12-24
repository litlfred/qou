import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.BOfEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.ExistsCrit
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.HasDerivAtPhase
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.PhaseEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.ProdLtOfLt
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.ProdSinLt
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.QOfSubTriSum
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.SplitIff
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.SplitProdA
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.SplitProdB
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.SumAOfAddBOf

/-!
# The critical point of the phase function

The phase function has exactly one critical point in the interior of its interval, and takes its
largest value there.

The other steps are in the modules of `CriticalPoint/`, one theorem in each.

Archimedean step: T3 isMaxOn_of_crit
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

/-- **The phase function is largest at a critical point.** -/
theorem isMaxOn_of_crit {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) {x : ℝ}
    (hx : Split (aOf θ x) (bOf θ x)) (hc : Crit (aOf θ x) (bOf θ x)) :
    x ∈ racahInterval θ ∧ IsMaxOn (phase θ) (racahInterval θ) x := by
  obtain ⟨h1, h2⟩ := (split_iff h x).1 hx
  have hsplit : ∀ y z, y ∈ racahInterval θ → z ∈ racahInterval θ → ∀ t, y < t → t < z →
      Split (aOf θ t) (bOf θ t) := by
    intro y z hy hz t hyt htz
    refine (split_iff h t).2 ⟨fun i => (hy.1 i).trans_lt hyt, fun j => ?_⟩
    fin_cases j
    · exact htz.trans_le (hz.2.1 0)
    · exact htz.trans_le (hz.2.1 1)
    · exact htz.trans_le (hz.2.1 2)
    · exact htz.trans_le hz.2.2
  have hmem : x ∈ racahInterval θ := ⟨fun i => (h1 i).le, fun j => by
    fin_cases j
    · exact (h2 0).le
    · exact (h2 1).le
    · exact (h2 2).le, (h2 3).le⟩
  refine ⟨hmem, fun y hy => ?_⟩
  have hcont := (continuous_phase θ).continuousOn (s := Set.Icc x y)
  have hcont' := (continuous_phase θ).continuousOn (s := Set.Icc y x)
  rcases lt_trichotomy x y with hxy | rfl | hxy
  · refine antitoneOn_of_deriv_nonpos (convex_Icc x y) hcont ?_ ?_ (Set.left_mem_Icc.2 hxy.le)
      (Set.right_mem_Icc.2 hxy.le) hxy.le
    · intro t ht
      rw [interior_Icc] at ht
      exact (hasDerivAt_phase (hsplit x y hmem hy t ht.1 ht.2)).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      have hs := hsplit x y hmem hy t ht.1 ht.2
      rw [(hasDerivAt_phase hs).deriv]
      have := prod_lt_of_lt hx hs ht.1
      rw [show ∏ i, sin (aOf θ x i) = ∏ j, sin (bOf θ x j) from hc, mul_comm] at this
      exact mul_nonpos_of_nonneg_of_nonpos pi_pos.le (sub_nonpos.2
        (log_le_log hs.prod_b (lt_of_mul_lt_mul_right this hx.prod_b.le).le))
  · exact le_refl (phase θ x)
  · refine monotoneOn_of_deriv_nonneg (convex_Icc y x) hcont' ?_ ?_ (Set.left_mem_Icc.2 hxy.le)
      (Set.right_mem_Icc.2 hxy.le) hxy.le
    · intro t ht
      rw [interior_Icc] at ht
      exact (hasDerivAt_phase (hsplit y x hy hmem t ht.1 ht.2)).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      have hs := hsplit y x hy hmem t ht.1 ht.2
      rw [(hasDerivAt_phase hs).deriv]
      have := prod_lt_of_lt hs hx ht.2
      rw [show ∏ i, sin (aOf θ x i) = ∏ j, sin (bOf θ x j) from hc,
        mul_comm (∏ j, sin (bOf θ x j))] at this
      exact mul_nonneg pi_pos.le (sub_nonneg.2
        (log_le_log hs.prod_a (lt_of_mul_lt_mul_right this hx.prod_b.le).le))

end QOU.HyperbolicVolume.TruncatedTetrahedron
