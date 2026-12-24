import QOU.Transcendental.MassTheory.KnotComplementPoincare.BorromeanVertices

/-!
# `KnotComplementPoincare`: the hypotheses of Poincaré's theorem for the Borromean rings

The face pairings, edge cycles, holonomies and cusp potential are checked over `ℤ[i]` in
`QOU.Core.BorromeanGluing` and carried to `ℂ`. The archimedean input is that the dihedral
angles are `2, 1, 1` times `π/4`, so eight units around an edge make `2π`.

Archimedean step: T3 DBor_conditions
Ref: [thurston1978] Ch. 6; [ratcliffe] §11.2
-/

namespace QOU.Archimedean.KnotComplementPoincare

open QOU.Core.BorromeanGluing QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.IdealPoincare

/-- **The hypotheses of Poincaré's theorem hold for the Borromean rings.** -/
theorem DBor_conditions : DBor.Conditions := by
  have hang : DBor.angleOf = fun x => (zmultiplesHom ℝ (Real.pi / 4)) (bWeight x) := by
    funext ⟨i, l⟩
    fin_cases l <;> simp [PlacedIdealGluing.angleOf, DBor, bWeight]
    ring
  have hedge : ∀ r : Fin 16, DBor.EdgeProp (bReps r) (bPeriod r) := by
    intro r
    obtain ⟨hpos, hper, hmin, hsum⟩ := bCycle r
    refine ⟨hpos, hper, fun m h0 hN => hmin ⟨m, hN.trans_le (bPeriod_le r)⟩ h0 hN, ?_, ?_⟩
    · show cycleSum bGluing DBor.angleOf _ _ = _
      rw [hang, cycleSum_map, hsum]
      simp
      ring
    · show cycleHol bGluing (fun x => slMap GaussianInt.toComplex (bPair x.1 x.2)) _ _ = 1
      rw [cycleHol_map (G := bGluing) (slMap GaussianInt.toComplex)
        (fun x => bPair x.1 x.2), bHol, map_one]
  have hV : ∀ i m, DBor.V i m ≠ 0 := by
    intro i m h0
    obtain ⟨h00, -, h11, h21, h31, -⟩ := bV_shape i
    have e0 := congrFun h0 0
    have e1 := congrFun h0 1
    simp only [DBor, bVOver, Pi.zero_apply, GaussianInt.toComplex_eq_zero] at e0 e1
    fin_cases m
    · exact one_ne_zero (h00.symm.trans e0)
    · exact absurd (h11.symm.trans e1) (by decide)
    · exact one_ne_zero (h21.symm.trans e1)
    · exact one_ne_zero (h31.symm.trans e1)
  have hψ : ∀ i m, GaussianInt.toComplex (bPsi i m) ≠ 0 := fun i m h => by
    have := bPsi_sq i m
    rw [GaussianInt.toComplex_eq_zero.mp h] at this
    exact absurd this (by decide)
  exact
  { wellFormed := bGluing_wellFormed
    α_pos := fun _ => by simp only [DBor]; positivity
    β_pos := fun _ => by simp only [DBor]; positivity
    γ_pos := fun _ => by simp only [DBor]; positivity
    angle_sum := fun _ => by simp only [DBor]; ring
    vertex_spec := DBor_vertex_spec
    pair_partner := fun i k => by
      show slMap GaussianInt.toComplex (bPair _ _) = (slMap GaussianInt.toComplex (bPair i k))⁻¹
      rw [← map_inv]
      exact congrArg _ (bPair_partner i k)
    pair_vertex := fun i k m hm => ⟨_, bFaceOver GaussianInt.toComplex i k m hm⟩
    edge := cycleCond_of_reps bGluing_wellFormed bReps bPeriod 8 bGluing_cover hedge
    cusp := ⟨fun i m => GaussianInt.toComplex (bPsi i m), hψ, fun i k m c hm hc => by
      have h1 := bFaceOver GaussianInt.toComplex i k m hm
      have h2 : c = GaussianInt.toComplex (bScal i k m) :=
        smul_left_injective ℂ (hV _ _) (hc.symm.trans h1)
      subst h2
      exact bCuspOver GaussianInt.toComplex i k m hm⟩
    connected := fun i => ⟨_, (bReach_from_zero bA bB bC i).map (slMap GaussianInt.toComplex)⟩
    consistent := bPair_mem_reachOver GaussianInt.toComplex }

end QOU.Archimedean.KnotComplementPoincare
