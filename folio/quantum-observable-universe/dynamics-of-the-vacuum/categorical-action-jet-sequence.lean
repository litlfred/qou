import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import MathlibExt.CategoryTheory.PairingTrace

/-!
# prop:categorical-action-jet-sequence

`categorical_action_jet_sequence` is the statement of the block, in a braided monoidal category
with biadditive tensor product. The truncations `T J ⟶ A` are dualizable, `Φ : A ⟶ A` restricts
to `Φ_J` on each of them, and `T (J+1)` is the biproduct of `T J` and `G J`. Then every `G J` has a
dual in the Karoubi envelope, `S_{J+1} = S_J + tr (Φ̄_{J+1})` with the second trace taken there, and
the sequence is constant from `J₀` on iff all later `tr (Φ̄_{J+1})` vanish.

`trace_blockTri` is the same step for finite free modules over a commutative ring and Mathlib's
`LinearMap.trace`: a block upper-triangular endomorphism of `M₁ × M₂` has trace `tr a + tr d`.

LaTeX: `\label{prop:categorical-action-jet-sequence}`
-/

set_option autoImplicit false

namespace QOU.DynamicsOfTheVacuum.ActionJet

open LinearMap

variable {R M₁ M₂ : Type*} [CommRing R]
  [AddCommGroup M₁] [Module R M₁] [Module.Free R M₁] [Module.Finite R M₁]
  [AddCommGroup M₂] [Module R M₂] [Module.Free R M₂] [Module.Finite R M₂]

/-- A block upper-triangular endomorphism of `M₁ × M₂`: `a` on `M₁`, `d` on the
quotient `M₂`, and an off-diagonal part `b : M₂ → M₁`. Every endomorphism preserving
`M₁` has this form. -/
def blockTri (a : M₁ →ₗ[R] M₁) (b : M₂ →ₗ[R] M₁) (d : M₂ →ₗ[R] M₂) :
    (M₁ × M₂) →ₗ[R] (M₁ × M₂) :=
  prodMap a d + (inl R M₁ M₂) ∘ₗ b ∘ₗ (snd R M₁ M₂)

/-- One jet step: `tr Φ = tr a + tr d`; the off-diagonal part contributes nothing. -/
theorem trace_blockTri (a : M₁ →ₗ[R] M₁) (b : M₂ →ₗ[R] M₁) (d : M₂ →ₗ[R] M₂) :
    trace R _ (blockTri a b d) = trace R _ a + trace R _ d := by
  have hoff : trace R _ ((inl R M₁ M₂) ∘ₗ (b ∘ₗ (snd R M₁ M₂))) = 0 := by
    rw [trace_comp_comm', comp_assoc, snd_comp_inl, comp_zero, map_zero]
  simp only [blockTri, map_add, trace_prodMap', hoff, add_zero]

/-! ### The categorical statement -/

section Categorical

open CategoryTheory MonoidalCategory Idempotents MathlibExt.PairingTrace

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [Preadditive C] [MonoidalPreadditive C]

/-- A sequence with increments `t` is constant from `J₀` on iff `t` vanishes from `J₀` on. -/
theorem constant_from_iff {E : Type*} [AddCommGroup E] {S t : ℕ → E}
    (h : ∀ J, S (J + 1) = S J + t J) (J₀ : ℕ) :
    (∀ J, J₀ ≤ J → S J = S J₀) ↔ ∀ J, J₀ ≤ J → t J = 0 := by
  constructor
  · intro hS J hJ
    have e := h J
    rw [hS J hJ, hS (J + 1) (by omega)] at e
    exact left_eq_add.mp e
  · intro ht J hJ
    induction J, hJ using Nat.le_induction with
    | base => rfl
    | succ J hJ ih => rw [h J, ht J hJ, add_zero, ih]

/-- **prop:categorical-action-jet-sequence.** Truncations `ι J : T J ⟶ A` (monomorphisms, each
`T J` dualizable), an endomorphism `Φ` of `A` restricting to `Φt J` on `T J`, and `T (J+1)` the
biproduct of `T J` and `G J` through `(j J, p J)` and `(i J, r J)`, with `j J` the inclusion
`ι_{J+1}⁻¹ ι_J`. -/
theorem categorical_action_jet_sequence
    {A : C} (T T' G : ℕ → C) [∀ J, ExactPairing (T J) (T' J)]
    (ι : ∀ J, T J ⟶ A) [∀ J, Mono (ι J)]
    (Φ : A ⟶ A) (Φt : ∀ J, T J ⟶ T J) (hΦ : ∀ J, ι J ≫ Φ = Φt J ≫ ι J)
    (j : ∀ J, T J ⟶ T (J + 1)) (p : ∀ J, T (J + 1) ⟶ T J)
    (i : ∀ J, G J ⟶ T (J + 1)) (r : ∀ J, T (J + 1) ⟶ G J)
    (hj : ∀ J, j J ≫ ι (J + 1) = ι J)
    (hjp : ∀ J, j J ≫ p J = 𝟙 _) (hir : ∀ J, i J ≫ r J = 𝟙 _)
    (hsum : ∀ J, p J ≫ j J + r J ≫ i J = 𝟙 _) :
    (∀ J, ∃ G' : Karoubi C, Nonempty (ExactPairing ((toKaroubi C).obj (G J)) G')) ∧
    ∀ (G' : ℕ → Karoubi C) [∀ J, ExactPairing ((toKaroubi C).obj (G J)) (G' J)],
      (∀ J, pairTr (T (J + 1)) (T' (J + 1)) (Φt (J + 1)) = pairTr (T J) (T' J) (Φt J)
        + (pairTr ((toKaroubi C).obj (G J)) (G' J)
            ((toKaroubi C).map (i J ≫ Φt (J + 1) ≫ r J))).f) ∧
      ∀ J₀, (∀ J, J₀ ≤ J →
          pairTr (T J) (T' J) (Φt J) = pairTr (T J₀) (T' J₀) (Φt J₀)) ↔
        ∀ J, J₀ ≤ J → pairTr ((toKaroubi C).obj (G J)) (G' J)
            ((toKaroubi C).map (i J ≫ Φt (J + 1) ≫ r J)) = 0 := by
  refine ⟨fun J => exists_dual_of_retract (T' (J + 1)) (i J) (r J) (hir J), fun G' _ => ?_⟩
  have step : ∀ J, pairTr (T (J + 1)) (T' (J + 1)) (Φt (J + 1)) = pairTr (T J) (T' J) (Φt J)
      + (pairTr ((toKaroubi C).obj (G J)) (G' J)
          ((toKaroubi C).map (i J ≫ Φt (J + 1) ≫ r J))).f := by
    intro J
    -- `Φ` preserves `T J`, so the first diagonal block of `Φt (J+1)` is `Φt J`
    have hres : j J ≫ Φt (J + 1) = Φt J ≫ j J := by
      rw [← cancel_mono (ι (J + 1)), Category.assoc, ← hΦ, Category.assoc, hj,
        ← Category.assoc, hj, hΦ]
    rw [pairTr_split (T' (J + 1)) (T' J) (G' J) (j J) (p J) (i J) (r J) (hsum J),
      reassoc_of% hres, hjp, Category.comp_id]
  refine ⟨step, fun J₀ => (constant_from_iff step J₀).trans ?_⟩
  exact forall₂_congr fun J _ => ⟨fun h => Karoubi.hom_ext _ _ h, fun h => by rw [h]; rfl⟩

end Categorical

end QOU.DynamicsOfTheVacuum.ActionJet
