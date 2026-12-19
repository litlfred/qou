/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.MvPolynomial.Variables
import Mathlib.Algebra.MvPolynomial.Division
import Mathlib.Algebra.MonoidAlgebra.MapDomain
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.Finsupp.Weight
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations
import QOU.MathlibExt.ConformalEOM

/-!
# Spinor helicity: the null cone is the kernel of `p ↦ λ λ̃`

Tier A (`MathlibExt`) staging file; no `QOU.*` physics import and no physical input.
Ring-level (stage `T2`).

A null momentum factors as `p_{α α̇} = λ_α λ̃_α̇`.  On polynomial rings this is the ring map
`segre : K[P₀, P₁, P₂, P₃] → K[λ₁, λ₂, λ̃₁, λ̃₂]`,
`P₀ ↦ λ₁λ̃₁, P₁ ↦ λ₁λ̃₂, P₂ ↦ λ₂λ̃₁, P₃ ↦ λ₂λ̃₂`.  Its kernel is the ideal of the wave
operator `P² = P₀P₃ − P₁P₂` (`segre_eq_zero_iff`), so the derivatives of a free field modulo its
equation of motion embed in a polynomial ring.  This is the input that makes the total momenta
a regular sequence in the integration-by-parts count.

The proof: multiplying by a power of `P₃`, every polynomial is a polynomial without `P₀` plus a
multiple of `P²`; `segre` is injective on polynomials without `P₀`, since it is a monomial map
whose exponent map is injective there; and `P₃` is a nonzerodivisor modulo `P²`.

Reference: B. Henning, X. Lu, T. Melia, H. Murayama, *Operator bases, S-matrices, and their
partition functions*, JHEP 10 (2017) 199, arXiv:1706.08520, §3 (spinor-helicity form of the
single-particle module).
-/

set_option autoImplicit false

namespace ConformalEOM

open MvPolynomial

variable {K : Type*} [CommRing K] [IsDomain K]

/-- Exponents of the spinor-helicity images: `λ₁ = Y₀, λ₂ = Y₁, λ̃₁ = Y₂, λ̃₂ = Y₃`. -/
noncomputable def segreExp : Fin 4 → (Fin 4 →₀ ℕ) :=
  ![Finsupp.single 0 1 + Finsupp.single 2 1, Finsupp.single 0 1 + Finsupp.single 3 1,
    Finsupp.single 1 1 + Finsupp.single 2 1, Finsupp.single 1 1 + Finsupp.single 3 1]

/-- The spinor-helicity map `P_{α α̇} ↦ λ_α λ̃_α̇`, a monomial map. -/
noncomputable def segre : MvPolynomial (Fin 4) K →+* MvPolynomial (Fin 4) K :=
  AddMonoidAlgebra.mapDomainRingHom K (Finsupp.weight segreExp)

omit [IsDomain K] in
theorem segre_monomial (d : Fin 4 →₀ ℕ) (c : K) :
    segre (monomial d c) = monomial (Finsupp.weight segreExp d) c := by
  rw [← single_eq_monomial, ← single_eq_monomial]
  exact AddMonoidAlgebra.mapDomain_single

omit [IsDomain K] in
theorem segre_box : segre (transSq : MvPolynomial (Fin 4) K) = 0 := by
  have h : ∀ i j : Fin 4, (X i * X j : MvPolynomial (Fin 4) K) =
      monomial (Finsupp.single i 1 + Finsupp.single j 1) 1 := by
    intro i j; rw [X, X, monomial_mul, one_mul]
  rw [transSq, h, h, map_sub, segre_monomial, segre_monomial, sub_eq_zero]
  congr 1
  simp [Finsupp.weight_single, segreExp]
  abel_nf

/-- The coordinates of the exponent map. -/
theorem segre_weight_apply (d : Fin 4 →₀ ℕ) :
    Finsupp.weight segreExp d 0 = d 0 + d 1 ∧ Finsupp.weight segreExp d 1 = d 2 + d 3 ∧
      Finsupp.weight segreExp d 2 = d 0 + d 2 ∧ Finsupp.weight segreExp d 3 = d 1 + d 3 := by
  simp only [Finsupp.weight_apply, segreExp]
  simp [Fin.sum_univ_four]

/-- The exponent map is injective on exponents without `P₀`. -/
theorem segre_weight_injOn :
    Set.InjOn (Finsupp.weight segreExp) {d : Fin 4 →₀ ℕ | d 0 = 0} := by
  intro d hd d' hd' h
  simp only [Set.mem_setOf_eq] at hd hd'
  obtain ⟨a0, a1, a2, a3⟩ := segre_weight_apply d
  obtain ⟨b0, b1, b2, b3⟩ := segre_weight_apply d'
  have e0 := congrArg (· 0) h; have e1 := congrArg (· 1) h
  have e2 := congrArg (· 2) h
  try simp only at e0 e1 e2
  ext i; fin_cases i <;> simp <;> omega

omit [IsDomain K] in
/-- `segre` is injective on polynomials without `P₀`. -/
theorem segre_eq_zero_of_not_mem_vars {r : MvPolynomial (Fin 4) K} (hr : (0 : Fin 4) ∉ r.vars)
    (h : segre r = 0) : r = 0 := by
  ext d
  change r.coeff d = 0
  by_cases hd : d 0 = 0
  · have key := Finsupp.mapDomain_apply' {d : Fin 4 →₀ ℕ | d 0 = 0}
      (f := Finsupp.weight segreExp) r.coeff ?_ segre_weight_injOn hd
    · calc r.coeff d = Finsupp.mapDomain (Finsupp.weight segreExp) r.coeff
              (Finsupp.weight segreExp d) := key.symm
        _ = (segre r).coeff (Finsupp.weight segreExp d) := rfl
        _ = 0 := by rw [h]; rfl
    · intro e he
      by_contra hne
      exact hr ((mem_vars 0).2 ⟨e, he, Finsupp.mem_support_iff.2 hne⟩)
  · by_contra hne
    exact hr ((mem_vars 0).2 ⟨d, mem_support_iff.2 hne, Finsupp.mem_support_iff.2 hd⟩)

/-- Up to a power of `P₃`, every polynomial is a polynomial without `P₀` plus a multiple of
`P²`. -/
theorem exists_reduce (g : MvPolynomial (Fin 4) K) :
    ∃ (k : ℕ) (r q : MvPolynomial (Fin 4) K), (0 : Fin 4) ∉ r.vars ∧ X 3 ^ k * g = r + transSq * q := by
  induction g using MvPolynomial.induction_on' with
  | monomial d c =>
    obtain ⟨t, ht⟩ := sub_dvd_pow_sub_pow (X 0 * X 3 : MvPolynomial (Fin 4) K) (X 1 * X 2) (d 0)
    refine ⟨d 0, (X 1 * X 2) ^ d 0 * monomial (Finsupp.erase 0 d) c,
      t * monomial (Finsupp.erase 0 d) c, ?_, ?_⟩
    · intro h0
      rcases Finset.mem_union.1 (vars_mul _ _ h0) with h1 | h1
      · have h2 := vars_mul _ _ (vars_pow _ _ h1)
        simp [vars_X] at h2
      · by_cases hc : c = 0
        · simp [hc] at h1
        · rw [vars_monomial hc] at h1
          simp at h1
    · have hm : monomial d c = X 0 ^ d 0 * monomial (Finsupp.erase 0 d) c := by
        rw [X_pow_eq_monomial, monomial_mul, one_mul, Finsupp.single_add_erase]
      rw [hm, transSq]
      linear_combination (monomial (Finsupp.erase 0 d) c) * ht
  | add p p' hp hp' =>
    obtain ⟨k₁, r₁, q₁, hr₁, e₁⟩ := hp
    obtain ⟨k₂, r₂, q₂, hr₂, e₂⟩ := hp'
    refine ⟨k₁ + k₂, X 3 ^ k₂ * r₁ + X 3 ^ k₁ * r₂, X 3 ^ k₂ * q₁ + X 3 ^ k₁ * q₂, ?_, ?_⟩
    · intro h0
      rcases Finset.mem_union.1 (vars_add_subset _ _ h0) with h1 | h1
      · rcases Finset.mem_union.1 (vars_mul _ _ h1) with h2 | h2
        · have h3 := vars_pow _ _ h2
          simp [vars_X] at h3
        · exact hr₁ h2
      · rcases Finset.mem_union.1 (vars_mul _ _ h1) with h2 | h2
        · have h3 := vars_pow _ _ h2
          simp [vars_X] at h3
        · exact hr₂ h2
    · linear_combination X 3 ^ k₂ * e₁ + X 3 ^ k₁ * e₂

/-- `P₃` is a nonzerodivisor modulo `P²`. -/
theorem exists_X3_cofactor {h q : MvPolynomial (Fin 4) K} (e : X 3 * h = transSq * q) :
    ∃ q', q = X 3 * q' := by
  let ε : MvPolynomial (Fin 4) K →ₐ[K] MvPolynomial (Fin 4) K :=
    aeval (fun i => if i ∈ {i : Fin 4 | i ≠ 3} then X i else 0)
  have hq := divMonomial_add_modMonomial_single q 3
  set b := q.modMonomial (Finsupp.single 3 1) with hbdef
  have hb : (3 : Fin 4) ∉ b.vars := by
    intro h3
    obtain ⟨e', he, h3e⟩ := (mem_vars 3).1 h3
    have hle : Finsupp.single 3 1 ≤ e' := by
      intro i
      by_cases hi : i = 3
      · subst hi
        simpa [Finsupp.mem_support_iff, Nat.one_le_iff_ne_zero] using h3e
      · simp [Ne.symm hi]
    exact (mem_support_iff.1 he) (coeff_modMonomial_of_le _ hle)
  have hεb : ε b = b := aeval_ite_mem_eq_self b (fun i hi => by
    simp only [Set.mem_setOf_eq]
    rintro rfl
    exact hb hi)
  have hε3 : ε (X 3) = 0 := by simp [ε]
  have hεtransSq : ε transSq = -(X 1 * X 2) := by simp [ε, transSq]
  have e' := congrArg ε e
  rw [map_mul, map_mul, hε3, zero_mul, hεtransSq, ← hq, map_add, map_mul, hε3, zero_mul, zero_add,
    hεb] at e'
  have hb0 : b = 0 := by
    have : (X 1 * X 2 : MvPolynomial (Fin 4) K) * b = 0 := by linear_combination e'
    exact (mul_eq_zero.1 this).resolve_left (mul_ne_zero (X_ne_zero 1) (X_ne_zero 2))
  rw [hb0, add_zero] at hq
  exact ⟨_, hq.symm⟩

/-- **The null cone is the kernel of spinor helicity.** A polynomial in the momenta vanishes
under `P_{α α̇} ↦ λ_α λ̃_α̇` if and only if it is a multiple of `P² = P₀P₃ − P₁P₂`. -/
theorem segre_eq_zero_iff (g : MvPolynomial (Fin 4) K) : segre g = 0 ↔ transSq ∣ g := by
  constructor
  · intro hg
    obtain ⟨k, r, q, hr, e⟩ := exists_reduce g
    have hr0 : r = 0 := segre_eq_zero_of_not_mem_vars hr (by
      have := congrArg segre e
      rw [map_mul, hg, mul_zero, map_add, map_mul, segre_box, zero_mul, add_zero] at this
      exact this.symm)
    rw [hr0, zero_add] at e
    induction k generalizing q with
    | zero => exact ⟨q, by simpa using e⟩
    | succ n ih =>
      obtain ⟨q', rfl⟩ := exists_X3_cofactor (h := X 3 ^ n * g) (q := q) (by rw [← e]; ring)
      exact ih q' (mul_left_cancel₀ (X_ne_zero 3) (by linear_combination e))
  · rintro ⟨q, rfl⟩
    rw [map_mul, segre_box, zero_mul]

/-! ### Adding one particle

The momentum ring of `n + 1` particles is `MvPolynomial (Fin 4) K'` with `K'` the momentum ring
of the first `n`. The spinor-helicity map of `n + 1` particles is `segre` on the new particle
followed by the map `φ` of the first `n` on coefficients. Its kernel is generated by the new
`P²` together with the old kernel. Iterating gives `ker = (P₁², …, P_n²)`. -/

section AddParticle

variable {K' L : Type*} [CommRing K'] [CommRing L]

theorem segre_C (a : K') : segre (C a : MvPolynomial (Fin 4) K') = C a := by
  rw [C_apply, segre_monomial, map_zero]

theorem segre_map (f : K' →+* L) (g : MvPolynomial (Fin 4) K') :
    segre (map f g) = map f (segre g) := by
  induction g using MvPolynomial.induction_on' with
  | monomial d c => rw [map_monomial, segre_monomial, segre_monomial, map_monomial]
  | add p p' hp hp' => rw [map_add, map_add, hp, hp', map_add, map_add]

theorem map_transSq (f : K' →+* L) : map f (transSq : MvPolynomial (Fin 4) K') = transSq := by
  simp [transSq]

/-- **Adding one particle.** For a ring map `φ : K' → L` into a domain, the kernel of
`g ↦ φ(segre g)` is generated by `P²` and the extension of `ker φ`. -/
theorem map_segre_eq_zero_iff [IsDomain L] (φ : K' →+* L) (g : MvPolynomial (Fin 4) K') :
    map φ (segre g) = 0 ↔
      g ∈ Ideal.span {(transSq : MvPolynomial (Fin 4) K')} ⊔ Ideal.map C (RingHom.ker φ) := by
  haveI : (RingHom.ker φ).IsPrime := RingHom.ker_isPrime φ
  set ψ := Ideal.Quotient.mk (RingHom.ker φ)
  have hφ : ∀ x : MvPolynomial (Fin 4) K', map φ x = map (RingHom.kerLift φ) (map ψ x) := by
    intro x
    rw [map_map]
    congr 1
  have hinj : Function.Injective (map (RingHom.kerLift φ) :
      MvPolynomial (Fin 4) (K' ⧸ RingHom.ker φ) → MvPolynomial (Fin 4) L) :=
    map_injective _ (RingHom.kerLift_injective φ)
  have key : map φ (segre g) = 0 ↔ (transSq : MvPolynomial (Fin 4) _) ∣ map ψ g := by
    rw [← segre_eq_zero_iff, segre_map, hφ]
    constructor
    · intro h; exact hinj (by rw [h, map_zero])
    · intro h; rw [h, map_zero]
  rw [key]
  constructor
  · rintro ⟨h, hh⟩
    obtain ⟨h', rfl⟩ := map_surjective ψ Ideal.Quotient.mk_surjective h
    have hk : g - transSq * h' ∈ RingHom.ker (map ψ : MvPolynomial (Fin 4) K' →+* _) := by
      rw [RingHom.mem_ker, map_sub, map_mul, map_transSq, hh, sub_self]
    rw [ker_map, Ideal.mk_ker] at hk
    have h1 : transSq * h' ∈ Ideal.span {(transSq : MvPolynomial (Fin 4) K')} ⊔
        Ideal.map C (RingHom.ker φ) :=
      Ideal.mem_sup_left (Ideal.mul_mem_right h' _ (Ideal.mem_span_singleton_self _))
    have h2 := Ideal.add_mem _ h1 (Ideal.mem_sup_right hk)
    simpa using h2
  · intro hg
    rw [← Ideal.mem_span_singleton]
    have hle : Ideal.span {(transSq : MvPolynomial (Fin 4) K')} ⊔ Ideal.map C (RingHom.ker φ) ≤
        Ideal.comap (map ψ) (Ideal.span {(transSq : MvPolynomial (Fin 4) (K' ⧸ RingHom.ker φ))}) := by
      refine sup_le ?_ ?_
      · rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, Ideal.mem_comap,
          map_transSq]
        exact Ideal.mem_span_singleton_self _
      · intro x hx
        rw [← Ideal.mk_ker (I := RingHom.ker φ), ← ker_map, RingHom.mem_ker] at hx
        rw [Ideal.mem_comap, hx]
        exact Ideal.zero_mem _
    exact hle hg

end AddParticle

end ConformalEOM
