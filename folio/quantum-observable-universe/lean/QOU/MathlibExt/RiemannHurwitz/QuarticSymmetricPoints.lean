import QOU.MathlibExt.RiemannHurwitz.QuarticFlexes

/-!
# The points of a quartic `𝒞_t` that are fixed by a symmetry

Let `E = k(x, y)` be the function field of `x⁴ + y⁴ + 1 + t (x² y² + y² + x²) = 0`, of genus 3. The
weight of the point `p` is found at three kinds of points:

* `weight_zero`: `y(p) = 0`. The weight is 0 if `t ≠ 0`, and 2 if `t = 0`.
* `weight_diag`: `x(p) = y(p) = a`. The weight is 0 if `t ≠ 3`, and 2 if `t = 3`, `a² = -1`.
* `weight_cube`: `x(p) = ζ`, `y(p) = ζ²` with `ζ² + ζ + 1 = 0`. The weight is 0.

These are the points fixed by a sign change, by a transposition and by a cyclic permutation of the
coordinates. The source lists in Remark 4.1 the Weierstrass points of the curve with `t = 3`; that
list is not used here.

## Why

At each of these points there are combinations `A`, `B` of `1, x, y` that vanish there, with
`A · U + Bⁿ · V = 0`, where `U` and `V` have values different from 0. So `ord A = n · ord B`, and
the
weight is `n - 2` (`weight_of_orders`). For the sign change, `A = x - a` and `B = y`; for the
transposition, `A = x + y - 2a` and `B = x - y`; for the cyclic permutation, `A = x + y + 1` and
`B = ζ x + ζ² y + 1`. In the last case `n = 2` for every `t`.

-- Ref: [reyes-carocca-2022] Reyes-Carocca, §4, Theorem 2.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain

namespace RiemannRoch.KleinFourQuartic

/-- The quartic in the coordinates of the cyclic permutation. -/
theorem cube_identity {R : Type*} [CommRing R] {t x y z : R} (hz : z ^ 2 + z + 1 = 0)
    (h : x ^ 4 + y ^ 4 + 1 + t * (x ^ 2 * y ^ 2 + y ^ 2 + x ^ 2) = 0) :
    (x + y + 1) * (3 * (x + y + 1) ^ 3 +
      12 * ((x + y + 1) * (z * x + z ^ 2 * y + 1) * (z ^ 2 * x + z * y + 1)) + (t - 2) *
      ((x + y + 1) ^ 3 + -2 * (z * x + z ^ 2 * y + 1) ^ 3 + -2 * (z ^ 2 * x + z * y + 1) ^ 3)) +
      (z * x + z ^ 2 * y + 1) ^ 2 * (3 * (t + 2) * (z ^ 2 * x + z * y + 1) ^ 2) = 0 := by
  linear_combination 27 * h + (
    t * x ^ 4 * z ^ 4 - t * x ^ 4 * z ^ 3 - t * x ^ 4 * z + t * x ^ 4 + 6 * t * x ^ 3 * y
    * z ^ 5 - 8 * t * x ^ 3 * y * z ^ 4 + 2 * t * x ^ 3 * y * z ^ 3 - 4 * t * x ^ 3 * y *
    z + 4 * t * x ^ 3 * y - 2 * t * x ^ 3 * z ^ 4 + 8 * t * x ^ 3 * z ^ 3 - 6 * t * x ^ 3
    * z ^ 2 - 4 * t * x ^ 3 * z + 4 * t * x ^ 3 + 3 * t * x ^ 2 * y ^ 2 * z ^ 6 - 3 * t *
    x ^ 2 * y ^ 2 * z ^ 5 + 12 * t * x ^ 2 * y ^ 2 * z ^ 4 - 21 * t * x ^ 2 * y ^ 2 * z ^
    3 + 21 * t * x ^ 2 * y ^ 2 * z - 21 * t * x ^ 2 * y ^ 2 + 6 * t * x ^ 2 * y * z ^ 4 -
    6 * t * x ^ 2 * y * z ^ 2 - 12 * t * x ^ 2 * y * z + 12 * t * x ^ 2 * y - 3 * t * x ^
    2 * z ^ 2 + 15 * t * x ^ 2 * z - 21 * t * x ^ 2 + 6 * t * x * y ^ 3 * z ^ 5 - 8 * t *
    x * y ^ 3 * z ^ 4 + 2 * t * x * y ^ 3 * z ^ 3 - 4 * t * x * y ^ 3 * z + 4 * t * x * y
    ^ 3 + 6 * t * x * y ^ 2 * z ^ 4 - 6 * t * x * y ^ 2 * z ^ 2 - 12 * t * x * y ^ 2 * z +
    12 * t * x * y ^ 2 + 12 * t * x * y * z ^ 2 - 24 * t * x * y * z + 12 * t * x * y + t
    * y ^ 4 * z ^ 4 - t * y ^ 4 * z ^ 3 - t * y ^ 4 * z + t * y ^ 4 - 2 * t * y ^ 3 * z ^
    4 + 8 * t * y ^ 3 * z ^ 3 - 6 * t * y ^ 3 * z ^ 2 - 4 * t * y ^ 3 * z + 4 * t * y ^ 3
    - 3 * t * y ^ 2 * z ^ 2 + 15 * t * y ^ 2 * z - 21 * t * y ^ 2 + 10 * x ^ 4 * z ^ 4 -
    10 * x ^ 4 * z ^ 3 + 26 * x ^ 4 * z - 26 * x ^ 4 + 12 * x ^ 3 * y * z ^ 5 - 8 * x ^ 3
    * y * z ^ 4 + 20 * x ^ 3 * y * z ^ 3 + 12 * x ^ 3 * y * z ^ 2 - 4 * x ^ 3 * y * z + 4
    * x ^ 3 * y + 4 * x ^ 3 * z ^ 4 + 8 * x ^ 3 * z ^ 3 + 12 * x ^ 3 * z ^ 2 + 8 * x ^ 3 *
    z + 4 * x ^ 3 + 6 * x ^ 2 * y ^ 2 * z ^ 6 - 6 * x ^ 2 * y ^ 2 * z ^ 5 + 24 * x ^ 2 * y
    ^ 2 * z ^ 4 + 6 * x ^ 2 * y ^ 2 * z ^ 3 + 24 * x ^ 2 * y ^ 2 * z ^ 2 - 6 * x ^ 2 * y ^
    2 * z + 6 * x ^ 2 * y ^ 2 + 12 * x ^ 2 * y * z ^ 4 + 24 * x ^ 2 * y * z ^ 3 + 36 * x ^
    2 * y * z ^ 2 + 24 * x ^ 2 * y * z + 12 * x ^ 2 * y + 18 * x ^ 2 * z ^ 2 + 18 * x ^ 2
    * z + 18 * x ^ 2 + 12 * x * y ^ 3 * z ^ 5 - 8 * x * y ^ 3 * z ^ 4 + 20 * x * y ^ 3 * z
    ^ 3 + 12 * x * y ^ 3 * z ^ 2 - 4 * x * y ^ 3 * z + 4 * x * y ^ 3 + 12 * x * y ^ 2 * z
    ^ 4 + 24 * x * y ^ 2 * z ^ 3 + 36 * x * y ^ 2 * z ^ 2 + 24 * x * y ^ 2 * z + 12 * x *
    y ^ 2 + 36 * x * y * z ^ 2 + 36 * x * y * z + 36 * x * y + 36 * x + 10 * y ^ 4 * z ^ 4
    - 10 * y ^ 4 * z ^ 3 + 26 * y ^ 4 * z - 26 * y ^ 4 + 4 * y ^ 3 * z ^ 4 + 8 * y ^ 3 * z
    ^ 3 + 12 * y ^ 3 * z ^ 2 + 8 * y ^ 3 * z + 4 * y ^ 3 + 18 * y ^ 2 * z ^ 2 + 18 * y ^ 2
    * z + 18 * y ^ 2 + 36 * y) * hz

section valuation

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E] {ν : E → ℤ}
  (h : IsNormVal ν) (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k E c) = 0)
include h hk

theorem near_zero_of_value {f : E} {a : k} (hf : Near ν 1 (f - algebraMap k E a)) : Near ν 0 f := by
  have := Near.add h (hf.mono (by norm_num)) (Near.const h hk a)
  rwa [sub_add_cancel] at this

theorem value_add {f g : E} {a b : k} (hf : Near ν 1 (f - algebraMap k E a))
    (hg : Near ν 1 (g - algebraMap k E b)) : Near ν 1 (f + g - algebraMap k E (a + b)) := by
  have := Near.add h hf hg
  rwa [show f - algebraMap k E a + (g - algebraMap k E b) = f + g - algebraMap k E (a + b) by
    rw [map_add]; ring] at this

theorem value_mul {f g : E} {a b : k} (hf : Near ν 1 (f - algebraMap k E a))
    (hg : Near ν 1 (g - algebraMap k E b)) : Near ν 1 (f * g - algebraMap k E (a * b)) := by
  have := Near.add h (Near.mul_left h (near_zero_of_value h hk hf) hg)
    (Near.mul_left h (Near.const h hk b) hf)
  rwa [show f * (g - algebraMap k E b) + algebraMap k E b * (f - algebraMap k E a) =
    f * g - algebraMap k E (a * b) by rw [map_mul]; ring] at this

theorem value_const (a : k) : Near ν 1 (algebraMap k E a - algebraMap k E a) :=
  .inl (sub_self _)

theorem value_pow {f : E} {a : k} (hf : Near ν 1 (f - algebraMap k E a)) (n : ℕ) :
    Near ν 1 (f ^ n - algebraMap k E (a ^ n)) := by
  induction n with
  | zero => rw [pow_zero, pow_zero, map_one, sub_self]; exact .inl rfl
  | succ n ih => rw [pow_succ, pow_succ]; exact value_mul h hk ih hf

/-- The values of the coordinates satisfy the equation. -/
theorem value_rel {t : k} {x y : E}
    (hrel : x ^ 4 + y ^ 4 + 1 + algebraMap k E t * (x ^ 2 * y ^ 2 + y ^ 2 + x ^ 2) = 0) {a b : k}
    (hx : Near ν 1 (x - algebraMap k E a)) (hy : Near ν 1 (y - algebraMap k E b)) :
    a ^ 4 + b ^ 4 + 1 + t * (a ^ 2 * b ^ 2 + b ^ 2 + a ^ 2) = 0 := by
  have h1 := value_add h hk (value_add h hk (value_add h hk (value_pow h hk hx 4)
    (value_pow h hk hy 4)) (value_const h hk 1)) (value_mul h hk (value_const h hk t)
      (value_add h hk (value_add h hk (value_mul h hk (value_pow h hk hx 2) (value_pow h hk hy 2))
        (value_pow h hk hy 2)) (value_pow h hk hx 2)))
  rw [map_one, hrel] at h1
  refine Near.value_unique (f := (0 : E)) h hk h1 ?_
  rw [map_zero, sub_zero]; exact .inl rfl

/-- `A · U + Bⁿ · V = 0` with units `U`, `V`. -/
theorem ord_eq_mul {A B U V : E} (hA : A ≠ 0) (hB : B ≠ 0) (n : ℕ) (hrel : A * U + B ^ n * V = 0)
    {u v : k} (hu : u ≠ 0) (hv : v ≠ 0) (hU : Near ν 1 (U - algebraMap k E u))
    (hV : Near ν 1 (V - algebraMap k E v)) : ν A = n * ν B := by
  obtain ⟨hU0, hU1⟩ := Near.ord_eq_zero h hk hu hU
  obtain ⟨hV0, hV1⟩ := Near.ord_eq_zero h hk hv hV
  have h1 : A * U = -(B ^ n * V) := by linear_combination hrel
  have h2 := congrArg ν h1
  rw [h.neg (mul_ne_zero (pow_ne_zero _ hB) hV0), h.mul _ _ hA hU0,
    h.mul _ _ (pow_ne_zero _ hB) hV0, h.pow hB, hU1, hV1, add_zero, add_zero] at h2
  exact h2

end valuation

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

theorem IsQuartic.comb_eq_zero (hg : genus k E = 3) {t : k} {x y : E} (h : IsQuartic k t x y)
    {a b c : k} (e : algebraMap k E a + algebraMap k E b * x + algebraMap k E c * y = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 := by
  have h1 := Fintype.linearIndependent_iff.1 (h.independent (by omega)) ![a, b, c] (by
    rw [Fin.sum_univ_three]
    simp only [Algebra.smul_def]
    change algebraMap k E a * 1 + algebraMap k E b * x + algebraMap k E c * y = 0
    rw [mul_one, e])
  exact ⟨h1 0, h1 1, h1 2⟩

/-- Two triples with the same span. -/
theorem span_eq_of {f g : Fin 3 → E} (h1 : ∀ i, ∃ a b c : k, f i =
      algebraMap k E a * g 0 + algebraMap k E b * g 1 + algebraMap k E c * g 2)
    (h2 : ∀ i, ∃ a b c : k, g i =
      algebraMap k E a * f 0 + algebraMap k E b * f 1 + algebraMap k E c * f 2) :
    Submodule.span k (Set.range f) = Submodule.span k (Set.range g) := by
  have aux : ∀ {f g : Fin 3 → E}, (∀ i, ∃ a b c : k, f i =
      algebraMap k E a * g 0 + algebraMap k E b * g 1 + algebraMap k E c * g 2) →
      Submodule.span k (Set.range f) ≤ Submodule.span k (Set.range g) := by
    intro f g h
    rw [Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    obtain ⟨a, b, c, e⟩ := h i
    rw [SetLike.mem_coe, e, ← Algebra.smul_def, ← Algebra.smul_def, ← Algebra.smul_def]
    have hs : ∀ j, g j ∈ Submodule.span k (Set.range g) := fun j => Submodule.subset_span ⟨j, rfl⟩
    exact add_mem (add_mem (Submodule.smul_mem _ _ (hs 0)) (Submodule.smul_mem _ _ (hs 1)))
      (Submodule.smul_mem _ _ (hs 2))
  exact le_antisymm (aux h1) (aux h2)

variable (hg : genus k E = 3) {t : k} {y : E} (h : IsQuartic k t (algebraMap k[X] E X) y)
  (p : Place (chart₁ k E) (chart₂ k E))
include hg h

/-- The weight at a point where `B`, and `A` of order `n · ord B`, vanish. -/
theorem weight_of_relation {A B U V : E} (hA : A ≠ 0) (hB : B ≠ 0) {n : ℕ} (hn : 2 ≤ n)
    (hspan : Submodule.span k (Set.range ![1, B, A]) =
      Submodule.span k (Set.range ![1, algebraMap k[X] E X, y]))
    (hrel : A * U + B ^ n * V = 0) (hB1 : Near (pord p) 1 B) {u v : k} (hu : u ≠ 0) (hv : v ≠ 0)
    (hU : Near (pord p) 1 (U - algebraMap k E u)) (hV : Near (pord p) 1 (V - algebraMap k E v)) :
    (weierstrassWeight k E p : ℤ) = n - 2 := by
  have hν := isNormVal_pord p
  have h1 := hB1.resolve_left hB
  refine weight_of_orders hg h p one_ne_zero hB hA hspan (m := pord p B) (by omega) hn ?_ ?_
  · rw [hν.one, zero_add]
  · rw [hν.one, zero_add]; exact ord_eq_mul hν (pord_const' p) hA hB n hrel hu hv hU hV

/-- **The points with `y = 0`.** -/
theorem weight_zero {a : k} (hx : Near (pord p) 1 (algebraMap k[X] E X - algebraMap k E a))
    (hy : Near (pord p) 1 y) :
    (t ≠ 0 → weierstrassWeight k E p = 0) ∧ (t = 0 → weierstrassWeight k E p = 2) := by
  set x := algebraMap k[X] E X
  have hν := isNormVal_pord p
  have hc := pord_const' (k := k) p
  have hy' : Near (pord p) 1 (y - algebraMap k E 0) := by rwa [map_zero, sub_zero]
  have ha := value_rel hν hc h.rel hx hy'
  have ha' : a ^ 4 + t * a ^ 2 + 1 = 0 := by linear_combination ha
  have haE : algebraMap k E a ^ 4 + algebraMap k E t * algebraMap k E a ^ 2 + 1 = 0 := by
    have := congrArg (algebraMap k E) ha'
    simpa only [map_add, map_mul, map_pow, map_one, map_zero] using this
  have hA : x - algebraMap k E a ≠ 0 := fun h0 => h.trans (by
    rw [sub_eq_zero.1 h0]; exact isAlgebraic_algebraMap a)
  have hspan : Submodule.span k (Set.range ![1, y, x - algebraMap k E a]) =
      Submodule.span k (Set.range ![1, x, y]) := by
    refine span_eq_of (fun i => ?_) (fun i => ?_)
    · fin_cases i
      · exact ⟨1, 0, 0, by simp⟩
      · exact ⟨0, 0, 1, by simp⟩
      · exact ⟨-a, 1, 0, by simp; ring⟩
    · fin_cases i
      · exact ⟨1, 0, 0, by simp⟩
      · exact ⟨a, 0, 1, by simp⟩
      · exact ⟨0, 1, 0, by simp⟩
  have ha0 : a ≠ 0 := by rintro rfl; norm_num at ha'
  have hu : 2 * a * (2 * a ^ 2 + t) ≠ 0 := by
    refine mul_ne_zero (mul_ne_zero two_ne_zero ha0) fun h0 => ?_
    have h1 : (t - 2) * (t + 2) = 0 := by linear_combination (2 * a ^ 2 + t) * h0 - 4 * ha'
    rcases mul_eq_zero.1 h1 with h2 | h2
    · exact h.ne₂ (sub_eq_zero.1 h2)
    · exact h.ne₃ (eq_neg_of_add_eq_zero_left h2)
  have hU : Near (pord p) 1 ((x + algebraMap k E a) * (x ^ 2 + algebraMap k E (a ^ 2) +
      algebraMap k E t) - algebraMap k E (2 * a * (2 * a ^ 2 + t))) := by
    rw [show 2 * a * (2 * a ^ 2 + t) = (a + a) * (a ^ 2 + a ^ 2 + t) by ring]
    exact value_mul hν hc (value_add hν hc hx (value_const hν hc a)) (value_add hν hc
      (value_add hν hc (value_pow hν hc hx 2) (value_const hν hc _)) (value_const hν hc t))
  refine ⟨fun ht => ?_, fun ht => ?_⟩
  swap
  · subst ht
    have := weight_of_relation hg h p hA h.y_ne_zero (n := 4) (by norm_num) hspan
      (U := (x + algebraMap k E a) * (x ^ 2 + algebraMap k E (a ^ 2) + algebraMap k E 0))
      (V := algebraMap k E 1) (by
        have hrel := h.rel
        rw [map_zero] at hrel haE ⊢
        rw [map_pow, map_one]
        linear_combination hrel - haE) hy hu one_ne_zero hU (value_const hν hc 1)
    push_cast at this
    omega
  · have hv : t * (a ^ 2 + 1) ≠ 0 := by
      refine mul_ne_zero ht fun h0 => h.ne₂ ?_
      linear_combination (a ^ 2 + t - 1) * h0 - ha'
    have hV : Near (pord p) 1 (y ^ 2 + algebraMap k E t * (x ^ 2 + algebraMap k E 1) -
        algebraMap k E (t * (a ^ 2 + 1))) := by
      rw [show t * (a ^ 2 + 1) = 0 ^ 2 + t * (a ^ 2 + 1) by ring]
      exact value_add hν hc (value_pow hν hc hy' 2) (value_mul hν hc (value_const hν hc t)
        (value_add hν hc (value_pow hν hc hx 2) (value_const hν hc 1)))
    have := weight_of_relation hg h p hA h.y_ne_zero (n := 2) le_rfl hspan
      (U := (x + algebraMap k E a) * (x ^ 2 + algebraMap k E (a ^ 2) + algebraMap k E t))
      (V := y ^ 2 + algebraMap k E t * (x ^ 2 + algebraMap k E 1)) (by
        rw [map_pow, map_one]
        linear_combination h.rel - haE) hy hu hv hU hV
    push_cast at this
    omega

/-- **The points with `x = y`.** -/
theorem weight_diag {a : k} (hx : Near (pord p) 1 (algebraMap k[X] E X - algebraMap k E a))
    (hy : Near (pord p) 1 (y - algebraMap k E a)) :
    (t ≠ 3 → weierstrassWeight k E p = 0) ∧
      (t = 3 → a ^ 2 = -1 → weierstrassWeight k E p = 2) := by
  set x := algebraMap k[X] E X
  have hν := isNormVal_pord p
  have hc := pord_const' (k := k) p
  have ha := value_rel hν hc h.rel hx hy
  have ha' : (t + 2) * a ^ 4 + 2 * t * a ^ 2 + 1 = 0 := by linear_combination ha
  have haE : (algebraMap k E t + 2) * algebraMap k E a ^ 4 +
      2 * algebraMap k E t * algebraMap k E a ^ 2 + 1 = 0 := by
    have := congrArg (algebraMap k E) ha'
    simpa only [map_add, map_mul, map_pow, map_one, map_zero, map_ofNat] using this
  have hA : x + y - algebraMap k E (2 * a) ≠ 0 := fun h0 => by
    have := (h.comb_eq_zero hg (a := -(2 * a)) (b := 1) (c := 1) (by
      rw [map_neg, map_one]; linear_combination h0)).2.1
    exact one_ne_zero this
  have hB : x - y ≠ 0 := fun h0 => by
    have := (h.comb_eq_zero hg (a := 0) (b := 1) (c := -1) (by
      rw [map_zero, map_neg, map_one]; linear_combination h0)).2.1
    exact one_ne_zero this
  have hspan : Submodule.span k (Set.range ![1, x - y, x + y - algebraMap k E (2 * a)]) =
      Submodule.span k (Set.range ![1, x, y]) := by
    have h2 : (2 : E) ≠ 0 := by
      have := (_root_.map_ne_zero (algebraMap k E)).2 (two_ne_zero (α := k))
      rwa [map_ofNat] at this
    refine span_eq_of (fun i => ?_) (fun i => ?_)
    · fin_cases i
      · exact ⟨1, 0, 0, by simp⟩
      · exact ⟨0, 1, -1, by simp; ring⟩
      · exact ⟨-(2 * a), 1, 1, by simp; ring⟩
    · fin_cases i
      · exact ⟨1, 0, 0, by simp⟩
      · refine ⟨a, 1 / 2, 1 / 2, ?_⟩
        change x = algebraMap k E a * 1 + algebraMap k E (1 / 2) * (x - y) +
          algebraMap k E (1 / 2) * (x + y - algebraMap k E (2 * a))
        rw [map_div₀, map_one, map_ofNat, map_mul, map_ofNat, one_div]
        linear_combination (-(x - algebraMap k E a)) * mul_inv_cancel₀ h2
      · refine ⟨a, -(1 / 2), 1 / 2, ?_⟩
        change y = algebraMap k E a * 1 + algebraMap k E (-(1 / 2)) * (x - y) +
          algebraMap k E (1 / 2) * (x + y - algebraMap k E (2 * a))
        rw [map_neg, map_div₀, map_one, map_ofNat, map_mul, map_ofNat, one_div]
        linear_combination (-(y - algebraMap k E a)) * mul_inv_cancel₀ h2
  have hBv : Near (pord p) 1 (x - y - algebraMap k E 0) := by
    have := Near.sub hν hx hy
    rwa [sub_sub_sub_cancel_right, ← sub_zero (x - y), ← map_zero (algebraMap k E)] at this
  have hB1 : Near (pord p) 1 (x - y) := by rwa [map_zero, sub_zero] at hBv
  have hP : Near (pord p) 1 (x + y - algebraMap k E (2 * a)) := by
    rw [two_mul]; exact value_add hν hc hx hy
  have ha0 : a ≠ 0 := by rintro rfl; norm_num at ha'
  have hu : 2 * (2 * a) * (8 * (a ^ 2 * (t + 2) + t)) ≠ 0 := by
    refine mul_ne_zero (mul_ne_zero two_ne_zero (mul_ne_zero two_ne_zero ha0))
      (mul_ne_zero (by norm_num) fun h0 => ?_)
    have h1 : (t - 2) * (t + 1) = 0 := by
      linear_combination (a ^ 2 * (t + 2) + t) * h0 - (t + 2) * ha'
    rcases mul_eq_zero.1 h1 with h2 | h2
    · exact h.ne₂ (sub_eq_zero.1 h2)
    · exact h.ne₁ (eq_neg_of_add_eq_zero_left h2)
  set P := x + y with hPdef
  have hU : Near (pord p) 1 ((P + algebraMap k E (2 * a)) *
      (algebraMap k E (t + 2) * (P ^ 2 + algebraMap k E (4 * a ^ 2)) + algebraMap k E (8 * t)) -
      algebraMap k E (2 * (2 * a) * (8 * (a ^ 2 * (t + 2) + t)))) := by
    rw [show 2 * (2 * a) * (8 * (a ^ 2 * (t + 2) + t)) =
      (2 * a + 2 * a) * ((t + 2) * ((2 * a) ^ 2 + 4 * a ^ 2) + 8 * t) by ring]
    exact value_mul hν hc (value_add hν hc hP (value_const hν hc _)) (value_add hν hc
      (value_mul hν hc (value_const hν hc _) (value_add hν hc (value_pow hν hc hP 2)
        (value_const hν hc _))) (value_const hν hc _))
  refine ⟨fun ht => ?_, fun ht ha1 => ?_⟩
  · have hv : 8 * (a ^ 2 * (6 - t) + t) ≠ 0 := by
      refine mul_ne_zero (by norm_num) fun h0 => ?_
      have h1 : (t - 3) * ((t - 2) * (t + 2)) = 0 := by
        have h3 : 3 * ((t - 3) * ((t - 2) * (t + 2))) = 0 := by
          linear_combination (6 - t) ^ 2 * ha' - ((t + 2) * (a ^ 2 * (6 - t) - t) +
            2 * t * (6 - t)) * h0
        exact (mul_eq_zero.1 h3).resolve_left (by norm_num)
      rcases mul_eq_zero.1 h1 with h2 | h2
      · exact ht (sub_eq_zero.1 h2)
      rcases mul_eq_zero.1 h2 with h2 | h2
      · exact h.ne₂ (sub_eq_zero.1 h2)
      · exact h.ne₃ (eq_neg_of_add_eq_zero_left h2)
    have hV : Near (pord p) 1 (algebraMap k E (12 - 2 * t) * P ^ 2 + algebraMap k E (8 * t) +
        algebraMap k E (t + 2) * (x - y) ^ 2 - algebraMap k E (8 * (a ^ 2 * (6 - t) + t))) := by
      rw [show 8 * (a ^ 2 * (6 - t) + t) = (12 - 2 * t) * (2 * a) ^ 2 + 8 * t +
        (t + 2) * 0 ^ 2 by ring]
      exact value_add hν hc (value_add hν hc (value_mul hν hc (value_const hν hc _)
        (value_pow hν hc hP 2)) (value_const hν hc _)) (value_mul hν hc (value_const hν hc _)
          (value_pow hν hc hBv 2))
    have := weight_of_relation hg h p hA hB (n := 2) le_rfl hspan
      (U := (P + algebraMap k E (2 * a)) *
        (algebraMap k E (t + 2) * (P ^ 2 + algebraMap k E (4 * a ^ 2)) + algebraMap k E (8 * t)))
      (V := algebraMap k E (12 - 2 * t) * P ^ 2 + algebraMap k E (8 * t) +
        algebraMap k E (t + 2) * (x - y) ^ 2) (by
        simp only [map_add, map_sub, map_mul, map_pow, map_ofNat]
        linear_combination 16 * h.rel - 16 * haE) hB1 hu hv hU hV
    push_cast at this
    omega
  · subst ht
    have ha1E : algebraMap k E a ^ 2 = -1 := by
      have := congrArg (algebraMap k E) ha1
      simpa only [map_pow, map_neg, map_one] using this
    have hU' : Near (pord p) 1 ((P + algebraMap k E (2 * a)) *
        (algebraMap k E (3 + 2) * (P ^ 2 + algebraMap k E (4 * a ^ 2)) + algebraMap k E (8 * 3)) +
        algebraMap k E 6 * (x - y) ^ 2 * (P + algebraMap k E (2 * a)) -
        algebraMap k E (2 * (2 * a) * (8 * (a ^ 2 * (3 + 2) + 3)))) := by
      rw [show 2 * (2 * a) * (8 * (a ^ 2 * (3 + 2) + 3)) =
        2 * (2 * a) * (8 * (a ^ 2 * (3 + 2) + 3)) + 6 * 0 ^ 2 * (2 * a + 2 * a) by ring]
      exact value_add hν hc hU (value_mul hν hc (value_mul hν hc (value_const hν hc 6)
        (value_pow hν hc hBv 2)) (value_add hν hc hP (value_const hν hc _)))
    have := weight_of_relation hg h p hA hB (n := 4) (by norm_num) hspan
      (U := (P + algebraMap k E (2 * a)) *
        (algebraMap k E (3 + 2) * (P ^ 2 + algebraMap k E (4 * a ^ 2)) + algebraMap k E (8 * 3)) +
        algebraMap k E 6 * (x - y) ^ 2 * (P + algebraMap k E (2 * a)))
      (V := algebraMap k E 5) (by
        have hrel := h.rel
        simp only [map_add, map_mul, map_pow, map_ofNat] at hrel haE ⊢
        linear_combination 16 * hrel - 16 * haE - 24 * (x - y) ^ 2 * ha1E) hB1 hu
      (show (5 : k) ≠ 0 by norm_num) hU' (value_const hν hc 5)
    push_cast at this
    omega

/-- **The points fixed by a cyclic permutation.** -/
theorem weight_cube {ζ : k} (hζ : ζ ^ 2 + ζ + 1 = 0)
    (hx : Near (pord p) 1 (algebraMap k[X] E X - algebraMap k E ζ))
    (hy : Near (pord p) 1 (y - algebraMap k E (ζ ^ 2))) : weierstrassWeight k E p = 0 := by
  set x := algebraMap k[X] E X
  have hν := isNormVal_pord p
  have hc := pord_const' (k := k) p
  have hζ0 : ζ ≠ 0 := by rintro rfl; norm_num at hζ
  have hζ1 : ζ ≠ 1 := by rintro rfl; norm_num at hζ
  have hζE : algebraMap k E ζ ^ 2 + algebraMap k E ζ + 1 = 0 := by
    have := congrArg (algebraMap k E) hζ
    simpa only [map_add, map_pow, map_one, map_zero] using this
  set A := algebraMap k E 1 * x + algebraMap k E 1 * y + algebraMap k E 1 with hAdef
  set B := algebraMap k E ζ * x + algebraMap k E (ζ ^ 2) * y + algebraMap k E 1 with hBdef
  set C := algebraMap k E (ζ ^ 2) * x + algebraMap k E ζ * y + algebraMap k E 1 with hCdef
  have hval : ∀ a b : k, Near (pord p) 1 (algebraMap k E a * x + algebraMap k E b * y +
      algebraMap k E 1 - algebraMap k E (a * ζ + b * ζ ^ 2 + 1)) := fun a b =>
    value_add hν hc (value_add hν hc (value_mul hν hc (value_const hν hc a) hx)
      (value_mul hν hc (value_const hν hc b) hy)) (value_const hν hc 1)
  have hAv : Near (pord p) 1 (A - algebraMap k E 0) := by
    have := hval 1 1; rwa [show 1 * ζ + 1 * ζ ^ 2 + 1 = 0 by linear_combination hζ] at this
  have hBv : Near (pord p) 1 (B - algebraMap k E 0) := by
    have := hval ζ (ζ ^ 2)
    rwa [show ζ * ζ + ζ ^ 2 * ζ ^ 2 + 1 = 0 by linear_combination (ζ ^ 2 - ζ + 1) * hζ] at this
  have hCv : Near (pord p) 1 (C - algebraMap k E 3) := by
    have := hval (ζ ^ 2) ζ
    rwa [show ζ ^ 2 * ζ + ζ * ζ ^ 2 + 1 = 3 by linear_combination (2 * ζ - 2) * hζ] at this
  have hA : A ≠ 0 := fun h0 => one_ne_zero (h.comb_eq_zero hg (a := 1) (b := 1) (c := 1) (by
    rw [hAdef] at h0; linear_combination h0)).1
  have hB : B ≠ 0 := fun h0 => one_ne_zero (h.comb_eq_zero hg (a := 1) (b := ζ) (c := ζ ^ 2) (by
    rw [hBdef] at h0; linear_combination h0)).1
  have hspan : Submodule.span k (Set.range ![1, B, A]) =
      Submodule.span k (Set.range ![1, x, y]) := by
    have hd : (ζ ^ 2 - ζ) ≠ 0 := by
      rw [show ζ ^ 2 - ζ = ζ * (ζ - 1) by ring]; exact mul_ne_zero hζ0 (sub_ne_zero.2 hζ1)
    have hdE : algebraMap k E ζ ^ 2 - algebraMap k E ζ ≠ 0 := by
      rw [← map_pow, ← map_sub]; exact (_root_.map_ne_zero _).2 hd
    refine span_eq_of (fun i => ?_) (fun i => ?_)
    · fin_cases i
      · exact ⟨1, 0, 0, by simp⟩
      · exact ⟨1, ζ, ζ ^ 2, by simp [hBdef]; ring⟩
      · exact ⟨1, 1, 1, by simp [hAdef]; ring⟩
    · fin_cases i
      · exact ⟨1, 0, 0, by simp⟩
      · refine ⟨(1 - ζ ^ 2) / (ζ ^ 2 - ζ), -1 / (ζ ^ 2 - ζ), ζ ^ 2 / (ζ ^ 2 - ζ), ?_⟩
        change x = algebraMap k E ((1 - ζ ^ 2) / (ζ ^ 2 - ζ)) * 1 +
          algebraMap k E (-1 / (ζ ^ 2 - ζ)) * B + algebraMap k E (ζ ^ 2 / (ζ ^ 2 - ζ)) * A
        rw [hAdef, hBdef]
        simp only [map_div₀, map_sub, map_pow, map_neg, map_one]
        rw [mul_one, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, ← add_div, eq_div_iff hdE]
        ring
      · refine ⟨(ζ - 1) / (ζ ^ 2 - ζ), 1 / (ζ ^ 2 - ζ), -ζ / (ζ ^ 2 - ζ), ?_⟩
        change y = algebraMap k E ((ζ - 1) / (ζ ^ 2 - ζ)) * 1 +
          algebraMap k E (1 / (ζ ^ 2 - ζ)) * B + algebraMap k E (-ζ / (ζ ^ 2 - ζ)) * A
        rw [hAdef, hBdef]
        simp only [map_div₀, map_sub, map_pow, map_neg, map_one]
        rw [mul_one, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, ← add_div, eq_div_iff hdE]
        ring
  have hu : (t - 2) * (-2 * 3 ^ 3) ≠ 0 :=
    mul_ne_zero (sub_ne_zero.2 h.ne₂) (by norm_num)
  have hv : 3 * (t + 2) * 3 ^ 2 ≠ 0 := mul_ne_zero (mul_ne_zero (by norm_num) fun h0 =>
    h.ne₃ (eq_neg_of_add_eq_zero_left h0)) (by norm_num)
  have := weight_of_relation hg h p hA hB (n := 2) le_rfl hspan
    (U := algebraMap k E 3 * A ^ 3 + algebraMap k E 12 * (A * B * C) + algebraMap k E (t - 2) *
      (A ^ 3 + algebraMap k E (-2) * B ^ 3 + algebraMap k E (-2) * C ^ 3))
    (V := algebraMap k E (3 * (t + 2)) * C ^ 2) (u := (t - 2) * (-2 * 3 ^ 3))
    (v := 3 * (t + 2) * 3 ^ 2) (by
      have := cube_identity hζE h.rel
      rw [hAdef, hBdef, hCdef]
      simp only [map_sub, map_add, map_mul, map_pow, map_neg, map_one, map_ofNat, one_mul]
      exact this) (by rwa [map_zero, sub_zero] at hBv) hu hv (by
      rw [show (t - 2) * (-2 * 3 ^ 3) = 3 * 0 ^ 3 + 12 * (0 * 0 * 3) + (t - 2) *
        (0 ^ 3 + (-2) * 0 ^ 3 + (-2) * 3 ^ 3) by ring]
      have cc := fun c : k => value_const hν hc c
      exact value_add hν hc (value_add hν hc (value_mul hν hc (cc _) (value_pow hν hc hAv 3))
        (value_mul hν hc (cc _) (value_mul hν hc (value_mul hν hc hAv hBv) hCv)))
        (value_mul hν hc (cc _) (value_add hν hc (value_add hν hc (value_pow hν hc hAv 3)
          (value_mul hν hc (cc _) (value_pow hν hc hBv 3)))
          (value_mul hν hc (cc _) (value_pow hν hc hCv 3)))))
      (value_mul hν hc (value_const hν hc _) (value_pow hν hc hCv 2))
  push_cast at this
  omega

end RiemannRoch.KleinFourQuartic
