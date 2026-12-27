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
    simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_pow, Polynomial.map_one,
        map_X,
      map_C, map_add, map_mul, map_pow, map_one, RatFunc.algebraMap_X, RatFunc.algebraMap_C,
      RatFunc.algebraMap_eq_C]
  · simp only [quarticXY, eval₂_add, eval₂_mul, eval₂_pow, eval₂_X, eval₂_C,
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
  · simp only [div_eq_mul_inv]
    linear_combination (x)⁻¹ ^ 4 * h.rel - (((x * (x)⁻¹) + 1) * ((x * (x)⁻¹) ^ 2 + 1) + algebraMap k E t * ((1) ^ 2 + (y) ^ 2) * (x)⁻¹ ^ 2 * ((x * (x)⁻¹) + 1)) * mul_inv_cancel₀ hx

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
      simp only [div_eq_mul_inv]
      linear_combination (v 1)⁻¹ ^ 4 * hq - (((v 1 * (v 1)⁻¹) + 1) * ((v 1 * (v 1)⁻¹) ^ 2 + 1) + t * ((0) ^ 2 + (v 2) ^ 2) * (v 1)⁻¹ ^ 2 * ((v 1 * (v 1)⁻¹) + 1)) * mul_inv_cancel₀ h1)
    refine ⟨ν, hν, 1, h1, hx, fun i => ?_⟩
    fin_cases i
    · change Near ν 1 (1 / x - algebraMap k E (v 0 / v 1))
      rw [h0, zero_div, one_div]; exact e1
    · change Near ν 1 (x / x - algebraMap k E (v 1 / v 1))
      rw [div_self hx, div_self h1, map_one, sub_self]; exact .inl rfl
    · exact e2
  · obtain ⟨ν, hν, e1, e2⟩ := place_affine hg h (a := v 1 / v 0) (b := v 2 / v 0) (by
      simp only [div_eq_mul_inv]
      linear_combination (v 0)⁻¹ ^ 4 * hq - (((v 0 * (v 0)⁻¹) + 1) * ((v 0 * (v 0)⁻¹) ^ 2 + 1) + t * ((v 1) ^ 2 + (v 2) ^ 2) * (v 0)⁻¹ ^ 2 * ((v 0 * (v 0)⁻¹) + 1)) * mul_inv_cancel₀ h0)
    refine ⟨ν, hν, 0, h0, one_ne_zero, fun i => ?_⟩
    fin_cases i
    · change Near ν 1 (1 / 1 - algebraMap k E (v 0 / v 0))
      rw [div_one, div_self h0, map_one, sub_self]; exact .inl rfl
    · change Near ν 1 (x / 1 - algebraMap k E (v 1 / v 0))
      rw [div_one]; exact e1
    · change Near ν 1 (y / 1 - algebraMap k E (v 2 / v 0))
      rw [div_one]; exact e2

/-- Coordinates of a quartic, normalised. -/
theorem isQuartic_of_coordinates {k E : Type*} [Field k] [IsAlgClosed k] [CharZero k]
    [Field E] [Algebra k E] {t : k} (ht₁ : t ≠ -1) (ht₂ : t ≠ 2) (ht₃ : t ≠ -2) {z : Fin 3 → E}
    (hgen : IntermediateField.adjoin k (Set.range fun p : Fin 3 × Fin 3 => z p.1 / z p.2) = ⊤)
    (htr : ∃ i l, Transcendental k (z i / z l))
    (heq : z 0 ^ 4 + z 1 ^ 4 + z 2 ^ 4 + algebraMap k E t *
      (z 0 ^ 2 * z 1 ^ 2 + z 1 ^ 2 * z 2 ^ 2 + z 2 ^ 2 * z 0 ^ 2) = 0) :
    IsQuartic k t (z 1 / z 0) (z 2 / z 0) := by
  -- not all three coordinates are proportional
  have hnot : ∀ (c : Fin 3 → k) (u : E), ¬ ∀ i, z i = algebraMap k E (c i) * u := fun c u h => by
    obtain ⟨i, l, htr⟩ := htr
    apply htr
    by_cases hu : u = 0
    · rw [h i, hu, mul_zero, zero_div]; exact isAlgebraic_zero
    · rw [h i, h l, mul_div_mul_right _ _ hu, ← map_div₀]; exact isAlgebraic_algebraMap _
  -- a quadratic equation over `k` for the square of a function
  have halg : ∀ (y : E) (p q : k), y ^ 4 + algebraMap k E p * y ^ 2 + algebraMap k E q = 0 →
      ∃ c, y = algebraMap k E c := fun y p q h => by
    have h1 : IsAlgebraic k y := by
      refine ⟨Polynomial.X ^ 4 + Polynomial.C p * Polynomial.X ^ 2 + Polynomial.C q,
        Polynomial.Monic.ne_zero (by monicity!), ?_⟩
      simpa only [map_add, map_mul, map_pow, Polynomial.aeval_X, Polynomial.aeval_C] using h
    obtain ⟨c, hc⟩ := mem_range_of_isAlgClosed y h1
    exact ⟨c, hc.symm⟩
  have hz0 : z 0 ≠ 0 := fun h0 => by
    rw [h0] at heq
    by_cases h2 : z 2 = 0
    · rw [h2] at heq
      have h1 : z 1 = 0 := pow_eq_zero_iff (n := 4) (by norm_num) |>.1 (by linear_combination heq)
      exact hnot 0 0 fun i => by fin_cases i <;> simp [h0, h1, h2]
    · obtain ⟨c, hc⟩ := halg (z 1 / z 2) t 1 (by
        rw [map_one]; simp only [div_eq_mul_inv]
        linear_combination (z 2)⁻¹ ^ 4 * heq - (((z 2 * (z 2)⁻¹) + 1) * ((z 2 * (z 2)⁻¹) ^ 2 + 1) + algebraMap k E t * ((0) ^ 2 + (z 1) ^ 2) * (z 2)⁻¹ ^ 2 * ((z 2 * (z 2)⁻¹) + 1)) * mul_inv_cancel₀ h2)
      refine hnot ![0, c, 1] (z 2) fun i => ?_
      fin_cases i
      · change z 0 = algebraMap k E 0 * _
        rw [h0, map_zero, zero_mul]
      · change z 1 = algebraMap k E c * _
        rw [← hc, div_mul_cancel₀ _ h2]
      · change z 2 = algebraMap k E 1 * _
        rw [map_one, one_mul]
  have hrel : (z 1 / z 0) ^ 4 + (z 2 / z 0) ^ 4 + 1 + algebraMap k E t *
      ((z 1 / z 0) ^ 2 * (z 2 / z 0) ^ 2 + (z 2 / z 0) ^ 2 + (z 1 / z 0) ^ 2) = 0 := by
    simp only [div_eq_mul_inv]
    linear_combination (z 0)⁻¹ ^ 4 * heq - (((z 0 * (z 0)⁻¹) + 1) * ((z 0 * (z 0)⁻¹) ^ 2 + 1) + algebraMap k E t * ((z 1) ^ 2 + (z 2) ^ 2) * (z 0)⁻¹ ^ 2 * ((z 0 * (z 0)⁻¹) + 1)) * mul_inv_cancel₀ hz0
  refine ⟨fun h => ?_, ?_, hrel, ht₁, ht₂, ht₃⟩
  · obtain ⟨a, ha⟩ := mem_range_of_isAlgClosed _ h
    rw [← ha] at hrel
    obtain ⟨b, hb⟩ := halg (z 2 / z 0) (t * (a ^ 2 + 1)) (a ^ 4 + 1 + t * a ^ 2) (by
      simp only [map_add, map_mul, map_pow, map_one]
      linear_combination hrel)
    refine hnot ![1, a, b] (z 0) fun i => ?_
    fin_cases i
    · change z 0 = algebraMap k E 1 * _
      rw [map_one, one_mul]
    · change z 1 = algebraMap k E a * _
      rw [ha, div_mul_cancel₀ _ hz0]
    · change z 2 = algebraMap k E b * _
      rw [← hb, div_mul_cancel₀ _ hz0]
  · rw [eq_top_iff, ← hgen, IntermediateField.adjoin_le_iff]
    rintro _ ⟨⟨i, l⟩, rfl⟩
    have hmem : ∀ i, z i / z 0 ∈ IntermediateField.adjoin k {z 1 / z 0, z 2 / z 0} := fun i => by
      fin_cases i
      · change z 0 / z 0 ∈ _
        rw [div_self hz0]; exact one_mem _
      · exact IntermediateField.subset_adjoin k _ (Set.mem_insert _ _)
      · exact IntermediateField.subset_adjoin k _ (Set.mem_insert_of_mem _ rfl)
    change z i / z l ∈ _
    rw [← div_div_div_cancel_right₀ hz0 (z i) (z l)]
    exact div_mem (hmem i) (hmem l)

end KleinFourQuartic

end RiemannRoch
