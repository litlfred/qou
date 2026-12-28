import TwistedFrobeniusHopf.JetGroupLikeNoBialgebra

/-!
# The jet objects of the additive and the multiplicative group carry no bialgebra structure

Each theorem states every item of one page, from the results of `JetNoBialgebra` and
`JetGroupLikeNoBialgebra`. `Intertwines k S Δ ΔS` says that both sections of `J¹(S)` carry `ΔS` to `Δ`.
-/

set_option autoImplicit false

namespace QOU.LiftingDescent

open _root_.JetModuleSplitting TensorProduct

/-- Both sections `S → J¹(S)` intertwine the comultiplications `ΔS` and `Δ`. -/
def Intertwines (k S : Type*) [CommRing k] [CommRing S] [Algebra k S]
    (Δ : jetModule k S →ₗ[k] jetModule k S ⊗[k] jetModule k S) (ΔS : S →ₗ[k] S ⊗[k] S) : Prop :=
  (∀ a, Δ (jetSection k S a) =
    TensorProduct.map (jetSection k S).toLinearMap (jetSection k S).toLinearMap (ΔS a)) ∧
  ∀ a, Δ (jetSectionRight k S a) =
    TensorProduct.map (jetSectionRight k S).toLinearMap (jetSectionRight k S).toLinearMap (ΔS a)

/-- The group-like case of the obstruction, for a pair of intertwined comultiplications. -/
theorem Intertwines.two_eq_zero {k S : Type*} [CommRing k] [CommRing S] [Algebra k S]
    {Δ : jetModule k S →ₗ[k] jetModule k S ⊗[k] jetModule k S} {ΔS : S →ₗ[k] S ⊗[k] S}
    (hi : Intertwines k S Δ ΔS) (hm : ∀ a b, Δ (a * b) = Δ a * Δ b) (h1 : ΔS 1 = 1 ⊗ₜ 1) {g g' : S}
    (hgg : g' * g = 1) (hg : ΔS g = g ⊗ₜ g) (hg' : ΔS g' = g' ⊗ₜ g') (D : S →ₗ[k] S)
    (hD : ∀ a b, D (a * b) = a * D b + b * D a) (φ : S →ₗ[k] k) (hφ : φ (g' * D g) ^ 2 = 1) :
    (2 : k) = 0 := by
  refine two_eq_zero_of_groupLike k Δ hm ΔS h1 hi.1 hi.2 g g' hgg hg hg' D hD φ ?_
  have hD1 : D 1 = 0 := by
    have := hD 1 1
    simpa using this
  have h : derivFunctional D (g' ⊗ₜ[k] g - 1 ⊗ₜ 1) = g' * D g := by
    simp [derivFunctional, hD1]
  rw [h, ← pow_two, hφ]

open LaurentPolynomial in
theorem laurentIntegral_euler (k : Type*) [CommRing k] :
    laurentIntegral k ((T (-1) : k[T;T⁻¹]) * laurentEuler k (T 1)) ^ 2 = 1 := by
  have h : laurentEuler k (T 1) = T 1 := (laurentEuler_T k 1).trans (by rw [Int.cast_one, one_smul])
  have h' : (T (-1) : k[T;T⁻¹]) * T 1 = 1 := by rw [← T_add, neg_add_cancel, T_zero]
  rw [h, h', laurent_integral_one, one_pow]

open LaurentPolynomial in
theorem not_intertwines_laurent (k : Type*) [CommRing k] (h2 : (2 : k) ≠ 0)
    (Δ : jetModule k k[T;T⁻¹] →ₗ[k] jetModule k k[T;T⁻¹] ⊗[k] jetModule k k[T;T⁻¹])
    (hm : ∀ a b, Δ (a * b) = Δ a * Δ b) : ¬ Intertwines k k[T;T⁻¹] Δ Coalgebra.comul := fun hi => by
  have h1 : Coalgebra.comul (R := k) (1 : k[T;T⁻¹]) = 1 ⊗ₜ 1 := by rw [← T_zero, comul_T]
  have h' : (T (-1) : k[T;T⁻¹]) * T 1 = 1 := by rw [← T_add, neg_add_cancel, T_zero]
  exact h2 (hi.two_eq_zero hm h1 h' (comul_T 1) (comul_T (-1)) (laurentEuler k) (laurentEuler_mul k)
    (laurentIntegral k) (laurentIntegral_euler k))

/-- **`prop:jet-no-bialgebra-primitive`.** -/
theorem jet_no_bialgebra_primitive (k : Type*) [CommRing k] :
    (∀ (B : Type*) [Ring B] [Algebra k B] [Module.Projective k B] [IsReduced k],
      (2 : k) ∈ nonZeroDivisors k → ∀ (Δ : B →ₗ[k] B ⊗[k] B) (y : B),
        Δ (y * y) = Δ y * Δ y → Δ y = y ⊗ₜ 1 + 1 ⊗ₜ y → y * y = 0 → y = 0) ∧
    (∀ (S : Type*) [CommRing S] [Algebra k S] [IsReduced k] [Module.Projective k (jetModule k S)],
      (2 : k) ∈ nonZeroDivisors k → ∀ (Δ : jetModule k S →ₗ[k] jetModule k S ⊗[k] jetModule k S)
        (ΔS : S →ₗ[k] S ⊗[k] S), (∀ a b, Δ (a * b) = Δ a * Δ b) → Intertwines k S Δ ΔS →
        ∀ x : S, ΔS x = x ⊗ₜ 1 + 1 ⊗ₜ x →
          (x ⊗ₜ[k] (1 : S) - 1 ⊗ₜ x) ∈ KaehlerDifferential.ideal k S ^ 2) ∧
    (Nontrivial k → ((Polynomial.X : Polynomial k) ⊗ₜ[k] (1 : Polynomial k) - 1 ⊗ₜ Polynomial.X) ∉
      KaehlerDifferential.ideal k (Polynomial k) ^ 2) ∧
    ((2 : k) ≠ 0 → ∀ (Δ : jetModule k (Polynomial k) →ₗ[k]
          jetModule k (Polynomial k) ⊗[k] jetModule k (Polynomial k))
        (ΔS : Polynomial k →ₗ[k] Polynomial k ⊗[k] Polynomial k), (∀ a b, Δ (a * b) = Δ a * Δ b) →
        ΔS Polynomial.X = Polynomial.X ⊗ₜ 1 + 1 ⊗ₜ Polynomial.X →
        ¬ Intertwines k (Polynomial k) Δ ΔS) :=
  ⟨fun _ _ _ _ _ h2 Δ y => eq_zero_of_primitive_sq_eq_zero h2 Δ y,
    fun S _ _ _ _ h2 Δ ΔS hm hi x hx => primitive_mem_sq_of_sections k S h2 Δ hm ΔS hi.1 hi.2 x hx,
    fun _ => X_tmul_sub_not_mem_sq k,
    fun h2 Δ ΔS hm hX hi => jet_polynomial_no_bialgebra_ring k h2 Δ hm ΔS hX hi.1 hi.2⟩

/-- The obstruction for a group-like unit and for a primitive element. -/
theorem jet_no_bialgebra_cases (k : Type*) [CommRing k] :
    (∀ (S : Type*) [CommRing S] [Algebra k S]
      (Δ : jetModule k S →ₗ[k] jetModule k S ⊗[k] jetModule k S) (ΔS : S →ₗ[k] S ⊗[k] S),
      (∀ a b, Δ (a * b) = Δ a * Δ b) → Intertwines k S Δ ΔS →
      (ΔS 1 = 1 ⊗ₜ 1 → ∀ g g' : S, g' * g = 1 → ΔS g = g ⊗ₜ g → ΔS g' = g' ⊗ₜ g' →
        ∀ (D : Derivation k S S) (φ : S →ₗ[k] k), φ (g' * D g) ^ 2 = 1 → (2 : k) = 0) ∧
      ∀ x : S, ΔS x = x ⊗ₜ 1 + 1 ⊗ₜ x →
        ∀ (D : Derivation k S S) (φ : S →ₗ[k] k), φ (D x) ^ 2 = 1 → (2 : k) = 0) := by
  refine fun S _ _ Δ ΔS hm hi => ⟨fun h1 g g' hgg hg hg' D φ hφ => ?_, fun x hx D φ hφ => ?_⟩
  · exact hi.two_eq_zero hm h1 hgg hg hg' D.toLinearMap (fun a b => by simp) φ hφ
  · refine two_eq_zero_of_primitive k Δ hm ΔS hi.1 hi.2 x hx D.toLinearMap (fun a b => by simp) φ ?_
    have h : derivFunctional D.toLinearMap (x ⊗ₜ[k] 1 - 1 ⊗ₜ x) = -D x := by
      simp [derivFunctional]
    rw [h, map_neg, neg_mul_neg, ← pow_two, hφ]

/-- The coefficient of `T 0` is a normalised two-sided invariant integral. -/
theorem laurent_integral (k : Type*) [CommRing k] :
    ((∀ n : ℤ, laurentIntegral k (LaurentPolynomial.T n) = if n = 0 then 1 else 0) ∧
      laurentIntegral k 1 = 1 ∧
      (∀ a : LaurentPolynomial k, TensorProduct.rid k (LaurentPolynomial k)
        ((laurentIntegral k).lTensor (LaurentPolynomial k) (Coalgebra.comul (R := k) a)) =
          algebraMap k (LaurentPolynomial k) (laurentIntegral k a)) ∧
      ∀ a : LaurentPolynomial k, TensorProduct.lid k (LaurentPolynomial k)
        ((laurentIntegral k).rTensor (LaurentPolynomial k) (Coalgebra.comul (R := k) a)) =
          algebraMap k (LaurentPolynomial k) (laurentIntegral k a)) :=
  ⟨laurentIntegral_T k, laurent_integral_one k, laurent_integral_right_invariant k,
    laurent_integral_left_invariant k⟩

/-- **`prop:jet-no-bialgebra-group-like`.** -/
theorem jet_no_bialgebra_group_like (k : Type*) [CommRing k] :
    (∀ (S : Type*) [CommRing S] [Algebra k S]
      (Δ : jetModule k S →ₗ[k] jetModule k S ⊗[k] jetModule k S) (ΔS : S →ₗ[k] S ⊗[k] S),
      (∀ a b, Δ (a * b) = Δ a * Δ b) → Intertwines k S Δ ΔS →
      (ΔS 1 = 1 ⊗ₜ 1 → ∀ g g' : S, g' * g = 1 → ΔS g = g ⊗ₜ g → ΔS g' = g' ⊗ₜ g' →
        ∀ (D : Derivation k S S) (φ : S →ₗ[k] k), φ (g' * D g) ^ 2 = 1 → (2 : k) = 0) ∧
      ∀ x : S, ΔS x = x ⊗ₜ 1 + 1 ⊗ₜ x →
        ∀ (D : Derivation k S S) (φ : S →ₗ[k] k), φ (D x) ^ 2 = 1 → (2 : k) = 0) ∧
    ((2 : k) ≠ 0 →
      (∀ Δ : jetModule k (LaurentPolynomial k) →ₗ[k]
          jetModule k (LaurentPolynomial k) ⊗[k] jetModule k (LaurentPolynomial k),
        (∀ a b, Δ (a * b) = Δ a * Δ b) → ¬ Intertwines k (LaurentPolynomial k) Δ Coalgebra.comul) ∧
      ∀ (Δ : jetModule k (Polynomial k) →ₗ[k]
          jetModule k (Polynomial k) ⊗[k] jetModule k (Polynomial k))
        (ΔS : Polynomial k →ₗ[k] Polynomial k ⊗[k] Polynomial k), (∀ a b, Δ (a * b) = Δ a * Δ b) →
        ΔS Polynomial.X = Polynomial.X ⊗ₜ 1 + 1 ⊗ₜ Polynomial.X →
        ¬ Intertwines k (Polynomial k) Δ ΔS) ∧
    ((∀ n : ℤ, laurentIntegral k (LaurentPolynomial.T n) = if n = 0 then 1 else 0) ∧
      laurentIntegral k 1 = 1 ∧
      (∀ a : LaurentPolynomial k, TensorProduct.rid k (LaurentPolynomial k)
        ((laurentIntegral k).lTensor (LaurentPolynomial k) (Coalgebra.comul (R := k) a)) =
          algebraMap k (LaurentPolynomial k) (laurentIntegral k a)) ∧
      ∀ a : LaurentPolynomial k, TensorProduct.lid k (LaurentPolynomial k)
        ((laurentIntegral k).rTensor (LaurentPolynomial k) (Coalgebra.comul (R := k) a)) =
          algebraMap k (LaurentPolynomial k) (laurentIntegral k a)) ∧
    ∀ (S : Type*) [Ring S] [Algebra k S] (ΔS : S →ₗ[k] S ⊗[k] S) (x : S),
      ΔS x = x ⊗ₜ 1 + 1 ⊗ₜ x → (∀ r : k, r • x = 0 → r = 0) → ∀ φ : S →ₗ[k] k,
        (∀ a, TensorProduct.rid k S (φ.lTensor S (ΔS a)) = algebraMap k S (φ a)) → φ 1 = 0 :=
  ⟨jet_no_bialgebra_cases k, fun h2 => ⟨not_intertwines_laurent k h2,
      fun Δ ΔS hm hX hi => jet_polynomial_no_bialgebra_ring k h2 Δ hm ΔS hX hi.1 hi.2⟩,
    laurent_integral k,
    fun _ _ _ ΔS x hx hx0 φ hφ => integral_one_eq_zero_of_primitive ΔS φ x hx hx0 hφ⟩

end QOU.LiftingDescent
