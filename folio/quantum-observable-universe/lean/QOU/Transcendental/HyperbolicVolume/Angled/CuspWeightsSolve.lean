import QOU.Transcendental.MassTheory.PlacedTets.FaceConditions
import QOU.Transcendental.HyperbolicVolume.Angled.ExpHolonomy
import QOU.Transcendental.HyperbolicVolume.Angled.SideRatio

/-!
# A complete metric solves the completeness equations

One half of Futer–Guéritaud, Proposition 2.5. Let the tetrahedra be placed in `ℍ³` so that the
hypotheses of Poincaré's theorem hold. For a side of a vertex link, with ideal vertices `v` of the
link and `a, b` of the side, let `ω = [a, b] ψ v / ([v, a] [v, b])`, where `ψ v` is the size of the
horosphere at `v`. The two copies of a side have opposite values of `ω`, and the ratios of `ω` in a
triangle are the shape parameters. So the shape parameters along a closed curve multiply to `1`.

Archimedean step: T3 completenessEquations_of_cuspWeights

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare

/-- **The shapes of a complete metric solve the completeness equations.**
Cited result: angled-survey#proposition:2.5 (part; missing: that solutions of the equations give a
complete metric; the whole proposition is
`futer_gueritaud_proposition_2_5`) -/
theorem completenessEquations_of_cuspWeights {n : ℕ} (D : PlacedIdealGluing n)
    (hC : D.FaceConditions) (hψ : ∃ ψ : Fin n → Fin 4 → ℂ, (∀ i m, ψ i m ≠ 0) ∧
      ∀ i k m (c : ℂ), m ≠ k →
        (D.pair i k).1.mulVec (D.V i m) = c • D.V (D.partner i k).1 (D.perm i k m) →
          c ^ 2 * ψ (D.partner i k).1 (D.perm i k m) = ψ i m) : CompletenessEquations D.toGluing (shape D.angleOf) := by
  intro s N hs
  have h := hC.wellFormed
  obtain ⟨ψ, ψ0, hψ⟩ := hψ
  have ha : ∀ i c, 0 < D.angleOf (i, c) := fun i c => by
    fin_cases c
    · exact hC.α_pos i
    · exact hC.β_pos i
    · exact hC.γ_pos i
  obtain ⟨ω, z, hz, h2, hc⟩ :=
    exists_sideRatio D h ha hC.angle_sum hC.vertex_spec hC.pair_vertex
  let ω' : ProperSide n → ℂˣ := fun d => ω d * Units.mk0 (ψ d.1.1 d.1.2.1) (ψ0 _ _)
  have h1' : ∀ d, ω' ((linkSides h).cross d) = -ω' d := fun d => Units.ext (by
    obtain ⟨c, hcd⟩ := hC.pair_vertex _ _ _ d.2
    have e1 := hc d c hcd
    have e2 := hψ _ _ _ c d.2 hcd
    change (ω ((linkSides h).cross d) : ℂ) * ψ (D.partner d.1.1 d.1.2.2).1
      (D.perm d.1.1 d.1.2.2 d.1.2.1) = -(ω d * ψ d.1.1 d.1.2.1)
    linear_combination (ψ (D.partner d.1.1 d.1.2.2).1 (D.perm d.1.1 d.1.2.2 d.1.2.1)) * e1 -
      (ω d : ℂ) * e2)
  have h2' : ∀ d, z ((linkSides h).rot ((linkSides h).rot d)) * ω' d =
      -ω' ((linkSides h).rot d) := fun d => by
    change _ * (ω d * _) = -(ω ((linkSides h).rot d) * _)
    rw [← mul_assoc, h2, neg_mul]
    rfl
  obtain ⟨d, hd, b, hc', hj⟩ := exists_walk h hs
  have hw : ∀ j, (walk (linkSides h).move ⟨d, hd⟩ b j).1 = walk (step D.toGluing) d b j := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [walk, walk, ← ih]
      cases b j <;> rfl
  have k := (linkSides h).prod_turn h1' h2' ⟨d, hd⟩ b N
  rw [show walk (linkSides h).move ⟨d, hd⟩ b N = ⟨d, hd⟩ from Subtype.ext ((hw N).trans hc')] at k
  have k' := congrArg Units.val (mul_eq_right.1 k)
  rw [Units.coe_prod, Units.val_one] at k'
  rw [← k', exp_holonomy h (fun e he => by rw [← hz ⟨e, he⟩]; exact Units.ne_zero _) hd
    fun j _ => hj j]
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [Units.val_zpow_eq_zpow_val, hz, ← hw]
  cases b j <;> rfl

end QOU.HyperbolicVolume.Angled
