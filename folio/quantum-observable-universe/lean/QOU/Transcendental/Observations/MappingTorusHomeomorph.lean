import QOU.Observations.MappingTorus
import Mathlib.Topology.Algebra.ConstMulAction
import Mathlib.Topology.Constructions

/-!
# Conjugate monodromies give homeomorphic mapping tori (C1)

The topological half of (C1) in
`QOU.Observations.ConnectorVol41Chain.PuncturedTorusBundleCitations`. The mapping torus
`MappingTorus f s` of `QOU.Observations.MappingTorus` carries the quotient topology of `X × T`;
for a group `Γ` acting on the fibre `X` by homeomorphisms (`ContinuousConstSMul`), the set-level
equivalence `conjEquiv` between the mapping tori of `γ` and `δ γ δ⁻¹` is a homeomorphism. So any
homeomorphism invariant of the mapping torus takes the same value on conjugate monodromies.

The once-punctured torus `(ℝ² ∖ ℤ²)/ℤ²` with the linear action of `SL(2, ℤ)` is such a fibre;
the statement holds for every continuous action, so it is stated for every one.

Archimedean step: T3 `mappingTorus_invariant_conj` (the quotient topology of the mapping torus).

-- Ref: [gueritaud2006] F. Guéritaud, Geom. Topol. 10 (2006) 1239-1284, §1 (the statement)
-/

namespace QOU.Observations.MappingTori

variable {X T : Type*} [TopologicalSpace X] [TopologicalSpace T]

instance (f : X → X) (s : T → T) : TopologicalSpace (MappingTorus f s) :=
  inferInstanceAs (TopologicalSpace (Quot (MappingTorusRel f s)))

variable {Γ : Type*} [Group Γ] [MulAction Γ X]

/-- The homeomorphism `MappingTorus γ ≃ₜ MappingTorus (δ γ δ⁻¹)`, `(x, t) ↦ (δ • x, t)`. -/
def conjHomeomorph [ContinuousConstSMul Γ X] (s : T → T) (γ δ : Γ) :
    MappingTorus (fun x : X => γ • x) s ≃ₜ MappingTorus (fun x : X => (δ * γ * δ⁻¹) • x) s where
  toEquiv := conjEquiv s γ δ
  continuous_toFun := continuous_quot_lift _
    (continuous_quot_mk.comp ((continuous_const_smul δ).prodMap continuous_id))
  continuous_invFun := continuous_quot_lift _
    (continuous_quot_mk.comp ((continuous_const_smul δ⁻¹).prodMap continuous_id))

/-- **(C1) Conjugate monodromies give homeomorphic mapping tori**: any invariant `b` of the
homeomorphism type of the mapping torus of `γ` takes the same value on `γ` and `δ γ δ⁻¹`. -/
theorem mappingTorus_invariant_conj [ContinuousConstSMul Γ X] {M : Type*} (s : T → T)
    (b : Γ → M)
    (hb : ∀ γ γ' : Γ, Nonempty (MappingTorus (fun x : X => γ • x) s ≃ₜ
      MappingTorus (fun x : X => γ' • x) s) → b γ = b γ')
    (γ δ : Γ) : b (δ * γ * δ⁻¹) = b γ :=
  (hb _ _ ⟨conjHomeomorph s γ δ⟩).symm

end QOU.Observations.MappingTori
