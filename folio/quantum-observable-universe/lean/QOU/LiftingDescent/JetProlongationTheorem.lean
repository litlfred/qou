/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.TangentAlgebraTruncation
import MathlibExt.TangentGroupSemidirect
import MathlibExt.TangentHopfIntegral

/-!
# Jet prolongation (`prop:jet-prolongation`)

`A` is a commutative Hopf algebra over a commutative ring `R`, the coordinate algebra `𝒪(G)` of an
affine group, and `T(A) = Sym_A(Ω[A⁄R])` its tangent algebra. The clauses of the proposition:

1. **Truncation.** `T(A)` modulo degree at least two is the first jet module `J¹(A)`, compatibly
   with the two maps to and from `A`; `J¹(A) = A ⊕ Ω[A⁄R]`. For every commutative algebra `A`.
2. **Hopf structure and splitting.** `T(A)` is a commutative Hopf algebra, `ℓ` and `r` are maps of
   bialgebras and `r ∘ ℓ = id`.
3. **The tangent group.** `T(A)` represents `TG(B) = G(B[ε])`, and `TG(B) = Lie(G)(B) ⋊ G(B)`
   for the adjoint action, naturally in `B`; `Lie(G)(B) = Lie(G) ⊗ B` when `G` is smooth.
4. **No integral.** Over a field of characteristic zero, if `G` is of finite type and
   `dim G ≥ 1`, then `T(A)` has no nonzero left integral.

`jet_prolongation` states the clauses together. The proofs are in `MathlibExt`.
-/

open TensorProduct Coalgebra MathlibExt.AffineGroupPoints JetModuleSplitting

namespace QOU.LiftingDescent

universe u v w

variable (R : Type u) (A : Type v) [CommRing R] [CommRing A]

/-- **Truncation** (clause 1): an algebra isomorphism from `T(A)` modulo degree at least two onto
`J¹(A)`, matching the inclusions of `A`, the retractions onto `A` and the differentials. -/
theorem jet_prolongation_truncation [Algebra R A] :
    ∃ e : (TangentAlgebra R A ⧸ SymmetricAlgebra.degGeTwo A (Ω[A⁄R])) ≃ₐ[R] jetModule R A,
      (∀ a, e (Ideal.Quotient.mk _ (TangentAlgebra.incl R a)) = jetSection R A a) ∧
      (∀ a, e (Ideal.Quotient.mk _ (TangentAlgebra.diff R a)) =
        Ideal.Quotient.mk _ (1 ⊗ₜ[R] a - a ⊗ₜ[R] 1)) ∧
      ∀ x, jetRetract R A (e (Ideal.Quotient.mk _ x)) = TangentAlgebra.retr R x :=
  ⟨TangentAlgebra.truncEquivJet R A, TangentAlgebra.truncEquivJet_incl R A,
    TangentAlgebra.truncEquivJet_diff R A, TangentAlgebra.jetRetract_truncEquivJet R A⟩

/-- **The tangent group is `G ⋉ Lie(G)`** (clause 3): for every commutative `R`-algebra `B`, the
group of `B`-points of `T(𝒪(G))` is the semidirect product of `G(B)` with the additive group of
tangent vectors `Lie(G)(B)`, by `(v, g) ↦ (1 + ε v) · g`, for the adjoint action
`(g · v)(a) = Σ g(a₁) v(a₂) g(S a₃)`. -/
theorem jet_prolongation_semidirect [HopfAlgebra R A] (B : Type w) [CommRing B] [Algebra R B] :
    ∃ (Ad : Pts R A B →* MulAut (Multiplicative (HopfPoint.lie R A B)))
      (e : Multiplicative (HopfPoint.lie R A B) ⋊[Ad] Pts R A B ≃* Pts R (TangentAlgebra R A) B),
      (∀ g v, (Ad g (Multiplicative.ofAdd v)).toAdd.1 =
        convL (convL g.toAlgHom.toLinearMap v.1) (g⁻¹).toAlgHom.toLinearMap) ∧
      ∀ x, TangentGroup.pointsEquiv R A B (e x) =
        TangentGroup.expo R A B x.left * TangentGroup.zero R A B x.right :=
  ⟨_, TangentGroup.semidirectEquiv R A B, TangentGroup.conjAct_apply,
    TangentGroup.pointsEquiv_semidirectEquiv⟩

/-- **No integral** (clause 4). The hypotheses on `R` say that it is a field of characteristic
zero; over a field the freeness and projectivity hypotheses hold. If `dim G ≥ 1` then every left
integral on `T(𝒪(G))` is zero. -/
theorem jet_prolongation_no_integral [HopfAlgebra R A] [IsArtinianRing R] [IsDomain R] [CharZero R]
    [Algebra.FiniteType R A] [Module.Free R A]
    [Module.Projective R (HopfPoint.aug R A).Cotangent] (hd : 1 ≤ ringKrullDim A)
    (I : TangentAlgebra R A →ₗ[R] R)
    (hI : ∀ x : TangentAlgebra R A, TensorProduct.rid R _ (I.lTensor _ (comul x)) =
      algebraMap R _ (I x)) : I = 0 := by
  obtain ⟨v, hv, h0⟩ := HopfPoint.exists_ne_zero_of_one_le_dim R A hd
  exact TangentAlgebra.integral_eq_zero v (fun a b => hv a b) h0 I hI

/-- **Jet prolongation** (`prop:jet-prolongation`), all clauses. In the last one the hypotheses on
`R` say that it is a field of characteristic zero, and over a field the freeness and projectivity
hypotheses hold. -/
theorem jet_prolongation [HopfAlgebra R A] :
    (∃ e : (TangentAlgebra R A ⧸ SymmetricAlgebra.degGeTwo A (Ω[A⁄R])) ≃ₐ[R] jetModule R A,
      (∀ a, e (Ideal.Quotient.mk _ (TangentAlgebra.incl R a)) = jetSection R A a) ∧
      (∀ a, e (Ideal.Quotient.mk _ (TangentAlgebra.diff R a)) =
        Ideal.Quotient.mk _ (1 ⊗ₜ[R] a - a ⊗ₜ[R] 1)) ∧
      ∀ x, jetRetract R A (e (Ideal.Quotient.mk _ x)) = TangentAlgebra.retr R x) ∧
    (TangentAlgebra.retrHom R A).comp (TangentAlgebra.inclHom R A) = BialgHom.id R A ∧
    (∀ (B : Type w) [CommRing B] [Algebra R B],
      ∃ (Ad : Pts R A B →* MulAut (Multiplicative (HopfPoint.lie R A B)))
        (e : Multiplicative (HopfPoint.lie R A B) ⋊[Ad] Pts R A B ≃*
          Pts R (TangentAlgebra R A) B),
        (∀ g v, (Ad g (Multiplicative.ofAdd v)).toAdd.1 =
          convL (convL g.toAlgHom.toLinearMap v.1) (g⁻¹).toAlgHom.toLinearMap) ∧
        ∀ x, TangentGroup.pointsEquiv R A B (e x) =
          TangentGroup.expo R A B x.left * TangentGroup.zero R A B x.right) ∧
    ∀ [IsArtinianRing R] [IsDomain R] [CharZero R] [Algebra.FiniteType R A] [Module.Free R A]
      [Module.Projective R (HopfPoint.aug R A).Cotangent], 1 ≤ ringKrullDim A →
      ∀ I : TangentAlgebra R A →ₗ[R] R,
        (∀ x : TangentAlgebra R A, TensorProduct.rid R _ (I.lTensor _ (comul x)) =
          algebraMap R _ (I x)) → I = 0 :=
  ⟨jet_prolongation_truncation R A, TangentAlgebra.retrHom_comp_inclHom R A,
    fun B _ _ => jet_prolongation_semidirect R A B,
    fun hd I hI => jet_prolongation_no_integral R A hd I hI⟩

end QOU.LiftingDescent
