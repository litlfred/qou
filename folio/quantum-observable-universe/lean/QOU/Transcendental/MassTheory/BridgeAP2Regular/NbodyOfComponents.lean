import QOU.Transcendental.MassTheory.BridgeAStokesNBody

/-!
# `BridgeAP2Regular`, step 1 of 5: `nbody_of_components`

Split from `QOU.Transcendental.MassTheory.BridgeAP2Regular` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 nbody_of_components
-/

namespace QOU.Mass.BridgeAP2

open QOU.Mass.BridgeAStokes _root_.KZHolonomy

/-! ## Scalar Arnold forms and the cited span property -/

section Scalar

variable {n : ℕ}

/-- The scalar Arnold form with coefficients `c`, normalised as `nbodyForm`:
`u ↦ ½ Σ_{a,b} c_ab (u_a − u_b)/(z_a − z_b)`. -/
noncomputable def scalarArnold (c : Fin n → Fin n → ℂ) (z u : Fin n → ℂ) : ℂ :=
  ∑ a, ∑ b, c a b * ((2 : ℂ)⁻¹ * (z a - z b)⁻¹ * (u a - u b))

/-- **The cited input, as a property of a class of scalar forms.** Every form in `L` agrees on
`Conf_n` with a scalar Arnold form. For `L` = the global logarithmic 1-forms on
`P¹ × M̄_{0,n+1}`, pulled back to `Conf_n`, this is Deligne (Hodge II, §3.2) plus Arnold 1969.
It is a hypothesis here, never proved. -/
def ArnoldSpan (L : Set ((Fin n → ℂ) → (Fin n → ℂ) → ℂ)) : Prop :=
  ∀ φ ∈ L, ∃ c : Fin n → Fin n → ℂ, ∀ z, Function.Injective z → ∀ u, φ z u = scalarArnold c z u

end Scalar

/-! ## Vector-valued forms: constant residues from the scalar span -/

section Vector

variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- **P2 from the scalar span, for every `n`.** If every scalar component of `Ω` lies in a
class with the Arnold-span property, then on `Conf_n` the form `Ω` is the `n`-body form with
constant residues `M_ab ∈ A`. -/
theorem nbody_of_components [FiniteDimensional ℂ A]
    {L : Set ((Fin n → ℂ) → (Fin n → ℂ) → ℂ)} (hL : ArnoldSpan L)
    (Ω : (Fin n → ℂ) → (Fin n → ℂ) → A)
    (hΩ : ∀ φ : Module.Dual ℂ A, (fun z u => φ (Ω z u)) ∈ L) :
    ∃ M : Fin n → Fin n → A, ∀ z, Function.Injective z → ∀ u, Ω z u = nbodyForm M z u := by
  let e := Module.finBasis ℂ A
  have hc : ∀ i, ∃ c : Fin n → Fin n → ℂ, ∀ z, Function.Injective z → ∀ u,
      e.coord i (Ω z u) = scalarArnold c z u := fun i => hL _ (hΩ (e.coord i))
  choose c hc using hc
  refine ⟨fun a b => ∑ i, c i a b • e i, fun z hz u => ?_⟩
  rw [nbodyForm_apply]
  conv_lhs => rw [← e.sum_repr (Ω z u)]
  have hcoord : ∀ i, e.repr (Ω z u) i = scalarArnold (c i) z u := fun i => by
    rw [← hc i z hz u]; rfl
  simp only [hcoord, scalarArnold, Finset.sum_smul, Finset.smul_sum, smul_smul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun i _ => ?_
  rw [mul_comm]
end Vector
end QOU.Mass.BridgeAP2
