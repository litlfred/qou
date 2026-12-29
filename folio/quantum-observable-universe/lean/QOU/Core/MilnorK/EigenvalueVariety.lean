import QOU.Core.MilnorK.BraidSymbol
import Mathlib.RingTheory.Ideal.MinimalPrime.Localization
import Mathlib.RingTheory.Jacobson.Ring
import Mathlib.RingTheory.RingHom.FiniteType
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.FieldTheory.Perfect
import Mathlib.RingTheory.FiniteType

/-!
# EigenvalueVariety

The eigenvalue variety of two elements of the knot group of a closed braid: the coordinate ring of the representations into `SL₂` with the two elements upper triangular, the universal representation, and the eigenvalue map `(l, m) ↦ (ρ(λ)₁₁, ρ(μ)₁₁)`.
-/

set_option autoImplicit false

universe u
namespace QOU.Core.MilnorK
open SL2 MvPolynomial

variable (𝕜 : Type u) [CommRing 𝕜] {n : ℕ} (β : BraidClosure n) (lw mw : FreeGroup (Fin n))

/-- the ring of the entries of `n` matrices -/
abbrev Coords := MvPolynomial (Fin n × Fin 4) 𝕜

/-- determinant one -/
noncomputable def detIdeal : Ideal (Coords 𝕜 (n := n)) :=
  Ideal.span (Set.range fun i : Fin n => X (i, 0) * X (i, 3) - X (i, 1) * X (i, 2) - 1)

/-- the coordinate ring of `SL₂ⁿ` -/
abbrev B0 := Coords 𝕜 (n := n) ⧸ detIdeal 𝕜 (n := n)

/-- the universal matrices -/
noncomputable def gen (i : Fin n) : SL2 (B0 𝕜 (n := n)) :=
  ⟨Ideal.Quotient.mk _ (X (i, 0)), Ideal.Quotient.mk _ (X (i, 1)), Ideal.Quotient.mk _ (X (i, 2)), Ideal.Quotient.mk _ (X (i, 3)), by
    rw [← map_mul, ← map_mul, ← map_sub, ← sub_eq_zero, ← map_one (Ideal.Quotient.mk _), ← map_sub, Ideal.Quotient.eq_zero_iff_mem]
    exact Ideal.subset_span ⟨i, rfl⟩⟩

/-- the universal word map -/
noncomputable def U : FreeGroup (Fin n) →* SL2 (B0 𝕜 (n := n)) := FreeGroup.lift (gen 𝕜)

/-- the relations of the knot group and the upper triangular shape of the two elements -/
noncomputable def relIdeal : Ideal (B0 𝕜 (n := n)) :=
  Ideal.span ({x | ∃ r ∈ β.rels, x = (U 𝕜 r).a - 1 ∨ x = (U 𝕜 r).b ∨ x = (U 𝕜 r).c ∨ x = (U 𝕜 r).d - 1} ∪
    {(U 𝕜 lw).c, (U 𝕜 mw).c})

/-- the coordinate ring of the representations with the two elements upper triangular -/
abbrev RU := B0 𝕜 (n := n) ⧸ relIdeal 𝕜 β lw mw

/-- the universal representation -/
noncomputable def ρU : β.group →* SL2 (RU 𝕜 β lw mw) := by
  refine PresentedGroup.toGroup (f := fun i => SL2.map (Ideal.Quotient.mk _) (gen 𝕜 i)) ?_
  intro r hr
  have e : FreeGroup.lift (fun i => SL2.map (Ideal.Quotient.mk (relIdeal 𝕜 β lw mw)) (gen 𝕜 i)) r =
      SL2.map (Ideal.Quotient.mk _) (U 𝕜 r) := by
    have : FreeGroup.lift (fun i => SL2.map (Ideal.Quotient.mk (relIdeal 𝕜 β lw mw)) (gen 𝕜 i)) =
        (SL2.map (Ideal.Quotient.mk _)).comp (U 𝕜) := FreeGroup.ext_hom _ _ fun i => by simp [U]
    rw [this]; rfl
  rw [e]
  have m : ∀ x, x ∈ ({x | ∃ r ∈ β.rels, x = (U 𝕜 r).a - 1 ∨ x = (U 𝕜 r).b ∨ x = (U 𝕜 r).c ∨ x = (U 𝕜 r).d - 1} ∪
    {(U 𝕜 lw).c, (U 𝕜 mw).c} : Set _) → Ideal.Quotient.mk (relIdeal 𝕜 β lw mw) x = 0 := fun x hx =>
    Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span hx)
  ext
  · have := m _ (Or.inl ⟨r, hr, Or.inl rfl⟩); rw [map_sub, map_one, sub_eq_zero] at this; exact this
  · exact m _ (Or.inl ⟨r, hr, Or.inr (Or.inl rfl)⟩)
  · exact m _ (Or.inl ⟨r, hr, Or.inr (Or.inr (Or.inl rfl))⟩)
  · have := m _ (Or.inl ⟨r, hr, Or.inr (Or.inr (Or.inr rfl))⟩); rw [map_sub, map_one, sub_eq_zero] at this; exact this

theorem ρU_mk (w : FreeGroup (Fin n)) : ρU 𝕜 β lw mw (PresentedGroup.mk _ w) = SL2.map (Ideal.Quotient.mk _) (U 𝕜 w) := by
  have : (ρU 𝕜 β lw mw).comp (PresentedGroup.mk _) = (SL2.map (Ideal.Quotient.mk _)).comp (U 𝕜) :=
    FreeGroup.ext_hom _ _ fun i => by
      simp only [MonoidHom.comp_apply, U, FreeGroup.lift_apply_of]; exact PresentedGroup.toGroup.of _
  exact DFunLike.congr_fun this w

/-- the eigenvalue map `(l, m) ↦ (ρ(λ)₁₁, ρ(μ)₁₁)`, on coordinate rings -/
noncomputable def eig : MvPolynomial (Fin 2) 𝕜 →ₐ[𝕜] RU 𝕜 β lw mw :=
  aeval ![(ρU 𝕜 β lw mw (PresentedGroup.mk _ lw)).a, (ρU 𝕜 β lw mw (PresentedGroup.mk _ mw)).a]

end QOU.Core.MilnorK
