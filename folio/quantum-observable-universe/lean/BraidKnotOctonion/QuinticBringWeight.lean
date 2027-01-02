import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.Algebra.Polynomial.Basis
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-!
# The first Lagrange resolvent of Bring's curve and the coordinate of `y² = x⁵ - 1`

Let `K` be a commutative ring with an element `ζ` such that `1 + ζ + ζ² + ζ³ + ζ⁴ = 0`, in which `5` is
no zero divisor.  On `K[x, y]/(y² - x⁵ + 1)` let the generator of `ℤ/5` act by `x ↦ ζ⁻¹ x`, `y ↦ y`, and on
`K[x₀, …, x₄]/(p₁, p₂, p₃)`, the homogeneous coordinate ring of Bring's curve, by `x_j ↦ x_{j+1}`.
`weight_match_every_item`: `x` and `w = ∑ ζ^j x_j` both have weight `ζ⁻¹`, their powers are linearly
independent, and `x^k ↦ w^k` is an equivariant isomorphism of the spans of the powers.
-/

set_option autoImplicit false

namespace QOU.BraidKnotOctonion.QuinticBringWeight

open Polynomial
open scoped nonZeroDivisors

variable (K : Type*) [CommRing K]

/-- The coordinate ring of `y² = x⁵ - 1`. -/
abbrev Quintic := MvPolynomial (Fin 2) K ⧸
  Ideal.span {(MvPolynomial.X 1 ^ 2 - MvPolynomial.X 0 ^ 5 + 1 : MvPolynomial (Fin 2) K)}

/-- The power sum `p_k` in five variables. -/
noncomputable def psum5 (k : ℕ) : MvPolynomial (Fin 5) K := ∑ i, MvPolynomial.X i ^ k

/-- The homogeneous coordinate ring of Bring's curve. -/
abbrev Bring := MvPolynomial (Fin 5) K ⧸ Ideal.span {psum5 K 1, psum5 K 2, psum5 K 3}

variable {K}

/-- The coordinates of the quintic. -/
noncomputable def cx (i : Fin 2) : Quintic K := Ideal.Quotient.mk _ (MvPolynomial.X i)

/-- The coordinates of Bring's curve. -/
noncomputable def cz (i : Fin 5) : Bring K := Ideal.Quotient.mk _ (MvPolynomial.X i)

/-- The first Lagrange resolvent. -/
noncomputable def res (ζ : K) : Bring K := ∑ i : Fin 5, algebraMap K _ (ζ ^ (i : ℕ)) * cz i

theorem zeta_pow {ζ : K} (h : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) : ζ ^ 5 = 1 := by
  linear_combination (ζ - 1) * h

/-- The polynomial whose quotient is the quintic over `K[x]`. -/
noncomputable def pol : K[X][X] := X ^ 2 - C (X ^ 5 - 1)

theorem pol_monic : (pol (K := K)).Monic := monic_X_pow_sub_C _ two_ne_zero

theorem quintic_transcendental : Function.Injective (aeval (R := K) (cx (K := K) 0)) := by
  rcases subsingleton_or_nontrivial K with h | h
  · exact Function.injective_of_subsingleton _
  let f : MvPolynomial (Fin 2) K →ₐ[K] AdjoinRoot (pol (K := K)) :=
    MvPolynomial.aeval fun i => if i = 0 then AdjoinRoot.of pol X else AdjoinRoot.root pol
  have hf : ∀ a ∈ Ideal.span {(MvPolynomial.X 1 ^ 2 - MvPolynomial.X 0 ^ 5 + 1 : MvPolynomial (Fin 2) K)},
      f a = 0 := by
    intro a ha
    obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.1 ha
    have e : (AdjoinRoot.root (pol (K := K))) ^ 2 - AdjoinRoot.of pol (X ^ 5 - 1) = 0 := by
      have : AdjoinRoot.mk (pol (K := K)) (X ^ 2 - C (X ^ 5 - 1)) = 0 := AdjoinRoot.mk_self
      rw [map_sub, map_pow, AdjoinRoot.mk_X] at this
      exact this
    have : f (MvPolynomial.X 1 ^ 2 - MvPolynomial.X 0 ^ 5 + 1) = 0 := by
      have h10 : (1 : Fin 2) ≠ 0 := by decide
      simp only [f, map_add, map_sub, map_pow, map_one, MvPolynomial.aeval_X, ↓reduceIte, if_neg h10] at e ⊢
      linear_combination e
    rw [map_mul, this, mul_zero]
  let g := Ideal.Quotient.liftₐ _ f hf
  have hg : ∀ p : K[X], g (aeval (cx 0) p) = AdjoinRoot.of pol p := by
    intro p
    have hx : g (cx 0) = AdjoinRoot.of pol X := by
      change f (MvPolynomial.X 0) = _
      simp [f]
    induction p using Polynomial.induction_on' with
    | add p q hp hq => rw [map_add, map_add, hp, hq, map_add]
    | monomial n a =>
      rw [aeval_monomial, map_mul, map_pow, hx, AlgHom.commutes, ← C_mul_X_pow_eq_monomial, map_mul, map_pow]
      rfl
  intro p q hpq
  have h1 : AdjoinRoot.mk (pol (K := K)) (C (p - q)) = 0 := by
    change AdjoinRoot.of pol (p - q) = 0
    rw [← hg, map_sub, hpq, sub_self, map_zero]
  by_contra hne
  refine pol_monic.not_dvd_of_degree_lt (C_ne_zero.2 (sub_ne_zero.2 hne)) ?_ (AdjoinRoot.mk_eq_zero.1 h1)
  rw [pol, degree_X_pow_sub_C two_pos]
  exact lt_of_le_of_lt degree_C_le (by norm_num)

theorem zeta_sum {ζ : K} (h : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) :
    ∑ i : Fin 5, ζ ^ (4 * (i : ℕ)) = 0 ∧ ∑ i : Fin 5, ζ ^ (4 * (i : ℕ) * 2) = 0 ∧
      ∑ i : Fin 5, ζ ^ (4 * (i : ℕ) * 3) = 0 := by
  have hv : ((3 : Fin 5) : ℕ) = 3 ∧ ((4 : Fin 5) : ℕ) = 4 := ⟨rfl, rfl⟩
  simp only [Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two, hv.1, hv.2]
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (ζ^12 - ζ^11 + ζ^8 - ζ^6 + ζ^4 - ζ + 1) * h
  · linear_combination (ζ^28 - ζ^27 + ζ^23 - ζ^22 + ζ^20 - ζ^19 + ζ^18 - ζ^17 + ζ^15 - ζ^14 + ζ^13 - ζ^11 + ζ^10 - ζ^9
      + ζ^8 - ζ^6 + ζ^5 - ζ + 1) * h
  · linear_combination (ζ^44 - ζ^43 + ζ^39 - ζ^38 + ζ^34 - ζ^33 + ζ^32 - ζ^31 + ζ^29 - ζ^28 + ζ^27 - ζ^26 + ζ^24 -
      ζ^23 + ζ^22 - ζ^21 + ζ^20 - ζ^18 + ζ^17 - ζ^16 + ζ^15 - ζ^13 + ζ^12 - ζ^11 + ζ^10 - ζ^6 + ζ^5 - ζ + 1) * h

theorem bring_transcendental {ζ : K} (h : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (h5 : (5 : K) ∈ K⁰) :
    Function.Injective (aeval (R := K) (res ζ)) := by
  let f : MvPolynomial (Fin 5) K →ₐ[K] K[X] := MvPolynomial.aeval fun i => C (ζ ^ (4 * (i : ℕ))) * X
  have hfp : ∀ k, f (psum5 K k) = C (∑ i : Fin 5, ζ ^ (4 * (i : ℕ) * k)) * X ^ k := by
    intro k
    simp only [f, psum5, map_sum, map_pow, MvPolynomial.aeval_X, mul_pow, Finset.sum_mul, ← pow_mul]
  have hf : ∀ a ∈ Ideal.span {psum5 K 1, psum5 K 2, psum5 K 3}, f a = 0 := by
    intro a ha
    have hs := zeta_sum h
    refine Submodule.span_induction (p := fun a _ => f a = 0) ?_ (map_zero f) ?_ ?_ ha
    · rintro x (rfl | rfl | rfl) <;> rw [hfp]
      · simp only [mul_one, hs.1, C_0, zero_mul]
      · rw [hs.2.1, C_0, zero_mul]
      · rw [hs.2.2, C_0, zero_mul]
    · intro x y _ _ hx hy; rw [map_add, hx, hy, add_zero]
    · intro c x _ hx; rw [smul_eq_mul, map_mul, hx, mul_zero]
  let g := Ideal.Quotient.liftₐ _ f hf
  have hz : ∀ i, g (cz i) = C (ζ ^ (4 * (i : ℕ))) * X := by
    intro i
    change f (MvPolynomial.X i) = _
    simp [f]
  have hw : g (res ζ) = C 5 * X := by
    have e : ∀ i : Fin 5, g (algebraMap K _ (ζ ^ (i : ℕ)) * cz i) = X := by
      intro i
      rw [map_mul, AlgHom.commutes, hz, Polynomial.algebraMap_apply, Algebra.algebraMap_self_apply, ← mul_assoc,
        ← C_mul, ← pow_add, show (i : ℕ) + 4 * i = 5 * i by ring, pow_mul, zeta_pow h, one_pow, C_1, one_mul]
    rw [res, map_sum, Finset.sum_congr rfl fun i _ => e i, show (C 5 : K[X]) = 5 from map_ofNat C 5]
    simp
  refine (injective_iff_map_eq_zero _).2 fun p hp => ?_
  have h1 : aeval (C 5 * X : K[X]) p = 0 := by
    rw [← hw, Polynomial.aeval_algHom_apply, hp, map_zero]
  ext n
  rw [← Polynomial.comp_eq_aeval] at h1
  have h3 : p.coeff n * 5 ^ n = 0 := by
    rw [← Polynomial.comp_C_mul_X_coeff, h1, coeff_zero]
  rw [coeff_zero]
  exact (mul_right_mem_nonZeroDivisors_eq_zero_iff (pow_mem h5 n)).1 h3

/-- The generator of `ℤ/5` on the quintic: `x ↦ ζ⁻¹ x`, `y ↦ y`. -/
theorem exists_quintic_action {ζ : K} (hz : ζ ^ 5 = 1) : ∃ σ : Quintic K →ₐ[K] Quintic K,
    σ (cx 0) = ζ ^ 4 • cx 0 ∧ σ (cx 1) = cx 1 := by
  have h10 : (1 : Fin 2) ≠ 0 := by decide
  let f : MvPolynomial (Fin 2) K →ₐ[K] Quintic K :=
    MvPolynomial.aeval fun i => if i = 0 then ζ ^ 4 • cx 0 else cx 1
  have e : (cx 1 : Quintic K) ^ 2 - cx 0 ^ 5 + 1 = 0 :=
    Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span rfl)
  refine ⟨Ideal.Quotient.liftₐ _ f fun a ha => ?_, ?_, ?_⟩
  · obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.1 ha
    have : f (MvPolynomial.X 1 ^ 2 - MvPolynomial.X 0 ^ 5 + 1) = 0 := by
      simp only [f, map_add, map_sub, map_pow, map_one, MvPolynomial.aeval_X, ↓reduceIte, if_neg h10,
        smul_pow]
      rw [show (ζ ^ 4) ^ 5 = 1 by rw [← pow_mul, mul_comm, pow_mul, hz, one_pow], one_smul, e]
    rw [map_mul, this, mul_zero]
  · change f (MvPolynomial.X 0) = _; simp [f]
  · change f (MvPolynomial.X 1) = _; simp [f]

/-- The generator of `ℤ/5` on Bring's curve: `x_j ↦ x_{j+1}`. -/
theorem exists_bring_action : ∃ σ : Bring K →ₐ[K] Bring K, ∀ j, σ (cz j) = cz (j + 1) := by
  let f : MvPolynomial (Fin 5) K →ₐ[K] Bring K := MvPolynomial.aeval fun i => cz (i + 1)
  have hf : ∀ k, f (psum5 K k) = Ideal.Quotient.mk _ (psum5 K k) := by
    intro k
    conv_lhs => simp only [f, psum5, map_sum, map_pow, MvPolynomial.aeval_X]
    rw [show psum5 K k = ∑ i, MvPolynomial.X i ^ k from rfl, map_sum]
    exact Fintype.sum_equiv (Equiv.addRight (1 : Fin 5)) (fun i => cz (i + 1) ^ k)
      (fun i => Ideal.Quotient.mk _ (MvPolynomial.X i ^ k)) fun i => (map_pow _ _ _).symm
  refine ⟨Ideal.Quotient.liftₐ _ f fun a ha => ?_, fun j => ?_⟩
  · refine Submodule.span_induction (p := fun a _ => f a = 0) ?_ (map_zero f) ?_ ?_ ha
    · intro x hx
      obtain ⟨k, rfl⟩ : ∃ k, x = psum5 K k := by
        rcases hx with rfl | rfl | rfl <;> exact ⟨_, rfl⟩
      rw [hf]
      exact Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span hx)
    · intro x y _ _ hx hy; rw [map_add, hx, hy, add_zero]
    · intro c x _ hx; rw [smul_eq_mul, map_mul, hx, mul_zero]
  · change f (MvPolynomial.X j) = _; simp [f]

theorem powers_independent {A : Type*} [CommRing A] [Algebra K A] {x : A}
    (h : Function.Injective (aeval (R := K) x)) : LinearIndependent K fun k : ℕ => x ^ k := by
  have := (Polynomial.basisMonomials K).linearIndependent.map' (aeval (R := K) x).toLinearMap
    (LinearMap.ker_eq_bot.2 h)
  convert this using 1
  ext k
  simp [Polynomial.aeval_monomial]

/-- Matching the powers of two eigenvectors with one eigenvalue. -/
theorem exists_match {A B : Type*} [CommRing A] [CommRing B] [Algebra K A] [Algebra K B] {x : A} {w : B}
    (hx : LinearIndependent K fun k : ℕ => x ^ k) (hw : LinearIndependent K fun k : ℕ => w ^ k)
    (σ : A →ₐ[K] A) (ρ : B →ₐ[K] B) {c : K} (h1 : σ x = c • x) (h2 : ρ w = c • w) :
    ∃ e : Submodule.span K (Set.range fun k : ℕ => x ^ k) ≃ₗ[K] Submodule.span K (Set.range fun k : ℕ => w ^ k),
      (∀ k : ℕ, (e ⟨x ^ k, Submodule.subset_span ⟨k, rfl⟩⟩ : B) = w ^ k) ∧
      ∀ u : Submodule.span K (Set.range fun k : ℕ => x ^ k), ∃ hu : σ u ∈ Submodule.span K (Set.range fun k : ℕ => x ^ k),
        (e ⟨σ u, hu⟩ : B) = ρ (e u) := by
  let e := hx.linearCombinationEquiv.symm.trans hw.linearCombinationEquiv
  have he : ∀ k : ℕ, (e ⟨x ^ k, Submodule.subset_span ⟨k, rfl⟩⟩ : B) = w ^ k := by
    intro k
    have : hx.linearCombinationEquiv (Finsupp.single k 1) = ⟨x ^ k, Submodule.subset_span ⟨k, rfl⟩⟩ := by
      apply Subtype.ext; simp [LinearIndependent.linearCombinationEquiv_apply_coe]
    change ((hw.linearCombinationEquiv (hx.linearCombinationEquiv.symm _) : _) : B) = _
    rw [← this, LinearEquiv.symm_apply_apply]
    simp [LinearIndependent.linearCombinationEquiv_apply_coe]
  refine ⟨e, he, ?_⟩
  rintro ⟨u, hu⟩
  refine Submodule.span_induction (p := fun u hu => ∃ hv : σ u ∈ Submodule.span K (Set.range fun k : ℕ => x ^ k),
    (e ⟨σ u, hv⟩ : B) = ρ (e ⟨u, hu⟩)) ?_ ?_ ?_ ?_ hu
  · rintro _ ⟨k, rfl⟩
    have hk : σ (x ^ k) = c ^ k • x ^ k := by rw [map_pow, h1, smul_pow]
    have hv : σ (x ^ k) ∈ Submodule.span K (Set.range fun k : ℕ => x ^ k) := by
      rw [hk]; exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩)
    refine ⟨hv, ?_⟩
    have : (⟨σ (x ^ k), hv⟩ : Submodule.span K (Set.range fun k : ℕ => x ^ k)) =
        c ^ k • ⟨x ^ k, Submodule.subset_span ⟨k, rfl⟩⟩ := Subtype.ext hk
    rw [this, map_smul, Submodule.coe_smul, he, map_pow, h2, smul_pow]
  · refine ⟨by rw [map_zero]; exact Submodule.zero_mem _, ?_⟩
    have : (⟨σ 0, by rw [map_zero]; exact Submodule.zero_mem _⟩ :
        Submodule.span K (Set.range fun k : ℕ => x ^ k)) = 0 := Subtype.ext (map_zero σ)
    rw [this]
    change _ = ρ (e 0 : B)
    simp
  · rintro a b ha hb ⟨ha', h3⟩ ⟨hb', h4⟩
    refine ⟨by rw [map_add]; exact Submodule.add_mem _ ha' hb', ?_⟩
    have : (⟨σ (a + b), by rw [map_add]; exact Submodule.add_mem _ ha' hb'⟩ :
        Submodule.span K (Set.range fun k : ℕ => x ^ k)) = ⟨σ a, ha'⟩ + ⟨σ b, hb'⟩ := Subtype.ext (map_add σ a b)
    rw [this, map_add, Submodule.coe_add, h3, h4, ← map_add, ← Submodule.coe_add, ← map_add]
    rfl
  · rintro r a ha ⟨ha', h3⟩
    refine ⟨by rw [map_smul]; exact Submodule.smul_mem _ _ ha', ?_⟩
    have : (⟨σ (r • a), by rw [map_smul]; exact Submodule.smul_mem _ _ ha'⟩ :
        Submodule.span K (Set.range fun k : ℕ => x ^ k)) = r • ⟨σ a, ha'⟩ := Subtype.ext (map_smul σ r a)
    rw [this, map_smul, Submodule.coe_smul, h3, ← map_smul, ← Submodule.coe_smul, ← map_smul]
    rfl

/-- **`prop:x5-bring-weight-identification`**, every item. -/
theorem weight_match_every_item {K : Type*} [CommRing K] {ζ : K}
    (h : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (h5 : (5 : K) ∈ K⁰) :
    ζ * ζ ^ 4 = 1 ∧ ∃ (σ : Quintic K →ₐ[K] Quintic K) (ρ : Bring K →ₐ[K] Bring K),
      σ (cx 0) = ζ ^ 4 • cx 0 ∧ σ (cx 1) = cx 1 ∧ (∀ j, ρ (cz j) = cz (j + 1)) ∧ ρ (res ζ) = ζ ^ 4 • res ζ ∧
      (∀ k : ℕ, σ (cx 0 ^ k) = (ζ ^ 4) ^ k • cx 0 ^ k ∧ ρ (res ζ ^ k) = (ζ ^ 4) ^ k • res ζ ^ k) ∧
      LinearIndependent K (fun k : ℕ => (cx 0 : Quintic K) ^ k) ∧ LinearIndependent K (fun k : ℕ => res ζ ^ k) ∧
      ∃ e : Submodule.span K (Set.range fun k : ℕ => (cx 0 : Quintic K) ^ k) ≃ₗ[K]
          Submodule.span K (Set.range fun k : ℕ => res ζ ^ k),
        (∀ k : ℕ, (e ⟨cx 0 ^ k, Submodule.subset_span ⟨k, rfl⟩⟩ : Bring K) = res ζ ^ k) ∧
        ∀ u : Submodule.span K (Set.range fun k : ℕ => (cx 0 : Quintic K) ^ k),
          ∃ hu : σ u ∈ Submodule.span K (Set.range fun k : ℕ => (cx 0 : Quintic K) ^ k),
          (e ⟨σ u, hu⟩ : Bring K) = ρ (e u) := by
  have hz := zeta_pow h
  obtain ⟨σ, h1, h2⟩ := exists_quintic_action hz
  obtain ⟨ρ, h3⟩ := exists_bring_action (K := K)
  have h4 : ρ (res ζ) = ζ ^ 4 • res ζ := by
    have hv : ((3 : Fin 5) : ℕ) = 3 ∧ ((4 : Fin 5) : ℕ) = 4 := ⟨rfl, rfl⟩
    refine Eq.trans ?_ (Algebra.smul_def (ζ ^ 4) (res ζ)).symm
    simp only [res, map_add, map_mul, AlgHom.commutes, h3, Algebra.smul_def, Fin.sum_univ_five, Fin.val_zero,
      Fin.val_one, Fin.val_two, hv.1, hv.2, map_pow]
    have hz' : (algebraMap K (Bring K) ζ) ^ 5 = 1 := by rw [← map_pow, hz, map_one]
    simp only [show (0 + 1 : Fin 5) = 1 from rfl, show (1 + 1 : Fin 5) = 2 from rfl,
      show (2 + 1 : Fin 5) = 3 from rfl, show (3 + 1 : Fin 5) = 4 from rfl, show (4 + 1 : Fin 5) = 0 from rfl]
    linear_combination -(cz 1 + algebraMap K (Bring K) ζ * cz 2 + algebraMap K (Bring K) ζ ^ 2 * cz 3 +
      algebraMap K (Bring K) ζ ^ 3 * cz 4) * hz'
  have hx := powers_independent (quintic_transcendental (K := K))
  have hw := powers_independent (bring_transcendental h h5)
  exact ⟨by rw [← pow_succ', hz], σ, ρ, h1, h2, h3, h4,
    fun k => ⟨by rw [map_pow, h1, smul_pow], by rw [map_pow, h4, smul_pow]⟩, hx, hw, exists_match hx hw σ ρ h1 h4⟩

end QOU.BraidKnotOctonion.QuinticBringWeight
