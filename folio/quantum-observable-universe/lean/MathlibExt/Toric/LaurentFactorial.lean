import Mathlib.Algebra.MonoidAlgebra.MapDomain
import Mathlib.Algebra.MonoidAlgebra.NoZeroDivisors
import Mathlib.LinearAlgebra.FreeModule.Basic
import Mathlib.RingTheory.Localization.Ideal
import Mathlib.RingTheory.Polynomial.UniqueFactorization

/-!
# The group algebra of a lattice is factorial

* `uniqueFactorizationMonoid_of_isLocalization`: a localization of a factorial domain at a
  submonoid without zero is factorial;
* `uniqueFactorizationMonoid_addMonoidAlgebra`: for a factorial domain `k` and a free abelian group
  `M` of any rank, the group algebra `k[M]`, the ring of Laurent polynomials, is factorial.

## References

* N. Bourbaki, *Algèbre commutative*, chapter 7, §3, no. 4.
* D. Cox, J. Little, H. Schenck, *Toric varieties*, §1.1 and §4.0. [cox-little-schenck2011]
-/

namespace MathlibExt.Toric

open Function

/-- A localization of a factorial domain is factorial. -/
theorem uniqueFactorizationMonoid_of_isLocalization {R L : Type*} [CommRing R] [IsDomain R]
    [UniqueFactorizationMonoid R] [CommRing L] [IsDomain L] [Algebra R L] (S : Submonoid R)
    [IsLocalization S L] (hS : (0 : R) ∉ S) : UniqueFactorizationMonoid L := by
  have hinj : Injective (algebraMap R L) :=
    IsLocalization.injective L (le_nonZeroDivisors_of_noZeroDivisors hS)
  have key : ∀ p : R, Prime p → IsUnit (algebraMap R L p) ∨ Prime (algebraMap R L p) := by
    intro p hp
    by_cases h : ∃ s ∈ S, p ∣ s
    · obtain ⟨s, hs, hd⟩ := h
      exact .inl (isUnit_of_dvd_unit (map_dvd _ hd) (IsLocalization.map_units L ⟨s, hs⟩))
    · right
      have hd : Disjoint (S : Set R) (Ideal.span {p} : Ideal R) :=
        Set.disjoint_left.2 fun s hs hm => h ⟨s, hs, Ideal.mem_span_singleton.1 hm⟩
      have := IsLocalization.isPrime_of_isPrime_disjoint S L (Ideal.span {p})
        ((Ideal.span_singleton_prime hp.ne_zero).2 hp) hd
      rw [Ideal.map_span, Set.image_singleton] at this
      exact (Ideal.span_singleton_prime
        ((map_ne_zero_iff _ hinj).2 hp.ne_zero)).1 this
  have main : ∀ m : Multiset R, (∀ p ∈ m, Prime p) →
      ∃ f : Multiset L, (∀ b ∈ f, Prime b) ∧ Associated f.prod (algebraMap R L m.prod) := by
    intro m
    induction m using Multiset.induction with
    | empty => exact fun _ => ⟨0, by simp, by simp⟩
    | cons p m ih =>
      intro h
      obtain ⟨f, hf, ha⟩ := ih fun q hq => h q (Multiset.mem_cons_of_mem hq)
      rw [Multiset.prod_cons, map_mul]
      rcases key p (h p (Multiset.mem_cons_self p m)) with hu | hp
      · exact ⟨f, hf, ha.trans (associated_unit_mul_right _ _ hu)⟩
      · refine ⟨algebraMap R L p ::ₘ f, fun b hb => ?_, ?_⟩
        · rcases Multiset.mem_cons.1 hb with rfl | hb
          exacts [hp, hf b hb]
        · rw [Multiset.prod_cons]
          exact ha.mul_left _
  refine UniqueFactorizationMonoid.of_exists_prime_factors fun x hx => ?_
  obtain ⟨⟨a, s⟩, h⟩ := IsLocalization.surj S x
  have ha : a ≠ 0 := by
    rintro rfl
    rw [map_zero] at h
    exact hx ((IsLocalization.map_units L s).mul_left_eq_zero.1 h)
  obtain ⟨m, hm, hma⟩ := UniqueFactorizationMonoid.exists_prime_factors a ha
  obtain ⟨f, hf, hfa⟩ := main m hm
  refine ⟨f, hf, hfa.trans ((hma.map (algebraMap R L)).trans ?_)⟩
  rw [← h]
  exact associated_mul_unit_left _ _ (IsLocalization.map_units L s)

/-- A free abelian group has unique sums, so its group algebra over a domain is a domain. -/
instance uniqueSums_of_free {M : Type*} [AddCommGroup M] [Module.Free ℤ M] : UniqueSums M :=
  UniqueSums.of_injective_addHom (Module.Free.chooseBasis ℤ M).repr.toAddEquiv.toAddHom
    (Module.Free.chooseBasis ℤ M).repr.injective inferInstance

/-- The group algebra of a free abelian group over a factorial domain is factorial. -/
theorem uniqueFactorizationMonoid_addMonoidAlgebra {k M : Type*} [CommRing k] [IsDomain k]
    [UniqueFactorizationMonoid k] [AddCommGroup M] [Module.Free ℤ M] :
    UniqueFactorizationMonoid (AddMonoidAlgebra k M) := by
  let ι := Module.Free.ChooseBasisIndex ℤ M
  let e : M ≃+ (ι →₀ ℤ) := (Module.Free.chooseBasis ℤ M).repr.toAddEquiv
  suffices h : UniqueFactorizationMonoid (AddMonoidAlgebra k (ι →₀ ℤ)) from
    (AddMonoidAlgebra.domCongr k k e).symm.toMulEquiv.uniqueFactorizationMonoid h
  let c : (ι →₀ ℕ) →+ (ι →₀ ℤ) := Finsupp.mapRange.addMonoidHom (Nat.castAddMonoidHom ℤ)
  have hc : Injective c := Finsupp.mapRange_injective _ (by simp) Nat.cast_injective
  let φ : MvPolynomial ι k →+* AddMonoidAlgebra k (ι →₀ ℤ) := AddMonoidAlgebra.mapDomainRingHom k c
  have hφ : Injective φ := AddMonoidAlgebra.mapDomain_injective hc
  letI := φ.toAlgebra
  let S : Submonoid (MvPolynomial ι k) := (IsUnit.submonoid _).comap φ
  have h0 : (0 : MvPolynomial ι k) ∉ S := fun h => by
    have h' : IsUnit (φ 0) := h
    rw [map_zero] at h'
    exact not_isUnit_zero h'
  have hmon : ∀ m : ι →₀ ℕ, φ (MvPolynomial.monomial m 1) = AddMonoidAlgebra.single (c m) 1 :=
    fun m => AddMonoidAlgebra.mapDomain_single
  have hu : ∀ m : ι →₀ ℕ, MvPolynomial.monomial m 1 ∈ S := fun m => by
    change IsUnit (φ _)
    rw [hmon]
    refine IsUnit.of_mul_eq_one (a := _) (AddMonoidAlgebra.single (-c m) 1) ?_
    rw [AddMonoidAlgebra.single_mul_single, add_neg_cancel, one_mul]; rfl
  have : IsLocalization S (AddMonoidAlgebra k (ι →₀ ℤ)) := by
    refine ⟨fun s => s.2, fun y => ?_, fun {a b} h => ⟨1, by rw [hφ h]⟩⟩
    suffices ∃ (x : MvPolynomial ι k) (m : ι →₀ ℕ), y * φ (MvPolynomial.monomial m 1) = φ x by
      obtain ⟨x, m, h⟩ := this
      exact ⟨(x, ⟨_, hu m⟩), h⟩
    induction y using AddMonoidAlgebra.induction_linear with
    | zero => exact ⟨0, 0, by simp⟩
    | add f g hf hg =>
      obtain ⟨x, m, h⟩ := hf
      obtain ⟨x', m', h'⟩ := hg
      refine ⟨x * .monomial m' 1 + x' * .monomial m 1, m + m', ?_⟩
      have : MvPolynomial.monomial (m + m') (1 : k)
          = .monomial m 1 * .monomial m' 1 := by simp [MvPolynomial.monomial_mul]
      rw [this, map_mul, map_add, map_mul, map_mul, ← h, ← h']
      ring
    | single a r =>
      refine ⟨.monomial (a.mapRange Int.toNat rfl) r, (-a).mapRange Int.toNat rfl, ?_⟩
      have h2 : φ (.monomial (a.mapRange Int.toNat rfl) r)
          = AddMonoidAlgebra.single (c (a.mapRange Int.toNat rfl)) r :=
        AddMonoidAlgebra.mapDomain_single
      rw [hmon, h2, AddMonoidAlgebra.single_mul_single, mul_one]
      congr 1
      ext i
      simp only [c, Finsupp.mapRange.addMonoidHom_apply, Finsupp.add_apply, Finsupp.mapRange_apply,
        Finsupp.neg_apply, Nat.coe_castAddMonoidHom]
      omega
  exact uniqueFactorizationMonoid_of_isLocalization S h0

end MathlibExt.Toric
