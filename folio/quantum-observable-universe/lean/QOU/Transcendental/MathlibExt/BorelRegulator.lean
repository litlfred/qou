import QOU.Transcendental.MathlibExt.BorelRegulator.LiftBaseChangeKRegulatorSurjective

/-!
# The regulator on the rational K-groups

Let `R` be a commutative ring of finite stable range with homomorphisms `φ i : R → 𝕜 i` to the real or
the complex numbers, finite in number, such that `R` is discrete in their product. The trace forms of
degree `2 m + 1` define a linear map from the rational K-group of degree `2 m + 1` to the space of the
vectors `z` in `∏ 𝕜 i` with `star z = (-1)^m z`.

* `BorelRegulator.kRegulator`: this map.
* `BorelRegulator.liftBaseChange_kRegulator_surjective`: it is surjective after the extension of scalars
  to the real numbers, if `m ≠ 0` and basic alternating forms with zero class are zero.
* `GeneralLinear.finrank_signedPart`: the dimension of the space of values.

Archimedean step: T3 `GeneralLinear.finrank_signedPart`
-/

namespace MathlibExt.GeneralLinear

open Module

variable {α β : Type} [Fintype α] [Fintype β]

/-- The vectors `z` with `star z = (-1)^m z`, over `α` real and `β` complex places, form a space of
Borel's dimension. -/
theorem finrank_signedPart (m : ℕ) :
    finrank ℝ (signedPart (fun w : α ⊕ β => PlaceField w) m) =
      BorelRank.borelRankPredicted (m + 1) (Fintype.card α) (Fintype.card β) := by
  rcases Nat.even_or_odd m with h | h
  · have hz {z : ∀ w : α ⊕ β, PlaceField w} :
        z ∈ signedPart (fun w : α ⊕ β => PlaceField w) m ↔ star z = z := by
      change star z = (-1 : ℤˣ) ^ m • z ↔ _
      rw [h.neg_one_pow, one_smul]
    let e : signedPart (fun w : α ⊕ β => PlaceField w) m ≃ₗ[ℝ] (α ⊕ β → ℝ) :=
      { toFun := fun z w => RCLike.re (z.1 w)
        map_add' := fun z z' => funext fun w => map_add _ _ _
        map_smul' := fun c z => funext fun w => RCLike.smul_re _ _
        invFun := fun r => ⟨fun w => (r w : PlaceField w),
          hz.2 (funext fun w => RCLike.conj_ofReal (r w))⟩
        left_inv := fun z => Subtype.ext (funext fun w =>
          RCLike.conj_eq_iff_re.1 (congrFun (hz.1 z.2) w))
        right_inv := fun r => funext fun w => RCLike.ofReal_re _ }
    rw [e.finrank_eq, finrank_fintype_fun_eq_card, Fintype.card_sum, BorelRank.borelRankPredicted,
      if_neg (by have := Nat.even_iff.1 h; omega)]
  · have hz {z : ∀ w : α ⊕ β, PlaceField w} :
        z ∈ signedPart (fun w : α ⊕ β => PlaceField w) m ↔ star z = -z := by
      change star z = (-1 : ℤˣ) ^ m • z ↔ _
      rw [h.neg_one_pow]
      simp
    let e : signedPart (fun w : α ⊕ β => PlaceField w) m ≃ₗ[ℝ] (β → ℝ) :=
      { toFun := fun z w => Complex.im (z.1 (.inr w))
        map_add' := fun z z' => funext fun w => Complex.add_im _ _
        map_smul' := fun c z => funext fun w => (Complex.smul_im _ _)
        invFun := fun r => ⟨fun
          | .inl _ => (0 : ℝ)
          | .inr w => (r w * Complex.I : ℂ), hz.2 (funext fun
            | .inl _ => by change star (0 : ℝ) = -0; simp
            | .inr w => by
              change star (r w * Complex.I : ℂ) = -(r w * Complex.I); simp)⟩
        left_inv := fun z => Subtype.ext (funext fun
          | .inl w => by
            have h₁ : z.1 (.inl w) = -z.1 (.inl w) := congrFun (hz.1 z.2) (.inl w)
            change (0 : ℝ) = z.1 (.inl w)
            have h₂ : ∀ x : ℝ, x = -x → 0 = x := fun x hx => by linarith
            exact h₂ _ h₁
          | .inr w => by
            have h₁ : star (z.1 (.inr w) : ℂ) = -(z.1 (.inr w) : ℂ) := congrFun (hz.1 z.2) (.inr w)
            have h₂ : ∀ x : ℂ, star x = -x → (x.im * Complex.I : ℂ) = x := fun x hx => by
              have := congrArg Complex.re hx
              apply Complex.ext <;> simp at this ⊢
              linarith
            exact h₂ _ h₁)
        right_inv := fun r => funext fun w => by
          change Complex.im (r w * Complex.I) = r w
          simp }
    rw [e.finrank_eq, finrank_fintype_fun_eq_card, BorelRank.borelRankPredicted,
      if_pos (by have := Nat.odd_iff.1 h; omega)]

end MathlibExt.GeneralLinear
