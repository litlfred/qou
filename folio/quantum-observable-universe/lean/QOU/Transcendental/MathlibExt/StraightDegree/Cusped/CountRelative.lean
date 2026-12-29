/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeCocycle
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeCochain
import QOU.Transcendental.MathlibExt.StraightDegree.MarkedVolume

/-!
# Counting near a point with a relative cycle

Let `z` be a chain of the quotient `M` whose boundary consists of images of simplices in convex sets, away
from `y ∈ M`. If `z` has at `y` the class of a marking simplex, then over each small set `A` around `y` the
signed volume of `z` is the volume of `A`. For absolute cycles this is `Geom.Quot.eventually_eq`.

Archimedean step: T3 Geom.Quot.eventually_eq_rel
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass

/-- **Counting near a point, for a relative cycle.** -/
theorem Geom.Quot.eventually_eq_rel {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) V Y} [MeasurableSpace Y] [BorelSpace Y]
    {ν : Measure Y} {M : Type} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M] {p : C(Y, M)}
    (h : g.Quot ν p) (hν : g.NullPlanes ν) (hf : g.FinHull ν) {μ : Measure M} (hμ : Descends p ν μ)
    {I : Set M → SC (singular M) ℝ (m + 1) →ₗ[ℝ] ℝ}
    (hI : ∀ A (τ : C(Δ (m + 1), Y)), I A (sg ℝ (p.comp τ)) = g.svol ν (p ⁻¹' A) (vts τ))
    {y : M} {τ : C(Δ (m + 1), Y)} {x : Y} [T2Space M] (H : g.Marks p y τ x)
    (z : relCyc (onSetCpx ℝ (inS ({y}ᶜ : Set M))) m)
    (hb : sbd m z.1 ∈ Csm (push p (g.awayM p y)) ℝ m) (hz : relCls _ m z = H.cls) :
    ∀ᶠ A in smalls y, I A z.1 = (μ A).toReal ∧ μ A ≠ ⊤ := by
  let P := onSetCpx ℝ (inS ({y}ᶜ : Set M))
  have hcl : relCls P m (z - ⟨_, H.mem_cyc (k := ℝ)⟩) = 0 := by rw [map_sub, sub_eq_zero]; exact hz
  obtain ⟨b, hb'⟩ := (relCls_eq_zero_iff P m _).1 hcl
  have hG : ∀ c, germI I y (sbd (m + 1) c) = 0 := fun c =>
    Germ.coe_eq.2 (Eventually.of_forall fun A => h.cochain_sbd hν hf hI A c)
  have h1 : ∀ σ : (singular M).S (m + 1), (push p g.flat).P σ → germI I y (single σ 1) = 0 := by
    rintro σ ⟨ρ, hρ, rfl⟩
    refine Germ.coe_eq.2 (Eventually.of_forall fun A => ?_)
    refine (hI A ρ).trans ?_
    simp [Geom.svol, g.dg_flat hρ]
  have h2 : ∀ σ : (singular M).S (m + 1), (push p (g.awayM p y)).P σ → germI I y (single σ 1) = 0 := by
    rintro σ ⟨ρ, ⟨⟨C, hC, hCy⟩, hρ⟩, rfl⟩
    refine Germ.coe_eq.2 (mem_inf_of_left ?_)
    filter_upwards [eventually_smallSets.2
      ⟨_, isClosed_closure.isOpen_compl.mem_nhds hCy, fun _ h => h⟩] with A hA
    refine (hI A ρ).trans (setIntegral_eq_zero_of_forall_eq_zero fun q hq => ?_)
    rw [Geom.dg, deg_of_notMem fun hc => ?_, Int.cast_zero]
    exact hA hq (subset_closure ⟨q, hC _ (vts ρ) (fun i => hρ ⟨vert _ i, rfl⟩) hc, rfl⟩)
  have key := apply_eq_zero (I := germI I y) hG
    (D := (push p g.flat).sup (push p (g.awayM p y))) (V := push p (g.awayM p y))
    (P := inS {y}ᶜ) (a := 0) (e := z.1 - sg ℝ (p.comp τ) - sbd (m + 1) b)
    (fun σ hσ => hσ.elim (h1 σ) (h2 σ)) h2
    (fun σ hσ => h.cover.exists_leb σ hσ) (fun G => zero_smul ℝ G) hb'
    (by
      rw [map_sub, map_sub, sbd_sbd, sub_zero]
      refine Submodule.mem_sup_left (Submodule.sub_mem _ (supported_mono (fun _ h => Or.inr h) hb) ?_)
      erw [sbd_single (A := singular M) m (p.comp τ)]
      exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _
        (single_mem_Csm (Or.inl ⟨τ.comp (linC (fv m j)), ⟨_, H.straight j⟩, rfl⟩)))
  rw [map_sub, hG, sub_zero, map_sub, sub_eq_zero] at key
  filter_upwards [Germ.coe_eq.1 key, Geom.Quot.eventually_svol hf h hμ H] with A e1 e2
  exact ⟨e1.trans ((hI A τ).trans e2.1), e2.2⟩

end MathlibExt.StraightDegree
