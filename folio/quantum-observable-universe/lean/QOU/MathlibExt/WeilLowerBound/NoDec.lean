import QOU.MathlibExt.WeilLowerBound.Main
import QOU.MathlibExt.Bombieri.TwistedNoDec

/-!
# The lower bound with no decidable equality of places

`twisted_count_le_nd`, `frobCount_le_nd` and `lowerBound_nd` are `twisted_count_le`,
`frobCount_le` and `lowerBound` without `[DecidableEq (HeightOneSpectrum _)]`. The only use of
decidable equality was `S₁.erase P₀`; here `S₁ \ {P₀}` is built with `Set.Finite.toFinset`, and
`S₁ = cons P₀ (S₁ \ {P₀})` when `P₀ ∈ S₁`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain GaloisCount nonZeroDivisors

namespace RiemannRoch

section twisted

variable {k : Type*} [Field k] [Fintype k]
variable {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]
variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

/-- **The twisted count.** Let `σ` be a `k`-automorphism of `F` preserving both charts, and
`S₁`, `S₂` finite sets of places at which `σ` acts as the `q₀²`-th power map. Then their
degrees add up to at most `q₀² + (2g + 1) q₀`. -/
theorem twisted_count_le_nd (g : ℕ)
    (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F (1 - g) D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P₀ : HeightOneSpectrum R₁)
    (hP₀ : primeDeg k P₀ = 1) (q₀ : ℕ) (hq₀ : (g + 1) ^ 2 < q₀)
    (hfrob : ∀ a b : F, (a + b) ^ q₀ = a ^ q₀ + b ^ q₀) (σ : F ≃ₐ[k] F)
    (φ₁ : R₁ ≃+* R₁) (φ₂ : R₂ ≃+* R₂)
    (hφ₁ : ∀ r, algebraMap R₁ F (φ₁ r) = σ (algebraMap R₁ F r))
    (hφ₂ : ∀ r, algebraMap R₂ F (φ₂ r) = σ (algebraMap R₂ F r))
    (S₁ : Finset (HeightOneSpectrum R₁)) (S₂ : Finset (HeightOneSpectrum R₂))
    (hS₁ : ∀ v ∈ S₁, ∀ z : R₁, φ₁ z - z ^ (q₀ ^ 2) ∈ v.asIdeal)
    (hS₂ : ∀ w ∈ S₂, ∀ z : R₂, φ₂ z - z ^ (q₀ ^ 2) ∈ w.asIdeal) :
    (∑ v ∈ S₁, (primeDeg k v : ℤ)) + (∑ w ∈ S₂, (primeDeg k w : ℤ)) ≤
      q₀ ^ 2 + (2 * g + 1) * q₀ := by
  set S₁' : Finset (HeightOneSpectrum R₁) :=
    (S₁.finite_toSet.diff (t := {P₀})).toFinset
  have hS₁' : ∀ v, v ∈ S₁' ↔ v ∈ S₁ ∧ v ≠ P₀ := fun v => by
    rw [Set.Finite.mem_toFinset, Set.mem_diff, Set.mem_singleton_iff, Finset.mem_coe]
  have hP' : P₀ ∉ S₁' := fun h => ((hS₁' P₀).1 h).2 rfl
  set n : ℕ := q₀ + 2 * g
  have hB'deg : deg k (pt R₂ (pushPlace φ₁ P₀) (n : ℤ)) = (n : ℕ) := by
    rw [deg_pt _ ((primeDeg_pushPlace' σ φ₁ hφ₁ P₀).trans hP₀)]
  have key := bombieri_twisted_nd g hχ hL0 P₀ hP₀ q₀ hq₀ hfrob σ.toLinearMap
    (pt R₂ (pushPlace φ₁ P₀) (n : ℤ)) hB'deg
    (fun y hy => map_mem_L_pt σ φ₁ φ₂ hφ₁ hφ₂ P₀ n hy) S₁' S₂ hP'
    (fun v hv y hy h0 => by
      have hv' := (hS₁' v).1 hv
      have hvP : v ≠ P₀ := hv'.2
      exact one_le_ord_frob σ.toRingEquiv φ₁ hφ₁ v (hS₁ v hv'.1)
        (E := Finsupp.single P₀ (n : ℤ)) (Finsupp.single_nonneg.2 (by positivity))
        (Finsupp.single_eq_of_ne hvP) hy.1 h0)
    (fun w hw y hy h0 => by
      have h2 : y ∈ chartIdeal (K := F) (0 : HeightOneSpectrum R₂ →₀ ℤ) := hy.2
      exact one_le_ord_frob σ.toRingEquiv φ₂ hφ₂ w (hS₂ w hw) le_rfl rfl h2 h0)
  have hsum : (∑ v ∈ S₁, (primeDeg k v : ℤ)) ≤ (∑ v ∈ S₁', (primeDeg k v : ℤ)) + 1 := by
    by_cases hP : P₀ ∈ S₁
    · have e : S₁ = Finset.cons P₀ S₁' hP' := by
        ext v
        rw [Finset.mem_cons, hS₁']
        constructor
        · intro hv
          by_cases hvP : v = P₀
          · exact Or.inl hvP
          · exact Or.inr ⟨hv, hvP⟩
        · rintro (rfl | ⟨hv, -⟩)
          · exact hP
          · exact hv
      rw [e, Finset.sum_cons, hP₀]; push_cast; linarith
    · have e : S₁' = S₁ := by
        ext v
        rw [hS₁']
        exact ⟨fun h => h.1, fun hv => ⟨hv, fun h => hP (h ▸ hv)⟩⟩
      rw [e]; omega
  linarith

end twisted

section main

variable {k : Type*} [Field k] [Finite k]
variable {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F] [Algebra (RatFunc k) F]
  [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F]
  [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F]
variable {E : Type*} [Field E] [Algebra k E] [Algebra k[X] E] [Algebra (RatFunc k) E]
  [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E]
  [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E]
  [Algebra F E] [IsScalarTower (RatFunc k) F E] [IsGalois (RatFunc k) E]


omit [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F] in
/-- **The twisted count over the Galois group.** Each `σ ∈ Gal(E / k(x))` has Frobenius places
of total degree at most `q + (2g + 1) q₀`. -/
theorem frobCount_le_nd [Fintype k]
    (hk : ∀ f : E, IsAlgebraic k f → f ∈ Set.range (algebraMap k E))
    (P₀ : HeightOneSpectrum (chart₁ k E)) (hP₀ : primeDeg k P₀ = 1)
    (q₀ : ℕ) (hqk : Fintype.card k = q₀ ^ 2) (hq₀ : (genus k E + 1) ^ 2 < q₀)
    (σ : E ≃ₐ[RatFunc k] E) :
    (frobCount k (chart₁ k E) σ + frobCount k (chart₂ k E) σ : ℤ) ≤
      q₀ ^ 2 + (2 * genus k E + 1) * q₀ := by
  set g := genus k E
  have hχ : ∀ D : Divisor (chart₁ k E) (chart₂ k E), EulerChar k E (1 - g) D := fun D => by
    have h := riemann k E D
    rw [finrank_L_zero k E hk, Nat.cast_one] at h
    exact h
  have hL0 := L_zero_eq k E hk
  have hfrob : ∀ a b : E, (a + b) ^ q₀ = a ^ q₀ + b ^ q₀ :=
    add_pow_of_sq_card (E := E) q₀ (by rw [Nat.card_eq_fintype_card (α := k), hqk])
  have hbot₁ : ¬ (⊥ : Ideal k[X]).IsMaximal := fun h =>
    Ring.ne_bot_of_isMaximal_of_not_isField h (Polynomial.not_isField k) rfl
  have hbot₂ : ¬ (⊥ : Ideal (RatFunc.inftyRing k)).IsMaximal := fun h =>
    IsDiscreteValuationRing.not_a_field _ (IsLocalRing.eq_maximalIdeal h).symm
  have e₁ := exists_places_frob k (A := k[X]) (K := RatFunc k) (L := E)
    (B := chart₁ k E) hbot₁ (ratPlaces₁ k) (mem_ratPlaces₁ k) σ
  have e₂ := exists_places_frob k (A := RatFunc.inftyRing k) (K := RatFunc k) (L := E)
    (B := chart₂ k E) hbot₂ _ (mem_ratPlaces₂ k) σ
  obtain ⟨S₁, hS₁, hsum₁⟩ := e₁
  obtain ⟨S₂, hS₂, hsum₂⟩ := e₂
  let φ₁ := (galRestrict k[X] (RatFunc k) E (chart₁ k E) σ).toRingEquiv
  let φ₂ := (galRestrict (RatFunc.inftyRing k) (RatFunc k) E (chart₂ k E) σ).toRingEquiv
  have hφ₁ : ∀ r, algebraMap (chart₁ k E) E (φ₁ r) = σ (algebraMap (chart₁ k E) E r) :=
    algebraMap_galRestrict_apply k[X] σ
  have hφ₂ : ∀ r, algebraMap (chart₂ k E) E (φ₂ r) = σ (algebraMap (chart₂ k E) E r) :=
    algebraMap_galRestrict_apply (RatFunc.inftyRing k) σ
  have key := twisted_count_le_nd g hχ hL0 P₀ hP₀ q₀ hq₀ hfrob (σ.restrictScalars k) φ₁ φ₂
    hφ₁ hφ₂ S₁ S₂
    (fun v hv z => by
      obtain ⟨y, hy, hm⟩ := (hS₁ v).1 hv z
      rw [IsIntegralClosure.algebraMap_injective (chart₁ k E) k[X] E (hy.trans (hφ₁ z).symm),
        hqk] at hm
      exact hm)
    (fun v hv z => by
      obtain ⟨y, hy, hm⟩ := (hS₂ v).1 hv z
      rw [IsIntegralClosure.algebraMap_injective (chart₂ k E) (RatFunc.inftyRing k) E
        (hy.trans (hφ₂ z).symm), hqk] at hm
      exact hm)
  rw [← hsum₁, ← hsum₂]
  push_cast
  exact key

/-- **The lower bound**, with no decidable equality of places. -/
theorem lowerBound_nd
    (hk : ∀ f : E, IsAlgebraic k f → f ∈ Set.range (algebraMap k E))
    (P₀ : HeightOneSpectrum (chart₁ k E)) (hP₀ : primeDeg k P₀ = 1)
    (q₀ : ℕ) (hq : Nat.card k = q₀ ^ 2) (hq₀ : (genus k E + 1) ^ 2 < q₀) :
    (q₀ : ℤ) ^ 2 + 1 - (Module.finrank (RatFunc k) F - 1) * ((2 * genus k E + 1) * q₀ - 1) ≤
      Nat.card {v : HeightOneSpectrum (chart₁ k F) // primeDeg k v = 1} +
        Nat.card {v : HeightOneSpectrum (chart₂ k F) // primeDeg k v = 1} := by
  letI := Fintype.ofFinite k
  have hqk : Fintype.card k = q₀ ^ 2 := by rw [← Nat.card_eq_fintype_card, hq]
  haveI : IsScalarTower k[X] F E := IsScalarTower.of_algebraMap_eq fun x => by
    rw [IsScalarTower.algebraMap_apply k[X] (RatFunc k) F, ← IsScalarTower.algebraMap_apply,
      ← IsScalarTower.algebraMap_apply]
  haveI : IsScalarTower k F E := IsScalarTower.of_algebraMap_eq fun x => by
    rw [IsScalarTower.algebraMap_apply k (RatFunc k) F, ← IsScalarTower.algebraMap_apply,
      ← IsScalarTower.algebraMap_apply]
  haveI : IsScalarTower (RatFunc.inftyRing k) F E := IsScalarTower.of_algebraMap_eq fun x =>
    IsScalarTower.algebraMap_apply (RatFunc k) F E (x : RatFunc k)
  haveI : FiniteDimensional F E := Module.Finite.right (RatFunc k) F E
  haveI : IsGalois F E := IsGalois.tower_top_of_isGalois (RatFunc k) F E
  haveI : NoZeroSMulDivisors (chart₁ k F) (chart₁ k E) :=
    NoZeroSMulDivisors.iff_algebraMap_injective.2 fun x y h =>
      Subtype.ext ((algebraMap F E).injective (congrArg Subtype.val h))
  haveI : NoZeroSMulDivisors (chart₂ k F) (chart₂ k E) :=
    NoZeroSMulDivisors.iff_algebraMap_injective.2 fun x y h =>
      Subtype.ext ((algebraMap F E).injective (congrArg Subtype.val h))
  have hdE : Module.finrank (RatFunc k) E = Module.finrank (RatFunc k) F * Module.finrank F E :=
    (Module.finrank_mul_finrank _ F E).symm
  have key := le_of_sums (galEmb (k := k) F E)
    (fun σ => (frobCount k (chart₁ k E) σ : ℤ) + frobCount k (chart₂ k E) σ)
    _ (fun σ => frobCount_le_nd hk P₀ hP₀ q₀ hqk hq₀ σ) _ _
    (by rw [← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank, hdE])
    (by rw [← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank]) Module.finrank_pos _ _
    (by rw [sum_frobCount_base q₀ hqk, hdE])
    (sum_frobCount_sub (F := F) (E := E))
  linear_combination key


end main

end RiemannRoch
