/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.HopfIntegralAntipode
import MathlibExt.TangentAlgebraTruncation
import MathlibExt.TangentGroupSemidirect
import MathlibExt.TangentHopfIntegral

/-!
# Jet prolongation (`prop:jet-prolongation`)

`A` is a commutative Hopf algebra over a commutative ring `R`, the coordinate algebra `𝒪(G)` of an
affine group, and `T(A) = Sym_A(Ω[A⁄R])` its tangent algebra. The clauses of the proposition:

1. **Truncation.** `T(A)` modulo degree at least two is the first jet module `J¹(A)`, compatibly
   with the two maps to and from `A`, for every commutative algebra `A`. That
   `J¹(A) = A ⊕ Ω[A⁄R]` with `Ω[A⁄R]` squaring to zero is `TangentAlgebra.jetEquivTrivSqZeroExt`.
2. **Hopf structure and splitting.** `T(A)` is a commutative Hopf algebra, `ℓ` and `r` are maps of
   bialgebras and `r ∘ ℓ = id`.
3. **The tangent group.** `T(A)` represents `TG(B) = G(B[ε])`, naturally in `B`; `ℓ` and `r` are the
   pull-backs along the projection `TG → G` and the zero section `G → TG`;
   `TG(B) = Lie(G)(B) ⋊ G(B)` for the adjoint action, naturally in `B`; and
   `Lie(G)(B) = Lie(G) ⊗ B` when the cotangent space at the identity is finite and projective,
   which holds when `G` is smooth (`jet_prolongation_lie_of_smooth`).
4. **No integral.** Over a field of characteristic zero, if `G` is of finite type and
   `dim G ≥ 1`, then `T(A)` has no nonzero integral, left or right.

`jet_prolongation` states the clauses together, apart from the two facts named above with their
own declarations.
-/

open TensorProduct Coalgebra MathlibExt.AffineGroupPoints JetModuleSplitting

namespace MathlibExt.JetProlongation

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

/-- **The tangent group, naturally** (clause 3): the bijection between the points of `T(A)` in `B`
and the points of `G` in `B[ε]` is natural in `B`, as are the inclusion of `Lie(G)(B)` and the zero
section; `ℓ` is the pull-back along the projection and `r` the pull-back along the zero section. -/
theorem jet_prolongation_natural [HopfAlgebra R A] (B : Type w) [CommRing B] [Algebra R B] :
    (∀ (B' : Type w) [CommRing B'] [Algebra R B'] (φ : B →ₐ[R] B'),
      (∀ F : Pts R (TangentAlgebra R A) B, TangentGroup.pointsEquiv R A B' (Pts.map φ F) =
        Pts.map (TangentGroup.dualMap φ) (TangentGroup.pointsEquiv R A B F)) ∧
      (∀ v : HopfPoint.lie R A B,
        TangentGroup.expo R A B' (Multiplicative.ofAdd (TangentGroup.lieMap φ v)) =
          Pts.map (TangentGroup.dualMap φ) (TangentGroup.expo R A B (Multiplicative.ofAdd v))) ∧
      ∀ g : Pts R A B, TangentGroup.zero R A B' (Pts.map φ g) =
        Pts.map (TangentGroup.dualMap φ) (TangentGroup.zero R A B g)) ∧
    (∀ F : Pts R (TangentAlgebra R A) B,
      Pts.map (TrivSqZeroExt.fstHom R B B) (TangentGroup.pointsEquiv R A B F) =
        F.toAlgHom.comp (TangentAlgebra.incl R)) ∧
    ∀ g : A →ₐ[R] B, TangentGroup.pointsEquiv R A B (g.comp (TangentAlgebra.retr R)) =
      Pts.map (TrivSqZeroExt.inlAlgHom R B B) g :=
  ⟨fun _ _ _ φ => ⟨TangentGroup.pointsEquiv_natural φ, TangentGroup.expo_natural φ,
    TangentGroup.zero_natural φ⟩, TangentGroup.fst_pointsEquiv, TangentGroup.pointsEquiv_comp_retr⟩

/-- **`Lie(G)(B) = Lie(G) ⊗ B` for `G` smooth over `R`** (clause 3), by `v ⊗ b ↦ (a ↦ v(a) b)`. -/
theorem jet_prolongation_lie_of_smooth (A : Type u) [CommRing A] [HopfAlgebra R A]
    [Algebra.Smooth R A] (B : Type w) [CommRing B] [Algebra R B] :
    ∃ e : HopfPoint.lie R A R ⊗[R] B ≃ₗ[R] HopfPoint.lie R A B,
      ∀ v b a, (e (v ⊗ₜ b)).1 a = v.1 a • b :=
  haveI := Algebra.Smooth.formallySmooth (R := R) (A := A)
  haveI := Algebra.Smooth.finitePresentation (R := R) (A := A)
  haveI := TangentGroup.projective_cotangent R A
  haveI := TangentGroup.finite_cotangent R A
  ⟨TangentGroup.lieBaseChange R A B, TangentGroup.lieBaseChange_tmul R A B⟩

/-- **No integral** (clause 4). The hypotheses on `R` say that it is a field of characteristic
zero; over a field the freeness and projectivity hypotheses hold. If `dim G ≥ 1` then every left
integral on `T(𝒪(G))` is zero, and so is every right integral. -/
theorem jet_prolongation_no_integral [HopfAlgebra R A] [IsArtinianRing R] [IsDomain R] [CharZero R]
    [Algebra.FiniteType R A] [Module.Free R A]
    [Module.Projective R (HopfPoint.aug R A).Cotangent] (hd : 1 ≤ ringKrullDim A)
    (I : TangentAlgebra R A →ₗ[R] R)
    (hI : (∀ x : TangentAlgebra R A, TensorProduct.rid R _ (I.lTensor _ (comul x)) =
        algebraMap R _ (I x)) ∨
      ∀ x : TangentAlgebra R A, TensorProduct.lid R _ (I.rTensor _ (comul x)) =
        algebraMap R _ (I x)) : I = 0 := by
  obtain ⟨v, hv, h0⟩ := HopfPoint.exists_ne_zero_of_one_le_dim R A hd
  have hl := TangentAlgebra.integral_eq_zero v (fun a b => hv a b) h0
  exact hI.elim (hl I) (HopfIntegralAntipode.rightIntegral_eq_zero hl I)

/-- **Jet prolongation** (`prop:jet-prolongation`). The cotangent space at the identity is finite and
projective when `G` is smooth over `R` (`jet_prolongation_lie_of_smooth`). In the last clause the hypotheses on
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
    (∀ (B : Type w) [CommRing B] [Algebra R B],
      (∀ (B' : Type w) [CommRing B'] [Algebra R B'] (φ : B →ₐ[R] B'),
        (∀ F : Pts R (TangentAlgebra R A) B, TangentGroup.pointsEquiv R A B' (Pts.map φ F) =
          Pts.map (TangentGroup.dualMap φ) (TangentGroup.pointsEquiv R A B F)) ∧
        (∀ v : HopfPoint.lie R A B,
          TangentGroup.expo R A B' (Multiplicative.ofAdd (TangentGroup.lieMap φ v)) =
            Pts.map (TangentGroup.dualMap φ) (TangentGroup.expo R A B (Multiplicative.ofAdd v))) ∧
        ∀ g : Pts R A B, TangentGroup.zero R A B' (Pts.map φ g) =
          Pts.map (TangentGroup.dualMap φ) (TangentGroup.zero R A B g)) ∧
      (∀ F : Pts R (TangentAlgebra R A) B,
        Pts.map (TrivSqZeroExt.fstHom R B B) (TangentGroup.pointsEquiv R A B F) =
          F.toAlgHom.comp (TangentAlgebra.incl R)) ∧
      ∀ g : A →ₐ[R] B, TangentGroup.pointsEquiv R A B (g.comp (TangentAlgebra.retr R)) =
        Pts.map (TrivSqZeroExt.inlAlgHom R B B) g) ∧
    (∀ [Module.Projective R (HopfPoint.aug R A).Cotangent]
      [Module.Finite R (HopfPoint.aug R A).Cotangent] (B : Type w) [CommRing B] [Algebra R B],
      ∃ e : HopfPoint.lie R A R ⊗[R] B ≃ₗ[R] HopfPoint.lie R A B,
        ∀ v b a, (e (v ⊗ₜ b)).1 a = v.1 a • b) ∧
    ∀ [IsArtinianRing R] [IsDomain R] [CharZero R] [Algebra.FiniteType R A] [Module.Free R A]
      [Module.Projective R (HopfPoint.aug R A).Cotangent], 1 ≤ ringKrullDim A →
      ∀ I : TangentAlgebra R A →ₗ[R] R,
        ((∀ x : TangentAlgebra R A, TensorProduct.rid R _ (I.lTensor _ (comul x)) =
            algebraMap R _ (I x)) ∨
          ∀ x : TangentAlgebra R A, TensorProduct.lid R _ (I.rTensor _ (comul x)) =
            algebraMap R _ (I x)) → I = 0 :=
  ⟨jet_prolongation_truncation R A, TangentAlgebra.retrHom_comp_inclHom R A,
    fun B _ _ => jet_prolongation_semidirect R A B,
    fun B _ _ => jet_prolongation_natural R A B,
    fun B _ _ => ⟨TangentGroup.lieBaseChange R A B, TangentGroup.lieBaseChange_tmul R A B⟩,
    fun hd I hI => jet_prolongation_no_integral R A hd I hI⟩

end MathlibExt.JetProlongation
