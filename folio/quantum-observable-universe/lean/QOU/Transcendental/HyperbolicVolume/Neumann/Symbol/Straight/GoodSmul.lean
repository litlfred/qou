import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.SheetSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.ImageSmul

/-!
# The image of a good triangle is good

Archimedean step: T1 LabelSystem.Good.exists_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Core.DevelopedTets
open QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {u : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- The straight triangle with the vertices `a` lies in the open set `U`, where `β` is a smooth choice of the sign of the frame, and in the sets of
definition of the logarithms of its vertices. -/
structure LabelSystem.Good (L : LabelSystem u A) (W U : Set (Fin 3 → ℝ)) (β : (Fin 3 → ℝ) → SL2C) (a : Fin 3 → A) : Prop where
  sheet : IsSheet u U β
  sub : U ⊆ W
  rad_pos : ∀ r ∈ corner ℝ 2, 0 < rad (L.pos ∘ a) r
  mem : ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ a) r ∈ U
  memN : ∀ i, ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ a) r ∈ L.N (a i)

/-- **The image of a good triangle is good.** The group `Γ` acts on the labelled points, compatibly with the positions and the domains of the
logarithms, and the frame is invariant on the invariant set `W`. -/
theorem LabelSystem.Good.exists_smul {L : LabelSystem u A} {Γ : Type*} [Group Γ] [MulAction Γ A] (φ : Γ →* SL2) {W : Set (Fin 3 → ℝ)}
    (hWg : ∀ g, ∀ p ∈ W, toSL2C (φ g) • p ∈ W ∧ SameFrame (u (toSL2C (φ g) • p)) (toSL2C (φ g) * u p))
    (hpos : ∀ g a, ∃ w : ℝ, 0 < w ∧ hermAct (ent (φ g)) (hermVec (L.pos a)) = w • hermVec (L.pos (g • a)))
    (hl : ∀ g a, ∀ p ∈ L.N a, toSL2C (φ g) • p ∈ L.N (g • a)) (g : Γ) {a : Fin 3 → A} {U : Set (Fin 3 → ℝ)} {β : (Fin 3 → ℝ) → SL2C}
    (h : L.Good W U β a) : ∃ U' β', L.Good W U' β' (g • a) := by
  have hinv : ∀ g, toSL2C (φ g⁻¹) = (toSL2C (φ g))⁻¹ := fun g => by
    have h2 : toSL2C 1 = 1 := Subtype.ext (by ext i j; fin_cases i <;> fin_cases j <;> rfl)
    exact eq_inv_of_mul_eq_one_left (by rw [← toSL2C_mul, ← map_mul, inv_mul_cancel, map_one, h2])
  choose w hw e using fun i => hpos g (a i)
  have him := straightPt_smul_mem (φ g) (v := L.pos ∘ a) (v' := L.pos ∘ (g • a)) hw e h.rad_pos
  have hs := (IsSheet.smul (G := toSL2C (φ g⁻¹)) (fun p _ hU => by
    have h1 := (hWg g _ (h.sub hU)).2
    rw [hinv, smul_inv_smul] at h1
    rw [hinv]
    rcases h1 with h1 | h1
    · exact Or.inl (by rw [h1, inv_mul_cancel_left])
    · exact Or.inr (by rw [h1, mul_neg, neg_neg, inv_mul_cancel_left])) h.sheet).2
  refine ⟨_, _, hs, fun p hp => ?_, fun r hr => (him r hr).1, fun r hr => ?_, fun i r hr => ?_⟩
  · have h1 := (hWg g _ (h.sub hp.2)).1
    simp only [hinv, smul_inv_smul] at h1
    exact h1
  · obtain ⟨h1, q, hq, h2⟩ := him r hr
    refine ⟨Real.sqrt_pos.2 h1, ?_⟩
    show toSL2C (φ g⁻¹) • _ ∈ U
    rw [h2, hinv, inv_smul_smul]; exact h.mem q hq
  · obtain ⟨-, q, hq, h2⟩ := him r hr
    rw [h2]; exact hl g (a i) _ (h.memN i q hq)

end QOU.HyperbolicVolume.Neumann
