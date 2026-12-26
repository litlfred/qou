import QOU.MathlibExt.CurveZeta.Constants
import Mathlib.FieldTheory.RatFunc.AsPolynomial
import Mathlib.FieldTheory.IsAlgClosed.Basic

/-!
# The zeta function of a function field over a finite field

`k` is a finite field with `q` elements, `F` a finite separable extension of `k(x)`,
`g = dim_k H¹(0)`, `e = l(0)` the degree over `k` of the field of constants, `h` the class number.
Nothing else is assumed; when `k` is algebraically closed in `F`, `e = 1` and `g` is the genus.

* `finite_effective` (Z2), `card_effective_class`: effective divisors of a degree, and of a class.
* the Euler product `hasProd_curveZeta` is in `QOU.Transcendental.CurveZeta.EulerProduct`.
* `curveZeta_rational`: `(1 - X ^ e) (1 - q ^ e X ^ e) Z = L`, with `L ∈ ℤ[X]` of degree `2 g`,
  `L(0) = 1`, leading coefficient `q ^ g`, `L(1) = h`.
* `lPoly_functionalEquation`, `zetaValue_functionalEquation`: the functional equation.
* `exists_recipRoots`, `exists_recipRoots_of_closed`: `N_r = q ^ r + 1 - ∑ α_i ^ r` and
  `α ↦ q / α`.
* `card_rational_places_eq`: the same with `N_r` the number of rational places over `F_{q ^ r}`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

variable (k : Type*) [Field k] [Finite k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- The zeta function: `∑ #{effective divisors of degree n} X ^ n`. -/
noncomputable def curveZeta : PowerSeries ℤ := zetaSeries (placeDeg k (chart₁ k F) (chart₂ k F))

/-- The numerator of the zeta function. -/
noncomputable def lPoly : ℤ[X] :=
  zetaNumer (Nat.card k) (constDeg k F) ((constDeg k F : ℤ) - genus k F)
    (effCard (placeDeg k (chart₁ k F) (chart₂ k F)))

/-- `N_r = ∑_{deg P ∣ r} deg P`. -/
noncomputable def placeCount (r : ℕ) : ℕ := pointCount (placeDeg k (chart₁ k F) (chart₂ k F)) r

theorem coeff_curveZeta (n : ℕ) : PowerSeries.coeff n (curveZeta k F) =
    Nat.card {D : Divisor (chart₁ k F) (chart₂ k F) // 0 ≤ D ∧ deg k D = n} := by
  rw [curveZeta, zetaSeries, PowerSeries.coeff_mk, effCard, Nat.card_congr (effDegEquiv k n)]

/-- **Effective divisors in a class**: there are `(q ^ l(D) - 1) / (q ^ l(0) - 1)` of them. -/
theorem card_effective_class (D : Divisor (chart₁ k F) (chart₂ k F)) :
    Nat.card {E : Divisor (chart₁ k F) (chart₂ k F) // 0 ≤ E ∧ cl F E = cl F D} =
      (Nat.card k ^ Module.finrank k (L k F D) - 1) / (Nat.card k ^ constDeg k F - 1) := by
  have H := zetaData_functionField k F
  obtain ⟨_, _, _⟩ := riemann k F D
  haveI := finiteDimensional_L_zero k F
  have h1 := effInClass_mul (k := k) (F := F) (fun x hx => deg_pdiv k F hx) D
  have h2 : 1 < Nat.card k ^ constDeg k F := one_lt_pow₀ H.hq H.he.ne'
  have h3 : 0 < Nat.card k ^ constDeg k F - 1 := by omega
  exact (Nat.div_eq_of_eq_mul_left h3 h1.symm).symm

theorem zetaData' : ZetaData (Nat.card k) (constDeg k F) (constDeg k F)
      ((constDeg k F : ℤ) - genus k F) (classNumber k F (chart₁ k F) (chart₂ k F))
      (classSum k F (chart₁ k F) (chart₂ k F))
      (effCard (placeDeg k (chart₁ k F) (chart₂ k F))) := by
  have H := zetaData_functionField k F
  rwa [period_eq_constDeg k F] at H

theorem genus_eq_sub : (genus k F : ℤ) = constDeg k F - ((constDeg k F : ℤ) - genus k F) := by ring

/-- **Rationality of the zeta function**: `(1 - X ^ e) (1 - q ^ e X ^ e) Z = L`. -/
theorem curveZeta_rational :
    (((1 - X ^ constDeg k F) * (1 - C ((Nat.card k : ℤ) ^ constDeg k F) * X ^ constDeg k F) :
      ℤ[X]) : PowerSeries ℤ) * curveZeta k F = (lPoly k F : PowerSeries ℤ) :=
  (zetaData' k F).denom_mul_eq

/-- **`deg L = 2 g`.** -/
theorem natDegree_lPoly : (lPoly k F).natDegree = 2 * genus k F :=
  (zetaData' k F).natDegree_numer (genus_eq_sub k F)

theorem coeff_zero_lPoly : (lPoly k F).coeff 0 = 1 := (zetaData' k F).coeff_numer_zero

theorem leadingCoeff_lPoly : (lPoly k F).leadingCoeff = (Nat.card k : ℤ) ^ genus k F := by
  rw [leadingCoeff, natDegree_lPoly]
  exact (zetaData' k F).coeff_numer_top (genus_eq_sub k F)

/-- **The class number formula** `L(1) = h`. -/
theorem eval_one_lPoly : (lPoly k F).eval 1 = classNumber k F (chart₁ k F) (chart₂ k F) := by
  have H := zetaData' k F
  refine mul_left_cancel₀ ?_ H.eval_one_numer
  have : (1 : ℤ) < (Nat.card k : ℤ) ^ constDeg k F :=
    one_lt_pow₀ (by exact_mod_cast H.hq) H.he.ne'
  omega

/-- **The functional equation, on coefficients**: `q ^ n a_{2g - n} = q ^ g a_n`. -/
theorem coeff_lPoly_symm {n : ℕ} (hn : n ≤ 2 * genus k F) :
    (Nat.card k : ℤ) ^ n * (lPoly k F).coeff (2 * genus k F - n) =
      (Nat.card k : ℤ) ^ genus k F * (lPoly k F).coeff n :=
  (zetaData' k F).coeff_numer_dual (genus_eq_sub k F) hn

section functional

variable {E : Type*} [Field E]

/-- **The functional equation of `L`**: `L(t) = q ^ g t ^ (2 g) L(1 / (q t))`. -/
theorem lPoly_functionalEquation (hq : (Nat.card k : E) ≠ 0) {t : E} (ht : t ≠ 0) :
    aeval t (lPoly k F) = (Nat.card k : E) ^ genus k F * t ^ (2 * genus k F) *
      aeval ((Nat.card k * t)⁻¹) (lPoly k F) := by
  rw [aeval_eq_sum_range, aeval_eq_sum_range, natDegree_lPoly, Finset.mul_sum,
    ← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn' : n ≤ 2 * genus k F := by have := Finset.mem_range.1 hn; omega
  have h1 := congrArg (Int.cast (R := E)) (coeff_lPoly_symm k F hn')
  push_cast at h1
  have e : 2 * genus k F + 1 - 1 - n = 2 * genus k F - n := by omega
  have h2 : t ^ (2 * genus k F) = t ^ (2 * genus k F - n) * t ^ n := by
    rw [← pow_add]; congr 1; omega
  rw [e, zsmul_eq_mul, zsmul_eq_mul, inv_pow, mul_pow, h2]
  have h3 := pow_ne_zero n hq
  have h4 := pow_ne_zero n ht
  simp only [mul_inv]
  linear_combination ((Nat.card k : E) ^ n)⁻¹ * t ^ (2 * genus k F - n) * h1
    - ((lPoly k F).coeff (2 * genus k F - n) : E) * t ^ (2 * genus k F - n) * mul_inv_cancel₀ h3
    - (Nat.card k : E) ^ genus k F * t ^ (2 * genus k F - n) * ((lPoly k F).coeff n : E)
      * ((Nat.card k : E) ^ n)⁻¹ * mul_inv_cancel₀ h4

variable (E) in
/-- The value of the zeta function at `t`, as a rational function. -/
noncomputable def zetaValue (t : E) : E := aeval t (lPoly k F) /
  ((1 - t ^ constDeg k F) * (1 - (Nat.card k : E) ^ constDeg k F * t ^ constDeg k F))

/-- **The functional equation of `Z`**: `Z(1 / (q t)) = q ^ (e - g) t ^ (2 (e - g)) Z(t)`; for
`e = 1` this is `q ^ (1 - g) t ^ (2 - 2 g) Z(t)`. With `E = ℚ(t)` it is an identity of rational
functions. -/
theorem zetaValue_functionalEquation (hq : (Nat.card k : E) ≠ 0) {t : E} (ht : t ≠ 0) :
    zetaValue k F E ((Nat.card k * t)⁻¹) =
      (Nat.card k : E) ^ ((constDeg k F : ℤ) - genus k F) *
        t ^ (2 * ((constDeg k F : ℤ) - genus k F)) * zetaValue k F E t := by
  set q : E := (Nat.card k : E)
  set e := constDeg k F
  set g := genus k F
  have h1 : aeval t (lPoly k F) = q ^ g * t ^ (2 * g) * aeval ((q * t)⁻¹) (lPoly k F) :=
    lPoly_functionalEquation k F hq ht
  have hd : (1 - ((q * t)⁻¹) ^ e) * (1 - q ^ e * ((q * t)⁻¹) ^ e) =
      ((1 - t ^ e) * (1 - q ^ e * t ^ e)) / (q ^ e * t ^ (2 * e)) := by
    have h3 := pow_ne_zero e hq
    have h4 := pow_ne_zero e ht
    rw [inv_pow, mul_pow, two_mul, pow_add]
    simp only [mul_inv, div_eq_mul_inv]
    linear_combination ((q ^ e)⁻¹ * (t ^ e)⁻¹ ^ 2 - (t ^ e) ^ 2 * (t ^ e)⁻¹ ^ 2
        + t ^ e * (t ^ e)⁻¹ ^ 2 - (t ^ e)⁻¹) * mul_inv_cancel₀ h3
      + ((q ^ e)⁻¹ * (t ^ e)⁻¹ - t ^ e * (t ^ e)⁻¹ + (t ^ e)⁻¹ - 1) * mul_inv_cancel₀ h4
  rw [zetaValue, zetaValue, h1, hd, zpow_sub₀ hq, mul_sub (2 : ℤ), zpow_sub₀ ht]
  have e1 : t ^ (2 * (e : ℤ)) = t ^ (2 * e) := by exact_mod_cast zpow_natCast t (2 * e)
  have e2 : t ^ (2 * (g : ℤ)) = t ^ (2 * g) := by exact_mod_cast zpow_natCast t (2 * g)
  rw [e1, e2, zpow_natCast, zpow_natCast, div_div_eq_mul_div]
  have h5 := pow_ne_zero g hq
  have h6 := pow_ne_zero (2 * g) ht
  rw [div_mul_div_comm, ← mul_div_assoc]
  congr 1
  rw [div_mul_eq_mul_div, eq_div_iff (mul_ne_zero h5 h6)]
  ring

end functional

section roots

theorem exists_perm_of_map_eq {ι β : Type*} [Fintype ι] [DecidableEq β] {f g : ι → β}
    (h : Finset.univ.val.map f = Finset.univ.val.map g) : ∃ σ : Equiv.Perm ι, f = g ∘ σ := by
  have hc : ∀ (f : ι → β) b, Fintype.card {i // f i = b} = (Finset.univ.val.map f).count b :=
    fun f b => by
      rw [Multiset.count_map, Fintype.card_subtype, Finset.card, Finset.filter_val]
      congr 1; exact Multiset.filter_congr fun _ _ => eq_comm
  have e : ∀ b, Nonempty ({i // f i = b} ≃ {i // g i = b}) := fun b =>
    Fintype.card_eq.1 (by rw [hc, hc, h])
  refine ⟨(Equiv.sigmaFiberEquiv f).symm.trans
    ((Equiv.sigmaCongrRight fun b => (e b).some).trans (Equiv.sigmaFiberEquiv g)), funext fun i => ?_⟩
  exact ((e (f i)).some ⟨i, rfl⟩).2.symm

variable (E : Type*) [Field E] [DecidableEq E]

/-- **Point counts and reciprocal roots.** Over a field `E` in which `L` splits (after reversal),
with `q ≠ 0` in `E`: `L = ∏ (1 - α_i X)`, `N_r = [e ∣ r] e (1 + q ^ r) - ∑ α_i ^ r` for `r > 0`,
and `α_i ↦ q / α_i` permutes the `α_i`. -/
theorem exists_recipRoots (hq : (Nat.card k : E) ≠ 0)
    (hs : Splits (RingHom.id E) ((lPoly k F).reverse.map (Int.castRingHom E))) :
    ∃ α : Fin (2 * genus k F) → E,
      (lPoly k F).map (Int.castRingHom E) = ∏ i, (1 - C (α i) * X) ∧
      (∀ r, 0 < r → (placeCount k F r : E) =
        (if constDeg k F ∣ r then (constDeg k F : E) * (1 + (Nat.card k : E) ^ r) else 0) -
          ∑ i, α i ^ r) ∧
      ∃ σ : Equiv.Perm (Fin (2 * genus k F)), ∀ i, α i * α (σ i) = Nat.card k := by
  have h0 := coeff_zero_lPoly k F
  set s := recipRoots E (lPoly k F) with hsdef
  have hcard : Multiset.card s = 2 * genus k F := by
    rw [hsdef, card_recipRoots h0 hs, natDegree_lPoly]
  obtain ⟨α, hα⟩ : ∃ α : Fin (2 * genus k F) → E, Finset.univ.val.map α = s := by
    have hl : s.toList.length = 2 * genus k F := by rw [Multiset.length_toList, hcard]
    refine ⟨fun i => s.toList.get (i.cast hl.symm), ?_⟩
    conv_rhs => rw [← Multiset.coe_toList s]
    rw [Fin.univ_val_map]
    congr 1
    refine List.ext_get (by simp [hl]) fun n h1 h2 => by simp
  have hsymm := recipRoots_symm hq h0 (natDegree_lPoly k F)
    (fun n hn => coeff_lPoly_symm k F hn) hs
  have hprod := map_eq_prod_recipRoots h0 hs
  have hne : ∀ i, α i ≠ 0 := fun i hi => by
    have h1 : (lPoly k F).map (Int.castRingHom E) = ∏ i, (1 - C (α i) * X) := by
      rw [hprod, ← hsdef, ← hα, Multiset.map_map]; rfl
    have h2 : ((lPoly k F).map (Int.castRingHom E)).natDegree = 2 * genus k F := by
      rw [natDegree_map_of_leadingCoeff_ne_zero, natDegree_lPoly]
      rw [leadingCoeff_lPoly]; simpa using pow_ne_zero _ hq
    rw [h1, ← Finset.mul_prod_erase _ _ (Finset.mem_univ i), hi, C_0, zero_mul, sub_zero,
      one_mul] at h2
    have h3 : (∏ j ∈ Finset.univ.erase i, (1 - C (α j) * X)).natDegree ≤
        ∑ j ∈ Finset.univ.erase i, 1 :=
      (natDegree_prod_le _ _).trans (Finset.sum_le_sum fun j _ => by
        refine (natDegree_sub_le _ _).trans (max_le (by simp) ((natDegree_C_mul_le _ _).trans natDegree_X_le)))
    rw [h2, Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ i), Finset.card_univ,
      Fintype.card_fin, smul_eq_mul, mul_one] at h3
    have := i.2
    omega
  refine ⟨α, ?_, fun r hr => ?_, ?_⟩
  · rw [hprod, ← hsdef, ← hα, Multiset.map_map]; rfl
  · have H := zetaData' k F
    have h1 := pointCount_eq_sum (K := E) H.hδ h0 hs H.denom_mul_eq
      (X_mul_derivative_zetaSeries (placeDeg_pos k) (finite_places k F)) hr
    rw [placeCount, h1, ← hsdef, ← hα, Multiset.map_map]; rfl
  · rw [← hsdef, ← hα, Multiset.map_map] at hsymm
    obtain ⟨σ, hσ⟩ := exists_perm_of_map_eq hsymm
    refine ⟨σ, fun i => ?_⟩
    have := congrFun hσ i
    simp only [Function.comp_apply] at this
    rw [← this, mul_div_cancel₀ _ (hne i)]

/-- **The standard form**, for `k` algebraically closed in `F` and `E` algebraically closed of
characteristic prime to `q`: `N_r = q ^ r + 1 - ∑ α_i ^ r`. -/
theorem exists_recipRoots_of_closed [IsAlgClosed E] (hq : (Nat.card k : E) ≠ 0)
    (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) :
    ∃ α : Fin (2 * genus k F) → E,
      (lPoly k F).map (Int.castRingHom E) = ∏ i, (1 - C (α i) * X) ∧
      (∀ r, 0 < r → (placeCount k F r : E) = (Nat.card k : E) ^ r + 1 - ∑ i, α i ^ r) ∧
      ∃ σ : Equiv.Perm (Fin (2 * genus k F)), ∀ i, α i * α (σ i) = Nat.card k := by
  obtain ⟨α, h1, h2, h3⟩ := exists_recipRoots k F E hq (IsAlgClosed.splits _)
  refine ⟨α, h1, fun r hr => ?_, h3⟩
  rw [h2 r hr, constDeg_eq_one k F hk, if_pos (one_dvd r)]
  push_cast; ring

end roots

/-- **Rationality in the standard form**, for `k` algebraically closed in `F`:
`(1 - X) (1 - q X) Z = L`. -/
theorem curveZeta_rational_of_closed
    (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) :
    (((1 - X) * (1 - C (Nat.card k : ℤ) * X) : ℤ[X]) : PowerSeries ℤ) * curveZeta k F =
      (lPoly k F : PowerSeries ℤ) := by
  have := curveZeta_rational k F
  rwa [constDeg_eq_one k F hk, pow_one, pow_one] at this

/-- **`N_r` is the number of rational places over `F_{q ^ r}`**: for `K / k` of degree `r` and
`F' = K ⊗ F`. -/
theorem placeCount_eq_card {K : Type*} [Field K] [Algebra k K] [FiniteDimensional k K]
    {F' : Type*} [Field F'] [Algebra k F'] [Algebra F F'] [Algebra K F']
    [IsScalarTower k F F'] [IsScalarTower k K F'] [Algebra.IsPushout k K F F']
    [Algebra K[X] F'] [Algebra (RatFunc K) F'] [IsScalarTower K[X] (RatFunc K) F']
    [IsScalarTower K K[X] F'] [IsScalarTower K (RatFunc K) F']
    [FiniteDimensional (RatFunc K) F'] [Algebra.IsSeparable (RatFunc K) F']
    (hX : algebraMap K[X] F' X = algebraMap F F' (algebraMap k[X] F X)) :
    placeCount k F (Module.finrank k K) =
      Nat.card {w // placeDeg K (chart₁ K F') (chart₂ K F') w = 1} :=
  (card_rational_places hX).symm

end RiemannRoch
