/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.RingTheory.MvPolynomial.EulerIdentity
import Mathlib.Algebra.MvPolynomial.PDeriv

set_option autoImplicit false

/-!
# Common zeros of homogeneous polynomials in the projective space

A point of `ℙⁿ(ℂ)` is given by the orthogonal projection on its line, so the common zeros form a subset of a space of arrays, with the
topology of the subspace. This topology is Hausdorff for free.

* `zeros I`: the common zeros of `I`; `aff l x`: the homogeneous coordinates of `x` with `l`-th coordinate `1`.
* `euler_eq_zero`: a zero is a tangent vector of the affine cone at itself.
-/

open MvPolynomial

namespace ProjectiveZeros

variable {n : ℕ}

/-- The sum `Σ |uₐ|²`. -/
noncomputable def sq (u : Fin n → ℂ) : ℂ := ∑ a, u a * star (u a)

theorem sq_eq (u : Fin n → ℂ) : sq u = ((∑ a, Complex.normSq (u a) : ℝ) : ℂ) := by
  rw [Complex.ofReal_sum]
  exact Finset.sum_congr rfl fun a _ => Complex.mul_conj (u a)

theorem sq_ne_zero {u : Fin n → ℂ} (hu : u ≠ 0) : sq u ≠ 0 := by
  obtain ⟨a, ha⟩ := Function.ne_iff.1 hu
  rw [sq_eq, Complex.ofReal_ne_zero]
  exact (Finset.sum_pos' (fun b _ => Complex.normSq_nonneg _) ⟨a, Finset.mem_univ a, Complex.normSq_pos.2 ha⟩).ne'

/-- The orthogonal projection on the line of `u`, as an array of numbers. -/
noncomputable def proj (u : Fin n → ℂ) (a b : Fin n) : ℂ := u a * star (u b) / sq u

theorem proj_smul {c : ℂ} (hc : c ≠ 0) (u : Fin n → ℂ) : proj (c • u) = proj u := by
  have hs : sq (c • u) = c * star c * sq u := by
    rw [sq, sq, Finset.mul_sum]
    exact Finset.sum_congr rfl fun a _ => by rw [Pi.smul_apply, smul_eq_mul, star_mul']; ring
  funext a b
  rw [proj, proj, hs, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul, star_mul',
    show c * u a * (star c * star (u b)) = c * star c * (u a * star (u b)) by ring]
  exact mul_div_mul_left _ _ (mul_ne_zero hc (star_ne_zero.2 hc))

theorem proj_diag {u : Fin n → ℂ} (hu : u ≠ 0) (l : Fin n) : proj u l l ≠ 0 ↔ u l ≠ 0 := by
  rw [proj, div_ne_zero_iff, and_iff_left (sq_ne_zero hu), mul_ne_zero_iff, star_ne_zero, and_self]

theorem proj_div {u : Fin n → ℂ} (hu : u ≠ 0) {l : Fin n} (hl : u l ≠ 0) (a : Fin n) : proj u a l / proj u l l = u a / u l := by
  rw [proj, proj, div_div_div_cancel_right₀ (sq_ne_zero hu), mul_div_mul_right _ _ (star_ne_zero.2 hl)]

/-- The set of the common zeros of `I` in the projective space, as a set of orthogonal projections on lines. -/
def zeros (I : Set (MvPolynomial (Fin n) ℂ)) : Set (Fin n → Fin n → ℂ) :=
  {P | ∃ u : Fin n → ℂ, u ≠ 0 ∧ (∀ p ∈ I, eval u p = 0) ∧ P = proj u}

/-- A form of degree `d` satisfies `p (c v) = c ^ d p (v)`. -/
theorem eval_smul_of_isHomogeneous {n : ℕ} {k : Type*} [CommRing k] {p : MvPolynomial (Fin n) k} {d : ℕ} (hd : p.IsHomogeneous d) (c : k)
    (v : Fin n → k) : eval (c • v) p = c ^ d * eval v p := by
  rw [eval_eq, eval_eq, Finset.mul_sum]
  refine Finset.sum_congr rfl fun e he => ?_
  have h2 : ∑ i ∈ e.support, e i = d := by
    have h3 := hd (mem_support_iff.1 he)
    rwa [Finsupp.weight_apply, Finsupp.sum, Finset.sum_congr rfl fun i _ => by rw [Pi.one_apply, smul_eq_mul, mul_one]] at h3
  simp only [Pi.smul_apply, smul_eq_mul, mul_pow]
  rw [Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, h2]
  ring

theorem isZero_smul {k : Type*} [CommRing k] {I : Set (MvPolynomial (Fin n) k)} (hI : ∀ p ∈ I, ∃ d, p.IsHomogeneous d) {u : Fin n → k}
    (hu : ∀ p ∈ I, eval u p = 0) (c : k) : ∀ p ∈ I, eval (c • u) p = 0 := fun p hp => by
  obtain ⟨d, hd⟩ := hI p hp
  rw [eval_smul_of_isHomogeneous hd, hu p hp, mul_zero]

/-- The point of `ℙ` with homogeneous coordinates `u`. -/
theorem exists_point {I : Set (MvPolynomial (Fin n) ℂ)} {u : Fin n → ℂ} (hu : u ≠ 0) (hz : ∀ p ∈ I, eval u p = 0) :
    ∃ x : zeros I, x.1 = proj u := ⟨⟨_, u, hu, hz, rfl⟩, rfl⟩

/-- The homogeneous coordinates of `x` with `l`-th coordinate `1`. -/
noncomputable def aff {I : Set (MvPolynomial (Fin n) ℂ)} (l : Fin n) (x : zeros I) (a : Fin n) : ℂ := x.1 a l / x.1 l l

variable {I : Set (MvPolynomial (Fin n) ℂ)}

theorem aff_self {l : Fin n} {x : zeros I} (hl : x.1 l l ≠ 0) : aff l x l = 1 := div_self hl

theorem aff_ne_zero {l : Fin n} {x : zeros I} (hl : x.1 l l ≠ 0) : aff l x ≠ 0 := fun h => one_ne_zero ((aff_self hl).symm.trans (congrFun h l))

/-- The coordinates `aff l x` are homogeneous coordinates of `x`. -/
theorem aff_spec (hI : ∀ p ∈ I, ∃ d, p.IsHomogeneous d) {l : Fin n} {x : zeros I} (hl : x.1 l l ≠ 0) :
    (∀ p ∈ I, eval (aff l x) p = 0) ∧ x.1 = proj (aff l x) := by
  obtain ⟨P, u, hu, hz, rfl⟩ := x
  have hul := (proj_diag hu l).1 hl
  have h : aff l (⟨proj u, u, hu, hz, rfl⟩ : zeros I) = (u l)⁻¹ • u := funext fun a =>
    (proj_div hu hul a).trans (div_eq_inv_mul _ _)
  rw [h, proj_smul (inv_ne_zero hul)]
  exact ⟨isZero_smul hI hz _, rfl⟩

/-- Two systems of homogeneous coordinates of one point are proportional. -/
theorem aff_of_proj {l : Fin n} {x : zeros I} (hl : x.1 l l ≠ 0) {u : Fin n → ℂ} (hu : u ≠ 0) (h : x.1 = proj u) :
    u l ≠ 0 ∧ u = u l • aff l x := by
  have hul := (proj_diag hu l).1 (h ▸ hl)
  refine ⟨hul, funext fun a => ?_⟩
  rw [Pi.smul_apply, aff, h, proj_div hu hul, smul_eq_mul, mul_div_cancel₀ _ hul]

theorem eq_of_aff (hI : ∀ p ∈ I, ∃ d, p.IsHomogeneous d) {l : Fin n} {x y : zeros I} (hx : x.1 l l ≠ 0) (hy : y.1 l l ≠ 0)
    (h : aff l x = aff l y) : x = y :=
  Subtype.ext ((aff_spec hI hx).2.trans (h ▸ (aff_spec hI hy).2.symm))

theorem exists_ne_zero (x : zeros I) : ∃ l, x.1 l l ≠ 0 := by
  obtain ⟨P, u, hu, hz, rfl⟩ := x
  obtain ⟨l, hl⟩ := Function.ne_iff.1 hu
  exact ⟨l, (proj_diag hu l).2 hl⟩

/-- A zero of homogeneous polynomials is a tangent vector at itself, by Euler's identity. -/
theorem euler_eq_zero {ι : Type*} {k : Type*} [CommRing k] {P : ι → MvPolynomial (Fin n) k} (hP : ∀ j, ∃ d, (P j).IsHomogeneous d)
    {v : Fin n → k} (hv : ∀ j, eval v (P j) = 0) (j : ι) : ∑ a, eval v (pderiv a (P j)) * v a = 0 := by
  obtain ⟨d, hd⟩ := hP j
  have h := congrArg (eval v) hd.sum_X_mul_pderiv
  rw [map_sum, nsmul_eq_mul, map_mul, hv j, mul_zero] at h
  rw [← h]
  exact Finset.sum_congr rfl fun a _ => by rw [map_mul, eval_X, mul_comm]

end ProjectiveZeros
