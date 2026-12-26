import QOU.Transcendental.MathlibExt.SmoothRepresentatives.NegFderiv

/-!
# Alternating forms with square-integrable values that have smooth representatives

Let `A` be a real Banach algebra of finite dimension with a continuous involution, `Λ` a subgroup of
`Aˣ` and `ν` an invariant finite measure on `Aˣ/Λ`.  A smooth representative of a vector `F` of
`L²(Aˣ/Λ)` is a function `U` on `A`, smooth on the units, with `U(a λ) = U(a)` for `λ` in `Λ`, whose
values `U(a)` are the values of `F` at almost all classes `a Λ`.  It is unique on the units.  So an
alternating form `θ` on the self-adjoint elements with values in `L²(Aˣ/Λ)`, equivariant under the
unitary group, whose values have smooth representatives, comes from a smooth form `φ` on the cone of
the elements `g g*`: the function `a ↦ ((a⁻¹)* φ)(1)(v)` is a representative of `θ(v)`.

* `SquareIntegrableForms.IsRep`: smooth representatives.
* `SquareIntegrableForms.IsRep.eq`: uniqueness.
* `SquareIntegrableForms.IsRep.neg_fderiv`: the Lie algebra acts on representatives by derivatives.
* `SquareIntegrableForms.exists_form`: the smooth form on the cone.

Archimedean step: T3 `SquareIntegrableForms.exists_form`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
open scoped Topology ContDiff ENNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ}

omit [BorelSpace A] [BorelSpace (Aˣ ⧸ Λ)] [IsFiniteMeasure ν] in
/-- **The smooth form on the cone** that belongs to an equivariant alternating form whose values have
smooth representatives. -/
theorem exists_form [ν.IsOpenPosMeasure] {θ : Herm A [⋀^Fin n]→ₗ[ℝ] Lp E 2 ν}
    (hθ : ∀ v, ∃ U : A → E, IsRep (θ v) U)
    (hk : ∀ k : Aˣ, (k : A) * star (k : A) = 1 → ∀ v,
      θ (fun j => sandwich (k : A) (star (k : A)) (v j)) = rep Aˣ E ν 2 k (θ v)) :
    ∃ φ : smoothForms E (cone A) n, ∀ v,
      IsRep (θ v) (fun a => translate φ.1 v (Ring.inverse a)) := by
  choose U hU using hθ
  let u (g : Aˣ) : Herm A [⋀^Fin n]→ₗ[ℝ] E :=
    { toFun := fun v => U v ↑g⁻¹
      map_update_add' := fun v i x y => by
        have h := (hU (Function.update v i x)).add (hU (Function.update v i y))
        rw [← θ.map_update_add] at h
        exact (hU _).eq h g⁻¹
      map_update_smul' := fun v i c x => by
        have h := (hU (Function.update v i x)).smul c
        rw [← θ.map_update_smul] at h
        exact (hU _).eq h g⁻¹
      map_eq_zero_of_eq' := fun v i j hv hij => by
        have h := (hU v).smul 0
        rw [zero_smul, ← θ.map_eq_zero_of_eq v hv hij] at h
        exact ((hU _).eq h g⁻¹).trans (zero_smul _ _) }
  have hi : ContDiffOn ℝ ∞ (Ring.inverse : A → A) {x : A | IsUnit x} := fun x ⟨g, hg⟩ => by
    rw [← hg]
    exact (contDiffAt_ringInverse ℝ g).contDiffWithinAt
  obtain ⟨φ, hφ⟩ := exists_translate_eq (u := u) (fun v => by
    refine ((hU v).contDiffOn.comp hi fun x ⟨g, hg⟩ => ?_).congr fun x ⟨g, hg⟩ => ?_
    · rw [← hg, Ring.inverse_unit]
      exact g⁻¹.isUnit
    · rw [← hg, Units.val_injective.extend_apply, Function.comp_apply, Ring.inverse_unit]
      rfl) (fun g k hk' v => by
    have h := (hU v).rep_apply k
    rw [← hk k hk'] at h
    have h₁ := (hU _).eq h g⁻¹
    change U v ↑(g * k)⁻¹ = U _ ↑g⁻¹
    rw [h₁, mul_inv_rev, Units.val_mul])
  have h₁ (v : Fin n → Herm A) (a : Aˣ) : translate φ.1 v (Ring.inverse (a : A)) = U v a := by
    rw [Ring.inverse_unit, hφ]
    change U v ↑(a⁻¹)⁻¹ = _
    rw [inv_inv]
  refine ⟨φ, fun v => ⟨(hU v).contDiffOn.congr fun x ⟨a, ha⟩ => ?_, fun a b hb => ?_, ?_⟩⟩
  · rw [← ha, h₁]
  · rw [← Units.val_mul, h₁, h₁, Units.val_mul, (hU v).mul_right a b hb]
  · filter_upwards [(hU v).ae_eq] with y hy a ha
    rw [h₁, hy a ha]

end MathlibExt.SquareIntegrableForms
