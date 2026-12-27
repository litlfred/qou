import QOU.Transcendental.MathlibExt.KhesinClosed.MeanHelicity.LoopMean

/-!
# The mean linking number of the unit loops is the helicity

The mean over `y` of the linking number of the unit loop of `y` with a fixed loop `a` is the
integral along `a` of a potential `α` of the field (`loop_mean`): fill `a` by small loops. If `a`
is the unit loop of `x`, the mean over `x` of this integral is `∫ α(ξ)` (`mean_eq_helicity`).

Archimedean step: T2 mean_eq_helicity theorem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal Matrix
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
variable [SimplyConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M}
  {α : OneForm I M}

/-- **The mean linking number of the unit loops is the helicity.** -/
theorem mean_eq_helicity (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (h : IsFieldOn I μ ξ)
    (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g) (hα : IsPotential μ ξ α) {z₁ z₂ : R3}
        (hz : z₁ ≠ z₂)
    {Λ : M × M → ℝ} (hΛ : Integrable Λ (ν.prod ν))
    (hΛn : ∀ p, ∀ n : ℤ, Link μ (legLoop g (cone k ρ z₁) 1 p.1) (legLoop g (cone k ρ z₂) 1 p.2) n →
      Λ p = n) : ∫ p, Λ p ∂(ν.prod ν) = ∫ x, α x (ξ x) ∂ν := by
  have hμ := h.volume
  have hI := h.interior
  let e1 : Icc (0 : ℝ) 1 := ⟨1, right_mem_Icc.2 zero_le_one⟩
  have pc := fun z => isPath_cone hk hρ z
  have fl := fun z => fam_leg hI hμ hν hk hρ h hg z
  have ll : ∀ z y, IsLoop I (legLoop g (cone k ρ z) 1 y) := fun z y =>
    ⟨(fl z).smooth e1 y, legLoop_closed hg.zero (fun x => (pc z x).1) _ _⟩
  have hinj : k.symm z₂ ≠ k.symm z₁ := fun e => hz (by
    rw [← k.right_inv (x := z₁) (by rw [hk.target]; trivial), ← e,
      k.right_inv (by rw [hk.target]; trivial)])
  have fc := fam_cone_leg hI hμ hν hk hρ z₁
  have hf : Integrable (fun x => α x (ξ x)) ν :=
    (continuous_form_field hI hμ h.smooth hα).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  obtain ⟨o1, o2⟩ := mean_unit_time h hν hg hf
  have h1 : ∀ᵐ x ∂ν, ∫ y, Λ (x, y) ∂ν = lint α (legLoop g (cone k ρ z₁) 1 x) := by
    filter_upwards [(fl z₁).misses e1 (fun _ => k.symm z₂) (piecewiseC1_const _) fun _ _ => hinj]
      with x hx
    exact loop_mean hk hρ h hν hg hα (ll z₁ x) (fun t ht => hx t ht 0 ⟨le_rfl, zero_le_one⟩)
      (Eventually.of_forall fun y n hn => hΛn (x, y) n (Link.symm hI hμ (ll z₂ y) (ll z₁ x) hn))
  have h2 : ∀ x, lint α (legLoop g (cone k ρ z₁) 1 x) = (∫ s in (0 : ℝ)..1, α (g s x) (ξ (g s x))) +
      (lint α (cone k ρ z₁ (g 1 x)) - lint α (cone k ρ z₁ x)) := fun x => by
    have p1 : PiecewiseC1 I (orb g 1 x) 1 := (fam_orbit h hν hg (k.symm z₁)).smooth e1 x
    have p2 := fc.smooth () (g 1 x)
    have p3 := piecewiseC1_rev (fc.smooth () x)
    have j1 : cone k ρ z₁ (g 1 x) 1 = rev 1 (cone k ρ z₁ x) 0 := by
      rw [(pc z₁ _).2.1, rev, sub_zero, (pc z₁ _).2.1]
    have j2 : orb g 1 x 1 = jn (cone k ρ z₁ (g 1 x)) (rev 1 (cone k ρ z₁ x)) 0 := by
      rw [jn_zero, (pc z₁ _).1, orb, one_mul]
    have hj := fun {e e' : ℝ → M} => lint_jn (e := e) (e' := e') hI hμ h.smooth hα
    rw [legLoop, hj p1 (piecewiseC1_jn p2 p3 j1) j2, hj p2 p3 j1, lint_rev, ← sub_eq_add_neg]
    congr 1
    have e2 : orb g 1 x = fun s => g s x := funext fun s => by rw [orb, one_mul]
    rw [e2, lint]
    refine intervalIntegral.integral_congr fun s _ => ?_
    beta_reduce
    have e3 : vel (fun s => g s x) s = ξ (g s x) := by
      unfold vel; rw [(hg.deriv x s).mfderiv]; exact one_smul ℝ _
    rw [e3]
  obtain ⟨C, hC, hsp⟩ := fc.speed _ (isGauge_form hI hμ h.smooth hα)
  obtain ⟨d1, d2⟩ := coboundary_mean (flow_pres h hν hg 1)
    (D := fun x => ∫ y, Λ (x, y) ∂ν - ∫ s in (0 : ℝ)..1, α (g s x) (ξ (g s x)))
    (ℓ := fun x => lint α (cone k ρ z₁ x)) (F := fun _ => ENNReal.ofReal C)
    (hΛ.integral_prod_left.sub o1).1 measurable_const (by simp [ENNReal.mul_eq_top])
    (Eventually.of_forall fun x => ENNReal.ofReal_le_ofReal (abs_lint_le (hsp () x))) (by
      filter_upwards [h1] with x hx
      rw [hx, h2]; ring)
  rw [integral_prod _ hΛ, ← o2, ← sub_eq_zero, ← integral_sub hΛ.integral_prod_left o1]
  exact d2

end

end MathlibExt.KhesinClosed
