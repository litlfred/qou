import QOU.Transcendental.MassTheory.KnotComplementVolume.MappingTorusLetterVertices

/-!
# The hypotheses of Poincaré's theorem for `M_V = m203`

**Theorem (`DV_conditions`).** The placed gluing `DV` of four regular ideal tetrahedra satisfies
`PlacedIdealGluing.Conditions`. The only archimedean input is that six angles `π/3` add up to
`2π` round each edge; everything else is the exact data of
`QOU.Core.RileyMappingTorusLetterGluing` carried to `SL(2, ℂ)` by the injective map
`φC : SQ → SL(2, ℂ)` and to `ℂ` by `ιC : ℤ[ω] → ℂ`:

* face pairings (`pairQ_partner`), vertex matching (`vlFace`) and edge holonomies (`vlHol`);
* the cusp potential `vlPsi` (cube roots of unity, so nonzero in `ℂ`; `vlCusp`);
* connectivity and consistency: each pairing is a product of closed developing paths
  (`vl_pairs`, Schreier's argument).

Archimedean step: T3 DV_conditions

-- Ref: [ratcliffe] §11.2 (Poincaré's theorem); [thurston1978] Ch. 4
-/

set_option linter.style.longLine false

namespace QOU.Archimedean.KnotComplementVolume

open QOU.Core.RileyFigureEightCover QOU.Core.RileyMappingTorusLetterGluing
open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles
open QOU.Core.RileyPairAlgebra QOU.Core.MobiusDivisionRing QOU.Core.QuaternionPoincare
open QOU.Archimedean.IdealPoincare

/-- **The `M_V` hypotheses of Poincaré's theorem hold.** -/
theorem DV_conditions : DV.Conditions := by
  -- entries of `φC`
  have ent : ∀ u i j, φC u i j = entryEnd ιC u i j := fun u i j => by
    have s := slMk_entries (K := ℂ) _ _ _ _ (entryEnd_det ιC u)
    fin_cases i <;> fin_cases j
    exacts [s.1, s.2.1, s.2.2.1, s.2.2.2]
  -- the action of `φC q` on an Eisenstein vector
  have act : ∀ (q : SQ) (v : Eis × Eis),
      (φC q).1.mulVec ![ιC v.1, ιC v.2] =
        ![ιC (actQ (q : QE) v).1, ιC (actQ (q : QE) v).2] := by
    intro q v
    ext a
    show dotProduct ((φC q).1 a) _ = _
    fin_cases a <;>
      simp [dotProduct, Fin.sum_univ_two, ent, entryEnd, φEnd_coe, ψEnd_00, ψEnd_01,
        ψEnd_10, ψEnd_11, mapQ_re, mapQ_imI, mapQ_imJ, mapQ_imK, actQ]
  -- the face identities over `ℂ`
  have face : ∀ i k m, m ≠ k →
      (DV.pair i k).1.mulVec (DV.V i m) =
        ιC (vlScal i k m) • DV.V (DV.partner i k).1 (DV.perm i k m) := by
    intro i k m hm
    have h := vlFace i k m hm
    show (φC (pairQ i k)).1.mulVec ![ιC (vlV i m).1, ιC (vlV i m).2] = _
    rw [act]
    show _ = ιC (vlScal i k m) • ![ιC (vlV (vlGluing.partner i k).1 (vlGluing.perm i k m)).1,
      ιC (vlV (vlGluing.partner i k).1 (vlGluing.perm i k m)).2]
    rw [show ((pairQ i k : SQ) : QE) = pairLit i k from rfl, h]
    ext a; fin_cases a <;> simp
  -- each vertex vector is `(1, 0)` or `(z, 1)`
  have form : ∀ i m, (vlV i m).2 = 0 ∧ (vlV i m).1 = 1 ∨ (vlV i m).2 = 1 := by decide
  have cancel : ∀ i m (c s : ℂ), c • DV.V i m = s • DV.V i m → c = s := by
    intro i m c s h
    rcases form i m with ⟨h2, h1⟩ | h2
    · have := congrFun h 0
      simpa [DV, h1] using this
    · have := congrFun h 1
      simpa [DV, h2] using this
  -- angles
  have hang : ∀ x, DV.angleOf x = Real.pi / 3 := by
    intro x; simp only [PlacedIdealGluing.angleOf, DV]
    fin_cases x <;> rfl
  have hsum : ∀ φ, cycleSum DV.toGluing DV.angleOf φ 6 = 2 * Real.pi := by
    intro φ
    simp only [cycleSum, hang, List.map_const', List.sum_replicate, List.length_range,
      nsmul_eq_mul]
    push_cast; ring
  -- holonomy
  have hhol : ∀ r, cycleHol DV.toGluing DV.pairF (vlReps r) 6 = 1 := by
    intro r
    have e : cycleHol DV.toGluing DV.pairF (vlReps r) 6 =
        φC (cycleHol vlGluing pairFQ (vlReps r) 6) := by
      simp only [cycleHol, map_list_prod, List.map_map, Function.comp_def, map_inv]
      rfl
    rw [e, vlHol, map_one]
  have hedge : ∀ r : Fin 8, DV.EdgeProp (vlReps r) 6 :=
    fun r => ⟨by norm_num, vlGluing_period r, fun m h0 h6 => vlGluing_minimal r ⟨m, h6⟩ h0,
      hsum _, hhol r⟩
  -- closed paths
  have hloop : ∀ {h : SQ}, Reach vlGluing pairQ 0 0 h → φC h ∈ {h | DV.Reach 0 0 h} :=
    fun hr => reach_map φC hr
  exact
  { wellFormed := vlGluing_wellFormed
    α_pos := fun _ => by simp [DV]; positivity
    β_pos := fun _ => by simp [DV]; positivity
    γ_pos := fun _ => by simp [DV]; positivity
    angle_sum := fun _ => by simp [DV]; ring
    vertex_spec := DV_vertex_spec
    pair_partner := fun i k => by
      show φC (pairQ (vlGluing.partner i k).1 (vlGluing.partner i k).2) = (φC (pairQ i k))⁻¹
      rw [pairQ_partner, map_inv]
    pair_vertex := fun i k m hm => ⟨_, face i k m hm⟩
    edge := cycleCond_of_reps vlGluing_wellFormed vlReps (fun _ => 6) 6 vlGluing_cover hedge
    cusp := ⟨fun i m => ιC (vlPsi i m), fun i m h => by
        have h3 := congrArg ιC (vlPsi_cube i m)
        simp only at h
        rw [map_pow, map_one, h] at h3
        norm_num at h3,
      fun i k m c hm hc => by
        have hc' := hc.symm.trans (face i k m hm)
        have : c = ιC (vlScal i k m) := (cancel _ _ _ _ hc'.symm).symm
        subst this
        rw [← map_pow, ← map_mul]
        exact congrArg ιC (vlCusp i k m hm)⟩
    connected := by
      intro i
      fin_cases i
      · exact ⟨1, .base⟩
      · exact ⟨_, Reach.step (G := DV.toGluing) (pair := DV.pair) (i₀ := 0) 1 Reach.base⟩
      · exact ⟨_, Reach.step (G := DV.toGluing) (pair := DV.pair) (i₀ := 0) 1
          (Reach.step (G := DV.toGluing) (pair := DV.pair) (i₀ := 0) 1 Reach.base)⟩
      · exact ⟨_, Reach.step (G := DV.toGluing) (pair := DV.pair) (i₀ := 0) 0 Reach.base⟩
    consistent := fun i k => by
      have hmem := (vl_pairs).2 i k
      have := Subgroup.mem_map_of_mem φC hmem
      rw [loopsV, MonoidHom.map_closure] at this
      refine Subgroup.closure_mono ?_ this
      rintro _ ⟨h, hr, rfl⟩
      exact hloop hr }

end QOU.Archimedean.KnotComplementVolume
