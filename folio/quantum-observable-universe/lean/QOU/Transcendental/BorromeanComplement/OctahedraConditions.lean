import QOU.Transcendental.BorromeanComplement.PlacedOctahedra

/-!
# Poincaré's conditions for the two octahedra of the Borromean complement

The face pairings, the edge cycles, the holonomies and the condition at the cusps are checked over `ℤ[i]` in
`QOU.Core.BorromeanComplement.PlacedGluing` and carried to `ℂ`. The archimedean input is that the dihedral angles are `2, 1, 1` times `π/4`,
so eight units round an edge make `2π`.

Archimedean step: T3 `DOct_conditions`

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.4.
-- Ref: [ratcliffe] J. G. Ratcliffe, Foundations of Hyperbolic Manifolds, Section 11.2.
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.BorromeanGluing QOU.Archimedean.IdealPoincare

/-- **The hypotheses of Poincaré's theorem hold for the two octahedra.** -/
theorem DOct_conditions : DOct.Conditions := by
  let φ := GaussianInt.toComplex
  have hang : DOct.angleOf = fun x => (zmultiplesHom ℝ (Real.pi / 4)) (octWeight x) := by
    funext ⟨i, l⟩
    fin_cases l <;> simp [PlacedIdealGluing.angleOf, DOct, octWeight]
    ring
  have hedge : ∀ r : Fin 16, DOct.EdgeProp (octReps r) (octPeriod r) := by
    intro r
    obtain ⟨hpos, hper, hmin, hsum⟩ := octCycle r
    refine ⟨hpos, hper, fun m h0 hN => hmin ⟨m, hN.trans_le (octPeriod_le r)⟩ h0 hN, ?_, ?_⟩
    · show cycleSum octGluing DOct.angleOf _ _ = _
      rw [hang, cycleSum_map, hsum]
      simp
      ring
    · show cycleHol octGluing (fun x => slMap φ (octPair x.1 x.2)) _ _ = 1
      rw [cycleHol_map (G := octGluing) (slMap φ) (fun x => octPair x.1 x.2), octHol, map_one]
  have hface : ∀ i k m, m ≠ k → ∃ c : ℂ,
      (DOct.pair i k).1.mulVec (DOct.V i m) = c • DOct.V (octGluing.partner i k).1 (octGluing.perm i k m) ∧
      c ^ 2 * φ (octSign (octGluing.partner i k).1 (octGluing.perm i k m)) = φ (octSign i m) := fun i k m hm => by
    obtain ⟨c, -, hc, hs⟩ := octFace i k m hm
    refine ⟨φ c, ?_, by rw [← hs, map_mul, map_pow]⟩
    funext e
    have h := congrArg φ (congrFun hc e)
    rw [RingHom.map_mulVec, Pi.smul_apply, smul_eq_mul, map_mul] at h
    exact h
  have hV : ∀ i m, DOct.V i m ≠ 0 := by
    intro i m h0
    have h : ∀ i m, ¬(octVertex i m 0 = 0 ∧ octVertex i m 1 = 0) := by decide +kernel
    exact h i m ⟨GaussianInt.toComplex_eq_zero.mp (congrFun h0 0), GaussianInt.toComplex_eq_zero.mp (congrFun h0 1)⟩
  have hψ : ∀ i m, φ (octSign i m) ≠ 0 := fun i m h => by
    have := octSign_sq i m
    rw [GaussianInt.toComplex_eq_zero.mp h] at this
    exact absurd this (by decide)
  have hpair : (fun i k => slMap φ (octPair i k)) = octWord (slMap φ bA) (slMap φ bB) (slMap φ bC) :=
    funext fun i => funext fun k => (octWord_map (slMap φ) bA bB bC i k).symm
  exact
  { wellFormed := octGluing_wellFormed
    α_pos := fun _ => by simp only [DOct]; positivity
    β_pos := fun _ => by simp only [DOct]; positivity
    γ_pos := fun _ => by simp only [DOct]; positivity
    angle_sum := fun _ => by simp only [DOct]; ring
    vertex_spec := DOct_vertex_spec
    pair_partner := fun i k => (congrArg (slMap φ) (octPair_partner i k)).trans (map_inv _ _)
    pair_vertex := fun i k m hm => (hface i k m hm).imp fun _ h => h.1
    edge := cycleCond_of_reps octGluing_wellFormed octReps octPeriod 8 octGluing_cover hedge
    cusp := ⟨fun i m => φ (octSign i m), hψ, fun i k m c hm hc => by
      obtain ⟨c', h1, h2⟩ := hface i k m hm
      rw [smul_left_injective ℂ (hV _ _) (hc.symm.trans h1)]
      exact h2⟩
    connected := fun i => ⟨1, by
      show Reach octGluing (fun i k => slMap φ (octPair i k)) 0 i 1
      rw [hpair]
      exact octReach .base i⟩
    consistent := fun i k => by
      have h := octWord_mem_reach (slMap φ bA) (slMap φ bB) (slMap φ bC) i k
      rw [← hpair] at h
      exact h }

end QOU.Core.BorromeanComplement
