import QOU.MathlibExt.RiemannHurwitz.CanonicalEmbedding
import QOU.MathlibExt.RiemannHurwitz.PlaceOverPoint
import QOU.MathlibExt.RiemannHurwitz.QuarticOrbit

/-! # The points of the quartic `𝒞_t` are its places

For a function field `E = k(x, y)` of genus 3 with the equation of `𝒞_t`:
* `IsQuartic.embeds`: the homogeneous coordinates `(1, x, y)` separate points and tangents;
* `IsQuartic.exists_place`: every solution of the homogeneous quartic in `ℙ²(k)` is the value of
  `(1, x, y)` at some place. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

/-- The homogeneous coordinates `z` have the value `v` at `ν`. -/
def HasRatios (k : Type*) {E ι : Type*} [Field k] [Field E] [Algebra k E] (ν : E → ℤ) (z : ι → E)
    (v : ι → k) : Prop :=
  ∃ j, v j ≠ 0 ∧ z j ≠ 0 ∧ ∀ i, Near ν 1 (z i / z j - algebraMap k E (v i / v j))

namespace KleinFourQuartic

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E] {t : k}

/-- The case in which `x` is the coordinate. -/
theorem embeds_coordinate (hg : genus k E = 3) {y : E}
    (h : IsQuartic k t (algebraMap k[X] E X) y) :
    Embeds k ![1, algebraMap k[X] E X, y] := by
  obtain ⟨D, hRR, -, h3, hL, -⟩ := canonical hg h
  refine embeds_of_canonical D hRR (h3.trans hg.symm) hL (j₀ := 0) one_ne_zero ?_
  rw [eq_top_iff, ← h.gen, IntermediateField.adjoin_le_iff]
  rintro f (rfl | rfl)
  · exact IntermediateField.subset_adjoin k _ ⟨(1, 0), by simp⟩
  · exact IntermediateField.subset_adjoin k _ ⟨(2, 0), by simp⟩

theorem IsQuartic.embeds (hg : genus k E = 3) {x y : E} (h : IsQuartic k t x y) :
    Embeds k ![1, x, y] := by
  haveI : Fact (Transcendental k x) := ⟨h.trans⟩
  haveI := finiteDimensional_rebase (k := k) x
  haveI := isSeparable_rebase (k := k) x
  have hg' : genus k (Rebase k E x) = 3 := (genus_congr (Rebase.equiv (k := k) x)).symm.trans hg
  have h1 := embeds_coordinate hg' (isQuartic_rebase h)
  rw [Rebase.algebraMap_poly, aeval_X] at h1
  exact h1

/-- The minimal polynomial of `y`. -/
theorem minpoly_eq (hg : genus k E = 3) {y : E} (h : IsQuartic k t (algebraMap k[X] E X) y) :
    minpoly (RatFunc k) y = quarticPoly t RatFunc.X := by
  have hX : algebraMap (RatFunc k) E RatFunc.X = algebraMap k[X] E X := by
    rw [← RatFunc.algebraMap_X, ← IsScalarTower.algebraMap_apply]
  have hq : aeval y (quarticPoly t (RatFunc.X : RatFunc k)) = 0 := aeval_quarticPoly h.rel hX
  have hint : IsIntegral (RatFunc k) y := ⟨_, quarticPoly_monic _ _, hq⟩
  have htop := adjoin_y_eq_top h.gen hX
  obtain ⟨-, -, -, -, -, h4⟩ := canonical hg h
  refine (eq_of_monic_of_dvd_of_natDegree_le (minpoly.monic hint) (quarticPoly_monic _ _)
    (minpoly.dvd _ _ hq) ?_).symm
  rw [quarticPoly_natDegree, ← h4, ← IntermediateField.adjoin.finrank hint, htop,
    IntermediateField.finrank_top']

/-- The equation of `y` with coefficients in `k[x]`. -/
noncomputable def quarticXY (t : k) : k[X][X] :=
  X ^ 4 + C (C t * (X ^ 2 + 1)) * X ^ 2 + C (X ^ 4 + 1 + C t * X ^ 2)

theorem place_coordinate (hg : genus k E = 3) {y : E}
    (h : IsQuartic k t (algebraMap k[X] E X) y) {a b : k}
    (hab : a ^ 4 + b ^ 4 + 1 + t * (a ^ 2 * b ^ 2 + b ^ 2 + a ^ 2) = 0) :
    ∃ ν ∈ curvePoints k E, Near ν 1 (algebraMap k[X] E X - algebraMap k E a) ∧
      Near ν 1 (y - algebraMap k E b) := by
  have hc : algebraMap k[X] E (C t) = algebraMap k E t := by
    rw [← algebraMap_eq, ← IsScalarTower.algebraMap_apply]
  refine exists_place_over (q := quarticXY t) (by rw [quarticXY]; monicity!) ?_ ?_ ?_
  · simp only [quarticXY, eval₂_add, eval₂_mul, eval₂_pow, eval₂_X, eval₂_C, eval₂_one, map_add,
      map_mul, map_pow, map_one, hc]
    linear_combination h.rel
  · rw [minpoly_eq hg h, quarticPoly, quarticXY]
    simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_pow, Polynomial.map_one, map_X,
      map_C, map_add, map_mul, map_pow, map_one, RatFunc.algebraMap_X, RatFunc.algebraMap_C,
      RatFunc.algebraMap_eq_C]
  · simp only [quarticXY, eval₂_add, eval₂_mul, eval₂_pow, eval₂_X, eval₂_C, eval₂_one,
      coe_evalRingHom, eval_add, eval_mul, eval_pow, eval_X, eval_C, eval_one]
    linear_combination hab

/-- A place over a point of the affine curve. -/
theorem place_affine (hg : genus k E = 3) {x y : E} (h : IsQuartic k t x y) {a b : k}
    (hab : a ^ 4 + b ^ 4 + 1 + t * (a ^ 2 * b ^ 2 + b ^ 2 + a ^ 2) = 0) :
    ∃ ν ∈ curvePoints k E, Near ν 1 (x - algebraMap k E a) ∧ Near ν 1 (y - algebraMap k E b) := by
  haveI : Fact (Transcendental k x) := ⟨h.trans⟩
  haveI := finiteDimensional_rebase (k := k) x
  haveI := isSeparable_rebase (k := k) x
  have hg' : genus k (Rebase k E x) = 3 := (genus_congr (Rebase.equiv (k := k) x)).symm.trans hg
  have h1 := place_coordinate hg' (isQuartic_rebase h) hab
  rw [Rebase.algebraMap_poly, aeval_X] at h1
  exact h1

/-- The symmetry `(1 : x : y) ↦ (x : 1 : y)`. -/
theorem IsQuartic.inv {E : Type*} [Field E] [Algebra k E] {x y : E} (h : IsQuartic k t x y) :
    IsQuartic k t x⁻¹ (y / x) := by
  have hx : x ≠ 0 := fun h0 => h.trans (h0 ▸ isAlgebraic_zero)
  refine ⟨fun h' => h.trans (by simpa using h'.inv), ?_, ?_, h.ne₁, h.ne₂, h.ne₃⟩
  · rw [eq_top_iff, ← h.gen, IntermediateField.adjoin_le_iff]
    have h1 : x⁻¹ ∈ IntermediateField.adjoin k {x⁻¹, y / x} :=
      IntermediateField.subset_adjoin k _ (Set.mem_insert _ _)
    have h2 : y / x ∈ IntermediateField.adjoin k {x⁻¹, y / x} :=
      IntermediateField.subset_adjoin k _ (Set.mem_insert_of_mem _ rfl)
    rintro f (rfl | rfl)
    · simpa using inv_mem h1
    · have := div_mem h2 h1
      rwa [div_inv_eq_mul, div_mul_cancel₀ _ hx] at this
  · field_simp
    linear_combination h.rel

/-- **Every point of the quartic in `ℙ²` comes from a place.** -/
theorem IsQuartic.exists_place (hg : genus k E = 3) {x y : E} (h : IsQuartic k t x y)
    {v : Fin 3 → k} (hv : v ≠ 0) (hq : v 0 ^ 4 + v 1 ^ 4 + v 2 ^ 4 +
      t * (v 0 ^ 2 * v 1 ^ 2 + v 1 ^ 2 * v 2 ^ 2 + v 2 ^ 2 * v 0 ^ 2) = 0) :
    ∃ ν ∈ curvePoints k E, HasRatios k ν ![1, x, y] v := by
  have hx : x ≠ 0 := fun h0 => h.trans (h0 ▸ isAlgebraic_zero)
  by_cases h0 : v 0 = 0
  · have h1 : v 1 ≠ 0 := fun h1 => hv (by
      rw [h0, h1] at hq
      have h2 : v 2 = 0 := pow_eq_zero_iff (n := 4) (by norm_num) |>.1 (by linear_combination hq)
      funext i
      fin_cases i <;> assumption)
    obtain ⟨ν, hν, e1, e2⟩ := place_affine hg h.inv (a := 0) (b := v 2 / v 1) (by
      rw [h0] at hq
      field_simp; linear_combination hq)
    refine ⟨ν, hν, 1, h1, hx, fun i => ?_⟩
    fin_cases i
    · change Near ν 1 (1 / x - algebraMap k E (v 0 / v 1))
      rw [h0, zero_div, one_div]; exact e1
    · change Near ν 1 (x / x - algebraMap k E (v 1 / v 1))
      rw [div_self hx, div_self h1, map_one, sub_self]; exact .inl rfl
    · exact e2
  · obtain ⟨ν, hν, e1, e2⟩ := place_affine hg h (a := v 1 / v 0) (b := v 2 / v 0) (by
      field_simp; linear_combination hq)
    refine ⟨ν, hν, 0, h0, one_ne_zero, fun i => ?_⟩
    fin_cases i
    · change Near ν 1 (1 / 1 - algebraMap k E (v 0 / v 0))
      rw [div_one, div_self h0, map_one, sub_self]; exact .inl rfl
    · change Near ν 1 (x / 1 - algebraMap k E (v 1 / v 0))
      rw [div_one]; exact e1
    · change Near ν 1 (y / 1 - algebraMap k E (v 2 / v 0))
      rw [div_one]; exact e2

end KleinFourQuartic

end RiemannRoch
