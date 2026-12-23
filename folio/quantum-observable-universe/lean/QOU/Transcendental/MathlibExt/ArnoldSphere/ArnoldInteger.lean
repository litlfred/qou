import QOU.Transcendental.MathlibExt.ArnoldSphere.ArnoldTheorem
import QOU.Transcendental.MathlibExt.GaussLinking.GaussTheorem

/-!
# The linking integrals in Arnold's theorem on `S³` are integers

Two orbits off the pole, closed by chords in the chart, are closed curves in `ℝ³`. If they are
disjoint, their linking integral is an integer by Gauss's theorem (`exists_int_chartOrbit`).

Archimedean step: T2 Gauss's linking integral of closed-up orbits
-/

open MeasureTheory Filter Topology Set
open scoped NNReal RealInnerProductSpace
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.ArnoldSphere

/-- A curve of class `C¹`, closed by a chord in unit time, is a closed curve. -/
lemma closedCurve_of_deriv {c w : ℝ → E3} (hc : ∀ t, HasDerivAt c (w t) t) (hw : Continuous w)
    {S : ℝ} (hS : 0 ≤ S) :
    ClosedCurve (S + 1) fun s => if s ≤ S then c s else c S + (s - S) • (c 0 - c S) where
  nonneg := by linarith
  cont := by
    have h1 : Continuous c := continuous_iff_continuousAt.2 fun t => (hc t).continuousAt
    have h2 : Continuous fun s => if s ≤ S then c s else c S + (s - S) • (c 0 - c S) :=
      Continuous.if_le h1 (by fun_prop) continuous_id continuous_const fun s hs => by
        rw [hs, sub_self, zero_smul, add_zero]
    exact h2.continuousOn
  closed := by
    rw [if_neg (by linarith), if_pos hS, add_sub_cancel_left, one_smul, add_sub_cancel]
  ex := by
    obtain ⟨B, hB⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := S)).exists_bound_of_continuousOn
      hw.continuousOn
    refine ⟨{S}, countable_singleton S, max B ‖c 0 - c S‖, fun t ht => ?_⟩
    rcases lt_or_gt_of_ne (fun e => ht.2 e : t ≠ S) with h | h
    · have h1 : HasDerivAt (fun s => if s ≤ S then c s else c S + (s - S) • (c 0 - c S)) (w t) t :=
        (hc t).congr_of_eventuallyEq (by
          filter_upwards [gt_mem_nhds h] with s hs using if_pos hs.le)
      exact ⟨h1.differentiableAt,
        h1.deriv ▸ (hB t ⟨ht.1.1.le, h.le⟩).trans (le_max_left _ _)⟩
    · have h2 : HasDerivAt (fun s : ℝ => c S + (s - S) • (c 0 - c S)) (c 0 - c S) t := by
        simpa using (((hasDerivAt_id t).sub_const S).smul_const (c 0 - c S)).const_add (c S)
      have h1 : HasDerivAt (fun s => if s ≤ S then c s else c S + (s - S) • (c 0 - c S))
          (c 0 - c S) t :=
        h2.congr_of_eventuallyEq (by
          filter_upwards [lt_mem_nhds h] with s hs using if_neg hs.not_ge)
      exact ⟨h1.differentiableAt, (congrArg norm h1.deriv).trans_le (le_max_right _ _)⟩

lemma continuous_Dster {f d : ℝ → Eu4} (hf : Continuous f) (hd : Continuous d)
    (h1 : ∀ t, f t 3 ≠ 1) : Continuous fun t => Dster (f t) (d t) := by
  have h : ∀ i : Fin 4, Continuous fun p : Eu4 => p i := fun i =>
    (EuclideanSpace.proj i : Eu4 →L[ℝ] ℝ).continuous
  have v3 : ∀ {f : ℝ → Eu4}, Continuous f → Continuous fun p => (![f p 0, f p 1, f p 2] : E3) := by
    intro f hf
    refine continuous_pi fun i => ?_
    fin_cases i
    · exact (h 0).comp hf
    · exact (h 1).comp hf
    · exact (h 2).comp hf
  have hi : Continuous fun p => (1 - f p 3)⁻¹ :=
    (continuous_const.sub ((h 3).comp hf)).inv₀ fun t => sub_ne_zero.2 (Ne.symm (h1 t))
  exact (hi.smul (v3 hd)).add (((hi.pow 2).mul ((h 3).comp hd)).smul (v3 hf))

variable {a ξ : Eu4 → Eu4} {ρ : Eu4 → ℝ} (ha : ContDiff ℝ 2 a) (hρc : ContDiff ℝ 1 ρ)
  (hρ : ∀ x, 0 < ρ x) (h : IsPotential ρ a ξ) {g : ℝ → Sph 4 → Sph 4} (hg : IsSphereFlow ξ g)
include ha hρc hρ h hg

lemma closedCurve_chartOrbit {S : ℝ} (hS : 0 ≤ S) {p : Sph 4} (hp : p ∉ poleOrbit g) :
    ClosedCurve (S + 1) (chartOrbit g S p) := by
  have hn : ∀ s, (g s p : Eu4) 3 ≠ 1 := fun s h3 =>
    ne_pole hg (fun h' => hp ((flow_mem_poleOrbit ha hρc hρ h hg).1 h')) (eq_pole_of h3)
  have hgc : Continuous fun s => (g s p : Eu4) :=
    continuous_iff_continuousAt.2 fun t => (hg.deriv p t).continuousAt
  have hd : ∀ t, HasDerivAt (fun s => ster (g s p)) (Dster (g t p) (ξ (g t p))) t := fun t =>
    hasDerivAt_ster (hg.deriv p t) (hn t)
  have hξc : Continuous fun s => ξ (g s p) := by
    have : (fun s => ξ (g s p)) = fun s => fld ρ a (g s p) :=
      funext fun s => h.eq_fld hρ (norm_eq_of_mem_sphere _)
    rw [this]
    exact (contDiff_fld ha hρc hρ).continuous.comp hgc
  have key := closedCurve_of_deriv hd (continuous_Dster hgc hξc hn) hS
  simp only [hg.zero] at key
  exact key

/-- **The linking integral of two disjoint closed-up orbits on `S³` is an integer.** -/
theorem exists_int_chartOrbit {S T : ℝ} (hS : 0 ≤ S) (hT : 0 ≤ T) {p q : Sph 4}
    (hp : p ∉ poleOrbit g) (hq : q ∉ poleOrbit g)
    (hpq : ∀ s ∈ Icc 0 (S + 1), ∀ t ∈ Icc 0 (T + 1), chartOrbit g S p s ≠ chartOrbit g T q t) :
    ∃ n : ℤ, gaussInt (S + 1) (T + 1) (chartOrbit g S p) (chartOrbit g T q) = n :=
  exists_int_gaussInt (closedCurve_chartOrbit ha hρc hρ h hg hS hp)
    (closedCurve_chartOrbit ha hρc hρ h hg hT hq) hpq

end MathlibExt.ArnoldSphere
