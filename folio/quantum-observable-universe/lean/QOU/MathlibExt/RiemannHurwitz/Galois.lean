import QOU.MathlibExt.RiemannHurwitz.Tame
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.FieldTheory.Perfect

/-!
# The different of a tame Galois extension

Let `B / A` be a finite extension of Dedekind domains whose fraction fields `L / K` form a Galois
extension, `k` a perfect field under `A` with every residue field finite over `k`. Over a prime
`v` of `A` all primes `P` of `B` have the same ramification index `e_v` and residue degree `f_v`.
When every `e_P` is nonzero in `k` (tame ramification), the divisor of the different is
`Σ_v (e_v - 1) Σ_{P ∣ v} P` (`divOfIdeal_differentIdeal_eq`), and `e_v deg (Σ_{P ∣ v} P) =
[L : K] deg v` (`ramificationIdxIn_mul_deg₁_reducedLift`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Ideal
open scoped nonZeroDivisors

namespace RiemannRoch

section degree

variable (k : Type*) [Field k] {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra k R]

theorem deg₁_zsmul (n : ℤ) (D : HeightOneSpectrum R →₀ ℤ) : deg₁ k (n • D) = n * deg₁ k D := by
  induction D using Finsupp.induction_linear with
  | zero => simp [deg₁]
  | add D D' h h' => rw [smul_add, deg₁_add, deg₁_add, h, h', mul_add]
  | single v m => rw [Finsupp.smul_single, deg₁_single, deg₁_single, smul_eq_mul, mul_assoc]

theorem deg₁_finset_sum {ι : Type*} (s : Finset ι) (f : ι → HeightOneSpectrum R →₀ ℤ) :
    deg₁ k (∑ i ∈ s, f i) = ∑ i ∈ s, deg₁ k (f i) := by
  induction s using Finset.cons_induction with
  | empty => simp [deg₁]
  | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons, deg₁_add, ih]

end degree

section fractionRing

variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A B] [IsDomain A] [IsDomain B]
  [NoZeroSMulDivisors A B]
variable (K L : Type*) [Field K] [Field L] [Algebra A K] [IsFractionRing A K] [Algebra B L]
  [IsFractionRing B L] [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L]

attribute [local instance] FractionRing.liftAlgebra FractionRing.isScalarTower_liftAlgebra

include K L in
/-- Separability of `L / K` is separability of the extension of fraction rings. -/
theorem isSeparable_fractionRing [Algebra.IsSeparable K L] :
    Algebra.IsSeparable (FractionRing A) (FractionRing B) := by
  refine Algebra.IsSeparable.of_equiv_equiv (FractionRing.algEquiv A K).symm.toRingEquiv
    (FractionRing.algEquiv B L).symm.toRingEquiv ?_
  refine IsLocalization.ringHom_ext A⁰ (RingHom.ext fun a => ?_)
  simp only [RingHom.comp_apply, RingEquiv.coe_toRingHom, AlgEquiv.toRingEquiv_eq_coe,
    AlgEquiv.coe_ringEquiv, AlgEquiv.commutes]
  rw [← IsScalarTower.algebraMap_apply A K L, IsScalarTower.algebraMap_apply A B L,
    AlgEquiv.commutes, ← IsScalarTower.algebraMap_apply A (FractionRing A) (FractionRing B)]
  exact IsScalarTower.algebraMap_apply A B (FractionRing B) a

end fractionRing

variable {k : Type*} [Field k]
variable {A : Type*} [CommRing A] [IsDedekindDomain A] [Algebra k A]
variable {B : Type*} [CommRing B] [IsDedekindDomain B] [Algebra k B]
variable [Algebra A B] [IsScalarTower k A B] [NoZeroSMulDivisors A B] [Module.Finite A B]

variable (A) in
/-- The prime of `A` under a prime of `B`. -/
def below (P : HeightOneSpectrum B) : HeightOneSpectrum A where
  asIdeal := P.asIdeal.comap (algebraMap A B)
  isPrime := Ideal.IsPrime.comap _
  ne_bot := by
    haveI : Algebra.IsIntegral A B := Algebra.IsIntegral.of_finite A B
    obtain ⟨x, hx, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot P.ne_bot
    exact Ideal.comap_ne_bot_of_integral_mem hx0 hx (Algebra.IsIntegral.isIntegral x)

instance (P : HeightOneSpectrum B) : P.asIdeal.LiesOver (below A P).asIdeal := ⟨rfl⟩

theorem mem_primesOverFinset_iff (v : HeightOneSpectrum A) (P : HeightOneSpectrum B) :
    P.asIdeal ∈ IsDedekindDomain.primesOverFinset v.asIdeal B ↔ below A P = v := by
  haveI := v.isMaximal
  rw [← Finset.mem_coe, IsDedekindDomain.coe_primesOverFinset v.ne_bot B]
  constructor
  · rintro ⟨_, h⟩
    exact HeightOneSpectrum.ext h.over.symm
  · rintro rfl
    exact ⟨P.isPrime, inferInstance⟩

/-- The primes over `v`, each counted once. -/
noncomputable def reducedLift (v : HeightOneSpectrum A) : HeightOneSpectrum B →₀ ℤ :=
  ∑ P ∈ (IsDedekindDomain.primesOverFinset v.asIdeal B).attach, Finsupp.single (factorPrime v P) 1

theorem reducedLift_apply_self (P : HeightOneSpectrum B) : reducedLift (below A P) P = 1 := by
  have hP : P.asIdeal ∈ IsDedekindDomain.primesOverFinset (below A P).asIdeal B :=
    (mem_primesOverFinset_iff _ P).2 rfl
  rw [reducedLift, Finsupp.finset_sum_apply,
    Finset.sum_eq_single_of_mem ⟨P.asIdeal, hP⟩ (Finset.mem_attach _ _)]
  · have : factorPrime (below A P) ⟨P.asIdeal, hP⟩ = P := HeightOneSpectrum.ext rfl
    rw [this, Finsupp.single_eq_same]
  · intro Q _ hQ
    refine Finsupp.single_eq_of_ne fun h => hQ ?_
    exact Subtype.ext (congrArg HeightOneSpectrum.asIdeal h).symm

theorem reducedLift_apply_of_ne (v : HeightOneSpectrum A) (P : HeightOneSpectrum B)
    (h : below A P ≠ v) : reducedLift v P = 0 := by
  rw [reducedLift, Finsupp.finset_sum_apply]
  refine Finset.sum_eq_zero fun Q _ => Finsupp.single_eq_of_ne fun hQ => h ?_
  rw [hQ]
  exact (mem_primesOverFinset_iff v _).1 Q.2

variable (K L : Type*) [Field K] [Field L] [Algebra A K] [IsFractionRing A K] [Algebra B L]
  [IsFractionRing B L] [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L]
  [FiniteDimensional K L]

variable [∀ v : HeightOneSpectrum A, FiniteDimensional k (A ⧸ v.asIdeal)]

/-- **Degrees over a prime in a Galois extension.** `e_v deg (Σ_{P ∣ v} P) = [L : K] deg v`. -/
theorem ramificationIdxIn_mul_deg₁_reducedLift [IsGalois K L] (v : HeightOneSpectrum A) :
    (ramificationIdxIn v.asIdeal B : ℤ) * deg₁ k (reducedLift (B := B) v) =
      Module.finrank K L * primeDeg k v := by
  haveI := v.isMaximal
  letI := IsIntegralClosure.MulSemiringAction A K L B
  haveI : IsGaloisGroup Gal(L/K) A B := IsGaloisGroup.of_isFractionRing _ _ _ K L
  have hid := ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn v.asIdeal B Gal(L/K)
  rw [IsGalois.card_aut_eq_finrank] at hid
  rw [← IsDedekindDomain.coe_primesOverFinset v.ne_bot B, Set.ncard_coe_finset] at hid
  have hterm : ∀ P ∈ (IsDedekindDomain.primesOverFinset v.asIdeal B).attach,
      deg₁ k (Finsupp.single (factorPrime v P) (1 : ℤ)) =
        (inertiaDegIn v.asIdeal B : ℤ) * primeDeg k v := by
    intro P _
    obtain ⟨h1, h2⟩ := mem_primesOver v P
    haveI : P.1.IsMaximal := (factorPrime v P).isMaximal
    rw [deg₁_single, one_mul, primeDeg_of_comap k v (factorPrime v P) (comap_factorPrime v P),
      inertiaDegIn_eq_inertiaDeg v.asIdeal P.1 Gal(L/K), ← inertiaDeg'_eq_inertiaDeg v.asIdeal P.1]
    rfl
  rw [reducedLift, deg₁_finset_sum, Finset.sum_congr rfl hterm, Finset.sum_const,
    Finset.card_attach, ← hid, nsmul_eq_mul]
  push_cast
  ring

variable [PerfectField k] [∀ P : HeightOneSpectrum B, FiniteDimensional k (B ⧸ P.asIdeal)]

/-- **The different of a tame Galois extension.** If every ramification index is nonzero in `k`
and `S` contains every prime of `A` under a ramified prime, the divisor of the different is
`Σ_{v ∈ S} (e_v - 1) Σ_{P ∣ v} P`. -/
theorem divOfIdeal_differentIdeal_eq [IsGalois K L]
    (htame : ∀ P : HeightOneSpectrum B,
      ((ramificationIdx' (below A P).asIdeal P.asIdeal : ℕ) : k) ≠ 0)
    (S : Finset (HeightOneSpectrum A))
    (hS : ∀ P : HeightOneSpectrum B, below A P ∉ S →
      ramificationIdx' (below A P).asIdeal P.asIdeal = 1) :
    divOfIdeal (differentIdeal A B) =
      ∑ v ∈ S, ((ramificationIdxIn v.asIdeal B : ℤ) - 1) • reducedLift (B := B) v := by
  letI := IsIntegralClosure.MulSemiringAction A K L B
  haveI : IsGaloisGroup Gal(L/K) A B := IsGaloisGroup.of_isFractionRing _ _ _ K L
  haveI := isSeparable_fractionRing (A := A) (B := B) K L
  ext P
  set w := below A P with hw_def
  haveI := w.isMaximal
  haveI : P.asIdeal.IsMaximal := P.isMaximal
  letI : Field (A ⧸ w.asIdeal) := Ideal.Quotient.field _
  letI : Field (B ⧸ P.asIdeal) := Ideal.Quotient.field _
  haveI : IsScalarTower k (A ⧸ w.asIdeal) (B ⧸ P.asIdeal) :=
    IsScalarTower.of_algebraMap_eq fun c => by
      change _ = Ideal.Quotient.mk P.asIdeal (algebraMap A B (algebraMap k A c))
      rw [← IsScalarTower.algebraMap_apply k A B]
      rfl
  haveI : Algebra.IsSeparable k (B ⧸ P.asIdeal) := inferInstance
  haveI : Algebra.IsSeparable (A ⧸ w.asIdeal) (B ⧸ P.asIdeal) :=
    Algebra.isSeparable_tower_top_of_isSeparable k _ _
  have he : ((ramificationIdx' w.asIdeal P.asIdeal : ℕ) : A ⧸ w.asIdeal) ≠ 0 := by
    rw [← map_natCast (algebraMap k (A ⧸ w.asIdeal))]
    exact (map_ne_zero _).2 (htame P)
  rw [divOfIdeal_differentIdeal_of_tame w P he, Finsupp.finset_sum_apply]
  rcases em (w ∈ S) with hwS | hwS
  · rw [Finset.sum_eq_single_of_mem w hwS]
    · rw [Finsupp.smul_apply, hw_def, reducedLift_apply_self, smul_eq_mul, mul_one,
        ramificationIdxIn_eq_ramificationIdx (below A P).asIdeal P.asIdeal Gal(L/K),
        ramificationIdx'_eq_ramificationIdx _ _ (below A P).ne_bot]
    · intro v _ hv
      rw [Finsupp.smul_apply, reducedLift_apply_of_ne v P (Ne.symm hv), smul_zero]
  · rw [Finset.sum_eq_zero, hS P hwS]
    · simp
    · intro v hv
      rw [Finsupp.smul_apply, reducedLift_apply_of_ne v P (fun h => hwS (by rw [hw_def, h]; exact hv)), smul_zero]

end RiemannRoch
