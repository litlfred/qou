import Mathlib.RingTheory.Spectrum.Prime.FreeLocus

/-!
# The rank function of an idempotent over a commutative ring

Let `E` be an idempotent endomorphism of a finite projective module `M` over a commutative ring
`K`. Its image is finite and projective, so it has a rank at every prime of `K`; `rk E` is this
function on the prime spectrum.

* `rk_mul_comm`: `rk (a b) = rk (b a)` when `a b` and `b a` are idempotent (Murray–von Neumann);
* `rk_conj`: `rk (a P b) = rk P` when `P (b a) P = P`;
* `rk_add`, `rk_sum`: the rank is additive on orthogonal idempotents;
* `eq_zero_of_rk`: an idempotent of rank `0` at every prime is `0`;
* `rk_of_retract`: the rank of an idempotent that splits through `N` is the rank of `N`;
* `rankAtStalk_fun`: the rank of `ι → K` is `card ι`.

No condition is put on `K`: nilpotents, zero divisors and any characteristic are allowed. A trace
would only see the rank modulo the characteristic.
-/

set_option autoImplicit false

namespace IdempotentRankAtStalk

open Module

variable {K : Type*} [CommRing K] {M N : Type*} [AddCommGroup M] [Module K M]
  [AddCommGroup N] [Module K N]

/-- The rank of the image of `E` at the primes of `K`. -/
noncomputable def rk (E : End K M) : PrimeSpectrum K → ℕ := rankAtStalk (R := K) (LinearMap.range E)

theorem projective_range [Projective K M] {E : End K M} (h : E * E = E) :
    Projective K (LinearMap.range E) :=
  Projective.of_split (LinearMap.range E).subtype E.rangeRestrict (by
    apply LinearMap.ext; rintro ⟨_, v, rfl⟩
    exact Subtype.ext (LinearMap.congr_fun h v))

/-- Murray–von Neumann equivalent idempotents have the same rank. -/
theorem rk_comp_comm (a : N →ₗ[K] M) (b : M →ₗ[K] N) (hab : (a ∘ₗ b) ∘ₗ (a ∘ₗ b) = a ∘ₗ b)
    (hba : (b ∘ₗ a) ∘ₗ (b ∘ₗ a) = b ∘ₗ a) :
    rk (a ∘ₗ b : End K M) = rk (b ∘ₗ a : End K N) := by
  refine rankAtStalk_eq_of_equiv (LinearEquiv.ofLinear
    (LinearMap.restrict b (p := LinearMap.range (a ∘ₗ b)) (q := LinearMap.range (b ∘ₗ a)) ?_)
    (LinearMap.restrict a (p := LinearMap.range (b ∘ₗ a)) (q := LinearMap.range (a ∘ₗ b)) ?_)
    ?_ ?_)
  · rintro _ ⟨v, rfl⟩; exact ⟨b v, rfl⟩
  · rintro _ ⟨v, rfl⟩; exact ⟨a v, rfl⟩
  · apply LinearMap.ext; rintro ⟨_, v, rfl⟩
    exact Subtype.ext (LinearMap.congr_fun hba v)
  · apply LinearMap.ext; rintro ⟨_, v, rfl⟩
    exact Subtype.ext (LinearMap.congr_fun hab v)

/-- `a P b` is idempotent when `P (b a) P = P`. -/
theorem conj_idem (a : N →ₗ[K] M) (b : M →ₗ[K] N) (P : End K N)
    (h : ∀ v, P (b (a (P v))) = P v) :
    (a ∘ₗ P ∘ₗ b : End K M) * (a ∘ₗ P ∘ₗ b) = a ∘ₗ P ∘ₗ b :=
  LinearMap.ext fun v => congrArg a (h (b v))

/-- The rank of `a P b` is the rank of the idempotent `P` when `P (b a) P = P`. -/
theorem rk_conj (a : N →ₗ[K] M) (b : M →ₗ[K] N) (P : End K N) (hP : P * P = P)
    (h : ∀ v, P (b (a (P v))) = P v) : rk (a ∘ₗ P ∘ₗ b : End K M) = rk P := by
  have h1 : ∀ v, P (P v) = P v := LinearMap.congr_fun hP
  have e1 : (a ∘ₗ P) ∘ₗ (P ∘ₗ b) = a ∘ₗ P ∘ₗ b := LinearMap.ext fun v => congrArg a (h1 (b v))
  have e2 : (P ∘ₗ b) ∘ₗ (a ∘ₗ P) = P := LinearMap.ext h
  rw [← e1, rk_comp_comm, e2]
  · rw [e1]; exact conj_idem a b P h
  · rw [e2]; exact hP

/-- The rank of an idempotent that factors through the identity of `N` is the rank of `N`. -/
theorem rk_of_retract {E : End K M} (a : N →ₗ[K] M) (b : M →ₗ[K] N) (hE : a ∘ₗ b = E)
    (hba : b ∘ₗ a = LinearMap.id) : rk E = rankAtStalk (R := K) N := by
  subst hE
  rw [rk_comp_comm a b (by rw [LinearMap.comp_assoc, ← LinearMap.comp_assoc b a b, hba,
    LinearMap.id_comp]) (by rw [hba, LinearMap.id_comp]), hba]
  unfold rk
  rw [LinearMap.range_id]
  exact rankAtStalk_eq_of_equiv Submodule.topEquiv

@[simp] theorem rk_zero : rk (0 : End K M) = 0 := by
  unfold rk
  rw [LinearMap.range_zero]
  exact rankAtStalk_eq_zero_of_subsingleton

variable [Projective K M] [Module.Finite K M]

/-- The rank is additive on orthogonal idempotents. -/
theorem rk_add {E F : End K M} (hE : E * E = E) (hF : F * F = F) (hEF : E * F = 0)
    (hFE : F * E = 0) : rk (E + F) = rk E + rk F := by
  haveI := projective_range hE
  haveI := projective_range hF
  have h1 : ∀ v, E (E v) = E v := LinearMap.congr_fun hE
  have h2 : ∀ v, F (F v) = F v := LinearMap.congr_fun hF
  have h3 : ∀ v, E (F v) = 0 := LinearMap.congr_fun hEF
  have h4 : ∀ v, F (E v) = 0 := LinearMap.congr_fun hFE
  unfold rk
  rw [← rankAtStalk_prod]
  refine rankAtStalk_eq_of_equiv (LinearEquiv.ofLinear
    ((E.rangeRestrict.prod F.rangeRestrict) ∘ₗ (LinearMap.range (E + F)).subtype)
    (LinearMap.codRestrict _ ((LinearMap.range E).subtype.coprod (LinearMap.range F).subtype) ?_)
    ?_ ?_)
  · rintro ⟨⟨_, v, rfl⟩, ⟨_, w, rfl⟩⟩
    exact ⟨E v + F w, by simp [h1, h2, h3, h4]⟩
  · apply LinearMap.ext
    rintro ⟨⟨_, v, rfl⟩, ⟨_, w, rfl⟩⟩
    apply Prod.ext <;> apply Subtype.ext <;> simp [h1, h2, h3, h4]
  · apply LinearMap.ext
    rintro ⟨_, v, rfl⟩
    apply Subtype.ext
    simp [h1, h2, h3, h4]

/-- The rank of a sum of pairwise orthogonal idempotents. -/
theorem rk_sum {ι : Type*} [DecidableEq ι] (S : Finset ι) (E : ι → End K M)
    (hE : ∀ i, E i * E i = E i) (hij : ∀ i j, i ≠ j → E i * E j = 0) :
    rk (∑ i ∈ S, E i) = ∑ i ∈ S, rk (E i) := by
  induction S using Finset.induction_on with
  | empty => simp
  | insert i S hi ih =>
    have h1 : ∀ j ∈ S, i ≠ j := fun j hj h => hi (h ▸ hj)
    rw [Finset.sum_insert hi, Finset.sum_insert hi, ← ih]
    refine rk_add (hE i) ?_ ?_ ?_
    · rw [Finset.sum_mul_sum]
      refine Finset.sum_congr rfl fun j hj => ?_
      rw [Finset.sum_eq_single_of_mem j hj fun l _ hl => hij j l hl.symm, hE]
    · rw [Finset.mul_sum]; exact Finset.sum_eq_zero fun j hj => hij i j (h1 j hj)
    · rw [Finset.sum_mul]; exact Finset.sum_eq_zero fun j hj => hij j i (h1 j hj).symm

/-- An idempotent of rank `0` at every prime is `0`. -/
theorem eq_zero_of_rk {E : End K M} (hE : E * E = E) (h : rk E = 0) : E = 0 := by
  haveI := projective_range hE
  haveI := (rankAtStalk_eq_zero_iff_subsingleton (R := K) (M := LinearMap.range E)).1 h
  apply LinearMap.ext; intro v
  exact congrArg Subtype.val (Subsingleton.elim (⟨E v, v, rfl⟩ : LinearMap.range E) 0)

omit [Projective K M] [Module.Finite K M] in
theorem rankAtStalk_fun {ι : Type*} [Fintype ι] (p : PrimeSpectrum K) :
    rankAtStalk (R := K) (ι → K) p = Fintype.card ι := by
  haveI : Nontrivial K := p.nontrivial
  simp

end IdempotentRankAtStalk
