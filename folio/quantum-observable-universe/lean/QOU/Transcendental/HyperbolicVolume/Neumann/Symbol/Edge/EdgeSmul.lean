import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.EdgePt

/-!
# The group acts on straight edges by projective maps of the parameter

Archimedean step: T1 smul_edgePt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.CornerSimplex QOU.Core.StraightPoint
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

/-- **The action on a straight edge.** The second part says that every parameter of the image edge comes from a parameter of the edge. -/
theorem smul_edgePt (g : SL2) {P Q P' Q' : Fin 3 → ℝ} {u v : ℝ} (hu : 0 < u) (hv : 0 < v) (hP : hermAct (ent g) (hermVec P) = u • hermVec P')
    (hQ : hermAct (ent g) (hermVec Q) = v • hermVec Q') :
    (∀ t ∈ Icc (0 : ℝ) 1, 0 < edgeRad P Q t → toSL2C g • edgePt P Q t = edgePt P' Q' (edgeProj u v t) ∧ 0 < edgeRad P' Q' (edgeProj u v t)) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, ∃ s ∈ Icc (0 : ℝ) 1, edgeProj u v s = t := by
  have hw : ∀ i, 0 < (![u, v, v] : Fin 3 → ℝ) i := fun i => by fin_cases i <;> [exact hu; exact hv; exact hv]
  obtain ⟨h1, h2⟩ := smul_straightPt g (v := ![P, Q, Q]) (v' := ![P', Q', Q']) hw fun i => by fin_cases i <;> [exact hP; exact hQ; exact hQ]
  have hpr : ∀ t : ℝ, proj ![u, v, v] ![t, 0] = ![edgeProj u v t, 0] := fun t => by
    have hD : projDen ![u, v, v] ![t, 0] = u * (1 - t) + v * t := by
      simp [projDen]
    funext j
    fin_cases j <;> simp [proj, hD, edgeProj]
  refine ⟨fun t ht hr => ?_, fun t ht => ?_⟩
  · have hc : (![t, 0] : Fin 2 → ℝ) ∈ corner ℝ 2 :=
      ⟨fun j => by fin_cases j <;> [exact ht.1; exact le_rfl], by simpa [Fin.sum_univ_two] using ht.2⟩
    have h3 := h2 _ (h1 _ hc) hr
    rw [hpr] at h3
    refine ⟨h3, ?_⟩
    have h4 : toSL2C g • edgePt P Q t ∈ upperHalfSpace := (mobiusSMul_mem_iff _ _).2 (Real.sqrt_pos.2 hr)
    rw [show toSL2C g • edgePt P Q t = _ from h3] at h4
    exact Real.sqrt_pos.1 h4
  · obtain ⟨h3, -⟩ := integral_theta_reparam (inv_pos.2 hu) (inv_pos.2 hv)
    obtain ⟨h4, h5⟩ := h3 t ht
    refine ⟨_, h5, ?_⟩
    have h6 : 0 < v * (1 - t) + u * t := by
      have h7 : u⁻¹ * (1 - t) + v⁻¹ * t = (u * v)⁻¹ * (v * (1 - t) + u * t) := by field_simp
      rw [h7] at h4
      exact (pos_iff_pos_of_mul_pos h4).1 (inv_pos.2 (mul_pos hu hv))
    have h8 : edgeProj u⁻¹ v⁻¹ t = u * t / (v * (1 - t) + u * t) := by
      have := h4.ne'; have := h6.ne'
      rw [edgeProj, div_eq_div_iff ‹_› ‹_›]
      field_simp
    have h9 := h6.ne'
    rw [h8, edgeProj]
    have h10 : u * (1 - u * t / (v * (1 - t) + u * t)) + v * (u * t / (v * (1 - t) + u * t)) = u * v / (v * (1 - t) + u * t) := by
      field_simp; ring
    rw [h10]
    field_simp

end QOU.HyperbolicVolume.Neumann
