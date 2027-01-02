import QOU.MathlibExt.BringGenus.FourierPoint

/-! # Points with two equal coordinates, in Fourier coordinates

`eigen_ne_zero`: if two coordinates of a point of Bring's curve are equal, no Fourier coordinate is
zero. `model_point`: such a point has coordinates `(c, b)` on the model `b⁵ c² (c - 1) = -(c + 1)`,
with `c ≠ 0, ±1`. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial BringWeierstrassPoints BringCyclicFixedPoints

namespace RiemannRoch

variable {k : Type*} [CommRing k]

/-- A linear form without eigen-coordinates has `5 lᵢ = Σ lⱼ` for every `i`. -/
theorem five_mul_of_fourier {s : k} (hs : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0)
    {l : Fin 5 → k} (h1 : ∑ i, l i * s ^ (i : ℕ) = 0) (h2 : ∑ i, l i * s ^ (2 * (i : ℕ)) = 0)
    (h3 : ∑ i, l i * s ^ (3 * (i : ℕ)) = 0) (h4 : ∑ i, l i * s ^ (4 * (i : ℕ)) = 0) (i : Fin 5) :
    5 * l i = ∑ j, l j := by
  have hz : s ^ 5 = 1 := by linear_combination (s - 1) * hs
  simp only [Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two,
    show ((3 : Fin 5) : ℕ) = 3 from rfl, show ((4 : Fin 5) : ℕ) = 4 from rfl] at h1 h2 h3 h4 ⊢
  fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk]
  · linear_combination s ^ 0 * h1 + s ^ 0 * h2 + s ^ 0 * h3 + s ^ 0 * h4 - (l 1 + l 2 * s ^ 4 -
      l 2 * s ^ 3 + l 2 * s ^ 2 - l 2 * s + l 2 + l 3 * s ^ 8 - l 3 * s ^ 7 + l 3 * s ^ 5 - l 3
      * s ^ 4 + l 3 * s ^ 3 - l 3 * s + l 3 + l 4 * s ^ 12 - l 4 * s ^ 11 + l 4 * s ^ 8 - l 4 *
      s ^ 6 + l 4 * s ^ 4 - l 4 * s + l 4) * hs
  · linear_combination s ^ 4 * h1 + s ^ 3 * h2 + s ^ 2 * h3 + s ^ 1 * h4 - (l 0 + 4 * l 1 * s -
      4 * l 1 + l 2 * s ^ 5 - l 2 * s + l 2 + l 3 * s ^ 9 - l 3 * s ^ 8 + l 3 * s ^ 7 - l 3 * s
      ^ 6 + l 3 * s ^ 5 - l 3 * s + l 3 + l 4 * s ^ 13 - l 4 * s ^ 12 + l 4 * s ^ 10 - l 4 * s ^
      9 + l 4 * s ^ 8 - l 4 * s ^ 6 + l 4 * s ^ 5 - l 4 * s + l 4) * hs
  · linear_combination s ^ 3 * h1 + s ^ 1 * h2 + s ^ 4 * h3 + s ^ 2 * h4 - (l 0 + l 1 * s ^ 3 -
      l 1 * s + l 1 + 2 * l 2 * s ^ 6 - 2 * l 2 * s ^ 5 + 4 * l 2 * s - 4 * l 2 + l 3 * s ^ 10 -
      l 3 * s ^ 8 + l 3 * s ^ 5 - l 3 * s + l 3 + l 4 * s ^ 14 - l 4 * s ^ 13 + l 4 * s ^ 12 - l
      4 * s ^ 11 + l 4 * s ^ 9 - l 4 * s ^ 8 + l 4 * s ^ 7 - l 4 * s ^ 6 + l 4 * s ^ 5 - l 4 * s
      + l 4) * hs
  · linear_combination s ^ 2 * h1 + s ^ 4 * h2 + s ^ 1 * h3 + s ^ 3 * h4 - (l 0 + l 1 * s ^ 3 -
      l 1 * s + l 1 + l 2 * s ^ 7 - l 2 * s ^ 6 + l 2 * s ^ 4 - l 2 * s + l 2 + l 3 * s ^ 11 - l
      3 * s ^ 10 + 3 * l 3 * s ^ 6 - 3 * l 3 * s ^ 5 + 4 * l 3 * s - 4 * l 3 + l 4 * s ^ 15 - l
      4 * s ^ 14 + l 4 * s ^ 10 - l 4 * s ^ 7 + l 4 * s ^ 5 - l 4 * s + l 4) * hs
  · linear_combination s ^ 1 * h1 + s ^ 2 * h2 + s ^ 3 * h3 + s ^ 4 * h4 - (l 0 + l 1 * s ^ 4 -
      l 1 * s ^ 3 + l 1 * s ^ 2 - l 1 * s + l 1 + l 2 * s ^ 8 - l 2 * s ^ 7 + l 2 * s ^ 5 - l 2
      * s ^ 4 + l 2 * s ^ 3 - l 2 * s + l 2 + l 3 * s ^ 12 - l 3 * s ^ 11 + l 3 * s ^ 8 - l 3 *
      s ^ 6 + l 3 * s ^ 4 - l 3 * s + l 3 + l 4 * s ^ 16 - l 4 * s ^ 15 + 2 * l 4 * s ^ 11 - 2 *
      l 4 * s ^ 10 + 3 * l 4 * s ^ 6 - 3 * l 4 * s ^ 5 + 4 * l 4 * s - 4 * l 4) * hs

variable [IsDomain k]

/-- A linear form without eigen-coordinates is a multiple of `Σ xₖ`. -/
theorem const_of_fourier {s : k} (hs : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0) (h5 : (5 : k) ≠ 0)
    {l : Fin 5 → k} (h1 : ∑ i, l i * s ^ (i : ℕ) = 0) (h2 : ∑ i, l i * s ^ (2 * (i : ℕ)) = 0)
    (h3 : ∑ i, l i * s ^ (3 * (i : ℕ)) = 0) (h4 : ∑ i, l i * s ^ (4 * (i : ℕ)) = 0) :
    ∃ m, ∀ i, l i = m :=
  ⟨l 0, fun i => mul_left_cancel₀ h5 ((five_mul_of_fourier hs h1 h2 h3 h4 i).trans
    (five_mul_of_fourier hs h1 h2 h3 h4 0).symm)⟩

/-- A point with two equal coordinates has no eigen-coordinate zero. -/
theorem eigen_ne_zero {ζ : k} (hζ : IsPrimitiveRoot ζ 5) (h30 : (30 : k) ≠ 0) {e : Fin 4 → k}
    (hB : OnBring (bl ζ e)) (he : e ≠ 0) {i j : Fin 5} (hij : i ≠ j) (h : bl ζ e i = bl ζ e j) :
    ∀ a, e a ≠ 0 := by
  have hs := cyclo_five hζ
  have h10 : (10 : k) ≠ 0 := fun h => h30 (by linear_combination 3 * h)
  have h15 : (15 : k) ≠ 0 := fun h => h30 (by linear_combination 2 * h)
  have hq := (sum_sq_bl hs e).symm.trans hB.2.1
  have hc := (sum_cube_bl hs e).symm.trans hB.2.2
  replace hq := (mul_eq_zero.1 hq).resolve_left h10
  replace hc := (mul_eq_zero.1 hc).resolve_left h15
  have hpow : ∀ n : ℕ, n.Coprime 5 → ζ ^ (n * (i : ℕ)) ≠ ζ ^ (n * (j : ℕ)) := fun n hn e' => by
    rw [pow_mul, pow_mul] at e'
    exact hij (Fin.ext ((hζ.pow_of_coprime n hn).pow_inj i.2 j.2 e'))
  have s0 : ¬ (e 1 = 0 ∧ e 2 = 0 ∧ e 3 = 0) := fun ⟨h1, h2, h3⟩ => by
    have h0 : e 0 ≠ 0 := fun h0 => he (by ext a; fin_cases a <;> assumption)
    refine hpow 1 (by norm_num) (mul_right_cancel₀ h0 ?_)
    simpa [bl, h1, h2, h3] using h
  have s1 : ¬ (e 0 = 0 ∧ e 2 = 0 ∧ e 3 = 0) := fun ⟨h1, h2, h3⟩ => by
    have h0 : e 1 ≠ 0 := fun h0 => he (by ext a; fin_cases a <;> assumption)
    refine hpow 2 (by norm_num) (mul_right_cancel₀ h0 ?_)
    simpa only [bl, h1, h2, h3, mul_zero, add_zero, zero_sub, neg_inj] using h
  have s2 : ¬ (e 0 = 0 ∧ e 1 = 0 ∧ e 3 = 0) := fun ⟨h1, h2, h3⟩ => by
    have h0 : e 2 ≠ 0 := fun h0 => he (by ext a; fin_cases a <;> assumption)
    refine hpow 3 (by norm_num) (mul_right_cancel₀ h0 ?_)
    simpa only [bl, h1, h2, h3, mul_zero, add_zero, zero_add, sub_zero] using h
  have s3 : ¬ (e 0 = 0 ∧ e 1 = 0 ∧ e 2 = 0) := fun ⟨h1, h2, h3⟩ => by
    have h0 : e 3 ≠ 0 := fun h0 => he (by ext a; fin_cases a <;> assumption)
    refine hpow 4 (by norm_num) (mul_right_cancel₀ h0 ?_)
    simpa only [bl, h1, h2, h3, mul_zero, add_zero, sub_zero] using h
  by_contra hne
  push_neg at hne
  obtain ⟨a, ha⟩ := hne
  fin_cases a <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue] at ha <;>
    grind [mul_eq_zero, pow_eq_zero_iff]

/-- **The model coordinates of a point with two equal coordinates.** Over any commutative domain
where `e 0` and `e 1` are units and `e 2 ≠ 0`, the coordinates `b, c` are obtained via `Ring.inverse`. -/
theorem model_point {k : Type*} [CommRing k] [IsDomain k] {ζ : k} (hζ : IsPrimitiveRoot ζ 5)
    (h30 : (30 : k) ≠ 0) {e : Fin 4 → k} (hB : OnBring (bl ζ e))
    (he0 : IsUnit (e 0)) (he1 : IsUnit (e 1)) (hn2 : e 2 ≠ 0) :
    ∃ c b : k, c ≠ 0 ∧ c ≠ 1 ∧ c ≠ -1 ∧ b ≠ 0 ∧ b ^ 5 * (c ^ 2 * (c - 1)) = -(c + 1) ∧
      ∀ a, e a = e 0 * eig c b a := by
  have hs := cyclo_five hζ
  have h2 : (2 : k) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h10 : (10 : k) ≠ 0 := fun h => h30 (by linear_combination 3 * h)
  have h15 : (15 : k) ≠ 0 := fun h => h30 (by linear_combination 2 * h)
  have hq := (sum_sq_bl hs e).symm.trans hB.2.1
  have hc := (sum_cube_bl hs e).symm.trans hB.2.2
  replace hq := (mul_eq_zero.1 hq).resolve_left h10
  replace hc := (mul_eq_zero.1 hc).resolve_left h15
  have n0 : e 0 ≠ 0 := he0.ne_zero
  have n1 : e 1 ≠ 0 := he1.ne_zero
  set b : k := Ring.inverse (e 0) * e 1 with hbdef
  have hb : e 1 = e 0 * b := by
    rw [hbdef, ← mul_assoc, Ring.mul_inverse_cancel _ he0, one_mul]
  have hbU : IsUnit b := (isUnit_ringInverse.mpr he0).mul he1
  have nb : b ≠ 0 := hbU.ne_zero
  set c : k := Ring.inverse (e 0) * e 2 * Ring.inverse (b ^ 2) with hcdef
  have hc' : e 2 = e 0 * (c * b ^ 2) := by
    rw [hcdef, mul_assoc (Ring.inverse (e 0) * e 2), Ring.inverse_mul_cancel _ (hbU.pow 2),
      mul_one, ← mul_assoc, Ring.mul_inverse_cancel _ he0, one_mul]
  have nc : c ≠ 0 := fun h => hn2 (by rw [hc', h]; ring)
  have h3 : e 3 = e 0 * (c * b ^ 3) := by
    refine mul_left_cancel₀ n0 ?_
    rw [hb, hc'] at hq
    linear_combination hq
  have hrel : b ^ 5 * (c ^ 2 * (c - 1)) = -(c + 1) := by
    rw [hb, hc', h3] at hc
    have : (e 0 ^ 3 * b ^ 2) * (b ^ 5 * (c ^ 2 * (c - 1)) + (c + 1)) = 0 := by
      linear_combination hc
    exact eq_neg_of_add_eq_zero_left
      ((mul_eq_zero.1 this).resolve_left (mul_ne_zero (pow_ne_zero 3 n0) (pow_ne_zero 2 nb)))
  refine ⟨c, b, nc, ?_, ?_, nb, hrel, ?_⟩
  · intro h
    rw [h] at hrel
    exact h2 (by linear_combination hrel)
  · intro h
    rw [h] at hrel
    exact mul_ne_zero h2 (pow_ne_zero 5 nb) (by linear_combination -hrel)
  · intro a
    fin_cases a
    · exact (mul_one _).symm
    · exact hb
    · exact hc'
    · exact h3

end RiemannRoch
