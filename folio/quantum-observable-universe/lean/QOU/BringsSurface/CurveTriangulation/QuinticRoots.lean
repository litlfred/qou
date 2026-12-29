import Mathlib.Algebra.CharZero.Defs
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Tactic

/-!
# Solutions of the equations of Bring's curve and quintics

A solution `v` of `∑ vᵢ = ∑ vᵢ² = ∑ vᵢ³ = 0` consists of the five roots of `x⁵ + e₄ x - e₅`. The forms
`P = -256 e₄⁵` and `Q = 3125 e₅⁴` satisfy `δ² = Q - P`, where `δ` is the product of the differences.
Everything here holds over a commutative ring, or over an integral domain of characteristic zero.
-/

set_option autoImplicit false

namespace QOU.Brings.QuinticRoots

open Finset Equiv

variable {K : Type*} [CommRing K]

/-- The three equations of Bring's curve in `ℙ⁴`. -/
def IsB (v : Fin 5 → K) : Prop := ∑ i, v i = 0 ∧ ∑ i, v i ^ 2 = 0 ∧ ∑ i, v i ^ 3 = 0

/-- The fourth elementary symmetric function of five numbers. -/
def e4 (v : Fin 5 → K) : K :=
  v 1 * v 2 * v 3 * v 4 + v 0 * v 2 * v 3 * v 4 + v 0 * v 1 * v 3 * v 4 + v 0 * v 1 * v 2 * v 4 +
    v 0 * v 1 * v 2 * v 3

/-- The product of five numbers. -/
def e5 (v : Fin 5 → K) : K := v 0 * v 1 * v 2 * v 3 * v 4

/-- The product of the differences. -/
def delta (v : Fin 5 → K) : K :=
  (v 0 - v 1) * (v 0 - v 2) * (v 0 - v 3) * (v 0 - v 4) * (v 1 - v 2) * (v 1 - v 3) * (v 1 - v 4) *
    (v 2 - v 3) * (v 2 - v 4) * (v 3 - v 4)

/-- The first of the two forms of degree `20`. -/
def formP (v : Fin 5 → K) : K := -256 * e4 v ^ 5

/-- The second of the two forms of degree `20`. -/
def formQ (v : Fin 5 → K) : K := 3125 * e5 v ^ 4

theorem IsB.comp {v : Fin 5 → K} (h : IsB v) (g : Perm (Fin 5)) : IsB (v ∘ g) :=
  ⟨(Equiv.sum_comp g v).trans h.1, (Equiv.sum_comp g fun i => v i ^ 2).trans h.2.1,
    (Equiv.sum_comp g fun i => v i ^ 3).trans h.2.2⟩

theorem IsB.smul {v : Fin 5 → K} (h : IsB v) (c : K) : IsB (c • v) := by
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨?_, ?_, ?_⟩ <;> simp only [Pi.smul_apply, smul_eq_mul, mul_pow, ← mul_sum, h1, h2, h3, mul_zero]

theorem e4_smul (c : K) (v : Fin 5 → K) : e4 (c • v) = c ^ 4 * e4 v := by
  simp only [e4, Pi.smul_apply, smul_eq_mul]; ring

theorem e5_smul (c : K) (v : Fin 5 → K) : e5 (c • v) = c ^ 5 * e5 v := by
  simp only [e5, Pi.smul_apply, smul_eq_mul]; ring

theorem delta_smul (c : K) (v : Fin 5 → K) : delta (c • v) = c ^ 10 * delta v := by
  simp only [delta, Pi.smul_apply, smul_eq_mul]; ring

theorem formP_smul (c : K) (v : Fin 5 → K) : formP (c • v) = c ^ 20 * formP v := by
  rw [formP, e4_smul, formP]; ring

theorem formQ_smul (c : K) (v : Fin 5 → K) : formQ (c • v) = c ^ 20 * formQ v := by
  rw [formQ, e5_smul, formQ]; ring

theorem e5_comp (v : Fin 5 → K) (g : Perm (Fin 5)) : e5 (v ∘ g) = e5 v := by
  have h : ∀ w : Fin 5 → K, e5 w = ∏ i, w i := fun w => by simp [e5, Fin.prod_univ_five]
  rw [h, h]; exact Equiv.prod_comp g v

variable [IsDomain K] [CharZero K]

theorem IsB.sigma {v : Fin 5 → K} (h : IsB v) :
    v 0 + v 1 + v 2 + v 3 + v 4 = 0 ∧
      v 0 * v 1 + v 0 * v 2 + v 0 * v 3 + v 0 * v 4 + v 1 * v 2 + v 1 * v 3 + v 1 * v 4 + v 2 * v 3 +
        v 2 * v 4 + v 3 * v 4 = 0 ∧
      v 0 * v 1 * v 2 + v 0 * v 1 * v 3 + v 0 * v 1 * v 4 + v 0 * v 2 * v 3 + v 0 * v 2 * v 4 +
        v 0 * v 3 * v 4 + v 1 * v 2 * v 3 + v 1 * v 2 * v 4 + v 1 * v 3 * v 4 + v 2 * v 3 * v 4 = 0 := by
  obtain ⟨h1, h2, h3⟩ := h
  simp only [Fin.sum_univ_five] at h1 h2 h3
  have e2 : v 0 * v 1 + v 0 * v 2 + v 0 * v 3 + v 0 * v 4 + v 1 * v 2 + v 1 * v 3 + v 1 * v 4 +
      v 2 * v 3 + v 2 * v 4 + v 3 * v 4 = 0 := by
    refine mul_left_cancel₀ (two_ne_zero (α := K)) ?_
    linear_combination (v 0 + v 1 + v 2 + v 3 + v 4) * h1 - h2
  refine ⟨h1, e2, mul_left_cancel₀ (show (3 : K) ≠ 0 by exact_mod_cast (by decide : (3 : ℕ) ≠ 0)) ?_⟩
  linear_combination h3 + (v 0 + v 1 + v 2 + v 3 + v 4) * e2 - (v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 +
    v 3 ^ 2 + v 4 ^ 2) * h1

/-- **The five numbers are the roots of a quintic in Bring–Jerrard form.** -/
theorem IsB.prod_sub {v : Fin 5 → K} (h : IsB v) (x : K) :
    ∏ i, (x - v i) = x ^ 5 + e4 v * x - e5 v := by
  obtain ⟨h1, h2, h3⟩ := h.sigma
  rw [Fin.prod_univ_five, e4, e5]
  linear_combination -x ^ 4 * h1 + x ^ 3 * h2 - x ^ 2 * h3

theorem IsB.root {v : Fin 5 → K} (h : IsB v) (i : Fin 5) : v i ^ 5 + e4 v * v i - e5 v = 0 := by
  rw [← h.prod_sub]; exact prod_eq_zero (mem_univ i) (sub_self _)

theorem IsB.e4_comp {v : Fin 5 → K} (h : IsB v) (g : Perm (Fin 5)) : e4 (v ∘ g) = e4 v := by
  have h1 := (h.comp g).prod_sub 1
  have h2 := h.prod_sub 1
  have h3 : ∏ i, (1 - (v ∘ g) i) = ∏ i, (1 - v i) := Equiv.prod_comp g fun i => 1 - v i
  rw [h3, h2, e5_comp] at h1
  linear_combination -h1

theorem IsB.eq_zero {v : Fin 5 → K} (h : IsB v) (h4 : e4 v = 0) (h5 : e5 v = 0) : v = 0 := by
  funext i
  have := h.root i
  rw [h4, h5] at this
  exact pow_eq_zero_iff (n := 5) (by norm_num) |>.1 (by linear_combination this)

/-- A double root determines the quintic. -/
theorem IsB.of_eq {v : Fin 5 → K} (h : IsB v) {i j : Fin 5} (hij : i ≠ j) (he : v i = v j) :
    e4 v = -5 * v i ^ 4 ∧ e5 v = -4 * v i ^ 5 := by
  obtain ⟨h1, h2, h3⟩ := h.sigma
  have h4 : e4 v = -5 * v i ^ 4 := by
    have hd : (0 : K) = 5 * v i ^ 4 + e4 v := by
      have : (0 : K) = ∏ k ∈ univ.erase i, (v i - v k) :=
        (prod_eq_zero (mem_erase.2 ⟨hij.symm, mem_univ j⟩) (sub_eq_zero.2 he)).symm
      rw [this]
      clear hij he this
      fin_cases i
      · rw [show (univ.erase (⟨0, by decide⟩ : Fin 5)) = {1, 2, 3, 4} by decide]
        simp [prod_insert, e4]
        linear_combination -4 * v 0 ^ 3 * h1 + 3 * v 0 ^ 2 * h2 - 2 * v 0 * h3
      · rw [show (univ.erase (⟨1, by decide⟩ : Fin 5)) = {0, 2, 3, 4} by decide]
        simp [prod_insert, e4]
        linear_combination -4 * v 1 ^ 3 * h1 + 3 * v 1 ^ 2 * h2 - 2 * v 1 * h3
      · rw [show (univ.erase (⟨2, by decide⟩ : Fin 5)) = {0, 1, 3, 4} by decide]
        simp [prod_insert, e4]
        linear_combination -4 * v 2 ^ 3 * h1 + 3 * v 2 ^ 2 * h2 - 2 * v 2 * h3
      · rw [show (univ.erase (⟨3, by decide⟩ : Fin 5)) = {0, 1, 2, 4} by decide]
        simp [prod_insert, e4]
        linear_combination -4 * v 3 ^ 3 * h1 + 3 * v 3 ^ 2 * h2 - 2 * v 3 * h3
      · rw [show (univ.erase (⟨4, by decide⟩ : Fin 5)) = {0, 1, 2, 3} by decide]
        simp [prod_insert, e4]
        linear_combination -4 * v 4 ^ 3 * h1 + 3 * v 4 ^ 2 * h2 - 2 * v 4 * h3
    linear_combination -hd
  refine ⟨h4, ?_⟩
  have := h.root i
  rw [h4] at this
  linear_combination -this

theorem IsB.injective {v : Fin 5 → K} (h : IsB v) (hPQ : formP v ≠ formQ v) : Function.Injective v := by
  intro i j he
  by_contra hij
  obtain ⟨h4, h5⟩ := h.of_eq hij he
  exact hPQ (by rw [formP, formQ, h4, h5]; ring)

theorem exists_perm3 : ∀ i j m : Fin 5, i ≠ j → i ≠ m → j ≠ m →
    ∃ g : Perm (Fin 5), g 0 = i ∧ g 1 = j ∧ g 2 = m := by decide +kernel

/-- Two pairs of equal coordinates coincide. -/
theorem IsB.pair {v : Fin 5 → K} (h : IsB v) (hv : v ≠ 0) {i j k l : Fin 5} (hij : i ≠ j)
    (he : v i = v j) (hkl : k ≠ l) (hf : v k = v l) : (k = i ∨ k = j) ∧ (l = i ∨ l = j) := by
  obtain ⟨h4, h5⟩ := h.of_eq hij he
  obtain ⟨h4', h5'⟩ := h.of_eq hkl hf
  have hi : v i ≠ 0 := fun h0 => hv (h.eq_zero (by rw [h4, h0]; ring) (by rw [h5, h0]; ring))
  have e4' : v k ^ 4 = v i ^ 4 :=
    mul_left_cancel₀ (show (-5 : K) ≠ 0 from neg_ne_zero.2 (by exact_mod_cast (by decide : (5:ℕ) ≠ 0))) (h4'.symm.trans h4)
  have e5' : v k ^ 5 = v i ^ 5 :=
    mul_left_cancel₀ (show (-4 : K) ≠ 0 from neg_ne_zero.2 (by exact_mod_cast (by decide : (4:ℕ) ≠ 0))) (h5'.symm.trans h5)
  have hki : v k = v i := by
    refine mul_left_cancel₀ (pow_ne_zero 4 hi) ?_
    linear_combination e5' - v k * e4'
  -- three equal coordinates are zero
  have key : ∀ m, v m = v i → m = i ∨ m = j := by
    intro m hm
    by_contra hn
    push_neg at hn
    obtain ⟨h1, h2, h3⟩ := h.sigma
    have : 10 * v i ^ 3 = 0 := by
      obtain ⟨g, rfl, rfl, rfl⟩ := exists_perm3 i j m hij hn.1.symm hn.2.symm
      obtain ⟨h1, h2, h3⟩ := (h.comp g).sigma
      simp only [Function.comp_apply] at h1 h2 h3
      rw [← he, hm] at h1 h2 h3
      linear_combination (6 * v (g 0) ^ 2) * h1 - 3 * v (g 0) * h2 + h3
    rcases mul_eq_zero.1 this with h0 | h0
    · exact absurd h0 (by exact_mod_cast (by decide : (10:ℕ) ≠ 0))
    · exact hi (pow_eq_zero_iff (by norm_num) |>.1 h0)
  exact ⟨key k hki, key l (hf ▸ hki)⟩

/-- At most one permutation besides the identity fixes a nonzero solution. -/
theorem IsB.fix {v : Fin 5 → K} (h : IsB v) (hv : v ≠ 0) :
    ∃ τ : Perm (Fin 5), ∀ g : Perm (Fin 5), v ∘ g = v → g = 1 ∨ g = τ := by
  by_cases hinj : Function.Injective v
  · exact ⟨1, fun g hg => .inl (Equiv.ext fun i => hinj (congrFun hg i))⟩
  rw [Function.Injective] at hinj
  push_neg at hinj
  obtain ⟨i, j, he, hij⟩ := hinj
  refine ⟨swap i j, fun g hg => ?_⟩
  have hout : ∀ k, k ≠ i → k ≠ j → g k = k := by
    intro k hi hj
    by_contra hk
    exact ((h.pair hv hij he hk (congrFun hg k)).2).elim hi hj
  have hii : g i = i ∨ g i = j := by
    by_cases hk : g i = i
    · exact .inl hk
    · exact (h.pair hv hij he hk (congrFun hg i)).1
  have hjj : g j = i ∨ g j = j := by
    by_cases hk : g j = j
    · exact .inr hk
    · exact (h.pair hv hij he hk (congrFun hg j)).1
  rcases hii with hi | hi
  · left
    have hj : g j = j := hjj.resolve_left fun h' => hij (g.injective (hi.trans h'.symm))
    ext k : 1
    by_cases h1 : k = i
    · rw [h1]; exact hi
    by_cases h2 : k = j
    · rw [h2]; exact hj
    exact hout k h1 h2
  · right
    have hj : g j = i := hjj.resolve_right fun h' => hij (g.injective (hi.trans h'.symm))
    ext k : 1
    by_cases h1 : k = i
    · rw [h1, hi, swap_apply_left]
    by_cases h2 : k = j
    · rw [h2, hj, swap_apply_right]
    rw [hout k h1 h2, swap_apply_of_ne_of_ne h1 h2]

omit [IsDomain K] [CharZero K] in
/-- The product over all ordered pairs is the square of the product over the unordered ones. -/
theorem prod_diff (a b c d e : K) :
    ((a - b) * (a - c) * (a - d) * (a - e) * (b - c) * (b - d) * (b - e) * (c - d) * (c - e) *
      (d - e)) ^ 2 = (a - b) * (a - c) * (a - d) * (a - e) * ((b - a) * (b - c) * (b - d) * (b - e)) *
      ((c - a) * (c - b) * (c - d) * (c - e)) * ((d - a) * (d - b) * (d - c) * (d - e)) *
      ((e - a) * (e - b) * (e - c) * (e - d)) := by
  rw [← neg_sub a b, ← neg_sub a c, ← neg_sub a d, ← neg_sub a e, ← neg_sub b c, ← neg_sub b d,
    ← neg_sub b e, ← neg_sub c d, ← neg_sub c e, ← neg_sub d e]
  generalize a - b = x1, a - c = x2, a - d = x3, a - e = x4, b - c = x5, b - d = x6, b - e = x7,
    c - d = x8, c - e = x9, d - e = x10
  ring

/-- **Discriminant.** -/
theorem IsB.delta_sq {v : Fin 5 → K} (h : IsB v) (h5 : e5 v ≠ 0) : delta v ^ 2 = formQ v - formP v := by
  obtain ⟨h1, h2, h3⟩ := h.sigma
  have d : ∀ x a b c d : K, x + a + b + c + d = 0 →
      x * a + x * b + x * c + x * d + a * b + a * c + a * d + b * c + b * d + c * d = 0 →
      x * a * b + x * a * c + x * a * d + x * b * c + x * b * d + x * c * d + a * b * c + a * b * d +
        a * c * d + b * c * d = 0 →
      (x - a) * (x - b) * (x - c) * (x - d) = 5 * x ^ 4 + (a * b * c * d + x * b * c * d +
        x * a * c * d + x * a * b * d + x * a * b * c) := by
    intro x a b c d h1 h2 h3
    linear_combination -4 * x ^ 3 * h1 + 3 * x ^ 2 * h2 - 2 * x * h3
  have p0 := d (v 0) (v 1) (v 2) (v 3) (v 4) (by linear_combination h1) (by linear_combination h2) (by linear_combination h3)
  have p1 := d (v 1) (v 0) (v 2) (v 3) (v 4) (by linear_combination h1) (by linear_combination h2) (by linear_combination h3)
  have p2 := d (v 2) (v 0) (v 1) (v 3) (v 4) (by linear_combination h1) (by linear_combination h2) (by linear_combination h3)
  have p3 := d (v 3) (v 0) (v 1) (v 2) (v 4) (by linear_combination h1) (by linear_combination h2) (by linear_combination h3)
  have p4 := d (v 4) (v 0) (v 1) (v 2) (v 3) (by linear_combination h1) (by linear_combination h2) (by linear_combination h3)
  have q : ∀ i, v i * (5 * v i ^ 4 + e4 v) = 5 * e5 v - 4 * e4 v * v i := fun i => by
    linear_combination 5 * h.root i
  have hd : delta v ^ 2 = (5 * v 0 ^ 4 + e4 v) * (5 * v 1 ^ 4 + e4 v) * (5 * v 2 ^ 4 + e4 v) *
      (5 * v 3 ^ 4 + e4 v) * (5 * v 4 ^ 4 + e4 v) := by
    have E : ∀ x a b c d s : K, (x - a) * (x - b) * (x - c) * (x - d) = 5 * x ^ 4 + s → s = e4 v →
        5 * x ^ 4 + e4 v = (x - a) * (x - b) * (x - c) * (x - d) := fun _ _ _ _ _ _ h1 h2 => by rw [h1, h2]
    rw [E _ _ _ _ _ _ p0 (by unfold e4; ring), E _ _ _ _ _ _ p1 (by unfold e4; ring),
      E _ _ _ _ _ _ p2 (by unfold e4; ring), E _ _ _ _ _ _ p3 (by unfold e4; ring),
      E _ _ _ _ _ _ p4 (by unfold e4; ring), delta]
    exact prod_diff _ _ _ _ _
  have hr : (5 * e5 v - 4 * e4 v * v 0) * (5 * e5 v - 4 * e4 v * v 1) * (5 * e5 v - 4 * e4 v * v 2) *
      (5 * e5 v - 4 * e4 v * v 3) * (5 * e5 v - 4 * e4 v * v 4) =
      (5 * e5 v) ^ 5 + e4 v * (5 * e5 v) * (4 * e4 v) ^ 4 - e5 v * (4 * e4 v) ^ 5 := by
    have k : ∀ X Y : K, (X - Y * v 0) * (X - Y * v 1) * (X - Y * v 2) * (X - Y * v 3) * (X - Y * v 4) =
        X ^ 5 + e4 v * X * Y ^ 4 - e5 v * Y ^ 5 := fun X Y => by
      rw [e4, e5]; linear_combination -X ^ 4 * Y * h1 + X ^ 3 * Y ^ 2 * h2 - X ^ 2 * Y ^ 3 * h3
    exact k _ _
  rw [← q 0, ← q 1, ← q 2, ← q 3, ← q 4] at hr
  refine mul_left_cancel₀ h5 ?_
  rw [hd, formP, formQ]
  have h5' : e5 v = v 0 * v 1 * v 2 * v 3 * v 4 := rfl
  calc _ = v 0 * (5 * v 0 ^ 4 + e4 v) * (v 1 * (5 * v 1 ^ 4 + e4 v)) * (v 2 * (5 * v 2 ^ 4 + e4 v)) *
      (v 3 * (5 * v 3 ^ 4 + e4 v)) * (v 4 * (5 * v 4 ^ 4 + e4 v)) := by
        nth_rewrite 1 [h5']
        generalize 5 * v 0 ^ 4 + e4 v = a, 5 * v 1 ^ 4 + e4 v = b, 5 * v 2 ^ 4 + e4 v = c,
          5 * v 3 ^ 4 + e4 v = d, 5 * v 4 ^ 4 + e4 v = e
        ring
    _ = _ := by rw [hr]; ring

/-- **The coefficients determine the roots up to order.** -/
theorem IsB.exists_perm [DecidableEq K] {v w : Fin 5 → K} (h : IsB v) (h' : IsB w) (h4 : e4 w = e4 v)
    (h5 : e5 w = e5 v) : ∃ g : Perm (Fin 5), w = v ∘ g := by
  have hp : ∏ i, (Polynomial.X - Polynomial.C (w i)) = ∏ i, (Polynomial.X - Polynomial.C (v i)) := by
    haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
    refine Polynomial.funext fun x => ?_
    simp only [Polynomial.eval_prod, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]
    rw [h.prod_sub, h'.prod_sub, h4, h5]
  have hr := congrArg Polynomial.roots hp
  have hc : ∀ u : Fin 5 → K, (∏ i, (Polynomial.X - Polynomial.C (u i))).roots = univ.val.map u := fun u => by
    rw [← Polynomial.roots_multiset_prod_X_sub_C (univ.val.map u), Multiset.map_map]; rfl
  rw [hc, hc] at hr
  have hcard : ∀ x : K, Fintype.card {i // w i = x} = Fintype.card {i // v i = x} := fun x => by
    have h1 := congrArg (Multiset.count x) hr
    simp only [Multiset.count_map] at h1
    simp only [Fintype.card_subtype, card_def, filter_val, eq_comm (b := x)]
    exact h1
  have hex : ∀ x : K, Nonempty ({i // w i = x} ≃ {i // v i = x}) := fun x => ⟨Fintype.equivOfCardEq (hcard x)⟩
  haveI := hex
  obtain ⟨F⟩ : Nonempty (∀ x : K, {i // w i = x} ≃ {i // v i = x}) := inferInstance
  exact ⟨ofFiberEquiv F, funext fun i => (ofFiberEquiv_map F i).symm⟩

end QOU.Brings.QuinticRoots
