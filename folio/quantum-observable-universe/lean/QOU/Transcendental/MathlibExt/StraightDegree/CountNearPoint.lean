import QOU.Transcendental.MathlibExt.StraightDegree.VolumeCocycle

/-!
# Counting near a point

Archimedean step: T3 Quot.eventually_eq

If a real cycle `z` of `M` has at `y` the class of a marking simplex `τ`, then over each small
measurable set `A` around `y` the volume cochain takes the same value on `z` and on `τ`.

**Why.** `z - τ` is a boundary plus a chain off `y`. Subdivide until the simplices of that chain
are small and away from `y`; over small `A` they have volume zero. The flat simplices from the
subdivision of the faces of `τ` have volume zero over every set.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass

variable {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) V Y} [MeasurableSpace Y]
  [BorelSpace Y] {ν : Measure Y} {M : Type} [TopologicalSpace M] [MeasurableSpace M]
  {p : C(Y, M)}
  (h : g.Quot ν p) (hν : g.NullPlanes ν) (hf : g.FinHull ν)
  {I : Set M → SC (singular M) ℝ (m + 1) →ₗ[ℝ] ℝ}
  (hI : ∀ A (τ : C(Δ (m + 1), Y)), I A (sg ℝ (p.comp τ)) = g.svol ν (p ⁻¹' A) (vts τ))
  {y : M} {τ : C(Δ (m + 1), Y)} {x : Y}

include h hν hf hI in
/-- **Counting near a point.** If a cycle `z` has at `y` the class of the marking simplex `τ`, then
over each small set `A` around `y` the volume cochain is the same on `z` and on `τ`. -/
theorem Geom.Quot.eventually_eq [T2Space M] (H : g.Marks p y τ x)
    (z : absCyc (X := M) (k := ℝ) m)
    (hz : (toRelHS ℝ {y} (m + 1)).hom (absCls m z) = H.cls) :
    ∀ᶠ A in smalls y, I A z.1 = I A (sg ℝ (p.comp τ)) := by
  set P := onSetCpx ℝ (inS ({y}ᶜ : Set M))
  have hz0 : sbd m z.1 = 0 := LinearMap.mem_ker.1 z.2
  have hzP : z.1 ∈ relCyc P m := by
    show sbd m z.1 ∈ P.N m
    rw [hz0]; exact Submodule.zero_mem _
  have hcl : relCls P m (⟨z.1, hzP⟩ - ⟨_, H.mem_cyc (k := ℝ)⟩) = 0 := by
    rw [map_sub, sub_eq_zero, ← toRelHS_absCls]; exact hz
  obtain ⟨b, hb⟩ := (relCls_eq_zero_iff P m _).1 hcl
  have hG : ∀ c, germI I y (sbd (m + 1) c) = 0 := fun c =>
    Germ.coe_eq.2 (Eventually.of_forall fun A => h.cochain_sbd hν hf hI A c)
  have key := apply_eq_zero (I := germI I y) hG (D := push p g.flat) (V := push p (g.awayM p y))
    (P := inS {y}ᶜ) (a := 0) (e := z.1 - sg ℝ (p.comp τ) - sbd (m + 1) b)
    (by
      rintro σ ⟨ρ, hρ, rfl⟩
      refine Germ.coe_eq.2 (Eventually.of_forall fun A => ?_)
      refine (hI A ρ).trans ?_
      simp [Geom.svol, g.dg_flat hρ])
    (by
      rintro σ ⟨ρ, ⟨⟨C, hC, hCy⟩, hρ⟩, rfl⟩
      refine Germ.coe_eq.2 (mem_inf_of_left ?_)
      filter_upwards [eventually_smallSets.2
        ⟨_, isClosed_closure.isOpen_compl.mem_nhds hCy, fun _ h => h⟩] with A hA
      refine (hI A ρ).trans (setIntegral_eq_zero_of_forall_eq_zero fun q hq => ?_)
      rw [Geom.dg, deg_of_notMem fun hc => ?_, Int.cast_zero]
      exact hA hq (subset_closure ⟨q, hC _ (vts ρ) (fun i => hρ ⟨vert _ i, rfl⟩) hc, rfl⟩))
    (fun σ hσ => h.cover.exists_leb σ hσ) (fun G => zero_smul ℝ G) hb
    (by
      rw [map_sub, map_sub, sbd_sbd, sub_zero, hz0, zero_sub]
      refine Submodule.neg_mem _ (Submodule.mem_sup_left ?_)
      erw [sbd_single (A := singular M) m (p.comp τ)]
      exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _
        (single_mem_Csm ⟨τ.comp (linC (fv m j)), ⟨_, H.straight j⟩, rfl⟩))
  rw [map_sub, hG, sub_zero, map_sub, sub_eq_zero] at key
  exact Germ.coe_eq.1 key

end MathlibExt.StraightDegree
