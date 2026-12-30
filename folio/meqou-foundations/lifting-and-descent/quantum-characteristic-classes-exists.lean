import QOU.Core.Basic
import QOU.LiftingDescent.QuantumCharacteristicClassDisplay
import QOU.LiftingDescent.QuantumCharClassCocycle


/-!
# QOU.QuantumCharClasses.exists — well-definedness of quantum characteristic classes

Stated at the Čech level (owner card 2026-12-20): for lifts `ξ` of a group-valued cocycle `g`
through a homomorphism `π` with central kernel `𝓑`, the defect is `𝓑`-valued, is a Čech
2-cocycle, and is a `𝓑`-valued coboundary exactly when some lifts of `g` have trivial defect
(`QuantumCharClasses.defect_is_band_cocycle`). The gerbe form for the brane tower
(Giraud; Yekutieli 2010, Thm 4.17) is the cited remark `rem:quantum-characteristic-classes-gerbe`.
`QuantumCharClasses.exists` below is superseded: it only exhibits an inhabitant of a structure
with no axioms, and is kept for downstream references.

LaTeX: `\label{prop:quantum-characteristic-classes-exists}`

## References

- [leitner2026] §5-lifting-and-descent/quantum-characteristic-classes-exists
- [yekutieli2010] https://doi.org/10.1016/j.aim.2010.03.002
-/

namespace QOU

/-- **Well-definedness of quantum characteristic classes.**

    A `QuantumCharacteristicClass` term exists for every stage of the
    recursive brane tower, arising as the obstruction class of a
    central gerbe extension (Giraud's classification). -/
-- Ref: [yekutieli2010]
theorem QuantumCharClasses.exists : Nonempty QuantumCharacteristicClass.{0} :=
  -- Trivial witness with ObstructionSpace = ℤ (AddCommGroup auto-synth)
  -- and zero obstruction class. The intended Giraud / Čech 2-cocycle
  -- witness is sharper but requires gerbe infrastructure not yet in
  -- Mathlib. For pure Nonempty existence, ⟨0, ℤ⟩ suffices.
  -- Ref: [yekutieli2010]
  ⟨{ level := 0
     ObstructionSpace := ℤ
     kappa := 0 }⟩

/-- **Quantum characteristic classes exist** ([`prop:quantum-characteristic-classes-exists`]):
    for a central extension `π : G' → G` (band `𝓑 = ker π` central) and local
    lifts `ξ` of a cocycle `g`, the defect `c_{abc}` is `𝓑`-valued and a
    Čech 2-cocycle, so it defines a class in `H²(𝒮, 𝓑)`; and that class
    obstructs the lift: the defect is a band-valued coboundary exactly when
    some lifts of `g` have trivial defect (`defect_coboundary_iff_lift`).
    Replaces `QuantumCharClasses.exists`, which only exhibited an inhabitant
    of a structure with no axioms. -/
-- Ref: [leitner2026] lifting-and-descent/quantum-characteristic-classes-exists-proof.md
theorem QuantumCharClasses.defect_is_band_cocycle {I G' G : Type*} [Group G'] [Group G]
    (π : G' →* G) {g : I → I → G} (hg : ∀ a b c, g a b * g b c = g a c)
    (hcent : ∀ x : G', π x = 1 → ∀ y : G', x * y = y * x)
    (ξ : I → I → G') (hξ : ∀ a b, π (ξ a b) = g a b) :
    (∀ a b c, π (QuantumCharClasses.defect ξ a b c) = 1) ∧
    (∀ a b c d, QuantumCharClasses.defect ξ a b c * QuantumCharClasses.defect ξ a c d
      = QuantumCharClasses.defect ξ b c d * QuantumCharClasses.defect ξ a b d) ∧
    ((∃ β : I → I → G', (∀ a b, π (β a b) = 1) ∧
        ∀ a b c, QuantumCharClasses.defect ξ a b c = β a b * β b c * (β a c)⁻¹) ↔
      ∃ ξ' : I → I → G', (∀ a b, π (ξ' a b) = g a b) ∧
        ∀ a b c, QuantumCharClasses.defect ξ' a b c = 1) :=
  ⟨QuantumCharClasses.defect_mem_ker π hg ξ hξ,
    QuantumCharClasses.defect_cocycle π hg hcent ξ hξ,
    QuantumCharClasses.defect_coboundary_iff_lift π hcent ξ hξ⟩

end QOU
