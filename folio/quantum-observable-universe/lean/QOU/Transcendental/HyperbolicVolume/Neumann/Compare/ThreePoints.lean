import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ExistsTileLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SeparatedBall

/-!
# Three labelled points in different orbits

Archimedean step: T1 Labelling.exists_three
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

/-- **There are three labelled points in different orbits.** -/
theorem Labelling.exists_three {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X] (Q : Labelling F X) :
    ∃ E₀ F₀ O₀ : X, (∀ γ : Γ, γ • E₀ ≠ F₀) ∧ (∀ γ : Γ, γ • E₀ ≠ O₀) ∧ ∀ γ : Γ, γ • F₀ ≠ O₀ := by
  obtain ⟨a₀, -⟩ := (Q.dense univ isOpen_univ ⟨⟨0, 1, one_pos⟩, trivial⟩).nonempty
  obtain ⟨r, hr, hr0⟩ := ((eventually_ball_separated h hfree (coordPt_mem (Q.e a₀))).and self_mem_nhdsWithin).exists
  have hinf := Q.dense (coordPt ⁻¹' Metric.ball (coordPt (Q.e a₀)) r) (Metric.isOpen_ball.preimage (continuous_subtype_val.comp vecHomeo.continuous))
    ⟨Q.e a₀, Metric.mem_ball_self hr0⟩
  have hsep : ∀ a b : X, coordPt (Q.e a) ∈ Metric.ball (coordPt (Q.e a₀)) r → coordPt (Q.e b) ∈ Metric.ball (coordPt (Q.e a₀)) r → a ≠ b → ∀ γ : Γ, γ • a ≠ b :=
    fun a b ha hb hab γ e => by
      have hγ : γ = 1 := hr.2 γ _ ha (by
        have : coordPt (Q.e (γ • a)) = γ • coordPt (Q.e a) := by
          rw [Q.smul]
          refine ((mobiusSMul_of_mem (coordPt_mem _)).trans (poincareExt_smulH (Q.ψ γ) _)).symm.trans ?_
          rw [Q.hψ]; rfl
        rw [← this, e]; exact hb)
      exact hab (by rw [← e, hγ, one_smul])
  obtain ⟨a, ha⟩ := hinf.nonempty
  obtain ⟨b, hb, hba⟩ := hinf.exists_notMem_finite (finite_singleton a)
  obtain ⟨c, hc, hcab⟩ := hinf.exists_notMem_finite (toFinite {a, b})
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at hba hcab
  exact ⟨a, b, c, hsep a b ha hb (Ne.symm hba), hsep a c ha hc (Ne.symm hcab.1), hsep b c hb hc (Ne.symm hcab.2)⟩

end QOU.HyperbolicVolume.Neumann
