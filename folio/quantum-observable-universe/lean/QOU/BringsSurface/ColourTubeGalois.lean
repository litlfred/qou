import Mathlib.FieldTheory.PolynomialGaloisGroup
import Mathlib.FieldTheory.RatFunc.AsPolynomial
import Mathlib.FieldTheory.Galois.Basic
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.RingTheory.Polynomial.RationalRoot
import Mathlib.Data.Finite.Perm
import QOU.BringsSurface.ColourTubeVelocity

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Galois group of the colour tube cubic

Let `K` be a unique factorisation domain of characteristic zero (a field, or `ℤ`), and let `K(z)`
be the field of fractions of `K[z]`. The colour tube cubic
`P = c³ + (4z+1) c² + (6z²+3z+1) c + (4z³+3z²+2z+1)` over `K(z)`

* has no root in `K(z)` (`no_root`), because the plane cubic contains no line;
* has a discriminant that is not a square (`disc_not_sq`), because it is squarefree;
* so its Galois group is the full symmetric group of its three roots (`galois_full`).

-/

namespace QOU.BringsSurface.ColourTubeGalois

open Polynomial ColourTubeVelocity

variable (K : Type*) [CommRing K] [IsDomain K]

/-- The colour tube cubic over a commutative ring, at the parameter `z`. -/
noncomputable def cubic {F : Type*} [CommRing F] (z : F) : F[X] :=
  X ^ 3 + C (4 * z + 1) * X ^ 2 + C (6 * z ^ 2 + 3 * z + 1) * X +
    C (4 * z ^ 3 + 3 * z ^ 2 + 2 * z + 1)

theorem cubic_monic {F : Type*} [CommRing F] [Nontrivial F] (z : F) : (cubic z).Monic := by
  unfold cubic; monicity!

theorem cubic_natDegree {F : Type*} [CommRing F] [Nontrivial F] (z : F) :
    (cubic z).natDegree = 3 := by
  unfold cubic; compute_degree!

theorem eval₂_cubic {F A : Type*} [CommRing F] [CommRing A] (f : F →+* A) (z : F) (r : A) :
    (cubic z).eval₂ f r = r ^ 3 + (4 * f z + 1) * r ^ 2 + (6 * f z ^ 2 + 3 * f z + 1) * r +
      (4 * f z ^ 3 + 3 * f z ^ 2 + 2 * f z + 1) := by
  simp [cubic, eval₂_add, eval₂_mul, eval₂_pow, map_ofNat]

variable {K}

/-- The colour tube cubic over `K(z)`. -/
noncomputable abbrev P (K : Type*) [CommRing K] [IsDomain K] : (RatFunc K)[X] := cubic (RatFunc.X : RatFunc K)

omit [IsDomain K] in
/-- The plane cubic `x³ + (z+1)x² + (z²+z+1)x + (z³+z²+z+1) = 0` contains no line `x = az + b`. -/
theorem no_line [CharZero K] (a b : K)
    (h : ∀ t : K, (a * t + b) ^ 3 + (t + 1) * (a * t + b) ^ 2 + (t ^ 2 + t + 1) * (a * t + b) +
      (t ^ 3 + t ^ 2 + t + 1) = 0) : False := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h (-1)
  have h3 := h 2
  have e0 : b ^ 3 + b ^ 2 + b + 1 = 0 := by linear_combination h0
  have e2 : 2 * (3 * a ^ 2 * b + a ^ 2 + 2 * a * b + a + b + 1) = 0 := by
    linear_combination h1 + h2 - 2 * h0
  have e3 : 6 * (a ^ 3 + a ^ 2 + a + 1) = 0 := by
    linear_combination h3 - 3 * h1 - h2 + 3 * h0
  have e1 : 6 * (3 * a * b ^ 2 + 2 * a * b + a + b ^ 2 + b + 1) = 0 := by
    linear_combination 3 * h1 - 3 * h2 - e3
  have : (30 : K) = 0 := by
    linear_combination (-6 * a * b - 2 * a + 9 * b ^ 2 - b) * e3 +
      3 * (2 * a ^ 2 + 3 * a - 12 * b ^ 2 - 8 * b - 2) * e2 +
      (-3 * a ^ 2 + 12 * a * b + 2 * a + 4 * b - 1) * e1 + 48 * e0
  exact (by norm_num : (30 : K) ≠ 0) this

/-- No polynomial solves the cubic. -/
theorem no_polynomial_root [CharZero K] (p : K[X])
    (h : p ^ 3 + (4 * X + 1) * p ^ 2 + (6 * X ^ 2 + 3 * X + 1) * p +
      (4 * X ^ 3 + 3 * X ^ 2 + 2 * X + 1) = 0) : False := by
  set x : K[X] := p + X with hx
  have hF : x ^ 3 + (X + 1) * x ^ 2 + (X ^ 2 + X + 1) * x + (X ^ 3 + X ^ 2 + X + 1) = 0 := by
    rw [hx]; linear_combination h
  have hd : x.natDegree ≤ 1 := by
    by_contra hlt
    have e : x ^ 3 = -((X + 1) * x ^ 2 + (X ^ 2 + X + 1) * x + (X ^ 3 + X ^ 2 + X + 1)) := by
      linear_combination hF
    have h3 : (x ^ 3).natDegree = 3 * x.natDegree := natDegree_pow x 3
    have hb : ((X + 1) * x ^ 2 + (X ^ 2 + X + 1) * x + (X ^ 3 + X ^ 2 + X + 1)).natDegree ≤
        2 * x.natDegree + 1 := by
      refine (natDegree_add_le _ _).trans (max_le ((natDegree_add_le _ _).trans (max_le ?_ ?_)) ?_)
      · refine natDegree_mul_le.trans ?_
        have : (X + 1 : K[X]).natDegree ≤ 1 := by compute_degree
        have := natDegree_pow x 2
        omega
      · refine natDegree_mul_le.trans ?_
        have : (X ^ 2 + X + 1 : K[X]).natDegree ≤ 2 := by compute_degree
        omega
      · have : (X ^ 3 + X ^ 2 + X + 1 : K[X]).natDegree ≤ 3 := by compute_degree
        omega
    rw [e, natDegree_neg] at h3
    omega
  obtain ⟨a, b, hab⟩ := exists_eq_X_add_C_of_natDegree_le_one hd
  refine no_line a b fun t => ?_
  have := congrArg (eval t) hF
  rw [hab] at this
  simpa using this

/-- The colour tube cubic has no root in `K(z)`. -/
theorem no_root [UniqueFactorizationMonoid K] [CharZero K] (r : RatFunc K) :
    ¬ (cubic (RatFunc.X : RatFunc K)).IsRoot r := by
  intro hr
  have hr' : r ^ 3 + (4 * RatFunc.X + 1) * r ^ 2 + (6 * RatFunc.X ^ 2 + 3 * RatFunc.X + 1) * r +
      (4 * RatFunc.X ^ 3 + 3 * RatFunc.X ^ 2 + 2 * RatFunc.X + 1) = 0 := by
    have := eval₂_cubic (RingHom.id (RatFunc K)) RatFunc.X r
    simp only [RingHom.id_apply] at this
    rw [← this]; exact hr
  have hint : IsIntegral K[X] r := by
    refine ⟨cubic (X : K[X]), cubic_monic _, ?_⟩
    rw [eval₂_cubic, RatFunc.algebraMap_X]
    exact hr'
  obtain ⟨p, rfl⟩ := IsIntegrallyClosed.isIntegral_iff.mp hint
  refine no_polynomial_root p (RatFunc.algebraMap_injective K ?_)
  simp only [map_add, map_mul, map_pow, map_one, map_ofNat, map_zero, RatFunc.algebraMap_X]
  exact hr'

/-- The colour tube cubic is irreducible over `K(z)`. -/
theorem cubic_irreducible [UniqueFactorizationMonoid K] [CharZero K] : Irreducible (cubic (RatFunc.X : RatFunc K)) := by
  have hm := cubic_monic (RatFunc.X : RatFunc K)
  have hn := cubic_natDegree (RatFunc.X : RatFunc K)
  rw [hm.irreducible_iff_natDegree']
  refine ⟨fun h1 => by rw [h1, natDegree_one] at hn; omega, fun f g _ hg hfg hdeg => ?_⟩
  rw [hn, Finset.mem_Ioc] at hdeg
  have hg1 : g.natDegree = 1 := by omega
  obtain ⟨r, hr⟩ : ∃ r, g = X + C r := ⟨g.coeff 0, by
    conv_lhs => rw [eq_X_add_C_of_natDegree_le_one hg1.le]
    have : g.coeff 1 = 1 := by rw [← hg1]; exact hg
    rw [this, C_1, one_mul]⟩
  refine no_root (-r) ?_
  rw [← hfg, hr]
  simp [IsRoot]

/-- The discriminant `-E(z)` is not a square in `K[z]`: it is squarefree of positive degree. -/
theorem disc_not_sq_polynomial [CharZero K] (t : K[X]) : t ^ 2 ≠ -E (X : K[X]) := by
  intro h
  have hd := congrArg derivative h
  have hE' : derivative (E (X : K[X])) =
      96 * X ^ 5 + 120 * X ^ 4 + 140 * X ^ 3 + 150 * X ^ 2 + 70 * X + 24 := by
    unfold E
    simp only [derivative_add, derivative_mul, derivative_X_pow, derivative_ofNat, derivative_X]
    simp only [map_natCast]; push_cast; ring
  rw [derivative_neg, hE', derivative_pow] at hd
  have hu : t * (-(t * (-9888 * X ^ 4 - 9288 * X ^ 3 + 2092 * X ^ 2 + 2182 * X + 2342)) -
      2 * derivative t * (1648 * X ^ 5 + 1960 * X ^ 4 + 725 * X ^ 3 + 1310 * X ^ 2 - 215 * X -
        1228)) = C 8000 := by
    have h8 : (C 8000 : K[X]) = 8000 := map_ofNat C 8000
    have hd' : 2 * t * derivative t =
        -(96 * X ^ 5 + 120 * X ^ 4 + 140 * X ^ 3 + 150 * X ^ 2 + 70 * X + 24) := by
      rw [← hd, show (C ((2 : ℕ) : K) : K[X]) = 2 from map_ofNat C 2]; ring
    have h' : t ^ 2 = -(16 * X ^ 6 + 24 * X ^ 5 + 35 * X ^ 4 + 50 * X ^ 3 + 35 * X ^ 2 +
        24 * X + 16) := h
    rw [h8]
    linear_combination
      -(-9888 * X ^ 4 - 9288 * X ^ 3 + 2092 * X ^ 2 + 2182 * X + 2342) * h' -
      (1648 * X ^ 5 + 1960 * X ^ 4 + 725 * X ^ 3 + 1310 * X ^ 2 - 215 * X - 1228) * hd'
  have h80 : (C 8000 : K[X]) ≠ 0 := C_ne_zero.mpr (by norm_num)
  have ht : t ≠ 0 := fun h0 => h80 (by rw [← hu, h0, zero_mul])
  have hw := right_ne_zero_of_mul (hu ▸ h80)
  have h0 : t.natDegree = 0 := by
    have := congrArg natDegree hu
    rw [natDegree_mul ht hw, natDegree_C] at this
    omega
  have h6 : (E (X : K[X])).natDegree = 6 := by unfold E; compute_degree!
  have := congrArg natDegree h
  rw [natDegree_pow, h0, natDegree_neg, h6] at this
  omega

/-- The discriminant is not a square in `K(z)`. -/
theorem disc_not_sq [UniqueFactorizationMonoid K] [CharZero K] (r : RatFunc K) : r ^ 2 ≠ -E (RatFunc.X : RatFunc K) := by
  intro h
  have hE : -E (RatFunc.X : RatFunc K) = algebraMap K[X] (RatFunc K) (-E X) := by
    simp [E, RatFunc.algebraMap_X, map_ofNat]
  have hint : IsIntegral K[X] r := by
    refine IsIntegral.of_pow two_pos ?_
    rw [h, hE]; exact isIntegral_algebraMap
  obtain ⟨p, rfl⟩ := IsIntegrallyClosed.isIntegral_iff.mp hint
  refine disc_not_sq_polynomial p (RatFunc.algebraMap_injective K ?_)
  rw [map_pow, h, hE]

/-- Comparing coefficients: a factorisation of the cubic gives Vieta's relations. -/
theorem isRoots_of_cubic_eq {S : Type*} [CommRing S] {z a b c : S}
    (h : cubic z = X ^ 3 - C (a + b + c) * X ^ 2 + C (a * b + a * c + b * c) * X -
      C (a * b * c)) : IsRoots z a b c := by
  have c0 := congrArg (coeff · 0) h
  have c1 := congrArg (coeff · 1) h
  have c2 := congrArg (coeff · 2) h
  simp only [cubic, coeff_add, coeff_sub, coeff_C_mul, coeff_X_pow, coeff_X, coeff_C] at c0 c1 c2
  norm_num at c0 c1 c2
  exact ⟨by linear_combination c2, by linear_combination -c1, by linear_combination c0⟩

/-- The cubic splits as `(X-a)(X-b)(X-c)` in its splitting field. -/
theorem exists_roots [CharZero K] :
    ∃ a b c : (P K).SplittingField,
      IsRoots (algebraMap (RatFunc K) _ RatFunc.X) a b c := by
  have hs := SplittingField.splits (P K)
  have hm : ((P K).map (algebraMap (RatFunc K) (P K).SplittingField)).Monic := (cubic_monic _).map _
  have hcard : ((P K).map (algebraMap (RatFunc K) (P K).SplittingField)).roots.card = 3 := by
    rw [← cubic_natDegree (RatFunc.X : RatFunc K),
      ← natDegree_map (algebraMap (RatFunc K) (P K).SplittingField)]
    exact hs.natDegree_eq_card_roots.symm
  obtain ⟨a, b, c, habc⟩ := Multiset.card_eq_three.mp hcard
  have hprod := hs.eq_prod_roots_of_monic hm
  rw [habc] at hprod
  have hprod' : (P K).map (algebraMap (RatFunc K) (P K).SplittingField) =
      (X - C a) * (X - C b) * (X - C c) := by
    rw [hprod]; simp [mul_assoc]
  have hexp : (X - C a) * (X - C b) * (X - C c) = X ^ 3 - C (a + b + c) * X ^ 2 +
      C (a * b + a * c + b * c) * X - C (a * b * c) := by
    simp only [C_add, C_mul]; ring
  rw [hexp] at hprod'
  have hmap : (P K).map (algebraMap (RatFunc K) (P K).SplittingField) =
      cubic (algebraMap (RatFunc K) (P K).SplittingField RatFunc.X) := by
    simp [cubic, Polynomial.map_add, Polynomial.map_mul, map_ofNat]
  rw [hmap] at hprod'
  exact ⟨a, b, c, isRoots_of_cubic_eq hprod'⟩

instance splits_P (K : Type*) [CommRing K] [IsDomain K] : Fact (((P K).map (algebraMap (RatFunc K) (P K).SplittingField)).Splits) :=
  ⟨SplittingField.splits _⟩

/-- **The Galois group of the colour tube cubic over `K(z)` is the full symmetric group** of its
three roots, for every unique factorisation domain `K` of characteristic zero. -/
theorem galois_full [UniqueFactorizationMonoid K] [CharZero K] :
    Nat.card ((P K).rootSet
      (P K).SplittingField) = 3 ∧
    Function.Bijective (Gal.galActionHom (P K)
      (P K).SplittingField) := by
  haveI : CharZero (RatFunc K) := charZero_of_injective_ringHom
    (f := (algebraMap K[X] (RatFunc K)).comp C)
    ((RatFunc.algebraMap_injective K).comp C_injective)
  have hirr : Irreducible (P K) := cubic_irreducible
  have hsep : (P K).Separable := hirr.separable
  have hs := SplittingField.splits (P K)
  have hroots : Nat.card ((P K).rootSet (P K).SplittingField) = 3 := by
    rw [Nat.card_eq_fintype_card, card_rootSet_eq_natDegree hsep hs, cubic_natDegree]
  refine ⟨hroots, ?_⟩
  haveI : IsGalois (RatFunc K) (P K).SplittingField := IsGalois.of_separable_splitting_field hsep
  have hinj := Gal.galActionHom_injective (P K) (P K).SplittingField
  have hperm : Nat.card (Equiv.Perm ((P K).rootSet (P K).SplittingField)) = 6 := by
    rw [Nat.card_perm, hroots]; rfl
  have h3 : 3 ∣ Nat.card (P K).Gal := by
    have := Gal.prime_degree_dvd_card hirr (by rw [cubic_natDegree]; exact Nat.prime_three)
    rwa [cubic_natDegree] at this
  have h2 : 2 ∣ Nat.card (P K).Gal := by
    obtain ⟨a, b, c, h⟩ := exists_roots (K := K)
    set ι := algebraMap (RatFunc K) (P K).SplittingField
    have hsq : V a b c ^ 2 = ι (-E RatFunc.X) := by
      rw [h.vandermonde_sq]; simp only [E, ι, map_neg, map_add, map_mul, map_pow, map_ofNat]
    have hV0 : V a b c ≠ 0 := by
      intro h0
      rw [h0, zero_pow two_ne_zero, eq_comm, map_eq_zero] at hsq
      exact disc_not_sq (K := K) 0 (by rw [hsq, zero_pow two_ne_zero])
    have hsign : ∀ g : (P K).Gal, g (V a b c) = V a b c ∨ g (V a b c) = -V a b c := by
      intro g
      refine sq_eq_sq_iff_eq_or_eq_neg.mp ?_
      rw [← map_pow, hsq]; exact g.commutes _
    obtain ⟨g, hg⟩ : ∃ g : (P K).Gal, g (V a b c) = -V a b c := by
      by_contra hne
      push_neg at hne
      obtain ⟨r, hr⟩ := (IsGalois.mem_range_algebraMap_iff_fixed (F := RatFunc K) (V a b c)).mpr
        fun g => (hsign g).resolve_right (hne g)
      refine disc_not_sq r (ι.injective ?_)
      rw [map_pow, ← hsq]; exact congrArg (· ^ 2) hr
    have hpow : ∀ k : ℕ, (g ^ k) (V a b c) = (-1) ^ k * V a b c := by
      intro k
      induction k with
      | zero => rw [pow_zero, pow_zero, one_mul]; rfl
      | succ k ih =>
          rw [pow_succ', AlgEquiv.mul_apply, ih, map_mul, hg, map_pow, map_neg, map_one, pow_succ]
          ring
    have hone := hpow (orderOf g)
    rw [pow_orderOf_eq_one] at hone
    change V a b c = _ at hone
    have hev : Even (orderOf g) := by
      by_contra hodd
      rw [Nat.not_even_iff_odd] at hodd
      rw [hodd.neg_one_pow, neg_one_mul] at hone
      haveI : CharZero (P K).SplittingField := charZero_of_injective_algebraMap
        (FaithfulSMul.algebraMap_injective (RatFunc K) (P K).SplittingField)
      exact hV0 (add_self_eq_zero.mp (by linear_combination hone))
    exact hev.two_dvd.trans (orderOf_dvd_natCard g)
  have h6 : 6 ∣ Nat.card (P K).Gal := (by norm_num : Nat.Coprime 2 3).mul_dvd_of_dvd_of_dvd h2 h3
  haveI : Finite (P K).Gal := inferInstance
  have hge : 6 ≤ Nat.card (P K).Gal := Nat.le_of_dvd Nat.card_pos h6
  have hle := Nat.card_le_card_of_injective _ hinj
  rw [hperm] at hle
  exact (Nat.bijective_iff_injective_and_card _).mpr ⟨hinj, by rw [hperm]; omega⟩

end QOU.BringsSurface.ColourTubeGalois
