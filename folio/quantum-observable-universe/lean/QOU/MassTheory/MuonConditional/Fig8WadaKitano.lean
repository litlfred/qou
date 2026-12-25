/-
Copyright (c) 2026 litlfred. All rights reserved.
Audit: docs/audits/2026-12-24-fig8-wada-kitano.md
-/
import QOU.Algebra.TwoTermTorsion
import QOU.MassTheory.MuonConditional.Fig8ExactTorsion

/-!
# The figure-eight integers `T_N` are inverse torsions of the presentation complex

`Fig8ExactTorsion` proves `det Φ(∂r₂/∂x) = T_N · det(Φ(z) − 1)` with the cofactor
determinant `Kern.det` of a kernel. `Algebra.TwoTermTorsion` proves the Wada–Kitano identity
`det A · τ = (−1)^n · det(Z − 1)` for the torsion `τ` of the twisted chain complex of a
two-generator one-relator presentation, with the basis-free determinant of an endomorphism.
This file joins them.

* `Kern.det_toEnd`: the determinant of the operator `v ↦ (∑ j, K i j · v j)_i` is `Kern.det K`,
  over any commutative ring. Both sides are values of the determinant form of the standard
  basis: an alternating form is fixed by its value on a basis, and the Leibniz form takes the
  value `1` there.
* `kitano_word`: for every word `w` in `x, z` and every representation `Φ` by kernels with
  `Φ(w) = 1`, `det Φ(∂w/∂x) · τ = (−1)^n · det(Φ(z) − 1)`. The chain-complex condition is the
  Fox fundamental formula, so it is proved here and not assumed.
* `plus_two_mul_tau`, …, `minus_six_mul_tau`: for the figure-eight relator `r₂` and
  `ρ_N = Sym^{N−1}` of the holonomy, `T_N · τ = 1` with
  `T₂ = −2, 6`, `T₄ = 4, 36`, `T₆ = −98, 726`. For `N = 2` this holds over every commutative
  ring with a root of `ω² + ω + 1`; for `N = 4, 6` it needs `det(Φ(z) − 1)` to be a
  non-zero-divisor, which holds in every domain of characteristic zero
  (`det_symZ_mem_four`, `det_symZ_mem_six`).
* `exists_section`: a section of `d₂` exists as soon as `det Φ(∂w/∂x)` is a unit, so the
  hypothesis `hsec` of the theorems can be met.

So `T_N` is the reciprocal of the torsion `τ`: this is the convention in which the Wada
quotient has the Fox determinant in the numerator.

*Cited, not proved here:* that the presentation 2-complex of `⟨x, z | r₂⟩` carries the
torsion of the knot exterior (it is simple homotopy equivalent to it: T. Kitano, *Twisted
Alexander polynomial and Reidemeister torsion*, Pacific J. Math. 174 (1996) 431–442).
-/

namespace QOU.MassTheory.MuonConditional.Fig8ExactTorsion

open scoped BigOperators
open Module (Basis)
open QOU.Algebra

namespace Kern

variable {n : ℕ} {R : Type*} [CommRing R]

/-- The operator on `Fin n → R` with kernel `K`: `(K v) i = ∑ j, K i j · v j`. It is a ring
map from kernels under composition to endomorphisms. -/
def toEnd : Kern n R →+* ((Fin n → R) →ₗ[R] (Fin n → R)) where
  toFun K :=
    { toFun := fun v i => ∑ j, K i j * v j
      map_add' := fun v w => by ext i; simp [mul_add, Finset.sum_add_distrib]
      map_smul' := fun c v => by ext i; simp [Finset.mul_sum, mul_left_comm] }
  map_one' := by ext v i; simp [one_apply]
  map_zero' := by ext v i; simp
  map_add' A B := by ext v i; simp [add_mul, Finset.sum_add_distrib]
  map_mul' A B := by
    refine LinearMap.ext fun v => funext fun i => ?_
    change ∑ j, (∑ k, A i k * B k j) * v j = ∑ k, A i k * ∑ j, B k j * v j
    simp only [Finset.sum_mul, Finset.mul_sum, mul_assoc]
    exact Finset.sum_comm

@[simp] theorem toEnd_apply (K : Kern n R) (v : Fin n → R) (i : Fin n) :
    toEnd K v i = ∑ j, K i j * v j := rfl

/-- The Leibniz form `(v₁, …, v_n) ↦ ∑_σ sign σ · ∏ᵢ v_{σ i}(i)` as an alternating map. -/
def leibnizForm (n : ℕ) (R : Type*) [CommRing R] : (Fin n → R) [⋀^Fin n]→ₗ[R] R :=
  MultilinearMap.alternatization
    ((MultilinearMap.mkPiAlgebra R (Fin n) R).compLinearMap fun i => LinearMap.proj i)

theorem leibnizForm_apply (v : Fin n → Fin n → R) :
    leibnizForm n R v =
      ∑ σ : Equiv.Perm (Fin n), ((Equiv.Perm.sign σ : ℤ) : R) * ∏ i, v (σ i) i := by
  simp [leibnizForm, MultilinearMap.alternatization_apply, Units.smul_def]

/-- The Leibniz form is `1` on the standard basis: only the identity permutation contributes. -/
theorem leibnizForm_basisFun : leibnizForm n R (Pi.basisFun R (Fin n)) = 1 := by
  rw [leibnizForm_apply, Finset.sum_eq_single 1]
  · simp
  · intro σ _ hσ
    obtain ⟨i, hi⟩ : ∃ i, σ i ≠ i := by
      by_contra h
      push_neg at h
      exact hσ (Equiv.ext h)
    rw [Finset.prod_eq_zero (Finset.mem_univ i), mul_zero]
    simp [hi.symm]
  · simp

/-- **The two determinants agree:** the determinant of the operator with kernel `K` is the
cofactor expansion `Kern.det K`, over any commutative ring. -/
theorem det_toEnd (K : Kern n R) : LinearMap.det (toEnd K) = K.det := by
  have hf : leibnizForm n R = (Pi.basisFun R (Fin n)).det := by
    have h := (leibnizForm n R).eq_smul_basis_det (Pi.basisFun R (Fin n))
    rwa [leibnizForm_basisFun, one_smul] at h
  have h := (Pi.basisFun R (Fin n)).det_comp (toEnd K) (Pi.basisFun R (Fin n))
  rw [Basis.det_self, mul_one, ← hf, leibnizForm_apply] at h
  rw [← h, det_eq_leibniz, leibniz]
  refine Finset.sum_congr rfl fun σ _ => ?_
  congr 1
  refine Finset.prod_congr rfl fun i _ => ?_
  simp [Pi.single_apply]

end Kern

section General

variable {n : ℕ} {R : Type*} [CommRing R]

/-- The chain complex condition `d₂ ∘ d₁ = 0` of the presentation `⟨x, z | w⟩`, from the Fox
fundamental formula and `Φ(w) = 1`. -/
theorem fox_comp (ρ : Rep (Kern n R)) (hx : ρ.xi * ρ.x = 1) (hz : ρ.zi * ρ.z = 1)
    (w : List Letter) (hw : evalW ρ w = 1) :
    Kern.toEnd (foxD ρ .x w) ∘ₗ (Kern.toEnd ρ.x - 1)
      + Kern.toEnd (foxD ρ .z w) ∘ₗ (Kern.toEnd ρ.z - 1) = 0 := by
  have h := congrArg Kern.toEnd (fox_fundamental ρ hx hz w)
  rw [hw, sub_self, map_zero, map_add, map_mul, map_mul, map_sub, map_sub, map_one] at h
  exact h

/-- **Wada–Kitano for a word.** Let `Φ` represent `x, z` by kernels over a commutative ring,
with `Φ(w) = 1`. For every section `(S₁, S₂)` of `d₂`, the torsion `τ` of the presentation
complex of `⟨x, z | w⟩` satisfies `det Φ(∂w/∂x) · τ = (−1)^n · det(Φ(z) − 1)`. -/
theorem kitano_word (ρ : Rep (Kern n R)) (hx : ρ.xi * ρ.x = 1) (hz : ρ.zi * ρ.z = 1)
    (w : List Letter) (hw : evalW ρ w = 1) (S₁ S₂ : (Fin n → R) →ₗ[R] (Fin n → R))
    (hsec : Kern.toEnd (foxD ρ .x w) ∘ₗ S₁ + Kern.toEnd (foxD ρ .z w) ∘ₗ S₂ = 1) :
    (foxD ρ .x w).det * TwoTermTorsion.torsion (Kern.toEnd ρ.x) (Kern.toEnd ρ.z) S₁ S₂
      = (-1) ^ n * (ρ.z - 1).det := by
  have h := TwoTermTorsion.kitano _ _ _ _ S₁ S₂ (fox_comp ρ hx hz w hw) hsec
  rcases subsingleton_or_nontrivial R with _ | _
  · exact Subsingleton.elim _ _
  · rwa [Module.finrank_fin_fun, Kern.det_toEnd, ← map_one (Kern.toEnd (n := n) (R := R)),
      ← map_sub, Kern.det_toEnd] at h

/-- A section of `d₂` exists when `det Φ(∂w/∂x)` is a unit: take `S₁ = Φ(∂w/∂x)⁻¹`, `S₂ = 0`. -/
theorem exists_section (ρ : Rep (Kern n R)) (w : List Letter)
    (hu : IsUnit (foxD ρ .x w).det) :
    ∃ S₁ S₂ : (Fin n → R) →ₗ[R] (Fin n → R),
      Kern.toEnd (foxD ρ .x w) ∘ₗ S₁ + Kern.toEnd (foxD ρ .z w) ∘ₗ S₂ = 1 := by
  rw [← Kern.det_toEnd, ← LinearMap.isUnit_iff_isUnit_det] at hu
  obtain ⟨S, hS⟩ := hu.exists_right_inv
  exact ⟨S, 0, by rw [LinearMap.comp_zero, add_zero]; exact hS⟩

/-- If the Wada quotient is `T`, i.e. `det Φ(∂w/∂x) = T · det(Φ(z) − 1)`, and
`det(Φ(z) − 1)` is a non-zero-divisor, then `T · τ = (−1)^n`. -/
theorem quotient_mul_torsion (ρ : Rep (Kern n R)) (hx : ρ.xi * ρ.x = 1)
    (hz : ρ.zi * ρ.z = 1) (w : List Letter) (hw : evalW ρ w = 1) (T : R)
    (hT : (foxD ρ .x w).det = T * (ρ.z - 1).det) (hd : (ρ.z - 1).det ∈ nonZeroDivisors R)
    (S₁ S₂ : (Fin n → R) →ₗ[R] (Fin n → R))
    (hsec : Kern.toEnd (foxD ρ .x w) ∘ₗ S₁ + Kern.toEnd (foxD ρ .z w) ∘ₗ S₂ = 1) :
    T * TwoTermTorsion.torsion (Kern.toEnd ρ.x) (Kern.toEnd ρ.z) S₁ S₂ = (-1) ^ n := by
  have h := kitano_word ρ hx hz w hw S₁ S₂ hsec
  rw [hT] at h
  refine sub_eq_zero.mp ((mem_nonZeroDivisors_iff.mp hd).2 _ ?_)
  linear_combination h

end General

section FigureEight

variable {R : Type*} [CommRing R]

/-- `Sym^d(X⁻¹) · Sym^d(X) = 1` over `R`, transported from `ℤ[ω]`. -/
theorem symXinv_mul_symX (ω : R) (hω : ω ^ 2 + ω + 1 = 0) (d : ℕ)
    (h : symPow d (holXinv : Kern 2 Eis) * symPow d holX = 1) :
    symPow d (holXinv : Kern 2 R) * symPow d holX = 1 := by
  rw [← holXinv_map ω hω, ← holX_map ω hω, symPow_map, symPow_map, ← map_mul, h, map_one]

/-- `Sym^d(Z⁻¹) · Sym^d(Z) = 1` over `R`, transported from `ℤ[ω]`. -/
theorem symZinv_mul_symZ (ω : R) (hω : ω ^ 2 + ω + 1 = 0) (d : ℕ)
    (h : symPow d (holZinv Eis.ω) * symPow d (holZ Eis.ω) = 1) :
    symPow d (holZinv ω) * symPow d (holZ ω) = 1 := by
  rw [← holZinv_map ω hω, ← holZ_map ω hω, symPow_map, symPow_map, ← map_mul, h, map_one]

/-- In a domain of characteristic zero, `a + bω ↦ a + b·ω'` is injective on `ℤ[ω]`:
`a + bω' = 0` forces `a² − ab + b² = 0`. -/
theorem toRing_injective [IsDomain R] [CharZero R] (ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    Function.Injective (Eis.toRing ω hω) := by
  rw [injective_iff_map_eq_zero]
  intro a ha
  have h0 : (a.re : R) + a.im * ω = 0 := ha
  have h1 : ((a.re ^ 2 - a.re * a.im + a.im ^ 2 : ℤ) : R) = 0 := by
    push_cast
    linear_combination ((a.re : R) - a.im - a.im * ω) * h0 + (a.im : R) ^ 2 * hω
  have h2 : a.re ^ 2 - a.re * a.im + a.im ^ 2 = 0 := by exact_mod_cast h1
  have him : a.im = 0 := by
    by_contra h
    nlinarith [sq_nonneg (2 * a.re - a.im), sq_pos_of_ne_zero h]
  have hre : a.re = 0 := by simpa [him] using h2
  exact Eis.ext hre him

theorem det_symZ_mem [IsDomain R] [CharZero R] (ω : R) (hω : ω ^ 2 + ω + 1 = 0) (d : ℕ)
    (h : (symPow d (holZ Eis.ω) - 1).det ≠ 0) :
    (symPow d (holZ ω) - 1).det ∈ nonZeroDivisors R := by
  rw [symZ_sub_one_eq_map ω hω, Kern.det_map]
  exact mem_nonZeroDivisors_of_ne_zero
    ((map_ne_zero_iff _ (toRing_injective ω hω)).mpr h)

/-- `det(Sym³(Z) − 1)` is a non-zero-divisor in every domain of characteristic zero. -/
theorem det_symZ_mem_four [IsDomain R] [CharZero R] (ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    (symPow 3 (holZ ω) - 1).det ∈ nonZeroDivisors R :=
  det_symZ_mem ω hω 3 det_symZ_sub_one_ne_zero_four

/-- `det(Sym⁵(Z) − 1)` is a non-zero-divisor in every domain of characteristic zero. -/
theorem det_symZ_mem_six [IsDomain R] [CharZero R] (ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    (symPow 5 (holZ ω) - 1).det ∈ nonZeroDivisors R :=
  det_symZ_mem ω hω 5 det_symZ_sub_one_ne_zero_six

/-- For `N = 2`, `det(Z − 1) = ω`, a unit (`ω · (−ω − 1) = 1`) in every commutative ring. -/
theorem det_symZ_mem_two (ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    (symPow 1 (holZ ω) - 1).det ∈ nonZeroDivisors R := by
  have h : (symPow 1 (holZ ω) - 1).det = ω := by
    rw [symZ_sub_one_eq_map ω hω, Kern.det_map, symZ_two, det_SZ2_sub_one]
    simp [Eis.toRing]
  rw [h]
  exact (IsUnit.of_mul_eq_one (a := ω) (-ω - 1) (by linear_combination -hω)).mem_nonZeroDivisors

/-- The torsion `τ` of the presentation complex of `⟨x, z | r₂⟩` for the representation `ρ`
and the section `(S₁, S₂)` of `d₂`. -/
noncomputable abbrev tau {n : ℕ} (ρ : Rep (Kern n R))
    (S₁ S₂ : (Fin n → R) →ₗ[R] (Fin n → R)) : R :=
  TwoTermTorsion.torsion (Kern.toEnd ρ.x) (Kern.toEnd ρ.z) S₁ S₂

/-- `(S₁, S₂)` is a section of `d₂` for the relator `r₂`: `Φ(∂r₂/∂x) S₁ + Φ(∂r₂/∂z) S₂ = 1`. -/
def IsSection {n : ℕ} (ρ : Rep (Kern n R)) (S₁ S₂ : (Fin n → R) →ₗ[R] (Fin n → R)) : Prop :=
  Kern.toEnd (foxD ρ .x r2) ∘ₗ S₁ + Kern.toEnd (foxD ρ .z r2) ∘ₗ S₂ = 1

/-- **`T_2⁺ · τ = 1`, `T_2⁺ = −2`.** Over any commutative ring with `ω² + ω + 1 = 0`, the
torsion of the presentation complex for `ρ_2⁺` satisfies `−2 · τ = 1`. -/
theorem plus_two_mul_tau (ω : R) (hω : ω ^ 2 + ω + 1 = 0)
    (S₁ S₂ : (Fin 2 → R) →ₗ[R] (Fin 2 → R)) (hsec : IsSection (rhoPlus ω 1) S₁ S₂) :
    (-2 : R) * tau (rhoPlus ω 1) S₁ S₂ = 1 := by
  have h := quotient_mul_torsion (rhoPlus ω 1)
    (symXinv_mul_symX ω hω 1 (by rw [symXinv_two, symX_two, symXinv_mul_symX_two]))
    (symZinv_mul_symZ ω hω 1 (by rw [symZinv_two, symZ_two, symZinv_mul_symZ_two]))
    r2 (relator_plus_two ω hω) (-2) (torsion_plus_two ω hω) (det_symZ_mem_two ω hω) S₁ S₂ hsec
  exact h.trans (by norm_num)

/-- **`T_2⁻ · τ = 1`, `T_2⁻ = 6`.** Over any commutative ring with `ω² + ω + 1 = 0`, the
torsion of the presentation complex for `ρ_2⁻` satisfies `6 · τ = 1`. -/
theorem minus_two_mul_tau (ω : R) (hω : ω ^ 2 + ω + 1 = 0)
    (S₁ S₂ : (Fin 2 → R) →ₗ[R] (Fin 2 → R)) (hsec : IsSection (rhoMinus ω 1) S₁ S₂) :
    (6 : R) * tau (rhoMinus ω 1) S₁ S₂ = 1 := by
  have h := quotient_mul_torsion (rhoMinus ω 1)
    ((neg_mul_neg _ _).trans
      (symXinv_mul_symX ω hω 1 (by rw [symXinv_two, symX_two, symXinv_mul_symX_two])))
    (symZinv_mul_symZ ω hω 1 (by rw [symZinv_two, symZ_two, symZinv_mul_symZ_two]))
    r2 (relator_minus_two ω hω) (6) (torsion_minus_two ω hω) (det_symZ_mem_two ω hω) S₁ S₂ hsec
  exact h.trans (by norm_num)

/-- **`T_4⁺ · τ = 1`, `T_4⁺ = 4`.** If `det(Φ(z) − 1)` is a non-zero-divisor, the
torsion of the presentation complex for `ρ_4⁺` satisfies `4 · τ = 1`. -/
theorem plus_four_mul_tau (ω : R) (hω : ω ^ 2 + ω + 1 = 0)
    (hd : (symPow 3 (holZ ω) - 1).det ∈ nonZeroDivisors R)
    (S₁ S₂ : (Fin 4 → R) →ₗ[R] (Fin 4 → R)) (hsec : IsSection (rhoPlus ω 3) S₁ S₂) :
    (4 : R) * tau (rhoPlus ω 3) S₁ S₂ = 1 := by
  have h := quotient_mul_torsion (rhoPlus ω 3)
    (symXinv_mul_symX ω hω 3 (by rw [symXinv_four, symX_four, symXinv_mul_symX_four]))
    (symZinv_mul_symZ ω hω 3 (by rw [symZinv_four, symZ_four, symZinv_mul_symZ_four]))
    r2 (relator_plus_four ω hω) (4) (torsion_plus_four ω hω) hd S₁ S₂ hsec
  exact h.trans (by norm_num)

/-- **`T_4⁻ · τ = 1`, `T_4⁻ = 36`.** If `det(Φ(z) − 1)` is a non-zero-divisor, the
torsion of the presentation complex for `ρ_4⁻` satisfies `36 · τ = 1`. -/
theorem minus_four_mul_tau (ω : R) (hω : ω ^ 2 + ω + 1 = 0)
    (hd : (symPow 3 (holZ ω) - 1).det ∈ nonZeroDivisors R)
    (S₁ S₂ : (Fin 4 → R) →ₗ[R] (Fin 4 → R)) (hsec : IsSection (rhoMinus ω 3) S₁ S₂) :
    (36 : R) * tau (rhoMinus ω 3) S₁ S₂ = 1 := by
  have h := quotient_mul_torsion (rhoMinus ω 3)
    ((neg_mul_neg _ _).trans
      (symXinv_mul_symX ω hω 3 (by rw [symXinv_four, symX_four, symXinv_mul_symX_four])))
    (symZinv_mul_symZ ω hω 3 (by rw [symZinv_four, symZ_four, symZinv_mul_symZ_four]))
    r2 (relator_minus_four ω hω) (36) (torsion_minus_four ω hω) hd S₁ S₂ hsec
  exact h.trans (by norm_num)

/-- **`T_6⁺ · τ = 1`, `T_6⁺ = −98`.** If `det(Φ(z) − 1)` is a non-zero-divisor, the
torsion of the presentation complex for `ρ_6⁺` satisfies `−98 · τ = 1`. -/
theorem plus_six_mul_tau (ω : R) (hω : ω ^ 2 + ω + 1 = 0)
    (hd : (symPow 5 (holZ ω) - 1).det ∈ nonZeroDivisors R)
    (S₁ S₂ : (Fin 6 → R) →ₗ[R] (Fin 6 → R)) (hsec : IsSection (rhoPlus ω 5) S₁ S₂) :
    (-98 : R) * tau (rhoPlus ω 5) S₁ S₂ = 1 := by
  have h := quotient_mul_torsion (rhoPlus ω 5)
    (symXinv_mul_symX ω hω 5 (by rw [symXinv_six, symX_six, symXinv_mul_symX_six]))
    (symZinv_mul_symZ ω hω 5 (by rw [symZinv_six, symZ_six, symZinv_mul_symZ_six]))
    r2 (relator_plus_six ω hω) (-98) (torsion_plus_six ω hω) hd S₁ S₂ hsec
  exact h.trans (by norm_num)

/-- **`T_6⁻ · τ = 1`, `T_6⁻ = 726`.** If `det(Φ(z) − 1)` is a non-zero-divisor, the
torsion of the presentation complex for `ρ_6⁻` satisfies `726 · τ = 1`. -/
theorem minus_six_mul_tau (ω : R) (hω : ω ^ 2 + ω + 1 = 0)
    (hd : (symPow 5 (holZ ω) - 1).det ∈ nonZeroDivisors R)
    (S₁ S₂ : (Fin 6 → R) →ₗ[R] (Fin 6 → R)) (hsec : IsSection (rhoMinus ω 5) S₁ S₂) :
    (726 : R) * tau (rhoMinus ω 5) S₁ S₂ = 1 := by
  have h := quotient_mul_torsion (rhoMinus ω 5)
    ((neg_mul_neg _ _).trans
      (symXinv_mul_symX ω hω 5 (by rw [symXinv_six, symX_six, symXinv_mul_symX_six])))
    (symZinv_mul_symZ ω hω 5 (by rw [symZinv_six, symZ_six, symZinv_mul_symZ_six]))
    r2 (relator_minus_six ω hω) (726) (torsion_minus_six ω hω) hd S₁ S₂ hsec
  exact h.trans (by norm_num)

end FigureEight

end QOU.MassTheory.MuonConditional.Fig8ExactTorsion
