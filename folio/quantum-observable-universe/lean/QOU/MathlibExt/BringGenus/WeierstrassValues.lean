import QOU.MathlibExt.BringGenus.PointsAtPlaces

/-! # The special places of Bring's curve are not Weierstrass points

`exists_values_of_weierstrass`: a Weierstrass point lies over a point `(c, b)` of the model at which
two of the five coordinates are equal. At the places where `x` or `t` has a zero or a pole, the four
canonical functions have four consecutive orders, so no combination of them has contact of order 4.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors BringWeierstrassPoints BringCyclicFixedPoints

namespace RiemannRoch

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- Over an algebraically closed field every place has degree 1. -/
theorem placeDeg_eq_one [IsAlgClosed k] (p : Place (chart₁ k F) (chart₂ k F)) :
    placeDeg k (chart₁ k F) (chart₂ k F) p = 1 := by
  have key : ∀ (R : Type _) [CommRing R] [Algebra k R] (v : Ideal R) [v.IsMaximal],
      FiniteDimensional k (R ⧸ v) → Module.finrank k (R ⧸ v) = 1 := by
    intro R _ _ v _ hfin
    letI := Ideal.Quotient.field v
    haveI : Algebra.IsIntegral k (R ⧸ v) := @Algebra.IsIntegral.of_finite k (R ⧸ v) _ _ _ hfin
    have hb := IsAlgClosed.algebraMap_bijective_of_isIntegral (k := k) (K := R ⧸ v)
    exact (LinearEquiv.ofBijective (Algebra.linearMap k (R ⧸ v)) hb).finrank_eq.symm.trans
      (Module.finrank_self k)
  rcases p with v | v
  · haveI := v.isMaximal
    exact key _ v.asIdeal inferInstance
  · haveI := v.isMaximal
    exact key _ v.asIdeal inferInstance

/-- **A Weierstrass point has a model point with two equal coordinates.** -/
theorem exists_values_of_weierstrass {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) (h30 : (30 : k) ≠ 0) (hg : genus k F = 4)
    {p : Place (chart₁ k F) (chart₂ k F)} (hp : placeDeg k (chart₁ k F) (chart₂ k F) p = 1)
    (hw : IsWeierstrass k F p) :
    ∃ c b : k, Near (pord p) 1 (algebraMap k[X] F X - algebraMap k F c) ∧
      Near (pord p) 1 (t - algebraMap k F b) ∧ b ^ 5 * (c ^ 2 * (c - 1)) = -(c + 1) ∧
      ∃ i j, i ≠ j ∧ bl ζ (eig c b) i = bl ζ (eig c b) j := by
  have h2 : (2 : k) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : k) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  have hν := isNormVal_pord p
  have hk := pord_const' (k := k) (F := F) p
  obtain ⟨hx, hx₁, hx₂, ht⟩ := hm.ne_zero h2
  have o0 : pord p (eig (algebraMap k[X] F X) t 0) = 0 := by
    have := hk 1 one_ne_zero
    rwa [map_one] at this
  have o1 : pord p (eig (algebraMap k[X] F X) t 1) = pord p t := rfl
  have o2 : pord p (eig (algebraMap k[X] F X) t 2) = pord p (algebraMap k[X] F X) + 2 *
      pord p t := by
    change pord p (algebraMap k[X] F X * t ^ 2) = _
    rw [pow_two, hν.mul _ _ hx (mul_ne_zero ht ht), hν.mul _ _ ht ht]; ring
  have o3 : pord p (eig (algebraMap k[X] F X) t 3) = pord p (algebraMap k[X] F X) + 3 *
      pord p t := by
    change pord p (algebraMap k[X] F X * t ^ 3) = _
    rw [show t ^ 3 = t * (t * t) by ring, hν.mul _ _ hx (mul_ne_zero ht (mul_ne_zero ht ht)),
      hν.mul _ _ ht (mul_ne_zero ht ht), hν.mul _ _ ht ht]; ring
  have hne : ∀ i, eig (algebraMap k[X] F X) t i ≠ 0 := by
    intro i
    fin_cases i
    · exact one_ne_zero
    · exact ht
    · exact mul_ne_zero hx (pow_ne_zero 2 ht)
    · exact mul_ne_zero hx (pow_ne_zero 3 ht)
  -- at the special places the orders are `μ, μ + 1, μ + 2, μ + 3`
  have special : ∀ μ : ℤ, (∀ i, μ ≤ pord p (eig (algebraMap k[X] F X) t i)) →
      (∀ i, pord p (eig (algebraMap k[X] F X) t i) ≤ μ + 3) →
      (∃ i, pord p (eig (algebraMap k[X] F X) t i) = μ) →
      Function.Injective (fun i => pord p (eig (algebraMap k[X] F X) t i)) → False := by
    intro μ h1 h3 h0 hinj
    obtain ⟨m, hm0, hm4⟩ := (weierstrass_iff_canonical hm hζ h2 h5 hg hp h1 h0).1 hw
    exact not_near_of_distinct hν hk hne hinj h3 hm0
      (by rwa [show μ + 3 + 1 = μ + 4 by ring])
  have inj : ∀ f : Fin 4 → ℤ, f 0 ≠ f 1 → f 0 ≠ f 2 → f 0 ≠ f 3 → f 1 ≠ f 2 → f 1 ≠ f 3 →
      f 2 ≠ f 3 → Function.Injective f := by
    intro f a b c d e g i j hij
    fin_cases i <;> fin_cases j <;> first | rfl | exact absurd hij ‹_› | exact absurd hij.symm ‹_›
  have four : ∀ Q : Fin 4 → Prop, Q 0 → Q 1 → Q 2 → Q 3 → ∀ i, Q i := by
    intro Q a b c d i
    fin_cases i <;> assumption
  have special' : ∀ μ : ℤ, (∃ i, pord p (eig (algebraMap k[X] F X) t i) = μ) →
      (μ ≤ 0 ∧ 0 ≤ μ + 3) →
      (μ ≤ pord p t ∧ pord p t ≤ μ + 3) →
      (μ ≤ pord p (algebraMap k[X] F X) + 2 * pord p t ∧
        pord p (algebraMap k[X] F X) + 2 * pord p t ≤ μ + 3) →
      (μ ≤ pord p (algebraMap k[X] F X) + 3 * pord p t ∧
        pord p (algebraMap k[X] F X) + 3 * pord p t ≤ μ + 3) →
      pord p t ≠ 0 → pord p (algebraMap k[X] F X) + 2 * pord p t ≠ 0 →
      pord p (algebraMap k[X] F X) + 3 * pord p t ≠ 0 →
      pord p t ≠ pord p (algebraMap k[X] F X) + 2 * pord p t →
      pord p t ≠ pord p (algebraMap k[X] F X) + 3 * pord p t → False := by
    intro μ h0 a b c d e1 e2 e3 e4 e5
    refine special μ (four _ ?_ ?_ ?_ ?_) (four _ ?_ ?_ ?_ ?_) h0 (inj _ ?_ ?_ ?_ ?_ ?_ ?_) <;>
      simp only [o0, o1, o2, o3] <;> omega
  rcases model_table hm hζ h2 h5 p with ⟨ox, ot⟩ | ⟨ox, ot⟩ | ⟨ox, ot | ot | ⟨ot, ox1, ox2⟩⟩
  · exact (special' (-2) ⟨1, by rw [o1, ot]⟩ (by omega) (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega)).elim
  · exact (special' (-1) ⟨2, by rw [o2, ox, ot]; norm_num⟩ (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)).elim
  · exact (special' 0 ⟨0, o0⟩ (by omega) (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega)).elim
  · exact (special' (-3) ⟨3, by rw [o3, ox, ot]; norm_num⟩ (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)).elim
  · obtain ⟨c, hc⟩ := exists_value p hp (.inr ox.ge)
    obtain ⟨b, hb⟩ := exists_value p hp (.inr ot.ge)
    have hrel : b ^ 5 * (c ^ 2 * (c - 1)) = -(c + 1) := by
      have v2 := Near.mul_value hν hk hb hb
      have v5 := Near.mul_value hν hk (Near.mul_value hν hk v2 v2) hb
      have hc1 : Near (pord p) 1 (algebraMap k[X] F X - 1 - algebraMap k F (c - 1)) := by
        rw [map_sub, map_one]; convert hc using 1; ring
      have v := Near.mul_value hν hk v5 (Near.mul_value hν hk (Near.mul_value hν hk hc hc) hc1)
      have hc2 : Near (pord p) 1 (-(algebraMap k[X] F X + 1) - algebraMap k F (-(c + 1))) := by
        rw [map_neg, map_add, map_one]
        have := Near.neg hν hc
        rwa [show -(algebraMap k[X] F X - algebraMap k F c) =
          -(algebraMap k[X] F X + 1) - -(algebraMap k F c + 1) by ring] at this
      rw [show t * t * (t * t) * t * (algebraMap k[X] F X * algebraMap k[X] F X *
        (algebraMap k[X] F X - 1)) = -(algebraMap k[X] F X + 1) by rw [← hm.rel]; ring] at v
      have := Near.value_unique hν hk v hc2
      linear_combination this
    have hc0 : c ≠ 0 := by
      rintro rfl
      have h1 := hc.resolve_left (by rw [map_zero, sub_zero]; exact hx)
      rw [map_zero, sub_zero, ox] at h1
      omega
    have hc1 : c ≠ 1 := by
      rintro rfl
      exact h2 (by linear_combination hrel)
    have hc2 : c ≠ -1 := by
      rintro rfl
      have h1 := hc.resolve_left (by rw [map_neg, map_one, sub_neg_eq_add]; exact hx₁)
      rw [map_neg, map_one, sub_neg_eq_add, ox1] at h1
      omega
    exact ⟨c, b, hc, hb, hrel,
      (weierstrass_generic hm hζ h30 hg hp hc0 hc1 hc2 hrel hc hb).1 hw⟩

end RiemannRoch
