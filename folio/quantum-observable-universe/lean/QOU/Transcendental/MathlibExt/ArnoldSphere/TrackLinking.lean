import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# Asymptotic linking for a flow on a finite measure space with positions in `ℝ³`

`g` is a measure-preserving flow on a finite measure space `Ω`, and `X : Ω → ℝ³` a measurable map
such that `t ↦ X (g_t ω)` has the velocity `v (g_t ω)` (`Track`). The orbits in `ℝ³` are closed by
a system of short paths (`ShortPaths`): a path from `a` to `b` for all `a, b`, such that Gauss's
integral of two of these paths is bounded; straight chords are an example (`chords`). Assume that
`F(ω, ω') = K(X ω - X ω') · (v ω × v ω')` is integrable, and that Gauss's integral of an orbit
against a short path is bounded on average, uniformly in the path. Then the normalised linking
integrals converge in `L¹(Ω × Ω)`. The limit is the same for all systems of short paths, and its
integral is `∬ F` (`Track.asymptotic_linking`).

For a flow on a closed `3`-manifold that is `ℝ³` up to a null set, `X` is the chart.

Archimedean step: T2 splitting of the loop integral, on a finite measure space

Archimedean step: T3 `hasDerivAt_loop`. The remaining 22 statement(s) of this file are one per module in the `TrackLinking/` chain; import `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.AsymptoticLinking` for all of them.

-/

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}


/-- A system of short paths in `ℝ³`: for all `a, b` a path from `a` to `b` in unit time,
differentiable at almost every time, with a bound for Gauss's integral of any two of the paths. -/
structure ShortPaths where
  c : E3 → E3 → ℝ → E3
  w : E3 → E3 → ℝ → E3
  start : ∀ a b, c a b 0 = a
  finish : ∀ a b, c a b 1 = b
  measC : Measurable fun r : (E3 × E3) × ℝ => c r.1.1 r.1.2 r.2
  measW : Measurable fun r : (E3 × E3) × ℝ => w r.1.1 r.1.2 r.2
  deriv : ∀ a b, ∀ᵐ t : ℝ, t ∈ Ioo 0 1 → HasDerivAt (c a b) (w a b t) t
  B : ℝ≥0∞
  B_ne : B ≠ ⊤
  bound : ∀ a b a' b', ∫⁻ q in Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1,
    ‖gauss (c a b q.1) (c a' b' q.2) (w a b q.1) (w a' b' q.2)‖ₑ ≤ B

/-- Positions in `ℝ³` for a flow, with their velocities. -/
structure Track (G : MFlow μ) where
  X : Ω → E3
  v : Ω → E3
  measX : Measurable X
  measV : Measurable v
  deriv : ∀ ω t, HasDerivAt (fun s => X (G.g s ω)) (v (G.g t ω)) t

namespace Track


variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)


/-- The orbit for the time `S`, closed by the short path in unit time. -/
noncomputable def loop (S : ℝ) (ω : Ω) (s : ℝ) : E3 :=
  if s ≤ S then Q.X (G.g s ω) else P.c (Q.X (G.g S ω)) (Q.X ω) (s - S)

/-- The velocity of `loop`. -/
noncomputable def loopV (S : ℝ) (ω : Ω) (s : ℝ) : E3 :=
  if s ≤ S then Q.v (G.g s ω) else P.w (Q.X (G.g S ω)) (Q.X ω) (s - S)

lemma hasDerivAt_loop (S : ℝ) (ω : Ω) :
    ∀ᵐ s : ℝ, s < S + 1 → HasDerivAt (Q.loop P S ω) (Q.loopV P S ω s) s := by
  have h0 : ∀ᵐ s : ℝ, s ≠ S := by simp [ae_iff]
  have h1 := (measurePreserving_sub_right volume S).quasiMeasurePreserving.ae
    (P.deriv (Q.X (G.g S ω)) (Q.X ω))
  filter_upwards [h0, h1] with s hs hd hlt
  rcases lt_or_gt_of_ne hs with h | h
  · rw [loopV, if_pos h.le]
    refine (Q.deriv ω s).congr_of_eventuallyEq ?_
    filter_upwards [gt_mem_nhds h] with r hr
    rw [loop, if_pos (le_of_lt hr)]
  · rw [loopV, if_neg (not_le.2 h)]
    have h2 : HasDerivAt (fun r : ℝ => P.c (Q.X (G.g S ω)) (Q.X ω) (r - S))
        (P.w (Q.X (G.g S ω)) (Q.X ω) (s - S)) s :=
      (hd ⟨by linarith, by linarith⟩).comp_sub_const s S
    refine h2.congr_of_eventuallyEq ?_
    filter_upwards [lt_mem_nhds h] with r hr
    rw [loop, if_neg (not_le.2 hr)]

/-- Gauss's integral of the closed-up orbits. -/
noncomputable def linking (S T : ℝ) (p : Ω × Ω) : ℝ :=
  gaussInt (S + 1) (T + 1) (Q.loop P S p.1) (Q.loop P T p.2)

/-- Its density. -/
noncomputable def dens (S T : ℝ) (p : Ω × Ω) (q : ℝ × ℝ) : ℝ :=
  gauss (Q.loop P S p.1 q.1) (Q.loop P T p.2 q.2) (Q.loopV P S p.1 q.1) (Q.loopV P T p.2 q.2)

/-- The density for two orbits at time zero. -/
noncomputable def pair (p : Ω × Ω) : ℝ := gauss (Q.X p.1) (Q.X p.2) (Q.v p.1) (Q.v p.2)


lemma measurable_flow : Measurable fun q : Ω × ℝ => G.g q.2 q.1 := G.meas.comp measurable_swap




lemma measurable_flow_const (S : ℝ) : Measurable fun q : Ω × ℝ => G.g S q.1 :=
  G.meas.comp (measurable_const.prodMk measurable_fst)




lemma measurable_ends (S : ℝ) :
    Measurable fun q : Ω × ℝ => ((Q.X (G.g S q.1), Q.X q.1), q.2 - S) :=
  ((Q.measX.comp (measurable_flow_const (G := G) S)).prodMk
    (Q.measX.comp measurable_fst)).prodMk (measurable_snd.sub_const S)



end Track

end MathlibExt.ArnoldSphere
