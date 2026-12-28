/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.MixedInvariants.Criterion
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# The singlet criterion for the special unitary group

A form in `a` vectors and `b` covectors of `ℂ^N`, nonzero and invariant under `SU(N)`, exists if and only if `a ≡ b` modulo `N`
(`exists_specialUnitary_invariant_iff`). The special unitary group contains the scalars `z` with `z^N = 1`.
-/

set_option autoImplicit false

universe u

namespace MathlibExt.MixedInvariants

/-- Two powers of a primitive root agree only if the exponents agree modulo the order. -/
theorem modEq_of_pow_eq {z : ℂ} {N a b : ℕ} (hz : IsPrimitiveRoot z N) (hz0 : z ≠ 0) (h : z ^ a = z ^ b) : a ≡ b [MOD N] := by
  have key : ∀ {c d : ℕ}, c ≤ d → z ^ c = z ^ d → c ≡ d [MOD N] := fun {c d} hcd h => by
    refine (Nat.modEq_iff_dvd' hcd).2 (hz.dvd_of_pow_eq_one _ (mul_left_cancel₀ (pow_ne_zero c hz0) ?_))
    rw [← pow_add, Nat.add_sub_cancel' hcd, mul_one, h]
  rcases le_total a b with hab | hab
  · exact key hab h
  · exact (key hab h.symm).symm

/-- The automorphisms of `ℂ^ι` that preserve the length and have determinant one. -/
def specialUnitary (ι : Type) [Fintype ι] : Set ((ι → ℂ) ≃ₗ[ℂ] (ι → ℂ)) :=
  {g | LinearMap.det (g : (ι → ℂ) →ₗ[ℂ] ι → ℂ) = 1 ∧ ∀ v, ∑ i, Complex.normSq (g v i) = ∑ i, Complex.normSq (v i)}

/-- **The singlet criterion for `SU(N)`.** -/
theorem exists_specialUnitary_invariant_iff {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι] (a b : ℕ) :
    (∃ t : Coeff ℂ ι (Fin a) (Fin b), t ≠ 0 ∧ ∀ g ∈ specialUnitary ι, ∀ v φ,
        value ℂ t (fun k => g (v k)) (fun l => φ l ∘ₗ (g.symm : (ι → ℂ) →ₗ[ℂ] ι → ℂ)) = value ℂ t v φ) ↔
      (a : ZMod (Fintype.card ι)) = b := by
  have hN : Fintype.card ι ≠ 0 := Fintype.card_ne_zero
  haveI : NeZero (Fintype.card ι) := ⟨hN⟩
  obtain ⟨z, hz⟩ := HasEnoughRootsOfUnity.exists_primitiveRoot ℂ (Fintype.card ι)
  have hz0 : z ≠ 0 := hz.ne_zero hN
  have hn : Complex.normSq z = 1 := by
    have h := congrArg Complex.normSq hz.pow_eq_one
    rw [map_pow, map_one] at h
    exact (pow_eq_one_iff_of_nonneg (Complex.normSq_nonneg z) hN).1 h
  refine exists_invariant_iff_of_scalar (G := specialUnitary ι) (fun g hg => hg.1) (z := z) (w := z⁻¹) (mul_inv_cancel₀ hz0) ?_ a b ?_
  · refine ⟨(det_scalarAut _).trans hz.pow_eq_one, fun v => Finset.sum_congr rfl fun i _ => ?_⟩
    change Complex.normSq (z * v i) = _
    rw [Complex.normSq_mul, hn, one_mul]
  · intro hab x hx
    refine (mul_eq_zero.1 hx).resolve_left fun h => hab ?_
    exact (ZMod.natCast_eq_natCast_iff a b _).2 (modEq_of_pow_eq hz hz0 (sub_eq_zero.1 h))

/-- **Every item of `prop:singlet-criterion`.** (1) Over a nonzero commutative ring, a nonzero invariant form in `a` vectors and `b`
covectors of rank `N ≥ 1` exists if and only if `a ≡ b` modulo `N`. (2) The same holds over `ℂ` for the forms that are invariant under
the special unitary group. -/
theorem singlet_criterion_every_item {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι] (a b : ℕ) :
    (∀ {R : Type u} [CommRing R] [Nontrivial R],
      (∃ t : Coeff R ι (Fin a) (Fin b), Invariant t ∧ t ≠ 0) ↔ a ≡ b [MOD Fintype.card ι]) ∧
    ((∃ t : Coeff ℂ ι (Fin a) (Fin b), t ≠ 0 ∧ ∀ g ∈ specialUnitary ι, ∀ v φ,
        value ℂ t (fun k => g (v k)) (fun l => φ l ∘ₗ (g.symm : (ι → ℂ) →ₗ[ℂ] ι → ℂ)) = value ℂ t v φ) ↔
      a ≡ b [MOD Fintype.card ι]) :=
  ⟨(exists_invariant_iff a b).trans (ZMod.natCast_eq_natCast_iff a b _),
    (exists_specialUnitary_invariant_iff a b).trans (ZMod.natCast_eq_natCast_iff a b _)⟩

end MathlibExt.MixedInvariants
