import QOU.MathlibExt.RiemannHurwitz.TransitiveSignature
import QOU.MathlibExt.FunctionFieldGenus.Valuations
import Mathlib.RingTheory.IntegralClosure.IntegralRestrict

/-!
# The fibres of a Galois extension of function fields are the orbits of its group

Let `E / F` be a Galois extension of function fields over `k`. `under P` is the place of `F` below
a place `P` of `E`.

* `under_eq_of_comp`: if `P' = P ∘ σ` for an automorphism `σ` over `F`, then `under P' = under P`.
* `exists_comp_of_under_eq`: places with the same place below differ by an automorphism over `F`.
* `ncard_fibre`: `fibreCard v` is the number of places `P` with `under P = v`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain Ideal

namespace RiemannRoch

section dedekind

variable {A B K L : Type*} [CommRing A] [IsDedekindDomain A] [CommRing B] [IsDedekindDomain B]
  [Algebra A B] [NoZeroSMulDivisors A B] [Module.Finite A B] [Field K] [Field L] [Algebra A K]
  [IsFractionRing A K] [Algebra B L] [IsFractionRing B L] [Algebra K L] [Algebra A L]
  [IsScalarTower A B L] [IsScalarTower A K L] [FiniteDimensional K L]

theorem mem_iff_ord_pos (P : HeightOneSpectrum B) {b : B} (hb : b ≠ 0) :
    b ∈ P.asIdeal ↔ 0 < ord L P (algebraMap B L b) := by
  constructor
  · intro h
    have := one_le_ord_of_mem (K := L) P hb h
    omega
  · intro h
    by_contra hn
    rw [ord_eq_zero_of_not_mem P hn] at h
    omega

theorem below_eq_of_comp {P P' : HeightOneSpectrum B} (σ : L ≃ₐ[K] L)
    (h : ∀ x : L, x ≠ 0 → ord L P' x = ord L P (σ x)) : below A P' = below A P := by
  refine HeightOneSpectrum.ext (Ideal.ext fun a => ?_)
  change algebraMap A B a ∈ P'.asIdeal ↔ algebraMap A B a ∈ P.asIdeal
  by_cases ha : a = 0
  · rw [ha, map_zero]; exact iff_of_true (zero_mem _) (zero_mem _)
  have hb : algebraMap A B a ≠ 0 :=
    (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective A B)).2 ha
  have hx : algebraMap B L (algebraMap A B a) ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective B L)).2 hb
  have e : σ (algebraMap B L (algebraMap A B a)) = algebraMap B L (algebraMap A B a) := by
    rw [← IsScalarTower.algebraMap_apply A B L, IsScalarTower.algebraMap_apply A K L, σ.commutes]
  rw [mem_iff_ord_pos (L := L) P' hb, mem_iff_ord_pos (L := L) P hb, h _ hx, e]

theorem exists_comp_of_below_eq [IsGalois K L] {P P' : HeightOneSpectrum B}
    (h : below A P' = below A P) :
    ∃ σ : L ≃ₐ[K] L, ∀ x : L, x ≠ 0 → ord L P' x = ord L P (σ x) := by
  haveI : IsIntegralClosure B A L := IsIntegralClosure.of_isIntegrallyClosed B A L
  haveI := (below A P).isMaximal
  haveI : P'.asIdeal.LiesOver (below A P).asIdeal := h ▸ inferInstance
  haveI := P.isPrime
  haveI := P'.isPrime
  letI := IsIntegralClosure.MulSemiringAction A K L B
  haveI : IsGaloisGroup Gal(L/K) A B := IsGaloisGroup.of_isFractionRing _ _ _ K L
  obtain ⟨σ, hs⟩ := exists_smul_eq_of_isGaloisGroup (below A P).asIdeal P'.asIdeal P.asIdeal
    Gal(L/K)
  let τ : B ≃ₐ[A] B := galRestrict A K L B σ
  have hτ : Ideal.map τ P'.asIdeal = P.asIdeal := hs
  have hσ : ∀ b : B, σ (algebraMap B L b) = algebraMap B L (τ b) := fun b => by
    exact (algebraMap_galRestrict_apply A (B := B) σ b).symm
  refine ⟨σ, ?_⟩
  have hν : IsNormVal fun x => ord L P (σ x) :=
    { mul := fun x y hx hy => by
        rw [map_mul,
          (isNormVal_ord P).mul _ _ ((_root_.map_ne_zero σ).2 hx) ((_root_.map_ne_zero σ).2 hy)]
      add := fun x y hx hy hxy => by
        have := (isNormVal_ord (K := L) P).add _ _ ((_root_.map_ne_zero σ).2 hx)
          ((_root_.map_ne_zero σ).2 hy)
          (by rw [← map_add]; exact (_root_.map_ne_zero σ).2 hxy)
        rw [← map_add] at this
        exact this
      surj := by
        obtain ⟨x, hx, h1⟩ := (isNormVal_ord (K := L) P).surj
        exact ⟨σ.symm x, (_root_.map_ne_zero σ.symm).2 hx, by
          rw [σ.apply_symm_apply]; exact h1⟩ }
  obtain ⟨Q, hQ⟩ := exists_ord_eq (R := B) hν fun b => by
    by_cases hb : b = 0
    · exact .inl (by rw [hb, map_zero])
    refine .inr ?_
    beta_reduce
    rw [hσ]
    have hb' : τ b ≠ 0 := (map_ne_zero_iff _ τ.injective).2 hb
    by_cases hP : τ b ∈ P.asIdeal
    · exact ((mem_iff_ord_pos (L := L) P hb').1 hP).le
    · exact (ord_eq_zero_of_not_mem P hP).ge
  have hQP : Q = P' := by
    refine HeightOneSpectrum.ext (Ideal.ext fun b => ?_)
    by_cases hb : b = 0
    · rw [hb]; exact iff_of_true (zero_mem _) (zero_mem _)
    have hx : algebraMap B L b ≠ 0 := (map_ne_zero_iff _ (IsFractionRing.injective B L)).2 hb
    have hb' : τ b ≠ 0 := (map_ne_zero_iff _ τ.injective).2 hb
    rw [mem_iff_ord_pos (L := L) Q hb, ← hQ _ hx, hσ, ← mem_iff_ord_pos (L := L) P hb', ← hτ]
    constructor
    · intro h1
      obtain ⟨c, hc, e⟩ := (Ideal.mem_map_iff_of_surjective _ τ.surjective).1 h1
      rwa [← τ.injective e]
    · exact fun h1 => Ideal.mem_map_of_mem _ h1
  intro x hx
  rw [← hQP]
  exact (hQ x hx).symm

/-- The primes over `v`, counted in two ways. -/
theorem card_primesOverFinset (v : HeightOneSpectrum A) :
    {P : HeightOneSpectrum B | below A P = v}.ncard = (IsDedekindDomain.primesOverFinset v.asIdeal B).card := by
  rw [← Set.ncard_coe_finset]
  refine Set.ncard_congr (fun P _ => P.asIdeal) (fun P hP => ?_) (fun P Q _ _ h => ?_)
    fun I hI => ?_
  · exact Finset.mem_coe.2 ((mem_primesOverFinset_iff v P).2 hP)
  · exact HeightOneSpectrum.ext h
  · exact ⟨factorPrime v ⟨I, hI⟩, (mem_primesOverFinset_iff v (factorPrime v ⟨I, hI⟩)).1 hI, rfl⟩

end dedekind

section functionField

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
variable {E : Type*} [Field E] [Algebra k E] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]
variable [Algebra F E] [IsScalarTower k F E] [IsScalarTower k[X] F E]
  [IsScalarTower (RatFunc k) F E] [FiniteDimensional F E] [Algebra.IsSeparable F E]

/-- The place of `F` below a place of `E`. -/
noncomputable def under (P : Place (chart₁ k E) (chart₂ k E)) : Place (chart₁ k F) (chart₂ k F) :=
  Sum.map (below (chart₁ k F)) (below (chart₂ k F)) P

variable {k F}

theorem under_eq_of_comp {P P' : Place (chart₁ k E) (chart₂ k E)} (σ : E ≃ₐ[F] E)
    (h : ∀ x : E, x ≠ 0 → pord P' x = pord P (σ x)) : under k F P' = under k F P := by
  have hX := h _ (algebraMap_poly_ne_zero (k := k) (F := E) X_ne_zero)
  have e : σ (algebraMap k[X] E X) = algebraMap k[X] E X := by
    rw [IsScalarTower.algebraMap_apply k[X] F E, σ.commutes]
  rw [e] at hX
  rcases P with v | v <;> rcases P' with w | w
  · exact congrArg Sum.inl (below_eq_of_comp σ h)
  · have h1 := pord_x_nonneg v
    have h2 := pord_x_neg w
    omega
  · have h1 := pord_x_nonneg w
    have h2 := pord_x_neg v
    omega
  · exact congrArg Sum.inr (below_eq_of_comp σ h)

theorem exists_comp_of_under_eq [IsGalois F E] {P P' : Place (chart₁ k E) (chart₂ k E)}
    (h : under k F P' = under k F P) :
    ∃ σ : E ≃ₐ[F] E, ∀ x : E, x ≠ 0 → pord P' x = pord P (σ x) := by
  rcases P with v | v <;> rcases P' with w | w
  · exact exists_comp_of_below_eq (Sum.inl.inj h)
  · exact absurd h Sum.inr_ne_inl
  · exact absurd h Sum.inl_ne_inr
  · exact exists_comp_of_below_eq (Sum.inr.inj h)

theorem ncard_fibre (v : Place (chart₁ k F) (chart₂ k F)) :
    {P : Place (chart₁ k E) (chart₂ k E) | under k F P = v}.ncard = fibreCard k F E v := by
  rcases v with v | v
  · rw [show {P : Place (chart₁ k E) (chart₂ k E) | under k F P = Sum.inl v} =
      Sum.inl '' {P : HeightOneSpectrum (chart₁ k E) | below (chart₁ k F) P = v} by
        ext P; rcases P with P | P <;> simp [under],
      Set.ncard_image_of_injective _ Sum.inl_injective]
    exact card_primesOverFinset v
  · rw [show {P : Place (chart₁ k E) (chart₂ k E) | under k F P = Sum.inr v} =
      Sum.inr '' {P : HeightOneSpectrum (chart₂ k E) | below (chart₂ k F) P = v} by
        ext P; rcases P with P | P <;> simp [under],
      Set.ncard_image_of_injective _ Sum.inr_injective]
    exact card_primesOverFinset v

end functionField

end RiemannRoch
