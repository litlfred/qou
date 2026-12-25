import QOU.Core.Basic


/-!
# QOU.Torsion.CategoricalMeson

The meson as a valence-2 hadron: a quark–antiquark pair. Its word is the Hopf class
σ₀^{±2} ∈ B₂ (π⁺ = σ₀², π⁻ = σ₀⁻²); owner ruling 2026-12-01 ("Meson = Hopf").

LaTeX label: `def:categorical-meson`

## References

- [jones1985] https://doi.org/10.1090/S0273-0979-1985-15304-2
-/

namespace QOU.Torsion

/-- **Meson (categorical)**: a hadron of valence 2, a quark–antiquark pair. The braid word is the
    Hopf class σ₀^{±2} ∈ B₂ (two linked components, two crossings). The fields below record the
    earlier construction T₀₁ · B · T₁₀ = (σ₀σ₁)² · σ₁σ₀ (closure the knot T(2,5), one component),
    which the Hopf class replaces; they are kept so that no downstream statement changes silently. -/
-- Ref: [jones1985] Jones, "A polynomial invariant for knots via von Neumann algebras," Bull. AMS 12 (1985)
structure CategoricalMeson where
  /-- The underlying type of knot invariants. -/
  InvariantType : Type*
  /-- Quark crossing pair T₀₁ = σ₀σ₁ (L₊; closure in B₃: unknot). -/
  T01 : InvariantType
  /-- Antiquark crossing pair T₁₀ = σ₁σ₀ (L₋; closure in B₃: unknot). -/
  T10 : InvariantType
  /-- Binding pair B = σ₀σ₁ (the same word as L₊; closure in B₃: unknot). -/
  binding : InvariantType
  /-- The meson is the composite T₀₁ · B · T₁₀. -/
  composite : InvariantType
  /-- Valence is 2 (quark + antiquark). -/
  valence : Nat := 2
  /-- The valence is exactly 2. -/
  valence_eq : valence = 2 := by rfl

end QOU.Torsion
