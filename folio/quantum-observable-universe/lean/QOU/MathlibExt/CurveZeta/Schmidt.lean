import QOU.MathlibExt.CurveZeta.Places
import QOU.MathlibExt.CurveZeta.ClassCount
import QOU.MathlibExt.CurveZeta.SchmidtArith
import QOU.MathlibExt.ConstantField.Main
import Mathlib.FieldTheory.Finite.GaloisField

/-!
# F. K. Schmidt's theorem and rational places over `F_{q ^ r}`

`F / k(x)` is finite separable, `k` finite, `K / k` of degree `r` and `F' = K ⊗ F` a field. The
places of `F'` map to those of `F` with the fibres of `Z7`, so
`#{places of F' of degree 1} = N_r` (`card_rational_places`). When `k` is algebraically closed in
`F`, some divisor has degree `1` (`period_eq_one`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial TensorProduct

namespace RiemannRoch

section extension

/-- A finite field has extensions of every degree. -/
theorem exists_extension (k : Type*) [Field k] [Finite k] {n : ℕ} (hn : 0 < n) :
    ∃ (K : Type) (_ : Field K) (_ : Algebra k K), FiniteDimensional k K ∧
      Module.finrank k K = n := by
  obtain ⟨p, hp⟩ := CharP.exists k
  haveI : Fact p.Prime := ⟨CharP.char_is_prime k p⟩
  letI : Algebra (ZMod p) k := ZMod.algebra k p
  set m := Module.finrank (ZMod p) k with hm
  have hm0 : 0 < m := Module.finrank_pos
  have hk : Nat.card k = p ^ m := by
    rw [Module.natCard_eq_pow_finrank (K := ZMod p) (V := k), Nat.card_zmod]
  haveI : IsSplittingField (ZMod p) k (X ^ p ^ m - X) :=
    FiniteField.isSplittingField_of_nat_card_eq p m hk
  have hmn : m * n ≠ 0 := by positivity
  have hdvd : (X ^ p ^ m - X : (ZMod p)[X]) ∣ X ^ p ^ (m * n) - X := by
    have h1 : ∀ j : ℕ, (X ^ p ^ j - X : (ZMod p)[X]) = X * (X ^ (p ^ j - 1) - 1) := fun j => by
      rw [mul_sub, mul_one, ← pow_succ', Nat.sub_add_cancel (Nat.one_le_pow _ _ (Nat.Prime.pos Fact.out))]
    rw [h1, h1]
    refine mul_dvd_mul_left _ ?_
    obtain ⟨c, hc⟩ : p ^ m - 1 ∣ p ^ (m * n) - 1 := by
      rw [pow_mul]; simpa using Nat.sub_dvd_pow_sub_pow (p ^ m) 1 n
    rw [hc, pow_mul]
    simpa using sub_dvd_pow_sub_pow (X ^ (p ^ m - 1) : (ZMod p)[X]) 1 c
  have hsplit : ((X ^ p ^ m - X : (ZMod p)[X]).map (algebraMap (ZMod p) (GaloisField p (m * n)))).Splits := by
    have h := FiniteField.splits_X_pow_nat_card_sub_X p (K := GaloisField p (m * n))
    rw [GaloisField.card p (m * n) hmn] at h
    exact Splits.of_dvd h (Polynomial.map_ne_zero (FiniteField.X_pow_card_pow_sub_X_ne_zero _ hmn
      (Nat.Prime.one_lt Fact.out))) (Polynomial.map_dvd _ hdvd)
  let φ : k →ₐ[ZMod p] GaloisField p (m * n) := IsSplittingField.lift k _ hsplit
  letI : Algebra k (GaloisField p (m * n)) := φ.toRingHom.toAlgebra
  haveI : Module.Finite k (GaloisField p (m * n)) := Module.Finite.of_finite
  refine ⟨GaloisField p (m * n), inferInstance, inferInstance, inferInstance, ?_⟩
  have h := Module.natCard_eq_pow_finrank (K := k) (V := GaloisField p (m * n))
  rw [GaloisField.card p (m * n) hmn, hk, ← pow_mul] at h
  exact (Nat.eq_of_mul_eq_mul_left hm0 (Nat.pow_right_injective (Nat.Prime.two_le Fact.out) h)).symm

end extension

section places

variable {k : Type*} [Field k] [Finite k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
variable {K : Type*} [Field K] [Algebra k K] [FiniteDimensional k K]
variable {F' : Type*} [Field F'] [Algebra k F'] [Algebra F F'] [Algebra K F']
  [IsScalarTower k F F'] [IsScalarTower k K F'] [Algebra.IsPushout k K F F']
  [Algebra K[X] F'] [Algebra (RatFunc K) F'] [IsScalarTower K[X] (RatFunc K) F']
  [IsScalarTower K K[X] F'] [IsScalarTower K (RatFunc K) F']
  [FiniteDimensional (RatFunc K) F'] [Algebra.IsSeparable (RatFunc K) F']

/-- **Point counts after a constant field extension of degree `r`**: `N'_s = N_{r s}`. -/
theorem pointCount_constExt (hX : algebraMap K[X] F' X = algebraMap F F' (algebraMap k[X] F X))
    (s : ℕ) :
    pointCount (placeDeg K (chart₁ K F') (chart₂ K F')) s =
      pointCount (placeDeg k (chart₁ k F) (chart₂ k F)) (Module.finrank k K * s) := by
  haveI : Finite K := Module.finite_of_finite k
  choose π₁ h₁ u₁ using ConstExt.existsUnique_below₁ hX
  choose π₂ h₂ u₂ using ConstExt.existsUnique_below₂ hX
  refine pointCount_of_split (placeDeg_pos k) (finite_places k F) (placeDeg_pos K)
    (finite_places K F') Module.finrank_pos (Sum.map π₁ π₂) ?_ ?_ s
  · rintro (v | v)
    · refine Eq.trans ?_ (ConstExt.ncard_places₁ hX v)
      rw [← Nat.card_coe_set_eq]
      have hinj : Function.Injective (fun w : {w : HeightOneSpectrum (chart₁ K F') |
          w.asIdeal.comap (ConstExt.chartMap₁ hX) = v.asIdeal} =>
          (⟨Sum.inl w.1, congrArg Sum.inl (u₁ w.1 v w.2).symm⟩ :
            {w // Sum.map π₁ π₂ w = Sum.inl v})) := fun a b h =>
        Subtype.ext (Sum.inl_injective (congrArg Subtype.val h))
      refine (Nat.card_congr (Equiv.ofBijective _ ⟨hinj, ?_⟩)).symm
      rintro ⟨w | w, hw⟩
      · refine ⟨⟨w, ?_⟩, rfl⟩
        have := Sum.inl_injective hw
        change w.asIdeal.comap _ = v.asIdeal
        rw [← this]; exact h₁ w
      · cases hw
    · refine Eq.trans ?_ (ConstExt.ncard_places₂ hX v)
      rw [← Nat.card_coe_set_eq]
      have hinj : Function.Injective (fun w : {w : HeightOneSpectrum (chart₂ K F') |
          w.asIdeal.comap (ConstExt.chartMap₂ hX) = v.asIdeal} =>
          (⟨Sum.inr w.1, congrArg Sum.inr (u₂ w.1 v w.2).symm⟩ :
            {w // Sum.map π₁ π₂ w = Sum.inr v})) := fun a b h =>
        Subtype.ext (Sum.inr_injective (congrArg Subtype.val h))
      refine (Nat.card_congr (Equiv.ofBijective _ ⟨hinj, ?_⟩)).symm
      rintro ⟨w | w, hw⟩
      · cases hw
      · refine ⟨⟨w, ?_⟩, rfl⟩
        have := Sum.inr_injective hw
        change w.asIdeal.comap _ = v.asIdeal
        rw [← this]; exact h₂ w
  · rintro (w | w)
    · exact ConstExt.primeDeg_place₁ hX (h₁ w)
    · exact ConstExt.primeDeg_place₂ hX (h₂ w)

/-- **`N_r` counts the rational places of `F_r = K ⊗ F`**, `[K : k] = r`. -/
theorem card_rational_places
    (hX : algebraMap K[X] F' X = algebraMap F F' (algebraMap k[X] F X)) :
    Nat.card {w // placeDeg K (chart₁ K F') (chart₂ K F') w = 1} =
      pointCount (placeDeg k (chart₁ k F) (chart₂ k F)) (Module.finrank k K) := by
  rw [← pointCount_one, pointCount_constExt hX, mul_one]

end places

section schmidt

variable (k : Type*) [Field k] [Finite k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- `l(0)`, the degree over `k` of the field of constants of `F`. -/
noncomputable def constDeg : ℕ := Module.finrank k (L k F (0 : Divisor (chart₁ k F) (chart₂ k F)))

/-- The zeta data of a function field over a finite field. -/
theorem zetaData_functionField :
    ZetaData (Nat.card k) (period k (chart₁ k F) (chart₂ k F)) (constDeg k F)
      ((constDeg k F : ℤ) - genus k F) (classNumber k F (chart₁ k F) (chart₂ k F))
      (classSum k F (chart₁ k F) (chart₂ k F))
      (effCard (placeDeg k (chart₁ k F) (chart₂ k F))) :=
  zetaData _ (riemann k F) (nonempty_place₁ k F).some (finite_places k F)

theorem classNumber_pos' : 0 < classNumber k F (chart₁ k F) (chart₂ k F) := by
  haveI := finite_clDeg (finite_places k F) _ (riemann k F) (nonempty_place₁ k F).some 0
  exact classNumber_pos (k := k) fun x hx => deg_pdiv k F hx

theorem period_dvd_placeDeg {k F : Type*} [Field k] [Field F] [Algebra k F] {R₁ R₂ : Type*}
    [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F] [Algebra k R₁]
    [IsScalarTower k R₁ F] [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F]
    [IsFractionRing R₂ F] [Algebra k R₂] [IsScalarTower k R₂ F]
    [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
    [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)] (p : Place R₁ R₂) :
    period k R₁ R₂ ∣ placeDeg k R₁ R₂ p := by
  refine Int.natCast_dvd_natCast.1 ((period_dvd_iff k _).2 ?_)
  rcases p with v | v
  · exact ⟨_, deg_single₁ v⟩
  · exact ⟨_, deg_single₂ v⟩

/-- **F. K. Schmidt's theorem**: if the finite field `k` is algebraically closed in `F`, some
divisor of `F` has degree one. -/
theorem period_eq_one (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) :
    period k (chart₁ k F) (chart₂ k F) = 1 := by
  have H := zetaData_functionField k F
  set δ := period k (chart₁ k F) (chart₂ k F) with hδdef
  obtain ⟨K, _, _, _, hr⟩ := exists_extension k H.hδ
  haveI : Finite K := Module.finite_of_finite k
  letI : Algebra F (K ⊗[k] F) := Algebra.TensorProduct.rightAlgebra
  letI : Field (K ⊗[k] F) := (ConstExt.isField_tensor K hk).toField
  obtain ⟨i1, i2, i3, i4, i5, i6, i7, hX, -, -⟩ := ConstExt.exists_functionField k F K (K ⊗[k] F)
  have H' := zetaData_functionField K (K ⊗[k] F)
  have hq : Nat.card K = Nat.card k ^ δ := by
    rw [Module.natCard_eq_pow_finrank (K := k) (V := K), hr]
  rw [hq] at H'
  refine schmidt (placeDeg_pos k) (finite_places k F) (placeDeg_pos K)
    (finite_places K (K ⊗[k] F)) H.hq H.hδ H'.hδ (period_dvd_placeDeg (F := F))
    (fun s => by rw [pointCount_constExt hX, hr]) H.denom_mul_eq H'.denom_mul_eq ?_ ?_
  · intro h0
    have h1 := H.eval_one_numer
    rw [h0, mul_zero, eq_comm, mul_eq_zero] at h1
    have h2 : (1 : ℤ) < (Nat.card k : ℤ) ^ δ := one_lt_pow₀ (by exact_mod_cast H.hq) H.hδ.ne'
    have h3 := classNumber_pos' k F
    rcases h1 with h1 | h1 <;> omega
  · intro n hn
    have h1 := H.coeff_numer n
    have d1 : ¬(δ : ℤ) ∣ n := by exact_mod_cast hn
    rw [ZetaData.T, H.zero_of_not_dvd _ d1, H.zero_of_not_dvd _ (by rwa [dvd_sub_self_right]),
      H.zero_of_not_dvd _ fun h => d1 (by simpa using dvd_add h (Dvd.intro_left 2 rfl : (δ : ℤ) ∣ 2 * δ))] at h1
    simp only [Nat.cast_zero, mul_zero, sub_zero, add_zero] at h1
    exact_mod_cast (mul_eq_zero.1 h1).resolve_left H.qe_ne

end schmidt

end RiemannRoch
