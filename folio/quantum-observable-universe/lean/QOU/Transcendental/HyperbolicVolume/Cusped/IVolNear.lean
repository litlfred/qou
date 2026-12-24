import QOU.Transcendental.HyperbolicVolume.Ideal.SumIVolFaces
import QOU.Transcendental.HyperbolicVolume.Smearing.RegularVolume
import QOU.Transcendental.MathlibExt.Smearing.InsideIdeal
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.NullPlanes
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.FinHull
import QOU.Transcendental.MathlibExt.VolumeFormContinuous

/-!
# The volume of ideal tetrahedra near the regular one

If the vertices of an ideal tetrahedron are close to those of the regular ideal tetrahedron, its signed
volume is at least any given number below `v₃`. A point in the open regular tetrahedron lies in all
ideal tetrahedra with vertices close to the regular ones.

Archimedean step: T3 eventually_le_iVol
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Complex Set Filter Topology MeasureTheory QOU.FluidDynamics MathlibExt.StraightDegree
  MathlibExt.OrderedConeCocycle

/-- **Volumes of ideal tetrahedra near the regular one.** -/
theorem eventually_le_iVol {w : ℂ} (hw : w ^ 2 = w - 1) (hi : 0 < w.im) {V₀ : ℝ}
    (hV : V₀ < ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3))
    (h0 : 0 < ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) :
    ∀ᶠ X in 𝓝 (regE w), ∀ b : Fin 4 → Option ℂ, liftB ∘ b = X → V₀ ≤ iVol b := by
  let g := Hyperbolic.geom
  set e := regE w
  have he : 0 < g.ω e := by
    show 0 < det4 (regE w)
    rw [det4_regE hw]; exact mul_pos three_pos hi
  have hb : ENNReal.ofReal V₀ < H3.vol (g.inside e) := by
    refine ((ENNReal.ofReal_lt_ofReal_iff h0).2 hV).trans_le ?_
    rw [← vol_regV hw]
    refine (measure_mono ?_).trans (g.measure_cone_le_inside Hyperbolic.nullPlanes he.ne')
    rintro p ⟨μ, hμ, h⟩
    refine ⟨1, one_pos, μ, hμ, (one_smul ℝ _).trans (h.trans ?_)⟩
    simp only [e, regE, Complex.normSq_eq_norm_sq]; rfl
  haveI := g.finiteDimensional
  have hdet : Continuous fun X : Fin 4 → ℝ × ℂ × ℝ => g.ω X :=
    MathlibExt.VolumeFormContinuous.continuous_alternatingMap g.ω
  have hco : ∀ y : H3, ∀ i, Continuous fun X : Fin 4 → ℝ × ℂ × ℝ => g.ω X * coord g.ω X (g.L y) i :=
    fun y i => hdet.mul (hdet.comp (continuous_id.update i continuous_const))
  let A : ℕ → Set H3 := fun n => {y | ∀ X ∈ Metric.ball e (1 / ((n : ℝ) + 1)), y ∈ g.inside X}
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
    hdet.continuousAt.eventually (lt_mem_nhds he)] with X hX hD b hbX
  subst hbX
  have hsub : A n ⊆ idealTet b := fun y hy => by
    obtain ⟨t, ht, μ, hμ, h⟩ := (mem_cone_iff g.top (X := liftB ∘ b) hD.ne').2 fun i => (hy _ hX i).le
    refine ⟨fun i => t⁻¹ * μ i, fun i => mul_nonneg (inv_pos.2 ht).le (hμ i), ?_⟩
    simp only [mul_smul, ← Finset.smul_sum]
    rw [eq_inv_smul_iff₀ ht.ne']
    exact h
  have hD' : 0 < det4 (liftB ∘ b) := hD
  rw [iVol, sign_pos hD']
  have hfin : H3.vol (idealTet b) ≠ ⊤ := ((vol_idealTet_le b).trans_lt ENNReal.ofReal_lt_top).ne
  simpa using (ENNReal.ofReal_le_iff_le_toReal hfin).1 (hn.le.trans (measure_mono hsub))

end QOU.HyperbolicVolume
