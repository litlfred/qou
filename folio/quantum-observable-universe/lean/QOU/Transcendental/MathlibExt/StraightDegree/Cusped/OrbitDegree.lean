/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.StraightDegree.Cusped.VolumeCocycle
import MathlibExt.OrbitCrossing
import Mathlib.MeasureTheory.Group.FundamentalDomain
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# The signed volume of an ideal cycle is its degree times the covolume

A group `Γ` acts on a geometry `Y` and on a set `S` of ideal vertices. Let `z` be a real chain of simplices with
vertices in `S`, whose boundary vanishes modulo `Γ`. Suppose that only finitely many translates of an ideal simplex
with distinct vertices meet a given segment. Then the signed count of the translates of `z` that contain a point is the
same number `c` at almost every point, the degree of `z`, and the signed volume of `z` is `c` times the volume of a
fundamental domain (`Geom.Ideal.exists_degree`).

**Why.** The count is constant by `sum_orbitDeg_eq`: the crossings of a segment with the faces cancel. The integral of
the count over a fundamental domain is the sum of the integrals over `Y` of the degrees of the simplices of `z`.

Archimedean step: T3 Geom.Ideal.exists_degree
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open scoped Pointwise
open Set Filter Topology MeasureTheory MathlibExt.OrderedConeCocycle MathlibExt.OrbitChains

/-- **The signed volume of an ideal cycle is its degree times the covolume.** -/
theorem Geom.Ideal.exists_degree {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {Y : Type*}
    [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] {Γ S : Type} [Group Γ] [Countable Γ] [MulAction Γ S]
    [MulAction Γ Y] {g : Geom d V Y} {ν : Measure Y} (J : g.Ideal ν Γ S) (hν : g.NullPlanes ν)
    (hf : ∀ (y y' : Y) (m : ℕ) (t : Fin m → S), Function.Injective t →
      (meets ℝ Γ J.b t (g.L y) (g.L y')).Finite)
    {F : Set Y} (hF : IsFundamentalDomain Γ F ν) {z : C ℝ S (d + 1)} (hz : OrbitChains.d ℝ S d z ∈ rel ℝ Γ S d) :
    ∃ c : ℝ, (∀ᵐ y ∂ν, (z.sum fun s a => a * (orbitDeg Γ g.ω J.b s (g.L y) : ℝ)) = c) ∧
      (z.sum fun s a => a * J.vol univ (Sum.inr ∘ s)) = c * (ν F).toReal := by
  haveI := g.finiteDimensional
  obtain ⟨hint, -⟩ := J.vol_cocycle hν
  -- `Γ` preserves the measure
  have hmp : ∀ γ : Γ, MeasurePreserving (γ • · : Y → Y) ν ν := fun γ => by
    obtain ⟨f, h, hm⟩ := J.symm γ
    rwa [show (f : Y → Y) = (γ • · : Y → Y) from funext h] at hm
  haveI : SMulInvariantMeasure Γ Y ν := ⟨fun γ E hE => (hmp γ).measure_preimage hE.nullMeasurableSet⟩
  letI : MeasurableSpace Γ := ⊤
  haveI : MeasurableSMul Γ Y :=
    { measurable_const_smul := fun γ => (hmp γ).measurable
      measurable_smul_const := fun _ => measurable_from_top }
  have hdeg : ∀ (γ : Γ) (s : Fin (d + 1) → S) (y : Y),
      J.dg (Sum.inr ∘ s) (γ⁻¹ • y) = deg g.ω (J.b ∘ (γ • s)) (g.L y) := fun γ s y => by
    have := J.deg_smul γ (Sum.inr ∘ s) (γ⁻¹ • y)
    rw [smul_inv_smul] at this
    exact this.symm
  have hfs : ∀ (s : Fin (d + 1) → S) (y : Y),
      (Function.support fun γ : Γ => deg g.ω (J.b ∘ (γ • s)) (g.L y)).Finite := fun s y =>
    deg_support_finite g.ω J.b s fun hi =>
      (hf y y _ s hi).subset fun γ hγ => ⟨1, 0, by simpa using hγ⟩
  -- the count is almost everywhere constant
  have hc : ∃ c : ℝ, ∀ᵐ y ∂ν, (z.sum fun s a => a * (orbitDeg Γ g.ω J.b s (g.L y) : ℝ)) = c := by
    have gen : ∀ W : Fin (d + 2) → V, ∀ᵐ y ∂ν, ∀ i j, i ≠ j → ¬ Special (K := ℝ) W i j (g.L y) := fun W => by
      refine eventually_all.2 fun i => eventually_all.2 fun j => ?_
      by_cases hij : i = j
      · exact Eventually.of_forall fun _ h => absurd hij h
      · obtain ⟨χ, hχ, hk⟩ := exists_kill_special g.rank W hij
        filter_upwards [(ae_iff (p := fun y => χ (g.L y) ≠ 0)).2 (by simpa using hν χ hχ)] with y hy _ hs
          using hy (hk _ hs)
    have all : ∀ v : V, ∀ᵐ y ∂ν, ∀ s ∈ z.support, ∀ (γ : Γ) (i j), i ≠ j →
        ¬ Special (K := ℝ) (Fin.cons v (J.b ∘ (γ • s)) : Fin (d + 2) → V) i j (g.L y) := fun v =>
      (Filter.eventually_all_finset _).2 fun s _ => ae_all_iff.2 fun γ => gen _
    rcases (ae ν).eq_or_neBot with h | h
    · exact ⟨0, by rw [h]; exact eventually_bot⟩
    obtain ⟨y', hy'⟩ := (all 0).exists
    refine ⟨z.sum fun s a => a * (orbitDeg Γ g.ω J.b s (g.L y') : ℝ), ?_⟩
    filter_upwards [all (-g.L y')] with y hy
    exact sum_orbitDeg_eq g.top g.ω J.b J.ψ J.ψ_b (J.ψ_L y) (J.ψ_L y') (hf y y') hz hy fun s hs γ =>
      not_special_symm (hy s hs γ) fun j => hy' s hs γ 0 j.succ (Fin.succ_ne_zero j).symm
  obtain ⟨c, hc⟩ := hc
  refine ⟨c, hc, ?_⟩
  -- the sum of the degrees, as one function
  let f : Y → ℝ := fun y => ∑ s ∈ z.support, z s * (J.dg (Sum.inr ∘ s) y : ℝ)
  have hfi : Integrable f ν := integrable_finset_sum _ fun s _ => (hint _).const_mul _
  have h1 : (z.sum fun s a => a * J.vol univ (Sum.inr ∘ s)) = ∫ y, f y ∂ν := by
    rw [integral_finset_sum _ fun s _ => (hint _).const_mul _]
    refine Finset.sum_congr rfl fun s _ => ?_
    show z s * ∫ y in univ, (J.dg (Sum.inr ∘ s) y : ℝ) ∂ν = _
    rw [integral_const_mul, Measure.restrict_univ]
  have h2 : ∀ γ : Γ, Integrable (fun y => f (γ⁻¹ • y)) (ν.restrict F) := fun γ =>
    ((hmp γ⁻¹).integrable_comp_of_integrable hfi).restrict
  have h3 : Summable fun γ : Γ => ∫ y in F, ‖f (γ⁻¹ • y)‖ ∂ν := by
    have h4 := (hasSum_integral_measure (μ := fun γ : Γ => ν.restrict (γ • F)) (f := fun y => ‖f y‖)
      (by rw [hF.sum_restrict]; exact hfi.norm)).summable
    refine ((Equiv.inv Γ).summable_iff.2 h4).congr fun γ => ?_
    exact ((measurePreserving_smul γ⁻¹ ν).setIntegral_image_emb (measurableEmbedding_const_smul _)
      (fun y => ‖f y‖) F)
  have h5 : ∀ y, ∑' γ : Γ, f (γ⁻¹ • y) = z.sum fun s a => a * (orbitDeg Γ g.ω J.b s (g.L y) : ℝ) := fun y => by
    have hs : ∀ s : Fin (d + 1) → S, HasSum (fun γ : Γ => (deg g.ω (J.b ∘ (γ • s)) (g.L y) : ℝ))
        (orbitDeg Γ g.ω J.b s (g.L y) : ℝ) := fun s => by
      rw [orbitDeg, finsum_eq_sum _ (hfs s y), Int.cast_sum]
      exact hasSum_sum_of_ne_finset_zero fun γ hγ => by
        rw [Finite.mem_toFinset, Function.notMem_support] at hγ
        rw [hγ, Int.cast_zero]
    refine HasSum.tsum_eq ?_
    simp only [f, hdeg]
    exact hasSum_sum fun s _ => (hs s).mul_left _
  rw [h1, hF.integral_eq_tsum' f hfi, integral_tsum_of_summable_integral_norm h2 h3]
  simp only [h5]
  rw [integral_congr_ae (ae_restrict_of_ae hc), setIntegral_const, smul_eq_mul, mul_comm]
  rfl

end MathlibExt.StraightDegree
