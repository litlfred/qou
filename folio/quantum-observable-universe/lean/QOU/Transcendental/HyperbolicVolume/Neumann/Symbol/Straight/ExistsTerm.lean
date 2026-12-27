import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.TriTermSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.ImageSmul

/-!
# The term of a straight triangle as an invariant function of the three vertices

Archimedean step: T3 LabelSystem.exists_term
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

/-- **The term as an invariant function.** The group `Γ` acts on the labelled points; positions, linear forms and logarithms are compatible with
the action, and the frame is invariant on the invariant set `W`. -/
theorem LabelSystem.exists_term (L : LabelSystem u A) {Γ : Type*} [Group Γ] [MulAction Γ A] (φ : Γ →* SL2) {W : Set (Fin 3 → ℝ)}
    (hWg : ∀ g, ∀ p ∈ W, toSL2C (φ g) • p ∈ W ∧ SameFrame (u (toSL2C (φ g) • p)) (toSL2C (φ g) * u p))
    (hpos : ∀ g a, ∃ w : ℝ, 0 < w ∧ hermAct (ent (φ g)) (hermVec (L.pos a)) = w • hermVec (L.pos (g • a)))
    (hx : ∀ g a j, L.x (g • a) 0 * toSL2C (φ g) 0 j + L.x (g • a) 1 * toSL2C (φ g) 1 j = L.x a j) (hc : ∀ (g : Γ) a b, L.c (g • a) (g • b) = L.c a b)
    (hl : ∀ g a, ∀ p ∈ L.N a, toSL2C (φ g) • p ∈ L.N (g • a) ∧ L.l (g • a) (toSL2C (φ g) • p) = L.l a p) :
    ∃ Λ : (Fin 3 → A) → CModPiSq, (∀ a U β, L.Good W U β a → Λ a = L.triTerm β a) ∧ ∀ (g : Γ) a, Λ (g • a) = Λ a := by
  have hinv : ∀ g, toSL2C (φ g⁻¹) = (toSL2C (φ g))⁻¹ := fun g => by
    have h2 : toSL2C 1 = 1 := Subtype.ext (by ext i j; fin_cases i <;> fin_cases j <;> rfl)
    exact eq_inv_of_mul_eq_one_left (by rw [← toSL2C_mul, ← map_mul, inv_mul_cancel, map_one, h2])
  -- the image of a good triangle is good
  have hgood : ∀ (g : Γ) a U β, L.Good W U β a → ∃ U' β', L.Good W U' β' (g • a) := fun g a U β h => by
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
      rw [h2]; exact (hl g (a i) _ (h.memN i q hq)).1
  have key : ∀ (g : Γ) a U U' β β', L.Good W U β a → L.Good W U' β' (g • a) → L.triTerm β' (g • a) = L.triTerm β a := fun g a U U' β β' h h' => by
    choose w hw e using fun i => hpos g (a i)
    exact L.triTerm_smul (φ g) hw e (ε := 1) (one_pow 2) (fun i j => (hx g (a i) j).trans (one_mul _).symm) (fun i j => hc g _ _)
      (fun i p hp => (hl g (a i) p hp).2) (fun p _ hU => by
        have h1 := hWg g⁻¹ _ (h'.sub hU)
        have h2 := (hWg g _ h1.1).2
        rwa [hinv, inv_smul_smul] at h2) h.sheet h'.sheet h.rad_pos h'.rad_pos h.mem h'.mem h.memN h'.memN
  have hex : ∀ a, ∃ t : CModPiSq, (∀ U β, L.Good W U β a → t = L.triTerm β a) ∧ ((¬∃ U β, L.Good W U β a) → t = 0) := fun a => by
    by_cases h : ∃ U β, L.Good W U β a
    · obtain ⟨U, β, h⟩ := h
      refine ⟨L.triTerm β a, fun U' β' h' => ?_, fun hn => absurd ⟨U, β, h⟩ hn⟩
      have h1 : L.Good W U' β' ((1 : Γ) • a) := by rwa [one_smul]
      have := key 1 a U U' β β' h h1
      rw [one_smul] at this
      exact this.symm
    · exact ⟨0, fun U β h' => absurd ⟨U, β, h'⟩ h, fun _ => rfl⟩
  choose Λ h1 h2 using hex
  refine ⟨Λ, h1, fun g a => ?_⟩
  by_cases h : ∃ U β, L.Good W U β a
  · obtain ⟨U, β, h⟩ := h
    obtain ⟨U', β', h'⟩ := hgood g a U β h
    rw [h1 _ U' β' h', h1 _ U β h, key g a U U' β β' h h']
  · have h' : ¬∃ U β, L.Good W U β (g • a) := fun ⟨U, β, h'⟩ => by
      have := hgood g⁻¹ _ U β h'
      rw [inv_smul_smul] at this
      exact h this
    rw [h2 _ h, h2 _ h']

end QOU.HyperbolicVolume.Neumann
