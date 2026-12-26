import QOU.MathlibExt.Bombieri.Twisted

/-!
# Moving places and Riemann–Roch spaces by an automorphism

A `k`-automorphism `σ` of the function field `F` that carries a chart `R` onto itself (through a
ring automorphism `φ` of `R`) moves the places of `R` (`pushPlace`), keeps their degrees, and
carries `L(j P)` onto `L(j φ(P))`. At a place where `φ` is the `Q`-th power map modulo the place,
`y ^ Q - σ y` vanishes for every `y` regular there (`one_le_ord_frob`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

section push

variable {R : Type*} [CommRing R]

/-- The image of a place under a ring automorphism. -/
def pushPlace (φ : R ≃+* R) (v : HeightOneSpectrum R) : HeightOneSpectrum R :=
  ⟨v.asIdeal.comap φ.symm, haveI := v.isPrime; Ideal.comap_isPrime _ _, fun h => v.ne_bot (by
    rw [← Ideal.map_comap_of_surjective φ.symm φ.symm.surjective v.asIdeal, h, Ideal.map_bot])⟩

theorem mem_pushPlace (φ : R ≃+* R) (v : HeightOneSpectrum R) (x : R) :
    x ∈ (pushPlace φ v).asIdeal ↔ φ.symm x ∈ v.asIdeal := Iff.rfl

theorem pushPlace_asIdeal (φ : R ≃+* R) (v : HeightOneSpectrum R) :
    (pushPlace φ v).asIdeal = v.asIdeal.map φ :=
  Ideal.comap_symm φ

theorem primeDeg_pushPlace (k : Type*) [CommRing k] [Algebra k R] (φ : R ≃+* R)
    (hφ : ∀ c : k, φ (algebraMap k R c) = algebraMap k R c) (v : HeightOneSpectrum R) :
    Module.finrank k (R ⧸ (pushPlace φ v).asIdeal) = Module.finrank k (R ⧸ v.asIdeal) := by
  let e : R ≃ₐ[k] R := AlgEquiv.ofRingEquiv (f := φ) hφ
  exact (Ideal.quotientEquivAlg v.asIdeal (pushPlace φ v).asIdeal e
    ((pushPlace_asIdeal φ v).trans rfl)).toLinearEquiv.finrank_eq.symm

end push

variable {R K : Type*} [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K]
  [IsFractionRing R K]

/-- Membership in `chartIdeal (j P)`, `j ≥ 0`: multiplying by `P ^ j` lands in `R`. -/
theorem mem_chartIdeal_single_iff (P : HeightOneSpectrum R) (j : ℕ) {x : K} :
    x ∈ chartIdeal (K := K) (Finsupp.single P (j : ℤ)) ↔
      ∀ a ∈ P.asIdeal ^ j, ∃ c : R, algebraMap R K c = x * algebraMap R K a := by
  have hne : ((P.asIdeal ^ j : Ideal R) : FractionalIdeal R⁰ K) ≠ 0 := by
    rw [FractionalIdeal.coeIdeal_pow]; exact pow_ne_zero _ (coeIdeal_ne_zero P)
  rw [chartIdeal_single, zpow_neg, zpow_natCast, ← FractionalIdeal.coeIdeal_pow,
    FractionalIdeal.mem_inv_iff hne]
  constructor
  · intro h a ha
    exact (FractionalIdeal.mem_one_iff _).1 (h _ ((FractionalIdeal.mem_coeIdeal _).2 ⟨a, ha, rfl⟩))
  · rintro h _ ⟨a, ha, rfl⟩
    exact (FractionalIdeal.mem_one_iff _).2 (h a ha)

variable (σ : K ≃+* K) (φ : R ≃+* R) (hφ : ∀ r, algebraMap R K (φ r) = σ (algebraMap R K r))
include hφ

theorem map_mem_chartIdeal_single (P : HeightOneSpectrum R) (j : ℕ) {x : K}
    (hx : x ∈ chartIdeal (K := K) (Finsupp.single P (j : ℤ))) :
    σ x ∈ chartIdeal (K := K) (Finsupp.single (pushPlace φ P) (j : ℤ)) := by
  rw [mem_chartIdeal_single_iff] at hx ⊢
  intro b hb
  rw [pushPlace_asIdeal, ← Ideal.map_pow] at hb
  have hb' : φ.symm b ∈ P.asIdeal ^ j := by
    obtain ⟨a, ha, rfl⟩ := (Ideal.mem_map_of_equiv φ b).1 hb
    simpa using ha
  obtain ⟨c, hc⟩ := hx _ hb'
  refine ⟨φ c, ?_⟩
  rw [hφ, hc, map_mul, ← hφ, RingEquiv.apply_symm_apply]

theorem map_mem_one {x : K} (hx : x ∈ (1 : FractionalIdeal R⁰ K)) :
    σ x ∈ (1 : FractionalIdeal R⁰ K) := by
  obtain ⟨r, rfl⟩ := (FractionalIdeal.mem_one_iff _).1 hx
  exact (FractionalIdeal.mem_one_iff _).2 ⟨φ r, hφ r⟩

/-- **Frobenius places.** If `φ z ≡ z ^ Q` modulo `v` for all `z ∈ R`, then `y ^ Q - σ y`
vanishes at `v` for every `y` with poles only away from `v`. -/
theorem one_le_ord_frob {Q : ℕ} (v : HeightOneSpectrum R)
    (hv : ∀ z : R, φ z - z ^ Q ∈ v.asIdeal) {E : HeightOneSpectrum R →₀ ℤ} (hE : 0 ≤ E)
    (hEv : E v = 0) {y : K} (hy : y ∈ chartIdeal (K := K) E) (h0 : y ^ Q - σ y ≠ 0) :
    1 ≤ ord K v (y ^ Q - σ y) := by
  obtain ⟨r, a, hr, ha⟩ := exists_denom hE v hEv hy
  haveI := v.isPrime
  have hrQ : r ^ Q ∉ v.asIdeal := fun h => hr (v.isPrime.mem_of_pow_mem _ h)
  have hφr : φ r ∉ v.asIdeal := fun h => hrQ (by
    have := v.asIdeal.sub_mem h (hv r); simpa using this)
  have hu : r ^ Q * φ r ∉ v.asIdeal := fun h =>
    (v.isPrime.mem_or_mem h).elim hrQ hφr
  have hnum : φ r * a ^ Q - r ^ Q * φ a ∈ v.asIdeal := by
    have e : φ r * a ^ Q - r ^ Q * φ a = (φ r - r ^ Q) * a ^ Q - r ^ Q * (φ a - a ^ Q) := by ring
    rw [e]
    exact v.asIdeal.sub_mem (v.asIdeal.mul_mem_right _ (hv r)) (v.asIdeal.mul_mem_left _ (hv a))
  have key : algebraMap R K (φ r * a ^ Q - r ^ Q * φ a) =
      algebraMap R K (r ^ Q * φ r) * (y ^ Q - σ y) := by
    simp only [map_sub, map_mul, map_pow, hφ, ← ha, map_mul σ]; ring
  have hu0 : algebraMap R K (r ^ Q * φ r) ≠ 0 := by
    intro h
    apply hu
    rw [(IsFractionRing.injective R K) (h.trans (map_zero _).symm)]
    exact v.asIdeal.zero_mem
  have hn0 : φ r * a ^ Q - r ^ Q * φ a ≠ 0 := by
    intro h
    rw [h, map_zero] at key
    exact (mul_ne_zero hu0 h0) key.symm
  have h1 := one_le_ord_of_mem (K := K) v hn0 hnum
  rw [key, ord_mul v hu0 h0, ord_eq_zero_of_not_mem v hu, zero_add] at h1
  exact h1

end RiemannRoch
