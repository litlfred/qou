import QOU.Transcendental.MathlibExt.Kesten.CoamenableSpectrum
import QOU.Transcendental.MathlibExt.Kesten.FaithfulNorm
import QOU.Transcendental.MathlibExt.Kesten.FaithfulHaar
import QOU.Transcendental.MathlibExt.Kesten.SpectrumOfCharacter
import Mathlib.Tactic.TFAE

/-!
# Kyed, Theorem 4.3 (Bédos, Murphy, Tuset): criteria for coamenability

A compact quantum group `(B, Δ)` is given by the algebra `A` of coefficients, a C*-algebra `B` with
a *-homomorphism `j : A → B` of dense image, and the Haar state `φ` on `B`. By the theorem of
Gelfand and Naimark `B` is an algebra of operators; here a faithful representation `σ` of `B` is
part of the data. These are equivalent:

* (i) the counit extends continuously to the reduced C*-algebra (`GNS.IsCoamenable`);
* (ii) the Haar state is faithful on `B` and the counit is bounded for the norm of `B`;
* (iii) the full norm and the reduced norm of `A` agree (`GNS.Amenable`): the natural map from the
  universal to the reduced C*-algebra is an isomorphism.

If the coefficients of a corepresentation `u` of dimension `n` generate `A`, they are equivalent to

* (iv) `n` is in the spectrum of `Re χ(u)` in the reduced C*-algebra.

*Why.* (i) and (iii) are equivalent by `isCoamenable_iff_mem_spectrum`. Under (iii) the norm of `B`,
which is between the reduced and the full norm (`norm_lam_le`), is the reduced one, and there the
Haar state is faithful (`eq_zero_of_haar_eq_zero`). If the Haar state is faithful on `B`, then `B`
has the reduced norm (`norm_eq_norm_lam`), so (ii) gives (i).

Archimedean step: T3 coamenable_tfae

-- Ref: [kyed2008-l2-betti-coamenable] Theorem 4.3
-/

set_option autoImplicit false

open Finset Coalgebra

namespace MathlibExt.CompactQuantumGroup

open PositiveHaarAlgebra

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable {G : CompactQuantumGroup.{u, v, w} A}

/-- **Kyed, Theorem 4.3.** Coamenability of a compact quantum group with C*-algebra `B`: the counit
extends to the reduced C*-algebra; the Haar state is faithful on `B` and the counit is bounded on
`B`; the universal and the reduced C*-algebra agree. For a compact matrix quantum group also: the
dimension of the fundamental corepresentation is in the spectrum of the real part of its character.

Cited result: arxiv-0704.1582v4#theorem:4.3 -/
theorem coamenable_tfae (V : G.GNS) {B : Type*} [CStarAlgebra B] (j : A →⋆ₐ[ℂ] B)
    (hj : DenseRange j)
    (φ : B →L[ℂ] ℂ) (hφ : ∀ a, φ (j a) = G.haar a) {H : Type u} [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] [CompleteSpace H] (σ : B →⋆ₐ[ℂ] (H →L[ℂ] H))
    (hσ : Function.Injective σ) :
    List.TFAE [V.IsCoamenable,
      (∀ b, φ (star b * b) = 0 → b = 0) ∧ ∃ e : B →L[ℂ] ℂ, ∀ a, e (j a) = counit (R := ℂ) a,
      V.Amenable] ∧
    ∀ (ι : Type w) [Fintype ι] [DecidableEq ι] (u : UnitaryCorep ℂ A ι), Generates u →
      (V.IsCoamenable ↔ (Fintype.card ι : ℂ) ∈ spectrum ℂ (V.toRed (reChar u.toCorep))) := by
  have h13 := (isCoamenable_iff_mem_spectrum V).2
  constructor
  · tfae_have 1 ↔ 3 := h13
    tfae_have 3 → 2 := by
      intro h
      have hn : ∀ a, ‖j a‖ = ‖V.lam a‖ := fun a => by
        refine le_antisymm ?_ (norm_lam_le V j φ hφ a)
        rw [← NonUnitalStarAlgHom.norm_map σ hσ (j a)]
        exact h H (σ.comp j) a
      refine ⟨eq_zero_of_haar_eq_zero V j hj φ hφ hn, ?_⟩
      obtain ⟨e, he⟩ := h13.2 h
      exact exists_functional_of_bound (j : A →ₗ[ℂ] B) (counit (R := ℂ)) ‖e‖ fun a => by
        rw [← he a]
        exact (e.le_opNorm _).trans_eq (congrArg (‖e‖ * ·) (hn a).symm)
    tfae_have 2 → 1 := by
      rintro ⟨hf, e, he⟩
      let L : A →ₗ[ℂ] V.Red :=
        { toFun := V.toRed
          map_add' := fun a b => Subtype.ext (map_add V.lam a b)
          map_smul' := fun c a => Subtype.ext (map_smul V.lam c a) }
      exact exists_functional_of_bound L (counit (R := ℂ)) ‖e‖ fun a => by
        rw [← he a]
        exact (e.le_opNorm _).trans_eq (congrArg (‖e‖ * ·) (norm_eq_norm_lam V j φ hφ hf a))
    tfae_finish
  · intro ι _ _ u hu
    exact h13.trans (amenable_iff_mem_spectrum V hu).2.1

end MathlibExt.CompactQuantumGroup
