/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Smearing.HullPerm
import QOU.Transcendental.MathlibExt.VolumeFormContinuous
import QOU.Transcendental.MathlibExt.StraightDegree.SignedVolume

/-!
# Simplices near a possibly ideal simplex have at least almost its volume

Archimedean step: T3 Geom.eventually_le_svol

If `w₀, …, w_d ∈ Y` are close enough to independent vectors `e₀, …, e_d`, which may be ideal points, then the signed
volume of the simplex `w` is at least any given number below the volume of the open simplex on `e`. Only this half of
the continuity of the volume at infinity is needed for smearing, and it is elementary: a point in the open simplex on
`e` is in all simplices with vertices close to `e`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory MathlibExt.OrderedConeCocycle

variable {d : ℕ} {V Y : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [TopologicalSpace Y]
  (g : Geom d V Y) [MeasurableSpace Y] {ν : Measure Y}

/-- **Volumes near an ideal simplex.** -/
theorem Geom.eventually_le_svol [BorelSpace Y] (hf : g.FinHull ν) {e : Fin (d + 1) → V}
    (he : 0 < g.ω e) {b : ℝ} (hb : ENNReal.ofReal b < ν (g.inside e)) :
    ∀ᶠ X in 𝓝 e, ∀ w : Fin (d + 1) → Y, g.L ∘ w = X → b ≤ g.svol ν univ w := by
  haveI := g.finiteDimensional
  have hdet : Continuous fun X : Fin (d + 1) → V => g.ω X := VolumeFormContinuous.continuous_alternatingMap g.ω
  have hco : ∀ y : Y, ∀ i, Continuous fun X : Fin (d + 1) → V => g.ω X * coord g.ω X (g.L y) i :=
    fun y i => hdet.mul (hdet.comp (continuous_id.update i continuous_const))
  let A : ℕ → Set Y := fun n => {y | ∀ X ∈ Metric.ball e (1 / ((n : ℝ) + 1)), y ∈ g.inside X}
  have hA : Monotone A := fun m n hmn y hy X hX =>
    hy X (Metric.ball_subset_ball (one_div_le_one_div_of_le (by positivity) (by gcongr)) hX)
  have hU : g.inside e ⊆ ⋃ n, A n := fun y hy => by
    have : ∀ᶠ X in 𝓝 e, y ∈ g.inside X :=
      eventually_all.2 fun i => (hco y i).continuousAt.eventually (lt_mem_nhds (hy i))
    obtain ⟨ε, hε, h⟩ := Metric.eventually_nhds_iff_ball.1 this
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    exact mem_iUnion.2 ⟨n, fun X hX => h X (Metric.ball_subset_ball hn.le hX)⟩
  have hlt := hb.trans_le (measure_mono hU)
  rw [hA.measure_iUnion, lt_iSup_iff] at hlt
  obtain ⟨n, hn⟩ := hlt
  filter_upwards [Metric.ball_mem_nhds e (Nat.one_div_pos_of_nat (n := n) (α := ℝ)),
    hdet.continuousAt.eventually (lt_mem_nhds he)] with X hX hD w hw
  subst hw
  have hsub : A n ⊆ g.hull w := fun y hy =>
    (mem_cone_iff g.top (X := g.L ∘ w) hD.ne').2 fun i => (hy _ hX i).le
  rw [Geom.svol_univ, sign_pos hD]
  have h1 := (ENNReal.ofReal_le_iff_le_toReal (hf w)).1 (hn.le.trans (measure_mono hsub))
  simpa using h1

end MathlibExt.StraightDegree
