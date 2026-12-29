import QOU.MathlibExt.RiemannRoch.ChartIdeal
import Mathlib.NumberTheory.RamificationInertia.Basic

/-!
# The conorm of a divisor along a finite extension of Dedekind domains

Let `B` be a Dedekind domain, finite over the Dedekind domain `A`, with fraction fields `L ⊇ K`,
and `k` a field under both. A prime `v` of `A` extends to `B` as `Σ_{P ∣ v} e(P | v) P`
(`liftPrime`); extending linearly gives the conorm of divisors (`conorm`). With `f(P | v)`
the residue degree, `deg_k P = f(P | v) deg_k v` (`primeDeg_of_liesOver`), and the fundamental
identity `Σ_{P ∣ v} e f = [L : K]` gives `deg (conorm D) = [L : K] deg D` (`deg₁_conorm`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open _root_.IsDedekindDomain Ideal UniqueFactorizationMonoid

namespace RiemannRoch

variable (k : Type*) [Field k]
variable {A : Type*} [CommRing A] [IsDedekindDomain A] [Algebra k A]
variable {B : Type*} [CommRing B] [IsDedekindDomain B] [Algebra k B]
variable [Algebra A B] [IsScalarTower k A B]

/-- The degree of a divisor supported on one chart. -/
noncomputable def deg₁ {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra k R]
    (D : HeightOneSpectrum R →₀ ℤ) : ℤ :=
  D.sum fun v n => n * (primeDeg k v : ℤ)

theorem deg₁_add {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra k R]
    (D D' : HeightOneSpectrum R →₀ ℤ) : deg₁ k (D + D') = deg₁ k D + deg₁ k D' :=
  Finsupp.sum_add_index' (by simp) fun _ _ _ => add_mul _ _ _

theorem deg₁_single {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra k R]
    (v : HeightOneSpectrum R) (n : ℤ) : deg₁ k (Finsupp.single v n) = n * primeDeg k v :=
  Finsupp.sum_single_index (by simp)

variable {k}

variable [NoZeroSMulDivisors A B]

theorem mem_primesOver (v : HeightOneSpectrum A) (P : {P // P ∈ IsDedekindDomain.primesOverFinset v.asIdeal B}) :
    P.1 ∈ v.asIdeal.primesOver B := by
  haveI := v.isMaximal
  exact IsDedekindDomain.coe_primesOverFinset v.ne_bot B ▸ Finset.mem_coe.2 P.2

/-- A prime factor of the extension of a prime, as a point of the spectrum of `B`. -/
noncomputable def factorPrime (v : HeightOneSpectrum A)
    (P : {P // P ∈ IsDedekindDomain.primesOverFinset v.asIdeal B}) : HeightOneSpectrum B where
  asIdeal := P.1
  isPrime := (mem_primesOver v P).1
  ne_bot := fun h => v.ne_bot <| by
    rw [← (mem_primesOver v P).2.over.symm, h]
    exact Ideal.comap_bot_of_injective _ (FaithfulSMul.algebraMap_injective A B)

/-- The extension `Σ_{P ∣ v} e(P | v) P` of a prime `v` of `A`. -/
noncomputable def liftPrime (v : HeightOneSpectrum A) : HeightOneSpectrum B →₀ ℤ :=
  ∑ P ∈ (IsDedekindDomain.primesOverFinset v.asIdeal B).attach,
    Finsupp.single (factorPrime v P) (ramificationIdx' v.asIdeal P.1 : ℤ)

/-- The conorm of a divisor on `A`. -/
noncomputable def conorm (D : HeightOneSpectrum A →₀ ℤ) : HeightOneSpectrum B →₀ ℤ :=
  D.sum fun v n => n • liftPrime v

theorem conorm_add (D D' : HeightOneSpectrum A →₀ ℤ) :
    conorm (B := B) (D + D') = conorm D + conorm D' :=
  Finsupp.sum_add_index' (by simp) fun _ _ _ => add_smul _ _ _

theorem conorm_single (v : HeightOneSpectrum A) (n : ℤ) :
    conorm (B := B) (Finsupp.single v n) = n • liftPrime v :=
  Finsupp.sum_single_index (by simp)

theorem conorm_zero : conorm (B := B) (0 : HeightOneSpectrum A →₀ ℤ) = 0 :=
  Finsupp.sum_zero_index


/-- The prime factors of `v B` lie over `v`. -/
theorem comap_factorPrime (v : HeightOneSpectrum A) (P : {P // P ∈ IsDedekindDomain.primesOverFinset v.asIdeal B}) :
    (factorPrime v P).asIdeal.comap (algebraMap A B) = v.asIdeal := by
  exact (mem_primesOver v P).2.over.symm

variable (k)
variable [∀ v : HeightOneSpectrum A, FiniteDimensional k (A ⧸ v.asIdeal)]

/-- **Residue degrees multiply.** `deg_k P = f(P | v) deg_k v`. -/
theorem primeDeg_of_comap (v : HeightOneSpectrum A) (P : HeightOneSpectrum B)
    (hP : P.asIdeal.comap (algebraMap A B) = v.asIdeal) [Module.Finite A B] :
    primeDeg k P = inertiaDeg' v.asIdeal P.asIdeal * primeDeg k v := by
  haveI := v.isMaximal
  haveI : P.asIdeal.LiesOver v.asIdeal := ⟨hP.symm⟩
  letI : Field (A ⧸ v.asIdeal) := Ideal.Quotient.field _
  haveI : IsScalarTower k (A ⧸ v.asIdeal) (B ⧸ P.asIdeal) :=
    IsScalarTower.of_algebraMap_eq fun c => by
      change _ = Ideal.Quotient.mk P.asIdeal (algebraMap A B (algebraMap k A c))
      rw [← IsScalarTower.algebraMap_apply k A B]
      rfl
  rw [inertiaDeg'_algebraMap, primeDeg, primeDeg, mul_comm,
    Module.finrank_mul_finrank k (A ⧸ v.asIdeal) (B ⧸ P.asIdeal)]

variable (K L : Type*) [Field K] [Field L] [Algebra A K] [IsFractionRing A K] [Algebra B L]
  [IsFractionRing B L] [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L]
  [Module.Finite A B]

/-- The degree of the extension of a prime. -/
theorem deg₁_liftPrime (v : HeightOneSpectrum A) :
    deg₁ k (liftPrime (B := B) v) = Module.finrank K L * primeDeg k v := by
  haveI := v.isMaximal
  have hsum := sum_ramification_inertia (R := A) (S := B) K L v.ne_bot
  rw [liftPrime]
  rw [show ∀ s : Finset {P // P ∈ IsDedekindDomain.primesOverFinset v.asIdeal B},
      deg₁ k (∑ P ∈ s, Finsupp.single (factorPrime v P)
        (ramificationIdx' v.asIdeal P.1 : ℤ)) =
      ∑ P ∈ s, (ramificationIdx' v.asIdeal P.1 : ℤ) *
        primeDeg k (factorPrime v P) from fun s => by
    induction s using Finset.cons_induction with
    | empty => simp [deg₁]
    | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons, deg₁_add, ih, deg₁_single]]
  rw [← hsum, ← Finset.sum_attach (IsDedekindDomain.primesOverFinset v.asIdeal B)]
  push_cast
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun P _ => ?_
  rw [primeDeg_of_comap k v (factorPrime v P) (comap_factorPrime v P)]
  simp only [factorPrime]
  push_cast
  ring

/-- **The degree of the conorm.** `deg (conorm D) = [L : K] deg D`. -/
theorem deg₁_conorm (D : HeightOneSpectrum A →₀ ℤ) :
    deg₁ k (conorm (B := B) D) = Module.finrank K L * deg₁ k D := by
  induction D using Finsupp.induction_linear with
  | zero => rw [conorm_zero]; simp [deg₁]
  | add D D' h h' => rw [conorm_add, deg₁_add, deg₁_add, h, h', mul_add]
  | single v n =>
    rw [conorm_single, deg₁_single]
    have : ∀ m : ℕ, deg₁ k ((m : ℤ) • liftPrime (B := B) v) = m * deg₁ k (liftPrime (B := B) v) := by
      intro m
      induction m with
      | zero => simp [deg₁]
      | succ m ih => rw [Nat.cast_succ, add_smul, one_smul, deg₁_add, ih]; ring
    have hneg : ∀ D : HeightOneSpectrum B →₀ ℤ, deg₁ k (-D) = -deg₁ k D := fun D => by
      have := deg₁_add k (-D) D
      rw [neg_add_cancel] at this
      simp only [deg₁, Finsupp.sum_zero_index] at this ⊢
      linarith
    rcases Int.eq_nat_or_neg n with ⟨m, rfl | rfl⟩
    · rw [this, deg₁_liftPrime k K L]; ring
    · rw [neg_smul, hneg, this, deg₁_liftPrime k K L]; ring

end RiemannRoch
