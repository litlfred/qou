/-
Copyright (c) 2026. Released under CC BY 4.0.
-/
import QOU.MathlibExt.WeylAlternant
import QOU.MathlibExt.AlternantDvd
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.RingTheory.MvPolynomial.MonomialOrder.DegLex

/-!
# The Weyl character formula for `U(n)`, in Laurent-polynomial form

`AlternantDvd.vandermonde_dvd_alt` shows the Vandermonde product divides every polynomial
alternant. Here we carry that to the Laurent-polynomial ring `Alternant.Lau R n`, where the
orthonormality theorem `Alternant.ct_orthonormal_of_weyl` lives, and remove the character
formula from its hypotheses.

* `toLau`: the algebra map `MvPolynomial (Fin n) R → Lau R n`, `X_i ↦ x_i`; it carries the
  polynomial alternant to the Laurent alternant (`toLau_alt`).
* `alt_delta_eq_unit_mul`: `a_δ` is a unit times the Vandermonde product, for
  `δ = (n-1, …, 1, 0)`. Both are homogeneous of the same degree, so the quotient is a
  constant, and the coefficient of `x^δ` in `a_δ` is `1`.
* `weyl_character_formula`: for every `α : Fin n → ℕ` there is a Laurent polynomial `s` with
  `s · a_δ = a_α` (for `α = λ + δ`, `s` is the Schur polynomial `s_λ`).
* `ct_schur_orthonormal`: `CT[s_λ s̄_μ · a_δ ā_δ] = n! · [λ = μ]` with no hypothesis.

Reference: I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, I.3; D. Bump,
*Lie Groups*, ch. 22.
-/

namespace WeylCharacter

open MvPolynomial

variable {n : ℕ} {R : Type*} [CommRing R]

/-- The algebra map `X_i ↦ x_i` from polynomials to Laurent polynomials. -/
noncomputable def toLau : MvPolynomial (Fin n) R →ₐ[R] Alternant.Lau R n :=
  aeval fun i => Alternant.mono R (Pi.single i 1)

lemma toLau_prod (σ : Equiv.Perm (Fin n)) (α : Fin n → ℕ) :
    toLau (R := R) (∏ i, X (σ i) ^ α i) =
      Alternant.mono R ((fun i => (α i : ℤ)) ∘ σ.symm) := by
  rw [map_prod]
  simp only [map_pow, toLau, aeval_X, Alternant.mono, AddMonoidAlgebra.single_pow, one_pow]
  rw [AddMonoidAlgebra.prod_single, Finset.prod_const_one]
  congr 1
  funext k
  rw [Finset.sum_apply, Finset.sum_eq_single (σ.symm k)]
  · simp
  · intro i _ hi
    have : σ i ≠ k := fun h => hi (by rw [← h]; simp)
    simp [this]
  · simp

lemma toLau_alt (α : Fin n → ℕ) :
    toLau (R := R) (AlternantDvd.alt α) = Alternant.alt R (fun i => (α i : ℤ)) := by
  unfold AlternantDvd.alt Alternant.alt
  rw [map_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [map_mul, map_intCast, toLau_prod, Int.cast_smul_eq_zsmul, zsmul_eq_mul]

/-- The coefficient of `x^δ` in `a_δ` is `1` for strictly decreasing `δ`. -/
lemma alt_apply_self {δ : Fin n → ℤ} (hδ : StrictAnti δ) : (Alternant.alt R δ).coeff δ = 1 := by
  rw [Alternant.alt, AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply, Finset.sum_eq_single 1]
  · simp only [Alternant.mono, AddMonoidAlgebra.coeff_smul, AddMonoidAlgebra.coeff_single,
      Finsupp.smul_apply]
    rw [show δ ∘ ⇑(Equiv.symm (1 : Equiv.Perm (Fin n))) = δ from rfl, Finsupp.single_eq_same]
    simp
  · intro σ _ hσ
    have hne : δ ∘ σ.symm ≠ δ := fun h =>
      hσ (Alternant.eq_of_comp_eq hδ hδ σ 1 h).2
    rw [AddMonoidAlgebra.coeff_smul, Finsupp.smul_apply, Alternant.mono,
      AddMonoidAlgebra.coeff_single, Finsupp.single_apply, if_neg hne,
      smul_zero]
  · simp

/-- `δ = (n-1, …, 1, 0)`. -/
def deltaN (n : ℕ) : Fin n → ℕ := fun i => n - 1 - i

/-- `δ = (n-1, …, 1, 0)` as an integer exponent vector. -/
def deltaZ (n : ℕ) : Fin n → ℤ := fun i => (deltaN n i : ℤ)

lemma strictAnti_deltaZ : StrictAnti (deltaZ n) := by
  intro i j hij
  have hi := i.isLt
  have hj := j.isLt
  have : (i : ℕ) < j := hij
  simp only [deltaZ, deltaN]
  omega

/-- The Vandermonde product `∏_{i<j} (X_j - X_i)`. -/
noncomputable def vdm (n : ℕ) (R : Type*) [CommRing R] : MvPolynomial (Fin n) R :=
  ∏ i : Fin n, ∏ j ∈ Finset.Ioi i, (X j - X i)

lemma vdm_isHomogeneous : (vdm n R).IsHomogeneous (∑ i : Fin n, deltaN n i) := by
  have h := IsHomogeneous.prod (Finset.univ : Finset (Fin n))
    (fun i => ∏ j ∈ Finset.Ioi i, (X j - X i : MvPolynomial (Fin n) R))
    (fun i => ∑ _j ∈ Finset.Ioi i, 1)
    (fun i _ => IsHomogeneous.prod _ _ _ fun j _ => (isHomogeneous_X R j).sub (isHomogeneous_X R i))
  have hd : ∀ i : Fin n, (∑ _j ∈ Finset.Ioi i, 1) = deltaN n i := by
    intro i
    rw [Finset.sum_const, smul_eq_mul, mul_one, Fin.card_Ioi]
    rfl
  simp only [hd] at h
  exact h

lemma alt_isHomogeneous (α : Fin n → ℕ) :
    (AlternantDvd.alt (R := R) α).IsHomogeneous (∑ i, α i) := by
  unfold AlternantDvd.alt
  refine IsHomogeneous.sum _ _ _ fun σ _ => ?_
  rw [← map_intCast (C : R →+* MvPolynomial (Fin n) R)]
  have h := IsHomogeneous.prod (Finset.univ : Finset (Fin n)) (fun i => (X (σ i) ^ α i :
    MvPolynomial (Fin n) R)) α (fun i _ => isHomogeneous_X_pow (σ i) (α i))
  exact h.C_mul _

/-- `a_δ` is a unit times the Vandermonde product. -/
theorem alt_delta_eq_unit_mul [IsDomain R] [CharZero R] :
    ∃ c : R, IsUnit c ∧ AlternantDvd.alt (R := R) (deltaN n) = vdm n R * C c := by
  obtain ⟨q, hq⟩ := AlternantDvd.vandermonde_dvd_alt (R := R) (deltaN n)
  change AlternantDvd.alt (deltaN n) = vdm n R * q at hq
  have hV0 : vdm n R ≠ 0 := by
    refine Finset.prod_ne_zero_iff.2 fun i _ => Finset.prod_ne_zero_iff.2 fun j hj => ?_
    exact (AlternantDvd.prime_X_sub_X (ne_of_gt (Finset.mem_Ioi.1 hj))).ne_zero
  have hL : (toLau (R := R) (AlternantDvd.alt (deltaN n))).coeff (deltaZ n) = 1 := by
    rw [toLau_alt]
    exact alt_apply_self strictAnti_deltaZ
  have halt0 : AlternantDvd.alt (R := R) (deltaN n) ≠ 0 := by
    intro h
    rw [h, map_zero, AddMonoidAlgebra.coeff_zero, Finsupp.zero_apply] at hL
    exact zero_ne_one hL
  have hq0 : q ≠ 0 := by
    rintro rfl
    rw [mul_zero] at hq
    exact halt0 hq
  have hdeg := MvPolynomial.totalDegree_mul_of_isDomain hV0 hq0
  rw [← hq, (alt_isHomogeneous (R := R) (deltaN n)).totalDegree halt0,
    (vdm_isHomogeneous (R := R)).totalDegree hV0] at hdeg
  have hq1 : q.totalDegree = 0 := by omega
  rw [totalDegree_eq_zero_iff_eq_C] at hq1
  refine ⟨q.coeff 0, ?_, by rw [hq, ← hq1]⟩
  rw [hq, map_mul, hq1, ← algebraMap_eq, AlgHom.commutes] at hL
  rw [AddMonoidAlgebra.coe_algebraMap, Function.comp_apply,
    AddMonoidAlgebra.coeff_mul_single_zero] at hL
  exact IsUnit.of_mul_eq_one _ (by rw [mul_comm]; exact hL)

/-- **Weyl character formula for `U(n)`.** For every exponent vector `α`, the alternant
`a_α` is a Laurent-polynomial multiple of `a_δ`, `δ = (n-1, …, 0)`. For `α = λ + δ` the
multiplier is the Schur polynomial `s_λ`. -/
theorem weyl_character_formula [IsDomain R] [CharZero R] (α : Fin n → ℕ) :
    ∃ s : Alternant.Lau R n, s * Alternant.alt R (deltaZ n) = Alternant.alt R (fun i => (α i : ℤ)) := by
  obtain ⟨c, ⟨u, rfl⟩, hδ⟩ := alt_delta_eq_unit_mul (R := R) (n := n)
  obtain ⟨s, hs⟩ := AlternantDvd.vandermonde_dvd_alt (R := R) α
  change AlternantDvd.alt α = vdm n R * s at hs
  refine ⟨toLau (C ((u⁻¹ : Rˣ) : R) * s), ?_⟩
  have hd : Alternant.alt R (deltaZ n) = toLau (AlternantDvd.alt (deltaN n)) :=
    (toLau_alt (deltaN n)).symm
  rw [hd, ← toLau_alt, ← map_mul, hδ, hs]
  congr 1
  have hu : (C ((u⁻¹ : Rˣ) : R) : MvPolynomial (Fin n) R) * C (u : R) = 1 := by
    rw [← map_mul, Units.inv_mul, map_one]
  calc C ((u⁻¹ : Rˣ) : R) * s * (vdm n R * C (u : R)) = vdm n R * s * (C ((u⁻¹ : Rˣ) : R) * C (u : R)) := by ac_rfl
    _ = vdm n R * s := by rw [hu, mul_one]

/-- Inversion of the torus, `x ↦ x⁻¹`, as an algebra map. -/
noncomputable def conj : Alternant.Lau R n →ₐ[R] Alternant.Lau R n :=
  AddMonoidAlgebra.mapDomainAlgHom R R (negAddMonoidHom : (Fin n → ℤ) →+ (Fin n → ℤ))

lemma conj_alt (δ : Fin n → ℤ) : conj (Alternant.alt R δ) = Alternant.altConj R δ := by
  unfold Alternant.alt Alternant.altConj
  rw [map_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [map_smul]
  congr 1
  simp [conj, Alternant.mono]

/-- **Orthonormality of Schur characters, with no hypothesis.** For strictly decreasing
`l = λ + δ`, `m = μ + δ`, the Schur polynomials `s_λ`, `s_μ` given by the character formula
satisfy `CT[s_λ s̄_μ · a_δ ā_δ] = n! · [λ = μ]`, i.e. `∫_{U(n)} s_λ s̄_μ = δ_{λμ}`. -/
theorem ct_schur_orthonormal [IsDomain R] [CharZero R] {l m : Fin n → ℕ}
    (hl : StrictAnti (fun i => (l i : ℤ))) (hm : StrictAnti (fun i => (m i : ℤ))) :
    ∃ f g : Alternant.Lau R n,
      f * Alternant.alt R (deltaZ n) = Alternant.alt R (fun i => (l i : ℤ)) ∧
      g * Alternant.altConj R (deltaZ n) = Alternant.altConj R (fun i => (m i : ℤ)) ∧
      Alternant.ct R ((f * g) * (Alternant.alt R (deltaZ n) * Alternant.altConj R (deltaZ n))) =
        if (fun i => (l i : ℤ)) = (fun i => (m i : ℤ)) then (n.factorial : R) else 0 := by
  obtain ⟨f, hf⟩ := weyl_character_formula (R := R) l
  obtain ⟨f', hf'⟩ := weyl_character_formula (R := R) m
  have hg : conj f' * Alternant.altConj R (deltaZ n) = Alternant.altConj R (fun i => (m i : ℤ)) := by
    rw [← conj_alt, ← conj_alt, ← map_mul, hf']
  exact ⟨f, conj f', hf, hg, Alternant.ct_orthonormal_of_weyl hl hm f (conj f') hf hg⟩

end WeylCharacter
