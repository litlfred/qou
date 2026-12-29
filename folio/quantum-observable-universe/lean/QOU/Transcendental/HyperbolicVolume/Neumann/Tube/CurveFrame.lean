import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionContinuousPoint

/-!
# The frame along the singular curves

Archimedean step: T1 TurnSection.IsCurveFrame.sameFrame
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- `g` is, up to its sign, the frame of a singular curve at the point `p` of that curve. -/
def TurnSection.IsCurveFrame (S : TurnSection Γ) (p : Fin 3 → ℝ) (g : SL2C) : Prop :=
  ∃ j x, ∃ γ ∈ Γ, p = γ • (S.E j x • origin) ∧ SameFrame g (γ * S.E j x)

/-- **The frame of the curves is unique up to its sign.** -/
theorem TurnSection.IsCurveFrame.sameFrame {S : TurnSection Γ} (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {p : Fin 3 → ℝ} {g g' : SL2C} (h : S.IsCurveFrame p g) (h' : S.IsCurveFrame p g') : SameFrame g g' := by
  have hnat : ∀ j (n : ℕ) x, ∃ δ ∈ Γ, SameFrame (S.E j (x + n)) (δ * S.E j x) := fun j n => by
    induction n with
    | zero => exact fun x => ⟨1, one_mem _, Or.inl (by simp)⟩
    | succ n ih =>
      intro x
      obtain ⟨δ, h1, h2⟩ := ih x
      refine ⟨S.deck j * δ, mul_mem (S.deck_mem j) h1, ?_⟩
      have h3 := S.closed j (x + n)
      rw [mul_assoc, show x + ((n + 1 : ℕ) : ℝ) = x + n + 1 by push_cast; ring]
      exact h3.trans (h2.mul_left _)
  have hint : ∀ j (m : ℤ) x, ∃ δ ∈ Γ, SameFrame (S.E j (x + m)) (δ * S.E j x) := fun j m x => by
    obtain ⟨n, rfl | rfl⟩ := m.eq_nat_or_neg
    · exact_mod_cast hnat j n x
    · obtain ⟨δ, h1, h2⟩ := hnat j n (x + (-(n : ℤ) : ℤ))
      refine ⟨δ⁻¹, inv_mem h1, ?_⟩
      have h3 := h2.symm.mul_left δ⁻¹
      rw [inv_mul_cancel_left] at h3
      simpa using h3
  obtain ⟨j, x, γ, hγ, e1, e2⟩ := h
  obtain ⟨k, y, δ, hδ, e3, e4⟩ := h'
  have h1 : (δ⁻¹ * γ) • (S.E j x • origin) = S.E k y • origin := by
    rw [mul_smul, ← e1, e3, inv_smul_smul]
  obtain ⟨rfl, m, rfl⟩ := S.embedded j k x y _ (mul_mem (inv_mem hδ) hγ) h1
  obtain ⟨ε, hε, h2⟩ := hint j m x
  have h3 : S.E j (x + m) • origin = ε • (S.E j x • origin) := by
    rcases h2 with h | h <;> rw [h]
    · exact mul_smul _ _ _
    · rw [neg_smul_origin, mul_smul]
  have h4 := hfree ⟨ε⁻¹ * (δ⁻¹ * γ), mul_mem (inv_mem hε) (mul_mem (inv_mem hδ) hγ)⟩ _ (TurnSection.point_mem (S.E j x))
    (show (ε⁻¹ * (δ⁻¹ * γ)) • (S.E j x • origin) = _ by rw [mul_smul, h1, h3, inv_smul_smul])
  have h5 : ε = δ⁻¹ * γ := inv_mul_eq_one.1 (congrArg Subtype.val h4)
  refine e2.trans (SameFrame.symm (e4.trans ?_))
  have h6 := h2.mul_left δ
  rwa [h5, mul_assoc, mul_inv_cancel_left] at h6

end QOU.HyperbolicVolume.Neumann
