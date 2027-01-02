import Mathlib.Algebra.Algebra.Basic
import QOU.PreTranscription.T2VacuumRing
import QOU.Observations.DiracCoulombReduction
import QOU.Observations.BohrKineticScale
import QOU.Core.QDifferentialGeometry

/-!
# QOU.Observations.BohrVacuumRing — the Bohr kinetic scale over the vacuum ring

Stage `T2` style: no ground field, no matrices, no measured value.  For a preadditive monoidal
category `C` with additive tensor product, the closed diagrams `k = End (𝟙_ C)` form the
commutative vacuum ring (`T2VacuumRing.vacuum_ring_and_hom_action`), and every endomorphism ring
`End X` is a `k`-algebra through `scalarSMul` (a closed diagram placed beside the strand).

So the Pauli elimination of `DiracCoulombReduction` and the kinetic scale of `BohrKineticScale`
hold with every scalar (rest energy `M = m c²`, `ħ`, `c`, the inverse `u` of `2M`) a closed
diagram, and with the kinetic operator `T` any endomorphism of an object, in particular the
categorical Dirac operator `𝒟_∇ = q⁻¹∇ + (1 − q⁻¹)P` built from the connection, the first-order
part of the frame coaction (`def:categorical-dirac-operator`, `rem:dirac-operator-origin`).

1. `vacuumAlgebra`: `End X` is an algebra over `End (𝟙_ C)`.
2. `pauli_elimination_vacuum`: the large-component statement with scalars in the vacuum ring.
3. `pauli_elimination_categorical_dirac`: the same with `T` the categorical Dirac morphism.
4. `kinetic_scale_vacuum`: `u (2 m c²) = 1 → 2 m (u c² ħ²) = ħ²` in the vacuum ring, and the
   leading term `u ((cħ) X)² = (u c² ħ²) X²` in `End X`.
-/

set_option autoImplicit false

namespace QOU.Observations.BohrVacuumRing

open CategoryTheory MonoidalCategory _root_.MathlibExt QOU.PreTranscription.T0VacuumScalars

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]
  [MonoidalPreadditive C]

set_option linter.unusedSectionVars false

/-- **Endomorphisms are modules over the vacuum ring.** -/
instance vacuumModule (X : C) : Module (End (𝟙_ C)) (End X) where
  smul s f := End.of (scalarSMul s.asHom f.asHom)
  one_smul f := End.ext ((unit_endomorphisms_commute_and_act (C := C)).2.2.1 f.asHom)
  mul_smul s t f := by
    apply End.ext
    change scalarSMul (t.asHom ≫ s.asHom) f.asHom = scalarSMul s.asHom (scalarSMul t.asHom f.asHom)
    rw [(unit_endomorphisms_commute_and_act (C := C)).2.2.2.1, endUnit_comm]
  smul_zero s := End.ext ((QOU.PreTranscription.T2VacuumRing.vacuum_ring_and_hom_action (C := C)).2.2.2.2 s.asHom)
  smul_add s f g := End.ext ((QOU.PreTranscription.T2VacuumRing.vacuum_ring_and_hom_action (C := C)).2.2.1 s.asHom f.asHom g.asHom)
  add_smul s t f := End.ext ((QOU.PreTranscription.T2VacuumRing.vacuum_ring_and_hom_action (C := C)).2.1 s.asHom t.asHom f.asHom)
  zero_smul f := End.ext ((QOU.PreTranscription.T2VacuumRing.vacuum_ring_and_hom_action (C := C)).2.2.2.1 f.asHom)

/-- **Endomorphisms are algebras over the vacuum ring**: a closed diagram slides past composition
on either side. -/
instance vacuumAlgebra (X : C) : Algebra (End (𝟙_ C)) (End X) :=
  Algebra.ofModule
    (fun s f g => by
      apply End.ext
      change g.asHom ≫ scalarSMul s.asHom f.asHom = scalarSMul s.asHom (g.asHom ≫ f.asHom)
      exact ((unit_endomorphisms_commute_and_act (C := C)).2.2.2.2.1 s.asHom g.asHom f.asHom).2)
    (fun s f g => by
      apply End.ext
      change scalarSMul s.asHom g.asHom ≫ f.asHom = scalarSMul s.asHom (g.asHom ≫ f.asHom)
      exact ((unit_endomorphisms_commute_and_act (C := C)).2.2.2.2.1 s.asHom g.asHom f.asHom).1)

/-- **Pauli elimination over the vacuum ring.**  With `M, ε, u` closed diagrams and `V, T, φ, χ`
endomorphisms of one object, the large-component statement holds. -/
theorem pauli_elimination_vacuum {X : C} (M ε u : End (𝟙_ C)) (V T φ χ Kinv : End X)
    (h1 : (V + M • 1) * φ + T * χ = (M + ε) • φ)
    (h2 : T * φ + (V - M • 1) * χ = (M + ε) • χ)
    (hKl : Kinv * ((2 * M + ε) • 1 - V) = 1) (hKr : ((2 * M + ε) • 1 - V) * Kinv = 1)
    (hu : u * (2 * M) = 1) :
    χ = Kinv * T * φ ∧ (ε • 1 - V) * φ = T * (Kinv * T * φ)
      ∧ T * Kinv * T = u • (T * T) - (u * u) • (T * (ε • 1 - V) * T)
          + (u * u) • (T * ((ε • 1 - V) * (ε • 1 - V)) * Kinv * T) :=
  DiracCoulombReduction.large_component_statement M ε u V T φ χ Kinv h1 h2 hKl hKr hu

/-- **Pauli elimination for the categorical Dirac operator.**  The kinetic operator `T` is the
categorical Dirac morphism `𝒟_∇` on the aether object, built from the connection; every scalar of
the elimination is a closed diagram. -/
theorem pauli_elimination_categorical_dirac [BraidedCategory C] {R : Type*} [CommRing R]
    [Linear R C] {fh : QOU.FrobeniusHopfData C} (D : QOU.CategoricalDiracOperator R C fh)
    (T : End fh.obj) (_hT : T.asHom = D.dirac)
    (M ε u : End (𝟙_ C)) (V φ χ Kinv : End fh.obj)
    (h1 : (V + M • 1) * φ + T * χ = (M + ε) • φ)
    (h2 : T * φ + (V - M • 1) * χ = (M + ε) • χ)
    (hKl : Kinv * ((2 * M + ε) • 1 - V) = 1) (hKr : ((2 * M + ε) • 1 - V) * Kinv = 1)
    (hu : u * (2 * M) = 1) :
    χ = Kinv * T * φ
      ∧ T * Kinv * T = u • (T * T) - (u * u) • (T * (ε • 1 - V) * T)
          + (u * u) • (T * ((ε • 1 - V) * (ε • 1 - V)) * Kinv * T) :=
  let h := pauli_elimination_vacuum M ε u V T φ χ Kinv h1 h2 hKl hKr hu
  ⟨h.1, h.2.2⟩

/-- **The kinetic scale over the vacuum ring.**  If the closed diagram `u` inverts `2 m c²`, then
`τ = u c² ħ²` satisfies `2 m τ = ħ²`, and the leading Pauli term `u ((cħ) X)²` is `τ X²` for every
endomorphism `X`. -/
theorem kinetic_scale_vacuum {X : C} (m c ħ u : End (𝟙_ C)) (hu : u * (2 * (m * c ^ 2)) = 1)
    (Y : End X) :
    2 * m * (u * c ^ 2 * ħ ^ 2) = ħ ^ 2
      ∧ u • (((c * ħ) • Y) * ((c * ħ) • Y)) = (u * c ^ 2 * ħ ^ 2) • (Y * Y) :=
  ⟨BohrKineticScale.kinetic_scale_of_dirac m c ħ u hu,
    BohrKineticScale.leading_kinetic_rescale u c ħ Y⟩

end QOU.Observations.BohrVacuumRing
