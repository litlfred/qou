import QOU.Transcendental.HyperbolicVolume.Straightening
import MathlibExt.Smearing.StraightFamily

/-!
# The straight simplices of `H³` as a natural system

The straight simplex on `v₀, …, vₙ ∈ H³` sends barycentric coordinates `t` to the point on the ray of
`Σ tᵢ vᵢ` in the hyperboloid model. These simplices are natural under faces, and under every group
that acts on `H³` through elements of `SL₂(ℂ)` (`straightH3`).
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.Smearing

/-- **The straight simplices of `H³`.** -/
def straightH3 {Γ : Type} [Group Γ] [MulAction Γ H3]
    (hlift : ∀ a : Γ, ∃ g : SL2, ∀ y : H3, smulH g y = a • y) :
    Straight Γ H3 where
  S n v := ⟨straight (ι := Fin (n + 1)) v, continuous_straight (ι := Fin (n + 1)) v⟩
  face n i v t := straight_congr (by
      show ∑ j : Fin (n + 2), ((∑ l : Fin (n + 1), t.1 l * (fv n i l).1 j : NNReal) : ℝ) • hypVec (v j) =
        ∑ l : Fin (n + 1), ((t.1 l : NNReal) : ℝ) • hypVec (v (i.succAbove l))
      simp only [NNReal.coe_sum, Finset.sum_smul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun l _ => ?_
      rw [Finset.sum_eq_single (i.succAbove l)]
      · simp [fv, vert]
      · intro j _ hj; simp [fv, vert, hj]
      · simp)
  smul n a v t := by
    obtain ⟨g, hg⟩ := hlift a
    show straight (ι := Fin (n + 1)) (a • v) t = a • straight (ι := Fin (n + 1)) v t
    rw [← hg]
    refine Eq.trans (rayPt_congr ?_ _ _ _ _) (smulH_rayPt g _ _ _).symm
    have : a • v = fun i => smulH g (v i) := funext fun i => (hg _).symm
    rw [this]
    simp only [comb, hyp_smulH]
    rw [hermAct_fsum]
  vertex n v i := (rayPt_congr (comb_vertex (ι := Fin (n + 1)) v i) (causal_comb _ _)
    (Q_comb_pos _ _) (causal_hyp _) (by rw [Q_hyp]; exact one_pos)).trans (rayPt_hyp _)

end QOU.HyperbolicVolume
