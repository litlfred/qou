import QOU.MathlibExt.FunctionFieldGenus.Rational
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.RingTheory.Polynomial.GaussLemma

/-!
# Automorphisms of a rational function field are Möbius maps

* `irreducible_sub_mul`: for coprime `p, q ∈ k[T]`, not both constant, `p(T) - U q(T)` is
  irreducible over `k(U)`.
* `finrank_of_isRational`: if `F = k(x)` and `u = p(x) / q(x)` with `p, q` coprime, then
  `[F : k(u)] = max (deg p) (deg q)`.
* `isRational_iff_mobius`: `k(u) = k(x)` exactly when `u = (a x + b) / (c x + d)` with
  `a d - b c ≠ 0`.
* `exists_mobius`: every `k`-automorphism of `k(x)` sends `x` to such a `u`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial

namespace RiemannRoch

section bivariate

variable {k : Type*} [Field k] [DecidableEq k]

/-- `p(T) - U q(T)`, as a polynomial in `T` over `k[U]`. -/
noncomputable def subMul (p q : k[X]) : k[X][X] := p.map C - C X * q.map C

theorem natDegree_subMul_le (p q : k[X]) :
    (subMul p q).natDegree ≤ max p.natDegree q.natDegree := by
  unfold subMul
  refine (natDegree_sub_le _ _).trans (max_le_max ?_ ?_)
  · exact (natDegree_map_le)
  · exact (natDegree_C_mul_le _ _).trans natDegree_map_le

theorem coeff_subMul (p q : k[X]) (n : ℕ) :
    (subMul p q).coeff n = C (p.coeff n) - X * C (q.coeff n) := by
  simp [subMul, coeff_map]

theorem sub_mul_eq_zero {a b : k} (h : C a - X * C b = (0 : k[X])) : a = 0 ∧ b = 0 := by
  have h0 := congrArg (fun r => r.coeff 0) h
  have h1 := congrArg (fun r => r.coeff 1) h
  simp at h0 h1
  exact ⟨h0, h1⟩

theorem natDegree_subMul (p q : k[X]) :
    (subMul p q).natDegree = max p.natDegree q.natDegree := by
  refine le_antisymm (natDegree_subMul_le p q) ?_
  by_cases hpq : p = 0 ∧ q = 0
  · simp [hpq.1, hpq.2]
  refine le_natDegree_of_ne_zero fun h0 => ?_
  rw [coeff_subMul] at h0
  obtain ⟨h1, h2⟩ := sub_mul_eq_zero h0
  rcases le_total q.natDegree p.natDegree with hle | hle
  · rw [max_eq_left hle] at h1 h2
    by_cases hp : p = 0
    · rw [hp, natDegree_zero] at hle h2
      have hq : q ≠ 0 := fun hq => hpq ⟨hp, hq⟩
      exact hq (leadingCoeff_eq_zero.1 (by rw [leadingCoeff, Nat.le_zero.1 hle]; exact h2))
    · exact hp (leadingCoeff_eq_zero.1 h1)
  · rw [max_eq_right hle] at h1 h2
    by_cases hq : q = 0
    · rw [hq, natDegree_zero] at hle h1
      have hp : p ≠ 0 := fun hp => hpq ⟨hp, hq⟩
      exact hp (leadingCoeff_eq_zero.1 (by rw [leadingCoeff, Nat.le_zero.1 hle]; exact h1))
    · exact hq (leadingCoeff_eq_zero.1 h2)

theorem swap_map_C (p : k[X]) : Bivariate.swap (p.map C) = C p := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => rw [Polynomial.map_add, map_add, hp, hq, C_add]
  | monomial n a =>
    rw [Polynomial.map_monomial, ← C_mul_X_pow_eq_monomial, ← C_mul_X_pow_eq_monomial, map_mul,
      map_pow, Bivariate.swap_apply, Bivariate.swap_apply]
    simp [aevalAeval]

theorem swap_subMul (p q : k[X]) : Bivariate.swap (subMul p q) = C p - X * C q := by
  unfold subMul
  rw [map_sub, map_mul, swap_map_C, swap_map_C, Bivariate.swap_X]

theorem irreducible_swapForm {p q : k[X]} (hpq : IsCoprime p q) (hq : q ≠ 0) :
    Irreducible (C p - X * C q : k[X][X]) := by
  have hprim : (C p - X * C q : k[X][X]).IsPrimitive := by
    intro r hr
    rw [C_dvd_iff_dvd_coeff] at hr
    have h0 := hr 0
    have h1 := hr 1
    simp at h0 h1
    exact hpq.isUnit_of_dvd' h0 h1
  refine (hprim.irreducible_iff_irreducible_map_fraction_map (K := RatFunc k)).2
    (irreducible_of_degree_eq_one ?_)
  have hq' : algebraMap k[X] (RatFunc k) q ≠ 0 := by
    rwa [Ne, map_eq_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))]
  rw [show (C p - X * C q : k[X][X]).map (algebraMap k[X] (RatFunc k)) =
      C (-(algebraMap k[X] (RatFunc k) q)) * X + C (algebraMap k[X] (RatFunc k) p) by
    simp only [Polynomial.map_sub, Polynomial.map_mul, map_C, map_X, C_neg]; ring]
  exact degree_linear (neg_ne_zero.2 hq')

theorem irreducible_subMul {p q : k[X]} (hpq : IsCoprime p q)
    (hd : 1 ≤ max p.natDegree q.natDegree) : Irreducible (subMul p q) := by
  have hq : q ≠ 0 := by
    rintro rfl
    have hp := isCoprime_zero_right.1 hpq
    rw [natDegree_eq_zero_of_isUnit hp, natDegree_zero] at hd
    exact absurd hd (by norm_num)
  have h := irreducible_swapForm hpq hq
  rw [← swap_subMul] at h
  exact (MulEquiv.irreducible_iff (Bivariate.swap (R := k)).toRingEquiv.toMulEquiv).1 h

/-- **`p(T) - U q(T)` is irreducible over `k(U)`.** -/
theorem irreducible_sub_mul {p q : k[X]} (hpq : IsCoprime p q)
    (hd : 1 ≤ max p.natDegree q.natDegree) :
    Irreducible ((subMul p q).map (algebraMap k[X] (RatFunc k))) := by
  have hi := irreducible_subMul hpq hd
  have hprim := hi.isPrimitive (by rw [natDegree_subMul]; omega)
  exact (hprim.irreducible_iff_irreducible_map_fraction_map (K := RatFunc k)).1 hi

theorem natDegree_map_subMul (p q : k[X]) :
    ((subMul p q).map (algebraMap k[X] (RatFunc k))).natDegree = max p.natDegree q.natDegree := by
  rw [natDegree_map_eq_of_injective (IsFractionRing.injective k[X] (RatFunc k)), natDegree_subMul]

end bivariate

section field

variable {k : Type*} [Field k] [DecidableEq k] {F : Type*} [Field F] [Algebra k F]

theorem adjoin_eq_top_of {x : F} (hx : IntermediateField.adjoin k {x} = ⊤) (R : Type*) [Field R]
    [Algebra k R] [Algebra R F] [IsScalarTower k R F] : IntermediateField.adjoin R {x} = ⊤ := by
  rw [eq_top_iff]
  rintro f -
  have hf : f ∈ IntermediateField.adjoin k {x} := hx ▸ IntermediateField.mem_top
  have hle : IntermediateField.adjoin k {x} ≤ (IntermediateField.adjoin R {x}).restrictScalars k :=
    IntermediateField.adjoin_le_iff.2 (by
      intro y hy; exact IntermediateField.subset_adjoin R {x} hy)
  exact hle hf

/-- **The degree of `k(x)` over `k(u)`**, `u = p(x) / q(x)`. -/
theorem finrank_of_isRational {x : F} (hx : IsRational k x) {p q : k[X]} (hpq : IsCoprime p q)
    (hd : 1 ≤ max p.natDegree q.natDegree) [Algebra k[X] F] [Algebra (RatFunc k) F]
    [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F]
    (hu : algebraMap k[X] F X = aeval x p / aeval x q) :
    Module.finrank (RatFunc k) F = max p.natDegree q.natDegree := by
  have hq : q ≠ 0 := by
    rintro rfl
    have hp := isCoprime_zero_right.1 hpq
    rw [natDegree_eq_zero_of_isUnit hp, natDegree_zero] at hd
    exact absurd hd (by norm_num)
  have hqx : aeval x q ≠ 0 := fun h0 =>
    hq ((transcendental_iff_injective.1 hx.trans) (by rw [h0, map_zero]))
  have hU : algebraMap (RatFunc k) F RatFunc.X = aeval x p / aeval x q := by
    rw [← hu, ← RatFunc.algebraMap_X, ← IsScalarTower.algebraMap_apply]
  set P := (subMul p q).map (algebraMap k[X] (RatFunc k))
  have hP : P = p.map (algebraMap k (RatFunc k)) - C RatFunc.X * q.map (algebraMap k (RatFunc k)) := by
    simp only [P, subMul, Polynomial.map_sub, Polynomial.map_mul, Polynomial.map_map, map_C,
      RatFunc.algebraMap_X]
    congr 2 <;> ext a <;> simp [RatFunc.algebraMap_C]
  have hroot : aeval x P = 0 := by
    rw [hP, map_sub, map_mul, aeval_C, aeval_map_algebraMap, aeval_map_algebraMap, hU]
    rw [div_mul_cancel₀ _ hqx, sub_self]
  have hirr := irreducible_sub_mul hpq hd
  have hint : IsIntegral (RatFunc k) x :=
    (show IsAlgebraic (RatFunc k) x from ⟨P, hirr.ne_zero, hroot⟩).isIntegral
  have hassoc := (minpoly.irreducible hint).associated_of_dvd hirr (minpoly.dvd _ x hroot)
  have hfin := IntermediateField.adjoin.finrank hint
  rw [adjoin_eq_top_of hx.gen (RatFunc k), IntermediateField.finrank_top'] at hfin
  rw [hfin, natDegree_eq_of_degree_eq (degree_eq_degree_of_associated hassoc),
    natDegree_map_subMul]

/-- If `k(u) = k(x)`, `u = p(x) / q(x)`, then `p, q` have degree at most one. -/
theorem max_eq_one_of_isRational {x u : F} (hx : IsRational k x) (hu : IsRational k u)
    {p q : k[X]} (hpq : IsCoprime p q) (hd : 1 ≤ max p.natDegree q.natDegree)
    (he : u = aeval x p / aeval x q) : max p.natDegree q.natDegree = 1 := by
  obtain ⟨_, _, _, _, _, hX⟩ := exists_coordinate hu.trans
  rw [← finrank_of_isRational hx hpq hd (hX.trans he)]
  have hs := (hX ▸ hu : IsRational k _).algebraMap_surjective
  exact ((LinearEquiv.ofBijective (Algebra.linearMap (RatFunc k) F)
    ⟨(algebraMap (RatFunc k) F).injective, hs⟩).finrank_eq).symm.trans (Module.finrank_self _)

/-- Two coprime polynomials of degree at most one, not both constant, form an invertible
matrix. -/
theorem mobius_of_max_eq_one {p q : k[X]} (hpq : IsCoprime p q)
    (h : max p.natDegree q.natDegree = 1) :
    p.coeff 1 * q.coeff 0 - p.coeff 0 * q.coeff 1 ≠ 0 ∧
      p = C (p.coeff 1) * X + C (p.coeff 0) ∧ q = C (q.coeff 1) * X + C (q.coeff 0) := by
  have hp1 : p.natDegree ≤ 1 := h ▸ le_max_left _ _
  have hq1 : q.natDegree ≤ 1 := h ▸ le_max_right _ _
  have ep := eq_X_add_C_of_natDegree_le_one hp1
  have eq := eq_X_add_C_of_natDegree_le_one hq1
  refine ⟨fun h0 => ?_, ep, eq⟩
  set a := p.coeff 1
  set b := p.coeff 0
  set c := q.coeff 1
  set d := q.coeff 0
  have hC : C a * C d - C b * C c = (0 : k[X]) := by rw [← C_mul, ← C_mul, ← C_sub, h0, C_0]
  have r1 : C d * p = C b * q := by rw [ep, eq]; linear_combination X * hC
  have r2 : C c * p = C a * q := by rw [ep, eq]; linear_combination -hC
  have hdeg0 : ∀ r : k[X], IsUnit r → r.natDegree = 0 := fun r hr => natDegree_eq_zero_of_isUnit hr
  by_cases hd' : d = 0
  · by_cases hc : c = 0
    · have hq0 : q = 0 := by rw [eq, hc, hd']; simp
      rw [hq0] at hpq
      have := hdeg0 p (isCoprime_zero_right.1 hpq)
      rw [this, hq0, natDegree_zero] at h; exact absurd h (by norm_num)
    · have hp' : p = C (a / c) * q := by
        rw [← mul_right_inj' (C_ne_zero.2 hc), r2, ← mul_assoc, ← C_mul, mul_div_cancel₀ _ hc]
      have hu : IsUnit q := hpq.isUnit_of_dvd' (by rw [hp']; exact dvd_mul_left _ _) dvd_rfl
      have hpu : p.natDegree = 0 := by
        rw [hp']; exact (natDegree_C_mul_le _ _).trans (hdeg0 q hu).le |>.antisymm (Nat.zero_le _)
      rw [hpu, hdeg0 q hu] at h; exact absurd h (by norm_num)
  · have hp' : p = C (b / d) * q := by
      rw [← mul_right_inj' (C_ne_zero.2 hd'), r1, ← mul_assoc, ← C_mul, mul_div_cancel₀ _ hd']
    have hu : IsUnit q := hpq.isUnit_of_dvd' (by rw [hp']; exact dvd_mul_left _ _) dvd_rfl
    have hpu : p.natDegree = 0 := by
      rw [hp']; exact (natDegree_C_mul_le _ _).trans (hdeg0 q hu).le |>.antisymm (Nat.zero_le _)
    rw [hpu, hdeg0 q hu] at h; exact absurd h (by norm_num)

/-- Every element of `k(x)` is `p(x) / q(x)` with `p, q` coprime. -/
theorem IsRational.exists_frac {x : F} (hx : IsRational k x) (u : F) :
    ∃ p q : k[X], IsCoprime p q ∧ aeval x q ≠ 0 ∧ u = aeval x p / aeval x q := by
  obtain ⟨_, _, _, _, _, hX⟩ := exists_coordinate hx.trans
  obtain ⟨r, rfl⟩ := (hX ▸ hx : IsRational k _).algebraMap_surjective u
  have hev : ∀ p : k[X], algebraMap (RatFunc k) F (algebraMap k[X] (RatFunc k) p) = aeval x p :=
    fun p => by
      rw [← IsScalarTower.algebraMap_apply, ← hX]
      conv_lhs => rw [← aeval_X_left_apply p]
      exact (aeval_algHom_apply (IsScalarTower.toAlgHom k k[X] F) X p).symm
  refine ⟨r.num, r.denom, RatFunc.isCoprime_num_denom r, ?_, ?_⟩
  · rw [← hev]; exact (_root_.map_ne_zero _).2 (by
      rw [Ne, map_eq_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))]; exact r.denom_ne_zero)
  · conv_lhs => rw [← RatFunc.num_div_denom r]
    rw [map_div₀, hev, hev]

theorem IsRational.map {x : F} (hx : IsRational k x) (σ : F ≃ₐ[k] F) : IsRational k (σ x) where
  trans := fun h => hx.trans ((isAlgebraic_algHom_iff (σ : F →ₐ[k] F) σ.injective).1 h)
  gen := by
    rw [eq_top_iff]
    intro y _
    have hy : σ.symm y ∈ IntermediateField.adjoin k {x} := hx.gen ▸ IntermediateField.mem_top
    have h : σ (σ.symm y) ∈ (IntermediateField.adjoin k {x}).map (σ : F →ₐ[k] F) := ⟨_, hy, rfl⟩
    rw [IntermediateField.adjoin_map, Set.image_singleton] at h
    simpa using h

/-- **Every automorphism of `k(x)` is a Möbius map.** -/
theorem exists_mobius {x : F} (hx : IsRational k x) (σ : F ≃ₐ[k] F) :
    ∃ a b c d : k, a * d - b * c ≠ 0 ∧ algebraMap k F c * x + algebraMap k F d ≠ 0 ∧
      σ x = (algebraMap k F a * x + algebraMap k F b) / (algebraMap k F c * x + algebraMap k F d) := by
  obtain ⟨p, q, hpq, hq, he⟩ := hx.exists_frac (σ x)
  have hd : 1 ≤ max p.natDegree q.natDegree := by
    by_contra h0
    push_neg at h0
    have hp0 : p.natDegree = 0 := by omega
    have hq0 : q.natDegree = 0 := by omega
    apply (hx.map σ).trans
    rw [he, eq_C_of_natDegree_eq_zero hp0, eq_C_of_natDegree_eq_zero hq0, aeval_C, aeval_C,
      ← map_div₀]
    exact isAlgebraic_algebraMap _
  obtain ⟨hdet, ep, eq⟩ := mobius_of_max_eq_one hpq (max_eq_one_of_isRational hx (hx.map σ) hpq hd he)
  refine ⟨p.coeff 1, p.coeff 0, q.coeff 1, q.coeff 0, ?_, ?_, ?_⟩
  · exact hdet
  · have hqx : aeval x q = algebraMap k F (q.coeff 1) * x + algebraMap k F (q.coeff 0) := by
      conv_lhs => rw [eq]
      simp only [map_add, map_mul, aeval_C, aeval_X]
    rw [← hqx]; exact hq
  · have hpx : aeval x p = algebraMap k F (p.coeff 1) * x + algebraMap k F (p.coeff 0) := by
      conv_lhs => rw [ep]
      simp only [map_add, map_mul, aeval_C, aeval_X]
    have hqx : aeval x q = algebraMap k F (q.coeff 1) * x + algebraMap k F (q.coeff 0) := by
      conv_lhs => rw [eq]
      simp only [map_add, map_mul, aeval_C, aeval_X]
    rw [he, hpx, hqx]

end field

end RiemannRoch
