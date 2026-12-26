import QOU.BraidsAndKnots.FuchsianFormal

/-!
# Non-resonance in a centralizer

If the indicial operators `X ↦ k X − [D, X]`, `k ≥ 1`, are bijective on an algebra `R` and `D` commutes with a set `T`,
they are bijective on the centralizer of `T`.

*Proof.* The solution `X` of `k X − [D, X] = Z` is unique, so it commutes with everything that commutes with `D` and
`Z`. ∎

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.KZ.FuchsianFormal

variable {K R : Type*} [CommRing K] [Ring R] [Algebra K R]

/-- Non-resonance passes to the operators that commute with a given set. -/
theorem nonResonant_centralizer (T : Set R) (D : Subalgebra.centralizer K T) (hD : NonResonant (D : R)) :
    NonResonant D := fun k hk => by
  refine ⟨fun X X' h => Subtype.ext ((hD k hk).1 (congrArg Subtype.val h)), fun Z => ?_⟩
  obtain ⟨X, hX⟩ := (hD k hk).2 (Z : R)
  refine ⟨⟨X, (Subalgebra.mem_centralizer_iff K).2 fun Y hY => ?_⟩, Subtype.ext hX⟩
  have h1 := (Subalgebra.mem_centralizer_iff K).1 D.2 Y hY
  have h2 := (Subalgebra.mem_centralizer_iff K).1 Z.2 Y hY
  have h0 : indicial (D : R) k (Y * X - X * Y) = indicial (D : R) k 0 := by
    have e : indicial (D : R) k (Y * X - X * Y) = Y * indicial (D : R) k X - indicial (D : R) k X * Y +
        ((Y * D - D * Y) * X - X * (Y * D - D * Y)) := by
      have hk' : (k : R) * Y = Y * k := Nat.cast_commute k Y
      simp only [indicial, ad, mul_sub, sub_mul, ← mul_assoc, hk']
      abel
    rw [e, hX, h2, h1, sub_self, sub_self]
    simp [indicial, ad]
  exact sub_eq_zero.1 ((hD k hk).1 h0)

end KZHolonomy.Cabling
