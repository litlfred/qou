import QOU.MathlibExt.BringGenus.Genus
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.FieldTheory.SplittingField.Construction

/-!
# A coordinate on Bring's curve, and its existence, over every field in which `2 ≠ 0`

The `zᵢ` are the roots of `T⁵ + e₄ T - e₅`. After scaling by `e₄ / e₅` they are the roots of
`T⁵ + y T - y` with `y = e₄⁵ / e₅⁴`.

* `IsBring.exists_functionField`: `y` is transcendental and `F` is finite and separable over `k(y)`.
* `exists_isBring`: conversely the splitting field of `T⁵ + y T - y` over `k(y)` is the function
  field of Bring's curve, so there is one over every `k`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial

universe u

namespace RiemannRoch

section
variable {F : Type*} [CommRing F] [IsDomain F]

/-- The fourth elementary symmetric function. -/
def bringE4 (z : Fin 5 → F) : F :=
  z 0 * z 1 * z 2 * z 3 + z 0 * z 1 * z 2 * z 4 + z 0 * z 1 * z 3 * z 4 + z 0 * z 2 * z 3 * z 4 +
    z 1 * z 2 * z 3 * z 4

/-- The fifth elementary symmetric function. -/
def bringE5 (z : Fin 5 → F) : F := z 0 * z 1 * z 2 * z 3 * z 4

theorem BringEq.root {z : Fin 5 → F} (h : BringEq z) (i : Fin 5) :
    z i ^ 5 + bringE4 z * z i - bringE5 z = 0 := by
  have h1 := h.e1
  have h2 := h.e2
  have h3 := h.e3
  simp only [Fin.sum_univ_five] at h1
  unfold bringE2 at h2
  unfold bringE3 at h3
  unfold bringE4 bringE5
  have key : ∀ T : F, (T - z 0) * (T - z 1) * (T - z 2) * (T - z 3) * (T - z 4) =
      T ^ 5 + (z 0 * z 1 * z 2 * z 3 + z 0 * z 1 * z 2 * z 4 + z 0 * z 1 * z 3 * z 4 +
        z 0 * z 2 * z 3 * z 4 + z 1 * z 2 * z 3 * z 4) * T - z 0 * z 1 * z 2 * z 3 * z 4 := by
    intro T
    linear_combination (-T ^ 4) * h1 + T ^ 3 * h2 - T ^ 2 * h3
  rw [← key]
  fin_cases i <;> simp

/-- A simple root is separable. -/
theorem isSeparable_of_simple_root {K₀ : Type*} [Field K₀] [Algebra K₀ F] {p : K₀[X]} {r : F}
    (hp : aeval r p = 0) (hd : aeval r (derivative p) ≠ 0) : IsSeparable K₀ r := by
  have hp0 : p ≠ 0 := by rintro rfl; simp at hd
  have hint : IsIntegral K₀ r := (show IsAlgebraic K₀ r from ⟨p, hp0, hp⟩).isIntegral
  obtain ⟨g, hg⟩ := minpoly.dvd K₀ r hp
  refine (separable_iff_derivative_ne_zero (minpoly.irreducible hint)).2 fun h0 => hd ?_
  rw [hg, derivative_mul, h0, zero_mul, zero_add, map_mul, minpoly.aeval, zero_mul]

theorem finite_separable_of_adjoin {F : Type*} [Field F] {K₀ : Type*} [Field K₀] [Algebra K₀ F]
    {ι : Type*} [Finite ι] {r : ι → F} (htop : IntermediateField.adjoin K₀ (Set.range r) = ⊤)
    (hsep : ∀ i, IsSeparable K₀ (r i)) :
    FiniteDimensional K₀ F ∧ Algebra.IsSeparable K₀ F := by
  constructor
  · have := IntermediateField.finiteDimensional_adjoin (K := K₀) (S := Set.range r)
      (by rintro _ ⟨i, rfl⟩; exact (hsep i).isIntegral)
    rw [htop] at this
    exact (IntermediateField.topEquiv (F := K₀) (E := F)).toLinearEquiv.finiteDimensional
  · have : Algebra.IsSeparable K₀ (IntermediateField.adjoin K₀ (Set.range r)) :=
      (IntermediateField.isSeparable_adjoin_iff_isSeparable (F := K₀) (E := F)).2
        (by rintro _ ⟨i, rfl⟩; exact hsep i)
    rw [htop] at this
    exact Algebra.IsSeparable.of_algHom K₀ _
      (IntermediateField.topEquiv (F := K₀) (E := F)).symm.toAlgHom

theorem quintic_coeffs {y a b c d e : F} (h : (X ^ 5 + C y * X - C y : F[X]) =
    X ^ 5 - C a * X ^ 4 + C b * X ^ 3 - C c * X ^ 2 + C d * X - C e) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = y ∧ e = y := by
  have c := fun n => congrArg (fun p => coeff p n) h
  have c0 := c 0
  have c1 := c 1
  have c2 := c 2
  have c3 := c 3
  have c4 := c 4
  simp [coeff_X, coeff_C, coeff_X_pow, coeff_C_mul] at c0 c1 c2 c3 c4
  exact ⟨c4, c3.symm, c2, c1.symm, c0.symm⟩

end

section coordinate

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] {z : Fin 5 → F}

/-- The coordinate `e₄⁵ / e₅⁴`. -/
def bringY (z : Fin 5 → F) : F := bringE4 z ^ 5 / bringE5 z ^ 4

theorem isAlgebraic_root (y r : F) (hy : IsAlgebraic k y) (hr : r ^ 5 + y * r - y = 0) :
    IsAlgebraic k r := by
  haveI := IntermediateField.isAlgebraic_adjoin_simple hy.isIntegral
  have hyS : y ∈ IntermediateField.adjoin k {y} := IntermediateField.mem_adjoin_simple_self k y
  let y' : IntermediateField.adjoin k {y} := ⟨y, hyS⟩
  have : IsAlgebraic (IntermediateField.adjoin k {y}) r := by
    refine ⟨X ^ 5 + C y' * X - C y', ?_, ?_⟩
    · intro h0
      have := congrArg (fun p => coeff p 5) h0
      simp at this
    · simp only [map_add, map_sub, map_mul, map_pow, aeval_X, aeval_C]
      exact hr
  exact this.restrictScalars k

/-- All ratios are algebraic if one of them generates a constant solution. -/
theorem IsBring.false_of_algebraic (h : IsBring k z) {l : F} (hl : l ≠ 0)
    (H : ∀ i, IsAlgebraic k (z i / l)) : False := by
  obtain ⟨i, j, hij⟩ := h.trans
  apply hij
  rw [← div_div_div_cancel_right₀ hl, div_eq_mul_inv]
  exact (H i).mul (H j).inv

theorem IsBring.e4_ne_zero (h : IsBring k z) : bringE4 z ≠ 0 := fun h4 => by
  obtain ⟨i, j, hij⟩ := h.trans
  have hj : z j ≠ 0 := fun h0 => hij (by rw [h0, div_zero]; exact isAlgebraic_zero)
  refine hij (IsAlgebraic.of_pow (n := 5) (by norm_num) ?_)
  have hi5 := h.eqs.root i
  have hj5 := h.eqs.root j
  rw [h4, zero_mul, add_zero, sub_eq_zero] at hi5 hj5
  rw [div_pow, hi5, ← hj5, div_self (pow_ne_zero _ hj)]
  exact isAlgebraic_one

theorem IsBring.e5_ne_zero (h : IsBring k z) : bringE5 z ≠ 0 := fun h5 => by
  obtain ⟨i, j, hij⟩ := h.trans
  have hj : z j ≠ 0 := fun h0 => hij (by rw [h0, div_zero]; exact isAlgebraic_zero)
  by_cases hi : z i = 0
  · exact hij (by rw [hi, zero_div]; exact isAlgebraic_zero)
  refine hij (IsAlgebraic.of_pow (n := 4) (by norm_num) ?_)
  have hi5 := h.eqs.root i
  have hj5 := h.eqs.root j
  rw [h5, sub_zero] at hi5 hj5
  have hi4 : z i ^ 4 = -bringE4 z := mul_right_cancel₀ hi (by linear_combination hi5)
  have hj4 : z j ^ 4 = -bringE4 z := mul_right_cancel₀ hj (by linear_combination hj5)
  rw [div_pow, hi4, ← hj4, div_self (pow_ne_zero _ hj)]
  exact isAlgebraic_one

theorem IsBring.scaled_root (h : IsBring k z) (i : Fin 5) :
    (z i / (bringE5 z / bringE4 z)) ^ 5 + bringY z * (z i / (bringE5 z / bringE4 z)) - bringY z
      = 0 := by
  have h4 := h.e4_ne_zero
  have h5 := h.e5_ne_zero
  have := h.eqs.root i
  unfold bringY
  simp only [div_eq_mul_inv, mul_inv, inv_inv]
  linear_combination (bringE4 z ^ 5 * (bringE5 z)⁻¹ ^ 5) * this
    + bringE4 z ^ 5 * (bringE5 z)⁻¹ ^ 4 * mul_inv_cancel₀ h5

theorem IsBring.transcendental_y (h : IsBring k z) : Transcendental k (bringY z) := fun hy =>
  h.false_of_algebraic (div_ne_zero h.e5_ne_zero h.e4_ne_zero) fun i =>
    isAlgebraic_root _ _ hy (h.scaled_root i)

/-- `T⁵ + y T - y` has simple roots when `y` is transcendental and `2 ≠ 0`. -/
theorem simple_root (h2 : (2 : k) ≠ 0) {y r : F} (hy : Transcendental k y)
    (hr : r ^ 5 + y * r - y = 0) : 5 * r ^ 4 + y ≠ 0 := fun hd => by
  have h2F : (2 : F) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap k F)).2 h2; rwa [map_ofNat] at this
  have hy0 : y ≠ 0 := fun h0 => hy (h0 ▸ isAlgebraic_zero)
  have h4 : r = 5 / 4 := by
    have h4F : (4 : F) ≠ 0 := by
      rw [show (4 : F) = 2 * 2 by norm_num]; exact mul_ne_zero h2F h2F
    rw [eq_div_iff h4F]
    exact mul_left_cancel₀ hy0 (by linear_combination 5 * hr - r * hd)
  apply hy
  have : y = algebraMap k F (-(5 * (5 / 4) ^ 4)) := by
    rw [map_neg, map_mul, map_pow, map_div₀, map_ofNat, map_ofNat, ← h4]
    linear_combination hd
  rw [this]; exact isAlgebraic_algebraMap _

/-- **`F` is finite and separable over `k(y)`**, `y = e₄⁵ / e₅⁴`. -/
theorem IsBring.exists_functionField (h : IsBring k z) (h2 : (2 : k) ≠ 0) :
    ∃ (_ : Algebra k[X] F) (_ : Algebra (RatFunc k) F) (_ : IsScalarTower k[X] (RatFunc k) F)
      (_ : IsScalarTower k k[X] F) (_ : IsScalarTower k (RatFunc k) F)
      (_ : FiniteDimensional (RatFunc k) F) (_ : Algebra.IsSeparable (RatFunc k) F),
      algebraMap k[X] F X = bringY z := by
  obtain ⟨_, _, _, _, _, hX⟩ := exists_coordinate h.transcendental_y
  have hXy : algebraMap (RatFunc k) F RatFunc.X = bringY z := by
    rw [← hX, IsScalarTower.algebraMap_apply k[X] (RatFunc k) F, RatFunc.algebraMap_X]
  let l := bringE5 z / bringE4 z
  have hl : l ≠ 0 := div_ne_zero h.e5_ne_zero h.e4_ne_zero
  have hsep : ∀ i, IsSeparable (RatFunc k) (z i / l) := fun i => by
    refine isSeparable_of_simple_root
      (p := X ^ 5 + C (RatFunc.X : RatFunc k) * X - C (RatFunc.X : RatFunc k)) ?_ ?_
    · simp only [map_add, map_sub, map_mul, map_pow, aeval_X, aeval_C, hXy]
      exact h.scaled_root i
    · have := simple_root h2 h.transcendental_y (h.scaled_root i)
      simp only [derivative_sub, derivative_X_pow, derivative_C_mul, derivative_X,
        derivative_C, sub_zero, map_add, map_mul, map_pow, aeval_X, aeval_C, hXy, map_natCast,
        mul_one]
      norm_num
      exact this
  have htop : IntermediateField.adjoin (RatFunc k) (Set.range fun i => z i / l) = ⊤ := by
    rw [eq_top_iff]
    rintro f -
    have hf : f ∈ IntermediateField.adjoin k
        (Set.range fun p : Fin 5 × Fin 5 => z p.1 / z p.2) := h.gen ▸ IntermediateField.mem_top
    induction hf using IntermediateField.adjoin_induction with
    | mem x hx =>
      obtain ⟨⟨i, j⟩, rfl⟩ := hx
      change z i / z j ∈ _
      rw [← div_div_div_cancel_right₀ hl]
      exact div_mem (IntermediateField.subset_adjoin _ _ ⟨i, rfl⟩)
        (IntermediateField.subset_adjoin _ _ ⟨j, rfl⟩)
    | algebraMap c =>
      rw [IsScalarTower.algebraMap_apply k (RatFunc k) F]
      exact IntermediateField.algebraMap_mem _ _
    | add x y _ _ hx hy => exact add_mem hx hy
    | inv x _ hx => exact inv_mem hx
    | mul x y _ _ hx hy => exact mul_mem hx hy
  obtain ⟨hfin, hs⟩ := finite_separable_of_adjoin htop hsep
  exact ⟨_, _, inferInstance, inferInstance, inferInstance, hfin, hs, hX⟩

end coordinate

/-! ### Existence -/

/-- Coefficients of `∏ (T - rᵢ) = T⁵ + y T - y`. -/
theorem bringEq_of_prod {F : Type*} [CommRing F] [IsDomain F] {y : F} {r : Fin 5 → F}
    (h : (X ^ 5 + C y * X - C y : F[X]) = ∏ i, (X - C (r i))) :
    BringEq r ∧ bringE4 r = y ∧ bringE5 r = y := by
  have e : ∏ i, (X - C (r i)) = X ^ 5 - C (∑ i, r i) * X ^ 4 + C (bringE2 r) * X ^ 3 -
      C (bringE3 r) * X ^ 2 + C (bringE4 r) * X - C (bringE5 r) := by
    simp only [Fin.prod_univ_five, Fin.sum_univ_five, bringE2, bringE3, bringE4, bringE5, map_add,
      map_mul]
    ring
  rw [e] at h
  obtain ⟨h1, h2, h3, h4, h5⟩ := quintic_coeffs h
  exact ⟨⟨h1, h2, h3⟩, h4, h5⟩

/-- If `T⁵ + y T - y` splits in `F = k(y)(roots)`, `y` transcendental, then `F` is the function
field of Bring's curve. -/
theorem isBring_of_roots {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F]
    [Algebra (RatFunc k) F] [IsScalarTower k (RatFunc k) F] {r : Fin 5 → F}
    (h : (X ^ 5 + C (algebraMap (RatFunc k) F RatFunc.X) * X - C (algebraMap (RatFunc k) F RatFunc.X)
      : F[X]) = ∏ i, (X - C (r i)))
    (hgen : Algebra.adjoin (RatFunc k) (Set.range r) = ⊤) : IsBring k r := by
  obtain ⟨heq, h4, h5⟩ := bringEq_of_prod h
  set y := algebraMap (RatFunc k) F RatFunc.X with hy
  have hy0 : y ≠ 0 := (_root_.map_ne_zero _).2 RatFunc.X_ne_zero
  have hr0 : r 0 ≠ 0 := fun h0 => hy0 (by rw [← h5]; simp [bringE5, h0])
  have hE4 : bringE4 (fun i => r i / r 0) = y / r 0 ^ 4 := by
    rw [← h4]; unfold bringE4; simp only [div_eq_mul_inv]; ring
  have hE5 : bringE5 (fun i => r i / r 0) = y / r 0 ^ 5 := by
    nth_rewrite 1 [← h5]; unfold bringE5; simp only [div_eq_mul_inv]; ring
  have hgen' : IntermediateField.adjoin k (Set.range fun p : Fin 5 × Fin 5 => r p.1 / r p.2)
      = ⊤ := by
    set S := IntermediateField.adjoin k (Set.range fun p : Fin 5 × Fin 5 => r p.1 / r p.2)
    have hρ : ∀ i, r i / r 0 ∈ S := fun i => IntermediateField.subset_adjoin k _ ⟨(i, 0), rfl⟩
    have m4 : bringE4 (fun i => r i / r 0) ∈ S := by
      unfold bringE4
      exact add_mem (add_mem (add_mem (add_mem
        (mul_mem (mul_mem (mul_mem (hρ _) (hρ _)) (hρ _)) (hρ _))
        (mul_mem (mul_mem (mul_mem (hρ _) (hρ _)) (hρ _)) (hρ _)))
        (mul_mem (mul_mem (mul_mem (hρ _) (hρ _)) (hρ _)) (hρ _)))
        (mul_mem (mul_mem (mul_mem (hρ _) (hρ _)) (hρ _)) (hρ _)))
        (mul_mem (mul_mem (mul_mem (hρ _) (hρ _)) (hρ _)) (hρ _))
    have m5 : bringE5 (fun i => r i / r 0) ∈ S := by
      unfold bringE5
      exact mul_mem (mul_mem (mul_mem (mul_mem (hρ _) (hρ _)) (hρ _)) (hρ _)) (hρ _)
    have m0 : r 0 ∈ S := by
      have : r 0 = bringE4 (fun i => r i / r 0) / bringE5 (fun i => r i / r 0) := by
        rw [hE4, hE5, div_div_div_cancel_left' _ _ hy0, pow_succ, mul_div_cancel_left₀ _
          (pow_ne_zero 4 hr0)]
      rw [this]; exact div_mem m4 m5
    have mr : ∀ i, r i ∈ S := fun i => by
      rw [← div_mul_cancel₀ (r i) hr0]; exact mul_mem (hρ i) m0
    have my : y ∈ S := by
      have : y = bringE4 (fun i => r i / r 0) * r 0 ^ 4 := by
        rw [hE4, div_mul_cancel₀ _ (pow_ne_zero 4 hr0)]
      rw [this]; exact mul_mem m4 (pow_mem m0 4)
    have mp : ∀ p : k[X], algebraMap (RatFunc k) F (algebraMap k[X] (RatFunc k) p) ∈ S := fun p => by
      induction p using Polynomial.induction_on' with
      | add p q hp hq => rw [map_add, map_add]; exact add_mem hp hq
      | monomial n a =>
        rw [← C_mul_X_pow_eq_monomial, map_mul, map_mul, map_pow, map_pow, RatFunc.algebraMap_X,
          RatFunc.algebraMap_C, ← RatFunc.algebraMap_eq_C, ← IsScalarTower.algebraMap_apply]
        exact mul_mem (IntermediateField.algebraMap_mem _ _) (pow_mem my n)
    rw [eq_top_iff]
    rintro f -
    have hf : f ∈ Algebra.adjoin (RatFunc k) (Set.range r) := hgen ▸ Algebra.mem_top
    induction hf using Algebra.adjoin_induction with
    | mem x hx => obtain ⟨i, rfl⟩ := hx; exact mr i
    | algebraMap c =>
      rw [← RatFunc.num_div_denom c, map_div₀]; exact div_mem (mp _) (mp _)
    | add x y _ _ hx hy => exact add_mem hx hy
    | mul x y _ _ hx hy => exact mul_mem hx hy
  refine ⟨heq, hgen', ?_⟩
  by_contra hcon
  have halg : IsAlgebraic k y := isAlgebraic_of_adjoin hgen' (by
    rintro _ ⟨⟨i, j⟩, rfl⟩
    by_contra hc
    exact hcon ⟨i, j, hc⟩) y
  exact RatFunc.transcendental_X
    ((isAlgebraic_algebraMap_iff (algebraMap (RatFunc k) F).injective).1 halg)

theorem exists_ofFn {α : Type*} : ∀ (n : ℕ) (l : List α), l.length = n →
    ∃ r : Fin n → α, l = List.ofFn r := by
  rintro _ l rfl
  exact ⟨l.get, (List.ofFn_get l).symm⟩

/-- **Bring's curve has a function field over every `k`.** -/
theorem exists_isBring (k : Type u) [Field k] :
    ∃ (F : Type u) (_ : Field F) (_ : Algebra k F) (z : Fin 5 → F), IsBring k z := by
  let P : (RatFunc k)[X] := X ^ 5 + C (RatFunc.X : RatFunc k) * X - C (RatFunc.X : RatFunc k)
  have hP : P.natDegree = 5 := by simp only [P]; compute_degree!
  have hPm : P.Monic := by simp only [P]; monicity!
  have hsp := SplittingField.splits P
  obtain ⟨l, hl⟩ := Quot.exists_rep (P.map (algebraMap (RatFunc k) P.SplittingField)).roots
  have hl5 : l.length = 5 := by
    have h1 := splits_iff_card_roots.1 ((splits_id_iff_splits _).2 hsp)
    rw [← hl, natDegree_map, hP] at h1
    exact h1
  obtain ⟨r, rfl⟩ := exists_ofFn 5 l hl5
  have hprod : P.map (algebraMap (RatFunc k) P.SplittingField) = ∏ i, (X - C (r i)) := by
    rw [eq_prod_roots_of_monic_of_splits_id (hPm.map _) ((splits_id_iff_splits _).2 hsp), ← hl]
    change (Multiset.map (fun a => X - C a) (List.ofFn r : Multiset P.SplittingField)).prod = _
    rw [Multiset.map_coe, Multiset.prod_coe, List.map_ofFn, List.prod_ofFn]
    rfl
  refine ⟨P.SplittingField, inferInstance, inferInstance, r, isBring_of_roots ?_ ?_⟩
  · rw [← hprod]; simp [P]
  · rw [eq_top_iff, ← SplittingField.adjoin_rootSet P]
    refine Algebra.adjoin_mono fun x hx => ?_
    rw [mem_rootSet'] at hx
    have h0 : (∏ i, (X - C (r i))).eval x = 0 := by
      rw [← hprod, eval_map_algebraMap]; exact hx.2
    rw [eval_prod, Finset.prod_eq_zero_iff] at h0
    obtain ⟨i, -, hi⟩ := h0
    exact ⟨i, by simpa [sub_eq_zero, eq_comm] using hi⟩

end RiemannRoch
