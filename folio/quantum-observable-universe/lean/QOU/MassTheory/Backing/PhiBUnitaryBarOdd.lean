import QCalculus.FaddeevModularDouble

/-!
# Unitary phases are bar-odd (`prop:phi-b-unitary-bar-odd`)

The three clauses, over any commutative ring with a ring involution `σ`, bundled from
`QCalculus.FaddeevModularDouble`: `1` is `σ`-unitary and `σ`-unitaries are closed under
multiplication; a bar-even `σ`-unitary squares to `1`; a `σ`-unitary with `u² ≠ 1` is not
bar-even.

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/phi-b-unitary-bar-odd.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.PhiBUnitaryBarOdd

open QOU.QBeta

/-- **`prop:phi-b-unitary-bar-odd`**, clauses (1)–(3). -/
theorem phi_b_unitary_bar_odd {R : Type*} [CommRing R] (σ : R →+* R) :
    IsSigmaUnitary σ 1 ∧
    (∀ u v : R, IsSigmaUnitary σ u → IsSigmaUnitary σ v → IsSigmaUnitary σ (u * v)) ∧
    (∀ u : R, IsSigmaUnitary σ u → σ u = u → u ^ 2 = 1) ∧
    (∀ u : R, IsSigmaUnitary σ u → u ^ 2 ≠ 1 → σ u ≠ u) :=
  ⟨isSigmaUnitary_one σ, fun _ _ hu hv => hu.mul hv,
    fun _ hu he => by rw [sq]; exact hu.sq_eq_one_of_bar_even he,
    fun _ hu h => not_bar_even_of_sq_ne_one hu (by rwa [← sq])⟩

end QOU.MassTheory.Backing.PhiBUnitaryBarOdd
