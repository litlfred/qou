import TwistedFrobeniusHopf.SweedlerAntipodeFromFrobenius

/-!
# Sweedler's algebra and the noncommutative first jet: the full statements

Each theorem states every item of one page, from the results of `SweedlerJet`, `SweedlerFrobenius`
and `SweedlerAntipodeFromFrobenius`, over any commutative ring.
-/

set_option autoImplicit false

namespace QOU.LiftingDescent

open TensorProduct

namespace Sweedler

variable (k : Type*) [CommRing k]

/-- **`prop:sweedler-hopf-algebra`.** `1, G, X, G X` span the algebra; it is a Hopf algebra with the
stated coproduct, counit and antipode; and it maps to a square-zero extension by exactly one algebra
map with the given values. -/
theorem sweedler_hopf_algebra :
    (G k * G k = 1 ∧ X k * X k = 0 ∧ X k * G k = -(G k * X k) ∧
      Submodule.span k {1, G k, X k, G k * X k} = ⊤) ∧
    ((Coalgebra.comul (R := k) (G k) = G k ⊗ₜ[k] G k ∧
        Coalgebra.comul (R := k) (X k) = X k ⊗ₜ[k] 1 + G k ⊗ₜ[k] X k ∧
        Coalgebra.counit (R := k) (G k) = 1 ∧ Coalgebra.counit (R := k) (X k) = 0 ∧
        (∀ a b : Sweedler k, Coalgebra.comul (R := k) (a * b) =
          Coalgebra.comul (R := k) a * Coalgebra.comul (R := k) b) ∧
        (∀ a b : Sweedler k, Coalgebra.counit (R := k) (a * b) =
          Coalgebra.counit (R := k) a * Coalgebra.counit (R := k) b)) ∧
      ((TensorProduct.assoc k (Sweedler k) (Sweedler k) (Sweedler k) ∘ₗ
          (Coalgebra.comul (R := k)).rTensor (Sweedler k) ∘ₗ Coalgebra.comul (R := k) =
            (Coalgebra.comul (R := k)).lTensor (Sweedler k) ∘ₗ Coalgebra.comul (R := k)) ∧
        (∀ a : Sweedler k, (Coalgebra.counit (R := k)).rTensor (Sweedler k)
          (Coalgebra.comul (R := k) a) = 1 ⊗ₜ[k] a) ∧
        ∀ a : Sweedler k, (Coalgebra.counit (R := k)).lTensor (Sweedler k)
          (Coalgebra.comul (R := k) a) = a ⊗ₜ[k] 1) ∧
      (antipode k 1 = 1 ∧ antipode k (G k) = G k ∧ antipode k (X k) = -(G k * X k) ∧
        antipode k (G k * X k) = X k ∧
        ∀ a b, antipode k (a * b) = antipode k b * antipode k a) ∧
      LinearMap.mul' k (Sweedler k) ∘ₗ (antipode k).rTensor (Sweedler k) ∘ₗ
          Coalgebra.comul (R := k) (A := Sweedler k) =
        Algebra.linearMap k (Sweedler k) ∘ₗ Coalgebra.counit (R := k) (A := Sweedler k) ∧
      LinearMap.mul' k (Sweedler k) ∘ₗ (antipode k).lTensor (Sweedler k) ∘ₗ
          Coalgebra.comul (R := k) (A := Sweedler k) =
        Algebra.linearMap k (Sweedler k) ∘ₗ Coalgebra.counit (R := k) (A := Sweedler k)) ∧
    ∀ {A M : Type*} [Ring A] [Algebra k A] [AddCommGroup M] [Module k M] [Module A M]
      [Module Aᵐᵒᵖ M] [SMulCommClass A Aᵐᵒᵖ M] [IsScalarTower k A M] [IsScalarTower k Aᵐᵒᵖ M]
      (g : A) (m : M), g * g = 1 → MulOpposite.op g • m = -(g • m) →
      (∃! f : Sweedler k →ₐ[k] TrivSqZeroExt A M,
        f (G k) = TrivSqZeroExt.inl g ∧ f (X k) = TrivSqZeroExt.inr m) ∧
      ∀ f : Sweedler k →ₐ[k] TrivSqZeroExt A M, f (X k) = TrivSqZeroExt.inr m → (f (X k)).fst = 0 :=
  ⟨⟨G_mul_G k, X_mul_X k, X_mul_G k, span_basisSet k⟩,
    ⟨⟨coalgebra_comul_G, coalgebra_comul_X, coalgebra_counit_G, coalgebra_counit_X,
        Bialgebra.comul_mul, Bialgebra.counit_mul⟩,
      ⟨Coalgebra.coassoc, Coalgebra.rTensor_counit_comul, Coalgebra.lTensor_counit_comul⟩,
      ⟨antipode_one k, antipode_G k, antipode_X k, antipode_GX k, antipode_mul k⟩, antipode_laws⟩,
    fun g m hg hm => ⟨⟨toJet g m hg hm, ⟨toJet_G .., toJet_X ..⟩, fun _ hf =>
      algHom_ext (hf.1.trans (toJet_G ..).symm) (hf.2.trans (toJet_X ..).symm)⟩,
      fun _ hf => by rw [hf, TrivSqZeroExt.fst_inr]⟩⟩

/-- **`prop:sweedler-frobenius-nakayama`.** The coefficient of `G X` is a nondegenerate form, which is
symmetric up to the involution `ν` and not symmetric; if `2` is a unit, every symmetric form has `X`
in its radical. -/
theorem sweedler_frobenius_nakayama :
    (∀ a b c d : k, frob k (a • 1 + b • G k + c • X k + d • (G k * X k)) = d) ∧
    (∀ a b c d a' b' c' d' : k,
      frob k ((a • 1 + b • G k + c • X k + d • (G k * X k)) *
        (a' • 1 + b' • G k + c' • X k + d' • (G k * X k))) = a * d' + b * c' - c * b' + d * a') ∧
    ((∀ x, (∀ y, frob k (x * y) = 0) → x = 0) ∧ ∀ y, (∀ x, frob k (x * y) = 0) → y = 0) ∧
    (nakayama k (G k) = -G k ∧ nakayama k (X k) = -X k ∧ (∀ x, nakayama k (nakayama k x) = x) ∧
      ∀ x y, frob k (x * y) = frob k (y * nakayama k x)) ∧
    (frob k (G k * X k) = 1 ∧ frob k (X k * G k) = -1) ∧
    (Nontrivial k → IsUnit (2 : k) → X k ≠ 0 ∧ ∀ μ : Sweedler k →ₗ[k] k,
      (∀ x y, μ (x * y) = μ (y * x)) → ∀ y, μ (y * X k) = 0) :=
  ⟨frob_coords k, frob_mul_coords k, ⟨frob_nondegenerate_left k, frob_nondegenerate_right k⟩,
    ⟨lift_G .., lift_X .., nakayama_nakayama k, frob_mul_eq_frob_mul_nakayama k⟩, frob_GX_XG k,
    fun _ h2 => ⟨fun h => one_ne_zero (α := k) (by rw [← frob_GX k, h, mul_zero, map_zero]),
      fun μ hμ => symm_form_kills_X k h2 μ hμ⟩⟩

/-- **`prop:sweedler-antipode-from-frobenius`.** `Λ = X + G X` absorbs the generators, `λ(Λ) = 1`, and
`S(a) = ∑ Λ₍₁₎ λ(a Λ₍₂₎)`; the square of the antipode is conjugation by `G`. -/
theorem sweedler_antipode_from_frobenius :
    (G k * Λ k = counit (G k) • Λ k ∧ X k * Λ k = counit (X k) • Λ k ∧ frob k (Λ k) = 1) ∧
    Coalgebra.comul (R := k) (Λ k) =
      X k ⊗ₜ[k] 1 + G k ⊗ₜ[k] X k + (G k * X k) ⊗ₜ[k] G k + 1 ⊗ₜ[k] (G k * X k) ∧
    (∀ a, antipode k a = frob k a • X k + frob k (a * X k) • G k +
        frob k (a * G k) • (G k * X k) + frob k (a * (G k * X k)) • 1 ∧
      antipode k a = TensorProduct.rid k (Sweedler k)
        ((frob k ∘ₗ LinearMap.mulLeft k a).lTensor (Sweedler k) (Coalgebra.comul (R := k) (Λ k)))) ∧
    (∀ a, antipode k (antipode k a) = G k * a * G k) ∧ antipode k (antipode k (X k)) = -X k := by
  have h : ∀ a, antipode k a = frob k a • X k + frob k (a * X k) • G k +
      frob k (a * G k) • (G k * X k) + frob k (a * (G k * X k)) • 1 := fun a => by
    rw [antipode_eq_frobenius]; rfl
  refine ⟨⟨(isLeftIntegral_Λ k).1, (isLeftIntegral_Λ k).2, frob_Λ k⟩, comul_Λ k,
    fun a => ⟨h a, ?_⟩, antipode_sq_eq_conj k, antipode_sq_X k⟩
  rw [h, show Coalgebra.comul (R := k) (Λ k) = _ from comul_Λ k]
  simp only [map_add, LinearMap.lTensor_tmul, TensorProduct.rid_tmul, LinearMap.comp_apply,
    LinearMap.mulLeft_apply, mul_one]

end Sweedler

/-- **`prop:noncommutative-jet`.** The square-zero extension retracts onto the ring; a square-zero
element that is skew-primitive for an anticommuting `g` is consistent; and the differential of an
involution anticommutes with it. -/
theorem noncommutative_jet :
    (∀ (A M : Type*) [Ring A] [AddCommGroup M] [Module A M] [Module Aᵐᵒᵖ M] [SMulCommClass A Aᵐᵒᵖ M],
      ∃ (l : A →+* TrivSqZeroExt A M) (r : TrivSqZeroExt A M →+* A),
        (∀ a, l a = TrivSqZeroExt.inl a) ∧ (∀ x, r x = x.fst) ∧ r.comp l = RingHom.id A ∧
        ∀ m : M, (TrivSqZeroExt.inr m : TrivSqZeroExt A M) * TrivSqZeroExt.inr m = 0) ∧
    (∀ (k B : Type*) [CommRing k] [Ring B] [Algebra k B] (x g : B), g * x = -(x * g) → x * x = 0 →
      (x ⊗ₜ[k] (1 : B) + g ⊗ₜ x) * (x ⊗ₜ[k] (1 : B) + g ⊗ₜ x) = 0) ∧
    ∀ (k A : Type*) [CommRing k] [Ring A] [Algebra k A] (g : A), g * g = 1 →
      LinearMap.mul' k A ((1 : A) ⊗ₜ g - g ⊗ₜ 1) = 0 ∧
      (g ⊗ₜ[k] (1 : A)) * ((1 : A) ⊗ₜ g - g ⊗ₜ 1) +
        ((1 : A) ⊗ₜ g - g ⊗ₜ 1) * ((1 : A) ⊗ₜ[k] g) = 0 :=
  ⟨fun A M _ _ _ _ _ => ⟨TrivSqZeroExt.inlHom A M,
      { toFun := TrivSqZeroExt.fst, map_one' := rfl, map_zero' := rfl
        map_mul' := TrivSqZeroExt.fst_mul, map_add' := fun _ _ => rfl },
      fun _ => rfl, fun _ => rfl, rfl, fun m => TrivSqZeroExt.inr_mul_inr A m m⟩,
    fun _ _ _ _ _ x g h hx => by
      simp only [add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul, hx, h,
        zero_tmul, tmul_zero, zero_add, add_zero, neg_tmul, neg_add_cancel],
    fun _ _ _ _ _ g hg => ⟨by simp, by
      simp only [mul_sub, sub_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul, hg]
      abel⟩⟩

end QOU.LiftingDescent
