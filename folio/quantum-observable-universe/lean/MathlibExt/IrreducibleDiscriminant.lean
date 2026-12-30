import MathlibExt.SquarefreeDiscriminant
import Mathlib.RingTheory.Norm.Basic
import Mathlib.RingTheory.Adjoin.PowerBasis
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.Algebra.Polynomial.Eval.Irreducible
import Mathlib.Algebra.Field.ZMod

/-!
# Irreducibility modulo a prime, and the discriminant as a norm

* `irreducible_quartic`, `irreducible_quintic`: a monic polynomial of degree `4` or `5` over a
  commutative ring without zero divisors is irreducible when it has no root and leaves a non-zero remainder on
  division by every `X² + aX + b`. The remainder is written out, so over `ZMod p` both conditions
  are decidable.
* `irreducible_of_mod`: a monic integer polynomial that is irreducible modulo `p` is irreducible
  over `ℤ` and over `ℚ`.
* `discr_of_charpoly`: let `θ` be a root of the monic irreducible `f` of degree `n`, and `δ = f'(θ)`.
  If `δ` is a root of the monic `g` of degree `n`, and `θ` is a polynomial in `δ`, then the
  discriminant of `1, θ, …, θ^{n−1}` is `(−1)^{n(n−1)/2} (−1)^n g(0)`. This is the resultant formula
  `disc = (−1)^{n(n−1)/2} N(f'(θ))`, with the norm read off from `g`.
-/

set_option autoImplicit false

open Polynomial Module

namespace MathlibExt.IrreducibleDiscriminant

section Irreducible

variable {F : Type*} [CommRing F] [IsDomain F]

omit [IsDomain F] in
theorem monic_one {q : F[X]} (hq : q.Monic) (h : q.natDegree = 1) : q = X + C (q.coeff 0) := by
  conv_lhs => rw [q.as_sum_range_C_mul_X_pow, h]
  have : q.coeff 1 = 1 := by have := hq.coeff_natDegree; rwa [h] at this
  simp [Finset.sum_range_succ, this]; ring

omit [IsDomain F] in
theorem monic_two {q : F[X]} (hq : q.Monic) (h : q.natDegree = 2) :
    q = X ^ 2 + C (q.coeff 1) * X + C (q.coeff 0) := by
  conv_lhs => rw [q.as_sum_range_C_mul_X_pow, h]
  have : q.coeff 2 = 1 := by have := hq.coeff_natDegree; rwa [h] at this
  simp [Finset.sum_range_succ, this]; ring

/-- A linear or quadratic monic divisor gives a root or a zero remainder. -/
theorem irreducible_of_no_factor {P : F[X]} (hP : P.Monic) (h4 : 1 < P.natDegree) (h5 : P.natDegree ≤ 5)
    (r1 r0 : F → F → F) (s : F → F → F[X])
    (hs : ∀ a b, P = (X ^ 2 + C a * X + C b) * s a b + (C (r1 a b) * X + C (r0 a b)))
    (root : ∀ a, P.eval a ≠ 0) (rem : ∀ a b, ¬(r1 a b = 0 ∧ r0 a b = 0)) : Irreducible P := by
  rw [hP.irreducible_iff_lt_natDegree_lt (fun h => by rw [h, natDegree_one] at h4; omega)]
  intro q hq hd hdvd
  rw [Finset.mem_Ioc] at hd
  obtain h1 | h2 : q.natDegree = 1 ∨ q.natDegree = 2 := by omega
  · rw [monic_one hq h1] at hdvd
    refine root (-q.coeff 0) (dvd_iff_isRoot.1 ?_)
    rwa [C_neg, sub_neg_eq_add]
  · have e := monic_two hq h2
    have hr : q ∣ C (r1 (q.coeff 1) (q.coeff 0)) * X + C (r0 (q.coeff 1) (q.coeff 0)) := by
      have h' := hdvd
      rw [hs (q.coeff 1) (q.coeff 0), ← e] at h'
      exact (dvd_add_right (dvd_mul_right _ _)).1 h'
    have hz : C (r1 (q.coeff 1) (q.coeff 0)) * X + C (r0 (q.coeff 1) (q.coeff 0)) = 0 := by
      by_contra hne
      have := natDegree_le_of_dvd hr hne
      have h3 := natDegree_linear_le (a := r1 (q.coeff 1) (q.coeff 0)) (b := r0 (q.coeff 1) (q.coeff 0))
      omega
    refine rem (q.coeff 1) (q.coeff 0) ⟨?_, ?_⟩
    · simpa using congrArg (fun p => p.coeff 1) hz
    · simpa using congrArg (fun p => p.coeff 0) hz

/-- The quartic `X⁴ + c₃X³ + c₂X² + c₁X + c₀`. -/
theorem irreducible_quartic (c3 c2 c1 c0 : F)
    (root : ∀ a : F, a ^ 4 + c3 * a ^ 3 + c2 * a ^ 2 + c1 * a + c0 ≠ 0)
    (rem : ∀ a b : F, ¬(c1 - a * (c2 - b - a * (c3 - a)) - b * (c3 - a) = 0 ∧ c0 - b * (c2 - b - a * (c3 - a)) = 0)) :
    Irreducible (X ^ 4 + C c3 * X ^ 3 + C c2 * X ^ 2 + C c1 * X + C c0) := by
  have hd : (X ^ 4 + C c3 * X ^ 3 + C c2 * X ^ 2 + C c1 * X + C c0).natDegree = 4 := by compute_degree!
  refine irreducible_of_no_factor (by monicity!) (by omega) (by omega) _ _
    (fun a b => X ^ 2 + C (c3 - a) * X + C (c2 - b - a * (c3 - a))) (fun a b => ?_)
    (fun a h => root a (by simpa using h)) rem
  simp only [map_sub, map_mul]; ring

/-- The quintic `X⁵ + c₄X⁴ + c₃X³ + c₂X² + c₁X + c₀`. -/
theorem irreducible_quintic (c4 c3 c2 c1 c0 : F)
    (root : ∀ a : F, a ^ 5 + c4 * a ^ 4 + c3 * a ^ 3 + c2 * a ^ 2 + c1 * a + c0 ≠ 0)
    (rem : ∀ a b : F, ¬(c1 - a * (c2 - a * (c3 - b - a * (c4 - a)) - b * (c4 - a)) - b * (c3 - b - a * (c4 - a)) = 0 ∧
      c0 - b * (c2 - a * (c3 - b - a * (c4 - a)) - b * (c4 - a)) = 0)) :
    Irreducible (X ^ 5 + C c4 * X ^ 4 + C c3 * X ^ 3 + C c2 * X ^ 2 + C c1 * X + C c0) := by
  have hd : (X ^ 5 + C c4 * X ^ 4 + C c3 * X ^ 3 + C c2 * X ^ 2 + C c1 * X + C c0).natDegree = 5 := by
    compute_degree!
  refine irreducible_of_no_factor (by monicity!) (by omega) (by omega) _ _
    (fun a b => X ^ 3 + C (c4 - a) * X ^ 2 + C (c3 - b - a * (c4 - a)) * X +
      C (c2 - a * (c3 - b - a * (c4 - a)) - b * (c4 - a))) (fun a b => ?_)
    (fun a h => root a (by simpa using h)) rem
  simp only [map_sub, map_mul]; ring

/-- **Irreducible modulo `p` implies irreducible over `ℤ` and `ℚ`**, for a monic integer polynomial. -/
theorem irreducible_of_mod (p : ℕ) [Fact p.Prime] {f : ℤ[X]} (hf : f.Monic)
    (h : Irreducible (f.map (Int.castRingHom (ZMod p)))) :
    Irreducible f ∧ Irreducible (f.map (Int.castRingHom ℚ)) := by
  have h1 := Monic.irreducible_of_irreducible_map (Int.castRingHom (ZMod p)) f hf h
  exact ⟨h1, (hf.irreducible_iff_irreducible_map_fraction_map (K := ℚ)).1 h1⟩

end Irreducible

open MathlibExt.SquarefreeDiscriminant

/-- **The discriminant from the characteristic polynomial of `f'(θ)`.** -/
theorem discr_of_charpoly (f : ℤ[X]) [hirr : Fact (Irreducible (f.map (Int.castRingHom ℚ)))] (hf : f.Monic)
    (g h : ℚ[X]) (hg : g.Monic) (hdeg : g.natDegree = f.natDegree)
    (δ : Fld f) (hδ : δ = aeval (AdjoinRoot.root (f.map (Int.castRingHom ℚ))) (derivative f))
    (hroot : aeval δ g = 0) (hgen : aeval δ h = AdjoinRoot.root (f.map (Int.castRingHom ℚ))) :
    Algebra.discr ℚ (pb f).basis =
        (-1) ^ (f.natDegree * (f.natDegree - 1) / 2) * Algebra.norm ℚ δ ∧
      Algebra.norm ℚ δ = (-1) ^ f.natDegree * g.coeff 0 := by
  have hdim : (pb f).dim = f.natDegree := by
    rw [AdjoinRoot.powerBasis_dim, hf.natDegree_map]
  have hint : IsIntegral ℚ δ := ⟨g, hg, by rwa [aeval_def] at hroot⟩
  have htop : Algebra.adjoin ℚ {δ} = ⊤ := by
    have h1 : AdjoinRoot.root (f.map (Int.castRingHom ℚ)) ∈ Algebra.adjoin ℚ {δ} := by
      rw [← hgen]; exact aeval_mem_adjoin_singleton ℚ δ
    refine top_le_iff.1 ?_
    erw [← AdjoinRoot.adjoinRoot_eq_top (f := f.map (Int.castRingHom ℚ))]
    exact Algebra.adjoin_le (Set.singleton_subset_iff.2 h1)
  let B := PowerBasis.ofAdjoinEqTop hint htop
  have hBdim : B.dim = f.natDegree := by rw [← B.finrank, (pb f).finrank, hdim]
  have hmin : minpoly ℚ δ = g := by
    refine (eq_of_monic_of_dvd_of_natDegree_le (minpoly.monic hint) hg (minpoly.dvd ℚ δ hroot) ?_).symm
    rw [hdeg, ← hBdim]
    exact le_of_eq (PowerBasis.ofAdjoinEqTop_dim hint htop)
  constructor
  · have hmp : minpoly ℚ (pb f).gen = f.map (Int.castRingHom ℚ) := by
      erw [AdjoinRoot.powerBasis_gen, AdjoinRoot.minpoly_root hirr.out.ne_zero, (hf.map _).leadingCoeff,
        inv_one, C_1, mul_one]
    have hd : aeval (pb f).gen (derivative (minpoly ℚ (pb f).gen)) = δ := by
      rw [hmp, AdjoinRoot.powerBasis_gen, derivative_map, hδ]
      exact aeval_map_algebraMap ℚ _ _
    rw [Algebra.discr_powerBasis_eq_norm, hd, (pb f).finrank, hdim]
  · have := Algebra.PowerBasis.norm_gen_eq_coeff_zero_minpoly B
    rw [PowerBasis.ofAdjoinEqTop_gen, hmin, hBdim] at this
    exact this

end MathlibExt.IrreducibleDiscriminant
