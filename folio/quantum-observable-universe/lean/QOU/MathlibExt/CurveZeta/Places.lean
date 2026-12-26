import QOU.MathlibExt.CurveZeta.RiemannRochGeneral
import QOU.MathlibExt.CurveZeta.WeightedMultisets
import Mathlib.RingTheory.Polynomial.Basic

/-!
# The places of a function field over a finite field

`Place = HeightOneSpectrum R₁ ⊕ HeightOneSpectrum R₂`. Effective divisors of degree `n` are the
effective divisors of weight `n` of `Z1`. Over a finite field `k` each chart of a function field
has finitely many places of each degree.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors Polynomial

namespace RiemannRoch

section places

variable (k : Type*) [Field k]
variable (R₁ : Type*) [CommRing R₁] [IsDedekindDomain R₁] [Algebra k R₁]
variable (R₂ : Type*) [CommRing R₂] [IsDedekindDomain R₂] [Algebra k R₂]

/-- The places seen by the two charts. -/
abbrev Place := HeightOneSpectrum R₁ ⊕ HeightOneSpectrum R₂

/-- The degree of a place. -/
noncomputable def placeDeg : Place R₁ R₂ → ℕ := Sum.elim (primeDeg k) (primeDeg k)

variable {R₁ R₂}

/-- An effective divisor as a divisor on the two charts. -/
noncomputable def toDiv (f : Place R₁ R₂ →₀ ℕ) : Divisor R₁ R₂ :=
  ((Finsupp.sumFinsuppEquivProdFinsupp f).1.mapRange (fun n : ℕ => (n : ℤ)) rfl,
    (Finsupp.sumFinsuppEquivProdFinsupp f).2.mapRange (fun n : ℕ => (n : ℤ)) rfl)

theorem toDiv_nonneg (f : Place R₁ R₂ →₀ ℕ) : 0 ≤ toDiv f :=
  ⟨fun _ => Int.natCast_nonneg _, fun _ => Int.natCast_nonneg _⟩

theorem deg_toDiv (f : Place R₁ R₂ →₀ ℕ) : deg k (toDiv f) = wt (placeDeg k R₁ R₂) f := by
  have h : f = Finsupp.sumFinsuppEquivProdFinsupp.symm (Finsupp.sumFinsuppEquivProdFinsupp f) :=
    (Equiv.symm_apply_apply _ _).symm
  rw [deg, toDiv, Finsupp.sum_mapRange_index (by simp), Finsupp.sum_mapRange_index (by simp)]
  generalize Finsupp.sumFinsuppEquivProdFinsupp f = g at h
  subst h
  obtain ⟨a, b⟩ := g
  change _ = (((Finsupp.sumElim a b).sum fun p n => n * placeDeg k R₁ R₂ p : ℕ) : ℤ)
  rw [Finsupp.sum_sumElim]
  simp [Finsupp.sum, placeDeg]

/-- Effective divisors are finitely supported `ℕ`-valued functions on the places. -/
noncomputable def effEquiv : (Place R₁ R₂ →₀ ℕ) ≃ {D : Divisor R₁ R₂ // 0 ≤ D} where
  toFun f := ⟨toDiv f, toDiv_nonneg f⟩
  invFun D := Finsupp.sumFinsuppEquivProdFinsupp.symm
    (D.1.1.mapRange Int.toNat rfl, D.1.2.mapRange Int.toNat rfl)
  left_inv f := by
    rw [Equiv.symm_apply_eq]
    ext <;> simp [toDiv]
  right_inv D := by
    refine Subtype.ext (Prod.ext ?_ ?_)
    · ext v; simpa [toDiv] using D.2.1 v
    · ext v; simpa [toDiv] using D.2.2 v

/-- Effective divisors of degree `n`, in the two descriptions. -/
noncomputable def effDegEquiv (n : ℕ) :
    Eff (placeDeg k R₁ R₂) n ≃ {D : Divisor R₁ R₂ // 0 ≤ D ∧ deg k D = n} :=
  (effEquiv.subtypeEquiv (q := fun D => deg k D.1 = n) fun f => by
    change _ ↔ deg k (toDiv f) = n
    rw [deg_toDiv]; norm_cast).trans
    (Equiv.subtypeSubtypeEquivSubtypeInter (fun D : Divisor R₁ R₂ => 0 ≤ D) fun D => deg k D = n)

theorem placeDeg_pos [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
    [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)] (p : Place R₁ R₂) :
    0 < placeDeg k R₁ R₂ p := by
  rcases p with v | v <;> exact one_le_primeDeg k v

theorem finite_placeDeg (h₁ : ∀ n, {v : HeightOneSpectrum R₁ | primeDeg k v = n}.Finite)
    (h₂ : ∀ n, {v : HeightOneSpectrum R₂ | primeDeg k v = n}.Finite) (n : ℕ) :
    {p | placeDeg k R₁ R₂ p = n}.Finite := by
  refine (((h₁ n).image Sum.inl).union ((h₂ n).image Sum.inr)).subset ?_
  rintro (v | v) hv
  · exact Or.inl ⟨v, hv, rfl⟩
  · exact Or.inr ⟨v, hv, rfl⟩

end places

section finiteness

theorem finite_comap {A B : Type*} [CommRing A] [IsDomain A] [CommRing B] [IsDedekindDomain B]
    [Algebra A B] [NoZeroSMulDivisors A B] [Algebra.IsIntegral A B] (p : Ideal A) [p.IsMaximal] :
    {v : HeightOneSpectrum B | v.asIdeal.comap (algebraMap A B) = p}.Finite := by
  refine Set.Finite.of_finite_image (f := HeightOneSpectrum.asIdeal) ?_
    fun v _ w _ h => HeightOneSpectrum.ext h
  refine (_root_.primesOver_finite p B).subset ?_
  rintro _ ⟨v, hv, rfl⟩
  exact ⟨v.isPrime, ⟨hv.symm⟩⟩

variable (k : Type*) [Field k] [Finite k]

theorem finite_natDegree_le (n : ℕ) : {f : k[X] | f.natDegree ≤ n}.Finite := by
  haveI : Finite (Polynomial.degreeLT k (n + 1)) :=
    Finite.of_equiv _ (Polynomial.degreeLTEquiv k (n + 1)).symm.toEquiv
  refine (Set.toFinite (Polynomial.degreeLT k (n + 1) : Set k[X])).subset fun f hf => ?_
  exact mem_degreeLT.2 (lt_of_le_of_lt (natDegree_le_iff_degree_le.1 hf)
    (by exact_mod_cast Nat.lt_succ_self n))

/-- A finite extension of `k[X]` has finitely many primes of each degree. -/
theorem finite_primeDeg_of_poly {B : Type*} [CommRing B] [IsDedekindDomain B] [Algebra k[X] B]
    [NoZeroSMulDivisors k[X] B] [Module.Finite k[X] B] [Algebra k B] [IsScalarTower k k[X] B] (n : ℕ) :
    {v : HeightOneSpectrum B | primeDeg k v = n}.Finite := by
  refine ((finite_natDegree_le k n).biUnion (t := fun f => {v : HeightOneSpectrum B |
    f ≠ 0 ∧ v.asIdeal.comap (algebraMap k[X] B) = Ideal.span {f}}) fun f _ => ?_).subset ?_
  · by_cases h : ∃ v : HeightOneSpectrum B, f ≠ 0 ∧
        v.asIdeal.comap (algebraMap k[X] B) = Ideal.span {f}
    · obtain ⟨v, hf, hv⟩ := h
      have h0 : Ideal.span {f} ≠ ⊥ := by simpa using hf
      haveI : (Ideal.span {f}).IsPrime := hv ▸ Ideal.comap_isPrime _ _
      haveI := Ideal.IsPrime.isMaximal ‹_› h0
      exact (finite_comap _).subset fun w hw => hw.2
    · exact Set.finite_empty.subset fun v hv => h ⟨v, hv⟩
  · intro v hv
    have h0 := comap_ne_bot (A := k[X]) v.asIdeal v.ne_bot
    obtain ⟨f, hf⟩ := (IsPrincipalIdealRing.principal (v.asIdeal.comap (algebraMap k[X] B))).principal
    have hf0 : f ≠ 0 := by rintro rfl; exact h0 (by simpa using hf)
    refine Set.mem_biUnion (x := f) ?_ ⟨hf0, hf⟩
    haveI := finite_polyQuot k _ h0
    haveI := finite_quot (k := k) (A := k[X]) v.asIdeal
    have hle : Module.finrank k (k[X] ⧸ v.asIdeal.comap (algebraMap k[X] B)) ≤ n := by
      rw [← show primeDeg k v = n from hv]
      let φ : (k[X] ⧸ v.asIdeal.comap (algebraMap k[X] B)) →ₐ[k] B ⧸ v.asIdeal :=
        Ideal.quotientMapₐ v.asIdeal (IsScalarTower.toAlgHom k k[X] B) le_rfl
      exact LinearMap.finrank_le_finrank_of_injective (f := φ.toLinearMap)
        (Ideal.quotientMap_injective (I := v.asIdeal) (f := algebraMap k[X] B))
    rw [hf] at hle
    change f.natDegree ≤ n
    rwa [show Module.finrank k (k[X] ⧸ (Submodule.span k[X] {f})) = f.natDegree from
      finrank_quotient_span_eq_natDegree] at hle

/-- A finite extension of a discrete valuation ring has finitely many primes. -/
theorem finite_primes_of_dvr {A B : Type*} [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
    [CommRing B] [IsDedekindDomain B] [Algebra A B] [NoZeroSMulDivisors A B]
    [Algebra.IsIntegral A B] : Finite (HeightOneSpectrum B) := by
  refine Set.finite_univ_iff.1 ((finite_comap (A := A) (B := B) (IsLocalRing.maximalIdeal A)).subset fun v _ => ?_)
  exact IsLocalRing.eq_maximalIdeal
    (Ideal.IsPrime.isMaximal (Ideal.comap_isPrime _ _) (comap_ne_bot v.asIdeal v.ne_bot))

variable (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **Finitely many places of each degree.** -/
theorem finite_places (n : ℕ) : {p | placeDeg k (chart₁ k F) (chart₂ k F) p = n}.Finite := by
  refine finite_placeDeg k (fun n => finite_primeDeg_of_poly k n) (fun n => ?_) n
  haveI : Finite (HeightOneSpectrum (chart₂ k F)) :=
    finite_primes_of_dvr (A := RatFunc.inftyRing k)
  exact Set.toFinite _

/-- **Finitely many effective divisors of each degree.** -/
theorem finite_effective (n : ℕ) :
    Finite {D : Divisor (chart₁ k F) (chart₂ k F) // 0 ≤ D ∧ deg k D = n} :=
  haveI := finite_eff (placeDeg_pos k) (finite_places k F) n
  Finite.of_equiv _ (effDegEquiv k n)

end finiteness

end RiemannRoch
