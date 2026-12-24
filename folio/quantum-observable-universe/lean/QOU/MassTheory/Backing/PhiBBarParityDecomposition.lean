import QCalculus.FaddeevModularDouble

/-!
# Bar-parity decomposition (`prop:phi-b-bar-parity-decomposition`)

Over any commutative ring with a ring involution `σ`: `2f = (f + σf) + (f − σf)` with the first
part `σ`-fixed and the second `σ`-negated (`QOU.QBeta.bar_parity_decomposition`), and, when `2`
is not a zero divisor, the decomposition is unique.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/phi-b-bar-parity-decomposition.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.PhiBBarParityDecomposition

/-- Uniqueness: if `2` is not a zero divisor and `2f = e + o` with `σe = e`, `σo = −o`, then
`e = f + σf` and `o = f − σf`. -/
theorem bar_parity_unique {R : Type*} [CommRing R] (σ : R →+* R)
    (h2 : ∀ x : R, 2 * x = 0 → x = 0) (f e o : R) (hfeo : 2 * f = e + o)
    (he : σ e = e) (ho : σ o = -o) :
    e = f + σ f ∧ o = f - σ f := by
  have hs : 2 * σ f = e - o := by
    have := congrArg σ hfeo
    rw [map_mul, map_add, he, ho, map_ofNat] at this
    rw [this]; ring
  constructor
  · exact sub_eq_zero.mp (h2 _ (by linear_combination (-1 : R) * hfeo - hs))
  · exact sub_eq_zero.mp (h2 _ (by linear_combination (-1 : R) * hfeo + hs))

/-- **`prop:phi-b-bar-parity-decomposition`.** Existence over any commutative ring, and
uniqueness when `2` is not a zero divisor. -/
theorem phi_b_bar_parity_decomposition {R : Type*} [CommRing R] (σ : R →+* R)
    (hσ : Function.Involutive σ) :
    (∀ f : R, 2 * f = (f + σ f) + (f - σ f) ∧ σ (f + σ f) = f + σ f ∧
      σ (f - σ f) = -(f - σ f)) ∧
    ((∀ x : R, 2 * x = 0 → x = 0) → ∀ f e o : R, 2 * f = e + o → σ e = e → σ o = -o →
      e = f + σ f ∧ o = f - σ f) :=
  ⟨QOU.QBeta.bar_parity_decomposition σ hσ,
    fun h2 f e o hfeo he ho => bar_parity_unique σ h2 f e o hfeo he ho⟩

end QOU.MassTheory.Backing.PhiBBarParityDecomposition
