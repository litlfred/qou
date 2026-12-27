import QOU.MathlibExt.RiemannHurwitz.KleinCurve
import Mathlib.FieldTheory.Relrank

/-!
# The quartics `x⁴ + y⁴ + 1 + t (x² y² + y² + x²) = 0` as function fields

`E` is the function field of a curve over an algebraically closed field `k` of characteristic zero,
with more than `2 g + 2` Weierstrass points. Let `x`, `y` be functions with an automorphism `v` that
fixes `x` and negates `y`, and `[E : k(x)] ≤ 4`.

* `not_line`: `k(x, y)` is not of the form `k(s)`.
* `generates`: if `x`, `y` satisfy the equation, then `E = k(x, y)` and `t` is not `-1`, `2`, `-2`.
* `not_infinity`: `x² y² + y² + x² = 0` does not occur.

## Why

`v` acts on `k(x, y)`, so `y ∉ k(x)`, and `[E : k(x, y)] ≤ 2`. If `k(x, y) = k(s)`, then `E` has
degree at most 2 over a line, and such a curve has at most `2 g + 2` Weierstrass points
(`ncard_weierstrass_le`). For `t = 2` and `t = -1` the quartic is a product of conics, for `t = -2`
it is a product of lines, and a conic is a line (`exists_param`).

If `E ≠ k(x, y)`, then `[k(x, y) : k(x)] = 2`, and `v` shows `y² ∈ k(x)`. The equation is quadratic
in `y²`, so its discriminant `(t² - 4)(x⁴ + 1) + (2t² - 4t) x²` is a square in `k[x]`. This happens
only for `t = 2`, `-2`, `-1` (`square_coeffs`).

-- Ref: [reyes-carocca-2022] Reyes-Carocca, §4, Theorem 2 (the family `𝒞_t`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IntermediateField

namespace RiemannRoch.KleinFourQuartic

/-- `h² = A X⁴ + B X² + A` in `k[X]` forces `A = 0` or `B² = 4 A²`. -/
theorem square_coeffs {k : Type*} [Field k] [CharZero k] {A B : k} {h : k[X]}
    (hh : h ^ 2 = C A * X ^ 4 + C B * X ^ 2 + C A) : A = 0 ∨ B ^ 2 = 4 * A ^ 2 := by
  by_cases hA : A = 0
  · exact .inl hA
  have hd : h.natDegree = 2 := by
    have h1 : (C A * X ^ 4 + C B * X ^ 2 + C A).natDegree = 4 := by compute_degree!
    have h2 := congrArg natDegree hh
    rw [natDegree_pow, h1] at h2
    omega
  have hq : h = C (h.coeff 2) * X ^ 2 + C (h.coeff 1) * X + C (h.coeff 0) :=
    by
      conv_lhs => rw [h.as_sum_range' 3 (by omega)]
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, ← C_mul_X_pow_eq_monomial]
      ring
  set a := h.coeff 2
  set b := h.coeff 1
  set c := h.coeff 0
  rw [hq] at hh
  have e : C (a ^ 2) * X ^ 4 + C (2 * a * b) * X ^ 3 + C (b ^ 2 + 2 * a * c) * X ^ 2 +
      C (2 * b * c) * X + C (c ^ 2) = C A * X ^ 4 + C B * X ^ 2 + C A := by
    rw [← hh]
    simp only [C_mul, C_add, C_pow, map_ofNat]
    ring
  have c4 := congrArg (coeff · 4) e
  have c3 := congrArg (coeff · 3) e
  have c2 := congrArg (coeff · 2) e
  have c0 := congrArg (coeff · 0) e
  simp only [coeff_add, coeff_C_mul, coeff_X_pow, coeff_X, coeff_C] at c4 c3 c2 c0
  norm_num at c4 c3 c2 c0
  have ha : a ≠ 0 := fun h0 => hA (by rw [← c4, h0]; ring)
  have hb : b = 0 := by rcases c3 with h1 | h1; exact absurd h1 ha; exact h1
  right
  rw [← c2, hb]
  linear_combination 4 * a ^ 2 * c0 + 4 * A * c4

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- A square in `k(x)` that is a polynomial in `x` is the square of a polynomial. -/
theorem exists_poly_of_sq {x r : E} (hx : Transcendental k x) (hr : r ∈ k⟮x⟯) {p : k[X]}
    (h : r ^ 2 = aeval x p) : ∃ q : k[X], q ^ 2 = p := by
  obtain ⟨a, b, hab⟩ := (mem_adjoin_simple_iff k r).1 hr
  have hinj := transcendental_iff_injective.1 hx
  by_cases hb : b = 0
  · refine ⟨0, hinj ?_⟩
    rw [← h, hab, hb]; simp
  have hb' : aeval x b ≠ 0 := fun h0 => hb (hinj (by rw [h0, map_zero]))
  have h1 : a ^ 2 = b ^ 2 * p := hinj (by
    rw [map_mul, map_pow, map_pow, ← h, hab, div_pow, div_eq_mul_inv]
    linear_combination (-(aeval x a) ^ 2) * mul_inv_cancel₀ (pow_ne_zero 2 hb'))
  obtain ⟨q, hq⟩ := (IsIntegrallyClosed.pow_dvd_pow_iff two_ne_zero).1 (Dvd.intro _ h1.symm)
  refine ⟨q, mul_left_cancel₀ (pow_ne_zero 2 hb) ?_⟩
  rw [← h1, hq, mul_pow]

/-- **Conics are lines.** If `u² + v² + 1 = 0`, then `k(u, v) = k(s)` for some `s`. -/
theorem exists_param [IsAlgClosed k] [CharZero k] {u v : E} (h : u ^ 2 + v ^ 2 + 1 = 0) :
    ∃ s : E, adjoin k {u, v} = k⟮s⟯ := by
  haveI : CharZero E := charZero_of_injective_algebraMap (algebraMap k E).injective
  obtain ⟨i, hi⟩ := IsAlgClosed.exists_pow_nat_eq (-1 : k) (n := 2) (by norm_num)
  set j := algebraMap k E i
  have hj : j ^ 2 = -1 := by rw [← map_pow, hi]; simp
  have hj0 : j ≠ 0 := fun h0 => by rw [h0] at hj; norm_num at hj
  have h1 : (u + j * v) * (u - j * v) = -1 := by linear_combination h - v ^ 2 * hj
  have hs : u + j * v ≠ 0 := fun h0 => by rw [h0] at h1; norm_num at h1
  have h2 : u - j * v = -(u + j * v)⁻¹ := by
    linear_combination (u + j * v)⁻¹ * h1 - (u - j * v) * mul_inv_cancel₀ hs
  refine ⟨u + j * v, le_antisymm ?_ ?_⟩
  · set K := k⟮u + j * v⟯
    have m1 : u + j * v ∈ K := mem_adjoin_simple_self k _
    have m2 : u - j * v ∈ K := by rw [h2]; exact K.neg_mem (K.inv_mem m1)
    have mj : j ∈ K := K.algebraMap_mem i
    have two : (2 : E) ∈ K := ofNat_mem K 2
    rw [adjoin_le_iff]
    rintro z (rfl | rfl)
    · have : z = ((z + j * v) + (z - j * v)) / 2 := by
        rw [eq_div_iff two_ne_zero]; ring
      rw [this]; exact K.div_mem (K.add_mem m1 m2) two
    · have : z = ((u + j * z) - (u - j * z)) / (2 * j) := by
        rw [eq_div_iff (mul_ne_zero two_ne_zero hj0)]; ring
      rw [this]; exact K.div_mem (K.sub_mem m1 m2) (K.mul_mem two mj)
  · rw [adjoin_simple_le_iff]
    exact add_mem (subset_adjoin _ _ (by simp)) (mul_mem (IntermediateField.algebraMap_mem _ i)
      (subset_adjoin _ _ (by simp)))

/-- The conic `u² + β v² + γ = 0` with `β γ ≠ 0`. -/
theorem exists_param' [IsAlgClosed k] [CharZero k] {β γ : k} (hβ : β ≠ 0) (hγ : γ ≠ 0) {u v : E}
    (h : u ^ 2 + algebraMap k E β * v ^ 2 + algebraMap k E γ = 0) :
    ∃ s : E, adjoin k {u, v} = k⟮s⟯ := by
  obtain ⟨c, hc⟩ := IsAlgClosed.exists_pow_nat_eq γ (n := 2) (by norm_num)
  obtain ⟨b, hb⟩ := IsAlgClosed.exists_pow_nat_eq β (n := 2) (by norm_num)
  have hc0 : c ≠ 0 := by rintro rfl; exact hγ (by rw [← hc]; ring)
  have hb0 : b ≠ 0 := by rintro rfl; exact hβ (by rw [← hb]; ring)
  have hc' : algebraMap k E c ≠ 0 := (_root_.map_ne_zero _).2 hc0
  have hb' : algebraMap k E b ≠ 0 := (_root_.map_ne_zero _).2 hb0
  obtain ⟨s, hs⟩ := exists_param (k := k) (u := u / algebraMap k E c)
    (v := algebraMap k E b * v / algebraMap k E c) (by
      rw [← hc, ← hb, map_pow, map_pow] at h
      simp only [div_pow, div_eq_mul_inv]
      linear_combination ((algebraMap k E c) ^ 2)⁻¹ * h - mul_inv_cancel₀ (pow_ne_zero 2 hc'))
  refine ⟨s, hs ▸ le_antisymm ?_ ?_⟩
  · set K := adjoin k {u / algebraMap k E c, algebraMap k E b * v / algebraMap k E c}
    have m1 : u / algebraMap k E c ∈ K := subset_adjoin _ _ (by simp)
    have m2 : algebraMap k E b * v / algebraMap k E c ∈ K := subset_adjoin _ _ (by simp)
    rw [adjoin_le_iff]
    rintro z (rfl | rfl)
    · have : z = z / algebraMap k E c * algebraMap k E c := by
        rw [div_eq_mul_inv]; linear_combination (-z) * mul_inv_cancel₀ hc'
      rw [this]; exact K.mul_mem m1 (K.algebraMap_mem c)
    · have : z = algebraMap k E b * z / algebraMap k E c * algebraMap k E c / algebraMap k E b := by
        simp only [div_eq_mul_inv]
        linear_combination (-z * (algebraMap k E c * (algebraMap k E c)⁻¹)) * mul_inv_cancel₀ hb'
          - z * mul_inv_cancel₀ hc'
      rw [this]
      exact K.div_mem (K.mul_mem m2 (K.algebraMap_mem c)) (K.algebraMap_mem b)
  · set K := adjoin k {u, v}
    have m1 : u ∈ K := subset_adjoin _ _ (by simp)
    have m2 : v ∈ K := subset_adjoin _ _ (by simp)
    rw [adjoin_le_iff]
    rintro z (rfl | rfl)
    · exact K.div_mem m1 (K.algebraMap_mem c)
    · exact K.div_mem (K.mul_mem (K.algebraMap_mem b) m2) (K.algebraMap_mem c)

/-! ### Degrees -/

section degrees

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

theorem le_of_relfinrank {A K : IntermediateField k E} (hAK : A ≤ K) (h : relfinrank A K = 1) :
    K ≤ A := by
  rw [relfinrank_eq_finrank_of_le hAK, IntermediateField.finrank_eq_one_iff] at h
  intro y hy
  have h1 : y ∈ extendScalars hAK := hy
  rw [h] at h1
  obtain ⟨a, ha⟩ := mem_bot.1 h1
  exact ha ▸ a.2

/-- In an extension of degree 2 each element satisfies a quadratic equation. -/
theorem exists_quadratic {A K : IntermediateField k E} (hAK : A ≤ K) (h2 : relfinrank A K = 2)
    {y : E} (hy : y ∈ K) (hyA : y ∉ A) : ∃ b ∈ A, ∃ c ∈ A, y ^ 2 = b * y + c := by
  have hfr : Module.finrank A (extendScalars hAK) = 2 := by
    rw [← h2, relfinrank_eq_finrank_of_le hAK]
  haveI : Module.Finite A (extendScalars hAK) := Module.finite_of_finrank_pos (by omega)
  let w : Fin 3 → extendScalars hAK := fun i => ⟨y ^ (i : ℕ), pow_mem hy _⟩
  have hd : ¬ LinearIndependent A w := fun hw => by
    have := hw.fintype_card_le_finrank
    rw [hfr, Fintype.card_fin] at this
    omega
  rw [Fintype.not_linearIndependent_iff] at hd
  obtain ⟨g, hg, i, hi⟩ := hd
  have hg' : (g 0 : E) + g 1 * y + g 2 * y ^ 2 = 0 := by
    have := congrArg (Subtype.val) hg
    simpa [Fin.sum_univ_three, w, Algebra.smul_def, IntermediateField.algebraMap_apply] using this
  have h20 : (g 2 : E) ≠ 0 := fun h0 => by
    rw [h0, zero_mul, add_zero] at hg'
    by_cases h1 : (g 1 : E) = 0
    · rw [h1, zero_mul, add_zero] at hg'
      apply hi
      apply Subtype.ext
      fin_cases i
      · exact hg'
      · exact h1
      · exact h0
    · refine hyA ?_
      have : y = -(g 0 : E) / g 1 := by
        rw [div_eq_mul_inv]; linear_combination (g 1 : E)⁻¹ * hg' - y * mul_inv_cancel₀ h1
      rw [this]
      exact A.div_mem (A.neg_mem (g 0).2) (g 1).2
  refine ⟨-(g 1 : E) / g 2, A.div_mem (A.neg_mem (g 1).2) (g 2).2, -(g 0 : E) / g 2,
    A.div_mem (A.neg_mem (g 0).2) (g 2).2, ?_⟩
  simp only [div_eq_mul_inv]
  linear_combination (g 2 : E)⁻¹ * hg' - y ^ 2 * mul_inv_cancel₀ h20

/-- An extension of degree at most 2 is generated by one root of a quadratic equation. -/
theorem exists_generator {K : IntermediateField k E} (h0 : 0 < Module.finrank K E)
    (h2 : Module.finrank K E ≤ 2) :
    ∃ w, ∃ b ∈ K, ∃ c ∈ K, w ^ 2 = b * w + c ∧ K ⊔ k⟮w⟯ = ⊤ := by
  by_cases h1 : K = ⊤
  · exact ⟨0, 0, K.zero_mem, 0, K.zero_mem, by ring, by rw [h1, top_sup_eq]⟩
  obtain ⟨w, -, hw⟩ := SetLike.exists_of_lt (lt_top_iff_ne_top.2 h1)
  have hr : relfinrank K ⊤ = 2 := by
    have h3 : relfinrank K ⊤ ≠ 1 := fun h => h1 (top_le_iff.1 (le_of_relfinrank le_top h))
    rw [relfinrank_top_right] at h3 ⊢
    omega
  obtain ⟨b, hb, c, hc, h⟩ := exists_quadratic le_top hr mem_top hw
  refine ⟨w, b, hb, c, hc, h, ?_⟩
  have hm := relfinrank_mul_relfinrank (le_sup_left : K ≤ K ⊔ k⟮w⟯) le_top
  rw [hr] at hm
  have h4 : relfinrank K (K ⊔ k⟮w⟯) ≠ 1 := fun h => hw
    (le_of_relfinrank le_sup_left h ((le_sup_right : k⟮w⟯ ≤ K ⊔ k⟮w⟯) (mem_adjoin_simple_self k w)))
  have h5 : relfinrank (K ⊔ k⟮w⟯) ⊤ = 1 := by
    have h6 : relfinrank K (K ⊔ k⟮w⟯) ∣ 2 := Dvd.intro _ hm
    rcases (Nat.dvd_prime Nat.prime_two).1 h6 with h7 | h7
    · exact absurd h7 h4
    · rw [h7] at hm; omega
  exact top_le_iff.1 (le_of_relfinrank le_top h5)

/-- What an involution `v` with `v x = x` and `v y = -y` says about the degrees of `k(x, y)`. -/
theorem degree_cases [CharZero k] {x y : E} (v : E ≃ₐ[k] E) (hvx : v x = x) (hvy : v y = -y)
    (hy : y ≠ 0) (h0 : 0 < Module.finrank k⟮x⟯ E) (h4 : Module.finrank k⟮x⟯ E ≤ 4) :
    0 < Module.finrank (adjoin k {x, y}) E ∧ Module.finrank (adjoin k {x, y}) E ≤ 2 ∧
      (y ^ 2 ∈ k⟮x⟯ ∨ adjoin k {x, y} = ⊤) := by
  haveI : CharZero E := charZero_of_injective_algebraMap (algebraMap k E).injective
  have hfix : ∀ f ∈ k⟮x⟯, v f = f := fun f hf => by
    have : k⟮x⟯ ≤ fixedField (Subgroup.zpowers v) := adjoin_simple_le_iff.2 fun τ => by
      obtain ⟨n, hn⟩ := τ.2
      have h1 : v ∈ MulAction.stabilizer (E ≃ₐ[k] E) x := hvx
      have h2 := Subgroup.zpow_mem _ h1 n
      change τ.1 x = x
      rw [← hn]; exact h2
    exact this hf ⟨v, Subgroup.mem_zpowers v⟩
  set K := adjoin k {x, y}
  have hxK : k⟮x⟯ ≤ K := adjoin_simple_le_iff.2 (subset_adjoin _ _ (by simp))
  have hyK : y ∈ K := subset_adjoin _ _ (by simp)
  have hyx : y ∉ k⟮x⟯ := fun h => by
    have h1 := hfix y h
    rw [hvy] at h1
    have h2 : (2 : E) * y = 0 := by linear_combination -h1
    exact hy ((mul_eq_zero.1 h2).resolve_left two_ne_zero)
  have hm := relfinrank_mul_finrank_top hxK
  have h1 : relfinrank k⟮x⟯ K ≠ 1 := fun h => hyx (le_of_relfinrank hxK h hyK)
  have hp : 0 < relfinrank k⟮x⟯ K := Nat.pos_of_ne_zero fun h => by rw [h] at hm; omega
  have hp' : 0 < Module.finrank K E := Nat.pos_of_ne_zero fun h => by rw [h] at hm; omega
  refine ⟨hp', by nlinarith [show 2 ≤ relfinrank k⟮x⟯ K by omega], ?_⟩
  by_cases h2 : relfinrank k⟮x⟯ K = 2
  · left
    obtain ⟨b, hb, c, hc, h⟩ := exists_quadratic hxK h2 hyK hyx
    have h3 := congrArg v h
    rw [map_add, map_mul, map_pow, hvy, hfix b hb, hfix c hc] at h3
    have h5 : (2 * b) * y = 0 := by linear_combination h3 - h
    have h6 : b = 0 := by
      have := (mul_eq_zero.1 h5).resolve_right hy
      exact (mul_eq_zero.1 this).resolve_left two_ne_zero
    rw [h, h6, zero_mul, zero_add]; exact hc
  · right
    refine top_le_iff.1 (le_of_relfinrank le_top ?_)
    rw [relfinrank_top_right]
    nlinarith [show 3 ≤ relfinrank k⟮x⟯ K by omega]

end degrees

section curve

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- With more than `2 g + 2` Weierstrass points, `k(x, y)` is not a line. -/
theorem not_line (hg : genus k E ≠ 0)
    (hW : 2 * genus k E + 2 < (weierstrassSet k E (genus k E)).ncard) {x y : E}
    (hx : Transcendental k x) (v : E ≃ₐ[k] E) (hvx : v x = x) (hvy : v y = -y)
    (hy : y ≠ 0) (h0 : 0 < Module.finrank k⟮x⟯ E) (h4 : Module.finrank k⟮x⟯ E ≤ 4)
    (s : E) (hs : adjoin k {x, y} = k⟮s⟯) : False := by
  obtain ⟨h1, h2, -⟩ := degree_cases v hvx hvy hy h0 h4
  rw [hs] at h1 h2
  obtain ⟨w, b, hb, c, hc, hw, hgen⟩ := exists_generator h1 h2
  have hst : Transcendental k s := fun ha => hx (by
    have h3 : x ∈ k⟮s⟯ := hs ▸ subset_adjoin _ _ (by simp)
    haveI : Algebra.IsAlgebraic k k⟮s⟯ := isAlgebraic_adjoin_simple ha.isIntegral
    exact (Algebra.IsAlgebraic.isAlgebraic (R := k) (⟨x, h3⟩ : k⟮s⟯)).algebraMap)
  have := ncard_weierstrass_le hg hst hb hc hw (by
    rw [← hgen, ← adjoin_union, Set.singleton_union])
  omega

/-- The quartic `x⁴ + y⁴ + 1 + t (x² y² + y² + x²) = 0` generates `E`, and `t ∉ {-1, 2, -2}`. -/
theorem generates (hg : genus k E ≠ 0)
    (hW : 2 * genus k E + 2 < (weierstrassSet k E (genus k E)).ncard) {x y : E}
    (hx : Transcendental k x) (v : E ≃ₐ[k] E) (hvx : v x = x) (hvy : v y = -y)
    (hy : y ≠ 0) (h0 : 0 < Module.finrank k⟮x⟯ E) (h4 : Module.finrank k⟮x⟯ E ≤ 4) {t : k}
    (h : x ^ 4 + y ^ 4 + 1 + algebraMap k E t * (x ^ 2 * y ^ 2 + y ^ 2 + x ^ 2) = 0) :
    adjoin k {x, y} = ⊤ ∧ t ≠ -1 ∧ t ≠ 2 ∧ t ≠ -2 := by
  haveI : CharZero E := charZero_of_injective_algebraMap (algebraMap k E).injective
  have hnl := not_line hg hW hx v hvx hvy hy h0 h4
  have ht1 : t ≠ -1 := by
    rintro rfl
    obtain ⟨w, hw⟩ := exists_primitiveRoot (k := k) (n := 3) (by norm_num)
    have hw2 : w ^ 2 + w + 1 = 0 := by
      have := hw.geom_sum_eq_zero (by norm_num)
      simp only [Finset.sum_range_succ, Finset.sum_range_zero] at this
      linear_combination this
    have hw0 : w ≠ 0 := hw.ne_zero (by norm_num)
    have hwE : algebraMap k E w ^ 2 + algebraMap k E w + 1 = 0 := by
      rw [← map_pow, ← map_add, ← map_one (algebraMap k E), ← map_add, hw2, map_zero]
    have hf : (x ^ 2 + algebraMap k E w * y ^ 2 + algebraMap k E (w ^ 2)) *
        (x ^ 2 + algebraMap k E (w ^ 2) * y ^ 2 + algebraMap k E w) = 0 := by
      rw [map_neg, map_one] at h
      rw [map_pow]
      linear_combination h + (x ^ 2 * y ^ 2 + x ^ 2 + y ^ 4 * (algebraMap k E w - 1)
        + (algebraMap k E w - 1) + y ^ 2 * (algebraMap k E w ^ 2 - algebraMap k E w + 1)) * hwE
    rcases mul_eq_zero.1 hf with h1 | h1
    · obtain ⟨s, hs⟩ := exists_param' hw0 (pow_ne_zero 2 hw0) h1
      exact hnl s hs
    · obtain ⟨s, hs⟩ := exists_param' (pow_ne_zero 2 hw0) hw0 h1
      exact hnl s hs
  have ht2 : t ≠ 2 := by
    rintro rfl
    have hf : (x ^ 2 + y ^ 2 + 1) ^ 2 = 0 := by
      rw [map_ofNat] at h
      linear_combination h
    obtain ⟨s, hs⟩ := exists_param (k := k) (pow_eq_zero_iff two_ne_zero |>.1 hf)
    exact hnl s hs
  have ht3 : t ≠ -2 := by
    rintro rfl
    have hf : ((x + y + 1) * (x - y + 1)) * ((x + y - 1) * (x - y - 1)) = 0 := by
      rw [map_neg, map_ofNat] at h
      linear_combination h
    have key : ∀ c : k, x + y + algebraMap k E c = 0 ∨ x - y + algebraMap k E c = 0 → False := by
      intro c hc
      have h2 : (2 : E) * y = 0 := by
        rcases hc with hc | hc
        · have := congrArg v hc
          rw [map_add, map_add, hvx, hvy, AlgEquiv.commutes, map_zero] at this
          linear_combination hc - this
        · have := congrArg v hc
          rw [map_add, map_sub, hvx, hvy, AlgEquiv.commutes, map_zero] at this
          linear_combination this - hc
      exact hy ((mul_eq_zero.1 h2).resolve_left two_ne_zero)
    rcases mul_eq_zero.1 hf with h1 | h1
    · exact key 1 (by rw [map_one]; exact mul_eq_zero.1 h1)
    · exact key (-1) (by
        rw [map_neg, map_one, ← sub_eq_add_neg, ← sub_eq_add_neg]; exact mul_eq_zero.1 h1)
  refine ⟨?_, ht1, ht2, ht3⟩
  rcases (degree_cases v hvx hvy hy h0 h4).2.2 with h1 | h1
  · exfalso
    have h2 : (2 * y ^ 2 + algebraMap k E t * (x ^ 2 + 1)) ^ 2 =
        aeval x (C (t ^ 2 - 4) * X ^ 4 + C (2 * t ^ 2 - 4 * t) * X ^ 2 + C (t ^ 2 - 4)) := by
      simp only [map_add, map_mul, map_pow, aeval_C, aeval_X, map_sub, map_ofNat]
      linear_combination 4 * h
    obtain ⟨q, hq⟩ := exists_poly_of_sq hx (add_mem (mul_mem (ofNat_mem _ 2) h1)
      (mul_mem (IntermediateField.algebraMap_mem _ t)
        (add_mem (pow_mem (mem_adjoin_simple_self k x) 2) (one_mem _)))) h2
    rcases square_coeffs hq with h3 | h3
    · have : (t - 2) * (t + 2) = 0 := by linear_combination h3
      rcases mul_eq_zero.1 this with h5 | h5
      · exact ht2 (by linear_combination h5)
      · exact ht3 (by linear_combination h5)
    · have : (16 : k) * ((t - 2) ^ 2 * (t + 1)) = 0 := by linear_combination -h3
      have := (mul_eq_zero.1 this).resolve_left (by norm_num)
      rcases mul_eq_zero.1 this with h5 | h5
      · exact ht2 (by linear_combination pow_eq_zero_iff two_ne_zero |>.1 h5)
      · exact ht1 (by linear_combination h5)
  · exact h1

/-- The member `t = ∞` of the family does not occur. -/
theorem not_infinity (hg : genus k E ≠ 0)
    (hW : 2 * genus k E + 2 < (weierstrassSet k E (genus k E)).ncard) {x y : E}
    (hx : Transcendental k x) (v : E ≃ₐ[k] E) (hvx : v x = x) (hvy : v y = -y)
    (hy : y ≠ 0) (h0 : 0 < Module.finrank k⟮x⟯ E) (h4 : Module.finrank k⟮x⟯ E ≤ 4)
    (h : x ^ 2 * y ^ 2 + y ^ 2 + x ^ 2 = 0) : False := by
  have hx0 : x ≠ 0 := fun h0 => hx (h0 ▸ isAlgebraic_zero)
  obtain ⟨s, hs⟩ := exists_param (k := k) (u := x⁻¹) (v := y⁻¹) (by
    have ex := mul_inv_cancel₀ hx0
    have ey := mul_inv_cancel₀ hy
    linear_combination x⁻¹ ^ 2 * y⁻¹ ^ 2 * h - (x⁻¹ ^ 2 * (y * y⁻¹ + 1)) * ey
      - (y⁻¹ ^ 2 * (x * x⁻¹ + 1)) * ex - (x * x⁻¹ * (y * y⁻¹) + 1) * (x * x⁻¹ * ey + ex))
  refine not_line hg hW hx v hvx hvy hy h0 h4 s (hs ▸ le_antisymm ?_ ?_) <;>
    rw [adjoin_le_iff] <;> rintro z (rfl | rfl)
  · rw [← inv_inv z]; exact inv_mem (subset_adjoin _ _ (by simp))
  · rw [← inv_inv z]; exact inv_mem (subset_adjoin _ _ (by simp))
  · exact inv_mem (subset_adjoin _ _ (by simp))
  · exact inv_mem (subset_adjoin _ _ (by simp))

end curve

end RiemannRoch.KleinFourQuartic
