import QOU.MathlibExt.WeilLowerBound.RationalPlaces

/-!
# The lower bound on the number of rational places

Let `k` be a finite field with `q = q₀²` elements, `E / k(x)` a finite Galois extension with `k`
algebraically closed in `E` and with a rational place, of genus `g`, and `F` any field between
`k(x)` and `E`. If `(g + 1)² < q₀`, then `F` has at least
`q + 1 - ([F : k(x)] - 1)((2g + 1) q₀ - 1)` rational places (`lowerBound`).

The proof is Bombieri's. The Frobenius places of each `σ ∈ Gal(E / k(x))`, counted with degree,
number at most `q + (2g + 1) q₀` (`twisted_count_le`); summed over `Gal(E / k(x))` they give
`[E : k(x)] (q + 1)`, and summed over `Gal(E / F)` they give `[E : F] N(F)` (`sum_frobCount`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain GaloisCount

namespace RiemannRoch

variable {k : Type*} [Field k] [Finite k]
variable {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F] [Algebra (RatFunc k) F]
  [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F]
  [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F]
variable {E : Type*} [Field E] [Algebra k E] [Algebra k[X] E] [Algebra (RatFunc k) E]
  [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E]
  [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E]
  [Algebra F E] [IsScalarTower (RatFunc k) F E] [IsGalois (RatFunc k) E]

omit [IsGalois (RatFunc k) E] [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E]
  [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F] in
/-- The `q₀`-th power map is additive when `q₀² = #k`. -/
theorem add_pow_of_sq_card (q₀ : ℕ) (hq : Nat.card k = q₀ ^ 2) (a b : E) :
    (a + b) ^ q₀ = a ^ q₀ + b ^ q₀ := by
  letI := Fintype.ofFinite k
  obtain ⟨n, hp, hn⟩ := FiniteField.card k (ringChar k)
  haveI : Fact (ringChar k).Prime := ⟨hp⟩
  haveI : CharP E (ringChar k) := charP_of_injective_algebraMap (algebraMap k E).injective _
  have hd : q₀ ∣ ringChar k ^ (n : ℕ) := by
    rw [← hn, ← Nat.card_eq_fintype_card, hq]; exact Dvd.intro_left _ (sq q₀).symm
  obtain ⟨i, -, rfl⟩ := (Nat.dvd_prime_pow hp).1 hd
  rw [add_pow_char_pow]

omit [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F] in
/-- **The twisted count over the Galois group.** Each `σ ∈ Gal(E / k(x))` has Frobenius places
of total degree at most `q + (2g + 1) q₀`. -/
theorem frobCount_le [Fintype k]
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
  have key := twisted_count_le g hχ hL0 P₀ hP₀ q₀ hq₀ hfrob (σ.restrictScalars k) φ₁ φ₂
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

/-- The counting step: if `c ≤ M` on a group `G` of order `d a` with `∑_G c = d a T`, and a
subgroup of order `a` has `∑ c = a S`, then `S ≥ d T - (d - 1) M`. -/
theorem le_of_sums {G H : Type*} [Fintype G] [Fintype H] (ι : H ↪ G) (c : G → ℤ) (M : ℤ)
    (hc : ∀ σ, c σ ≤ M) (d a : ℕ) (hG : Fintype.card G = d * a) (hH : Fintype.card H = a)
    (ha : 0 < a) (S T : ℤ) (hsG : ∑ σ, c σ = (d * a : ℕ) * T) (hsH : ∑ τ, c (ι τ) = a * S) :
    d * T - (d - 1) * M ≤ S := by
  have h := Finset.sum_le_sum_of_subset_of_nonneg (f := fun σ => M - c σ)
    (Finset.subset_univ (Finset.univ.map ι)) fun σ _ _ => sub_nonneg.2 (hc σ)
  rw [Finset.sum_map, Finset.sum_sub_distrib, Finset.sum_sub_distrib, Finset.sum_const,
    Finset.sum_const, Finset.card_univ, Finset.card_univ, hG, hH, hsG] at h
  simp only [nsmul_eq_mul] at h
  rw [hsH] at h
  push_cast at h
  have ha' : (0 : ℤ) < a := by exact_mod_cast ha
  refine le_of_mul_le_mul_left ?_ ha'
  nlinarith

omit [IsGalois (RatFunc k) E] in
/-- The Galois count over `F`, on the chart at `∞`. -/
theorem sum_frobCount₂ [Fintype k] [IsScalarTower (RatFunc.inftyRing k) F E] [IsScalarTower k F E]
    [FiniteDimensional F E] [IsGalois F E] [NoZeroSMulDivisors (chart₂ k F) (chart₂ k E)]
    (Ps : Finset (Ideal (chart₂ k F)))
    (hPs : ∀ P, P ∈ Ps ↔ P.IsMaximal ∧ Nat.card (chart₂ k F ⧸ P) = Fintype.card k) :
    ∑ τ : E ≃ₐ[F] E, frobCount k (chart₂ k E) τ = Module.finrank F E * Ps.card :=
  sum_frobCount k (A := chart₂ k F) (K := F) (L := E) (B := chart₂ k E) Ps hPs

omit [IsGalois (RatFunc k) E] in
/-- The Galois count over `F`, on the affine chart. -/
theorem sum_frobCount₁ [Fintype k] [IsScalarTower k[X] F E] [IsScalarTower k F E]
    [FiniteDimensional F E] [IsGalois F E] [NoZeroSMulDivisors (chart₁ k F) (chart₁ k E)]
    (Ps : Finset (Ideal (chart₁ k F)))
    (hPs : ∀ P, P ∈ Ps ↔ P.IsMaximal ∧ Nat.card (chart₁ k F ⧸ P) = Fintype.card k) :
    ∑ τ : E ≃ₐ[F] E, frobCount k (chart₁ k E) τ = Module.finrank F E * Ps.card :=
  sum_frobCount k (A := chart₁ k F) (K := F) (L := E) (B := chart₁ k E) Ps hPs


/-- An injective structure map into a domain gives no zero smul divisors. -/
theorem noZeroSMulDivisors_of_algebraMap_injective' {R A : Type*} [CommRing R] [CommRing A]
    [IsDomain A] [Algebra R A] (h : Function.Injective (algebraMap R A)) : NoZeroSMulDivisors R A :=
  ⟨fun {c x} hc => by
    rw [Algebra.smul_def] at hc
    rcases mul_eq_zero.1 hc with h' | h'
    · exact Or.inl (h (h'.trans (map_zero _).symm))
    · exact Or.inr h'⟩

/-- No zero smul divisors into a nontrivial algebra makes the structure map injective. -/
theorem algebraMap_injective_of_noZeroSMulDivisors' {R A : Type*} [CommRing R] [CommRing A]
    [Nontrivial A] [Algebra R A] [NoZeroSMulDivisors R A] : Function.Injective (algebraMap R A) :=
  (injective_iff_map_eq_zero _).2 fun r hr => by
    rw [Algebra.algebraMap_eq_smul_one] at hr
    exact (NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero hr).resolve_right one_ne_zero

variable (F E) in
/-- `Gal(E / F)` inside `Gal(E / k(x))`. -/
noncomputable def galEmb : (E ≃ₐ[F] E) ↪ (E ≃ₐ[RatFunc k] E) :=
  ⟨fun τ => τ.restrictScalars (RatFunc k), AlgEquiv.restrictScalars_injective _⟩

omit [Finite k] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E] [IsGalois (RatFunc k) E] in
theorem coe_galEmb (τ : E ≃ₐ[F] E) : (⇑(galEmb (k := k) F E τ) : E → E) = ⇑τ := rfl

omit [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F] in
/-- The Galois count over `k(x)`: `∑_σ (frobCount₁ σ + frobCount₂ σ) = [E : k(x)] (q + 1)`. -/
theorem sum_frobCount_base [Fintype k] (q₀ : ℕ) (hqk : Fintype.card k = q₀ ^ 2) :
    ∑ σ : E ≃ₐ[RatFunc k] E, ((frobCount k (chart₁ k E) σ : ℤ) + frobCount k (chart₂ k E) σ) =
      (Module.finrank (RatFunc k) E : ℤ) * ((q₀ : ℤ) ^ 2 + 1) := by
  have hG₁ := sum_frobCount k (A := k[X]) (K := RatFunc k) (L := E) (B := chart₁ k E)
    (ratPlaces₁ k) (mem_ratPlaces₁ k)
  have hG₂ := sum_frobCount k (A := RatFunc.inftyRing k) (K := RatFunc k) (L := E)
    (B := chart₂ k E) _ (mem_ratPlaces₂ k)
  rw [card_ratPlaces₁, hqk] at hG₁
  rw [Finset.card_singleton] at hG₂
  rw [Finset.sum_add_distrib, ← Nat.cast_sum, ← Nat.cast_sum, hG₁, hG₂]
  push_cast; ring

omit [IsGalois (RatFunc k) E] in
/-- The Galois count over `F`: `∑_τ (frobCount₁ τ + frobCount₂ τ) = [E : F] N(F)`. -/
theorem sum_frobCount_sub [Fintype k] [IsScalarTower k[X] F E] [IsScalarTower k F E]
    [IsScalarTower (RatFunc.inftyRing k) F E] [FiniteDimensional F E] [IsGalois F E]
    [NoZeroSMulDivisors (chart₁ k F) (chart₁ k E)] [NoZeroSMulDivisors (chart₂ k F) (chart₂ k E)] :
    ∑ τ : E ≃ₐ[F] E, ((frobCount k (chart₁ k E) τ : ℤ) + frobCount k (chart₂ k E) τ) =
      (Module.finrank F E : ℤ) *
        ((Nat.card {v : HeightOneSpectrum (chart₁ k F) // primeDeg k v = 1} : ℤ) +
          Nat.card {v : HeightOneSpectrum (chart₂ k F) // primeDeg k v = 1}) := by
  have hbot₂ : ¬ (⊥ : Ideal (RatFunc.inftyRing k)).IsMaximal := fun h =>
    IsDiscreteValuationRing.not_a_field _ (IsLocalRing.eq_maximalIdeal h).symm
  obtain ⟨Ps₁, hPs₁, hcard₁⟩ := exists_ratIdeals k (A := chart₁ k F)
    (fun h => Ring.ne_bot_of_isMaximal_of_not_isField h
      (FunctionField.ringOfIntegers.not_isField k F) rfl)
    (finite_ratIdeals k (R := k[X]) (ratPlaces₁ k) (mem_ratPlaces₁ k))
  obtain ⟨Ps₂, hPs₂, hcard₂⟩ := exists_ratIdeals k (A := chart₂ k F)
    (bot_not_maximal_of_integral (R := RatFunc.inftyRing k)
      algebraMap_injective_of_noZeroSMulDivisors' hbot₂)
    (finite_ratIdeals k (R := RatFunc.inftyRing k) _ (mem_ratPlaces₂ k))
  rw [Finset.sum_add_distrib, ← Nat.cast_sum, ← Nat.cast_sum, sum_frobCount₁ (E := E) Ps₁ hPs₁,
    sum_frobCount₂ (E := E) Ps₂ hPs₂, hcard₁, hcard₂]
  push_cast; ring

/-- **The lower bound.** -/
theorem lowerBound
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
    noZeroSMulDivisors_of_algebraMap_injective' fun x y h =>
      Subtype.ext ((algebraMap F E).injective (congrArg Subtype.val h))
  haveI : NoZeroSMulDivisors (chart₂ k F) (chart₂ k E) :=
    noZeroSMulDivisors_of_algebraMap_injective' fun x y h =>
      Subtype.ext ((algebraMap F E).injective (congrArg Subtype.val h))
  have hdE : Module.finrank (RatFunc k) E = Module.finrank (RatFunc k) F * Module.finrank F E :=
    (Module.finrank_mul_finrank _ F E).symm
  have key := le_of_sums (galEmb (k := k) F E)
    (fun σ => (frobCount k (chart₁ k E) σ : ℤ) + frobCount k (chart₂ k E) σ)
    _ (fun σ => frobCount_le hk P₀ hP₀ q₀ hqk hq₀ σ) _ _
    (by rw [← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank, hdE])
    (by rw [← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank]) Module.finrank_pos _ _
    (by rw [sum_frobCount_base q₀ hqk, hdE])
    (sum_frobCount_sub (F := F) (E := E))
  linear_combination key

end RiemannRoch
