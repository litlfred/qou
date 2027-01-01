import QOU.MathlibExt.BringGenus.EqualCoordinates
import QOU.MathlibExt.BringGenus.WeierstrassCanonical

/-! # Weierstrass points over a point of the model

`weierstrass_generic`: at a place over a point `(c, b)` of the model with `c ≠ 0, ±1`, the place is
a Weierstrass point exactly when two of the five coordinates of the point are equal. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors BringWeierstrassPoints BringCyclicFixedPoints

namespace RiemannRoch

section near

variable {F : Type*} [Field F] {ν : F → ℤ} (h : IsNormVal ν) {k : Type*} [Field k] [Algebra k F]
  (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k F c) = 0)

include h hk in
/-- The value of a product. -/
theorem Near.mul_value {f g : F} {c d : k} (hf : Near ν 1 (f - algebraMap k F c))
    (hg : Near ν 1 (g - algebraMap k F d)) : Near ν 1 (f * g - algebraMap k F (c * d)) := by
  have hg0 : Near ν 0 g := by
    have := Near.add h (Near.mono hg zero_le_one) (Near.const h hk d)
    rwa [sub_add_cancel] at this
  have e : f * g - algebraMap k F (c * d) =
      g * (f - algebraMap k F c) + algebraMap k F c * (g - algebraMap k F d) := by
    rw [map_mul]; ring
  rw [e]
  exact Near.add h (Near.mul_left h hg0 hf) (Near.mul_left h (Near.const h hk c) hg)

include h hk in
/-- The values of the eigen-coordinates. -/
theorem Near.eig_value {x t : F} {c b : k} (hx : Near ν 1 (x - algebraMap k F c))
    (ht : Near ν 1 (t - algebraMap k F b)) (i : Fin 4) :
    Near ν 1 (eig x t i - algebraMap k F (eig c b i)) := by
  have h2 : Near ν 1 (x * t ^ 2 - algebraMap k F (c * b ^ 2)) := by
    rw [pow_two, pow_two]
    exact Near.mul_value h hk hx (Near.mul_value h hk ht ht)
  have h3 : Near ν 1 (x * t ^ 3 - algebraMap k F (c * b ^ 3)) := by
    have := Near.mul_value h hk h2 ht
    rwa [show x * t ^ 2 * t = x * t ^ 3 by ring, show c * b ^ 2 * b = c * b ^ 3 by ring] at this
  fin_cases i
  · exact .inl (by simp [eig])
  · exact ht
  · exact h2
  · exact h3

include h hk in
theorem Near.bl_value {ζ : k} {e : Fin 4 → F} {e' : Fin 4 → k}
    (he : ∀ i, Near ν 1 (e i - algebraMap k F (e' i))) (i : Fin 5) :
    Near ν 1 (bl (algebraMap k F ζ) e i - algebraMap k F (bl ζ e' i)) := by
  have e1 : bl (algebraMap k F ζ) e i - algebraMap k F (bl ζ e' i) =
      algebraMap k F (ζ ^ (4 * (i : ℕ))) * (e 3 - algebraMap k F (e' 3)) +
        algebraMap k F (ζ ^ (3 * (i : ℕ))) * (e 2 - algebraMap k F (e' 2)) -
        algebraMap k F (ζ ^ (2 * (i : ℕ))) * (e 1 - algebraMap k F (e' 1)) +
        algebraMap k F (ζ ^ (i : ℕ)) * (e 0 - algebraMap k F (e' 0)) := by
    simp only [bl, map_add, map_sub, map_mul, map_pow]; ring
  rw [e1]
  have hc := fun (c : k) (j : Fin 4) => Near.mul_left h (Near.const h hk c) (he j)
  exact Near.add h (Near.sub h (Near.add h (hc _ 3) (hc _ 2)) (hc _ 1)) (hc _ 0)

end near

section forms

variable {F : Type*} [CommRing F] [IsDomain F] {k : Type*} [Field k] [Algebra k F] {ζ : k}
  (hs : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (h5 : (5 : k) ≠ 0)

theorem cyclo_map (hs : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) :
    1 + algebraMap k F ζ + algebraMap k F ζ ^ 2 + algebraMap k F ζ ^ 3 +
      algebraMap k F ζ ^ 4 = 0 := by
  have := congrArg (algebraMap k F) hs
  simpa only [map_add, map_pow, map_one, map_zero] using this

include hs h5 in
/-- A linear form in the eigen-coordinates is one in the coordinates. -/
theorem exists_form_of_eig (m : Fin 4 → k) : ∃ a : Fin 5 → k, ∀ e : Fin 4 → F,
    ∑ i, algebraMap k F (a i) * bl (algebraMap k F ζ) e i = ∑ j, algebraMap k F (m j) * e j := by
  refine ⟨fun i => 5⁻¹ * ∑ j, m j * cf ζ j i, fun e => ?_⟩
  have hcf : ∀ j i, algebraMap k F (cf ζ j i) = cf (algebraMap k F ζ) j i := fun j i => by
    fin_cases j <;> simp [cf]
  have h5F : algebraMap k F 5⁻¹ * 5 = 1 := by
    rw [← map_ofNat (algebraMap k F) 5, ← map_mul, inv_mul_cancel₀ h5, map_one]
  calc ∑ i, algebraMap k F (5⁻¹ * ∑ j, m j * cf ζ j i) * bl (algebraMap k F ζ) e i
      = ∑ i, ∑ j, algebraMap k F 5⁻¹ * algebraMap k F (m j) *
          (cf (algebraMap k F ζ) j i * bl (algebraMap k F ζ) e i) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [map_mul, map_sum, Finset.mul_sum, Finset.sum_mul]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [map_mul, hcf]; ring
    _ = ∑ j, algebraMap k F (m j) * e j := by
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [← Finset.mul_sum, sum_cf (cyclo_map hs)]
        linear_combination algebraMap k F (m j) * e j * h5F

include hs h5 in
/-- A linear form in the coordinates is one in the eigen-coordinates, and is zero only for the
multiples of the sum. -/
theorem exists_eig_of_form (l : Fin 5 → k) : ∃ m : Fin 4 → k, (m = 0 → ∃ c, ∀ i, l i = c) ∧
    ∀ e : Fin 4 → F,
      ∑ i, algebraMap k F (l i) * bl (algebraMap k F ζ) e i = ∑ j, algebraMap k F (m j) * e j := by
  refine ⟨![∑ i, l i * ζ ^ (i : ℕ), -∑ i, l i * ζ ^ (2 * (i : ℕ)), ∑ i, l i * ζ ^ (3 * (i : ℕ)),
    ∑ i, l i * ζ ^ (4 * (i : ℕ))], fun h0 => ?_, fun e => ?_⟩
  · exact const_of_fourier hs h5 (congrFun h0 0) (neg_eq_zero.1 (congrFun h0 1)) (congrFun h0 2)
      (congrFun h0 3)
  · rw [sum_bl (cyclo_map hs)]
    simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
      map_neg, map_sum, map_mul, map_pow]

end forms

/-- The model is a point of Bring's curve. -/
theorem onBring_model {R : Type*} [CommRing R] {s : R}
    (hs : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0) {x t : R} (h : t ^ 5 * (x ^ 2 * (x - 1)) = -(x + 1)) :
    OnBring (bl s ![1, t, x * t ^ 2, x * t ^ 3]) := by
  refine ⟨sum_bl_eq_zero hs _, ?_, ?_⟩
  · rw [sum_sq_bl hs]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; ring
  · rw [sum_cube_bl hs]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    linear_combination 15 * t ^ 2 * h

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **Weierstrass points over a point `(c, b)` of the model.** -/
theorem weierstrass_generic {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) (h30 : (30 : k) ≠ 0) (hg : genus k F = 4)
    {p : Place (chart₁ k F) (chart₂ k F)} (hp : placeDeg k (chart₁ k F) (chart₂ k F) p = 1)
    {c b : k} (hc0 : c ≠ 0) (hc1 : c ≠ 1) (hc2 : c ≠ -1)
    (hb : b ^ 5 * (c ^ 2 * (c - 1)) = -(c + 1))
    (hxc : Near (pord p) 1 (algebraMap k[X] F X - algebraMap k F c))
    (htb : Near (pord p) 1 (t - algebraMap k F b)) :
    IsWeierstrass k F p ↔ ∃ i j, i ≠ j ∧ bl ζ (eig c b) i = bl ζ (eig c b) j := by
  have h2 : (2 : k) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : k) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  have hs := cyclo_five hζ
  have hν := isNormVal_pord p
  have hk := pord_const' (k := k) (F := F) p
  have hli := eig_independent hm
  have heigind := Fintype.linearIndependent_iff.1 hli
  set x := algebraMap k[X] F X with hxdef
  have hb0 : b ≠ 0 := by
    rintro rfl
    exact hc2 (by linear_combination hb)
  have heig := Near.eig_value hν hk hxc htb
  have hne : ∀ i, eig c b i ≠ 0 := by
    intro i
    fin_cases i
    · exact one_ne_zero
    · exact hb0
    · exact mul_ne_zero hc0 (pow_ne_zero 2 hb0)
    · exact mul_ne_zero hc0 (pow_ne_zero 3 hb0)
  have hord := fun i => Near.ord_eq_zero hν hk (hne i) (heig i)
  have hx1 : pord p (x - algebraMap k F c) = 1 := by
    obtain ⟨v, -, h1, -, huniq⟩ := place_of_point hm hζ h2 h5 hc0 hc1 hc2 hb
    rw [huniq p hxc htb]
    exact h1
  rw [weierstrass_iff_canonical hm hζ h2 h5 hg hp (μ := 0) (fun i => (hord i).2.ge)
    ⟨0, (hord 0).2⟩, zero_add]
  have hZ := Near.bl_value (ζ := ζ) hν hk heig
  have hZ0 : ∀ i, Near (pord p) 0 (bl (algebraMap k F ζ) (eig x t) i) := fun i => by
    have := Near.add hν (Near.mono (hZ i) zero_le_one) (Near.const hν hk (bl ζ (eig c b) i))
    rwa [sub_add_cancel] at this
  have hP0 : bl ζ (eig c b) ≠ 0 := fun h0 => by
    have := sum_cf hs (eig c b) 0
    rw [h0] at this
    simp only [Pi.zero_apply, mul_zero, Finset.sum_const_zero] at this
    exact mul_ne_zero h5 (hne 0) this.symm
  -- a form of order exactly 1
  obtain ⟨m, hm0, hm1⟩ : ∃ m : Fin 4 → k, ∑ j, algebraMap k F (m j) * eig x t j ≠ 0 ∧
      pord p (∑ j, algebraMap k F (m j) * eig x t j) = 1 := by
    have hxt := hord 2
    have hxt' : eig x t 2 = x * t ^ 2 := rfl
    rw [hxt'] at hxt
    by_cases h20 : Near (pord p) 2 (t - algebraMap k F b)
    · refine ⟨![-(c * b ^ 2), 0, 1, 0], ?_⟩
      have e : ∑ j, algebraMap k F (![-(c * b ^ 2), 0, 1, 0] j) * eig x t j =
          (x - algebraMap k F c) * t ^ 2 +
            algebraMap k F c * ((t + algebraMap k F b) * (t - algebraMap k F b)) := by
        simp only [Fin.sum_univ_four, eig, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val, map_neg, map_mul, map_pow, map_one, map_zero]
        ring
      rw [e]
      have ht0 := hord 1
      have ht0' : eig x t 1 = t := rfl
      rw [ht0'] at ht0
      have hxc0 : x - algebraMap k F c ≠ 0 := fun h => hm.trans
        (sub_eq_zero.1 h ▸ isAlgebraic_algebraMap c)
      have hA0 : (x - algebraMap k F c) * t ^ 2 ≠ 0 := mul_ne_zero hxc0 (pow_ne_zero 2 ht0.1)
      have hA : pord p ((x - algebraMap k F c) * t ^ 2) = 1 := by
        rw [pow_two, hν.mul _ _ hxc0 (mul_ne_zero ht0.1 ht0.1), hν.mul _ _ ht0.1 ht0.1, hx1, ht0.2]
        norm_num
      have hB : Near (pord p) 2
          (algebraMap k F c * ((t + algebraMap k F b) * (t - algebraMap k F b))) :=
        Near.mul_left hν (Near.const hν hk c) (Near.mul_left hν
          (Near.add hν (.inr ht0.2.ge) (Near.const hν hk b)) h20)
      have hS1 : Near (pord p) 1 ((x - algebraMap k F c) * t ^ 2 +
          algebraMap k F c * ((t + algebraMap k F b) * (t - algebraMap k F b))) :=
        Near.add hν (.inr hA.ge) (Near.mono hB (by norm_num))
      have hS2 : ¬ Near (pord p) 2 ((x - algebraMap k F c) * t ^ 2 +
          algebraMap k F c * ((t + algebraMap k F b) * (t - algebraMap k F b))) := fun h => by
        have := (Near.sub hν h hB)
        rw [add_sub_cancel_right] at this
        have := this.resolve_left hA0
        omega
      have hS0 := fun h => hS2 (.inl h)
      refine ⟨hS0, ?_⟩
      have h1 := hS1.resolve_left hS0
      have h2 := not_le.1 fun h => hS2 (.inr h)
      omega
    · refine ⟨![0, 0, -b, 1], ?_⟩
      have e : ∑ j, algebraMap k F (![0, 0, -b, 1] j) * eig x t j =
          x * t ^ 2 * (t - algebraMap k F b) := by
        simp only [Fin.sum_univ_four, eig, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val, map_neg, map_one, map_zero]
        ring
      have ht0 : t - algebraMap k F b ≠ 0 := fun h => h20 (.inl h)
      rw [e, hν.mul _ _ hxt.1 ht0, hxt.2, zero_add]
      refine ⟨mul_ne_zero hxt.1 ht0, ?_⟩
      have h1 := htb.resolve_left ht0
      have h2 := not_le.1 fun h => h20 (.inr h)
      omega
  obtain ⟨a, ha⟩ := exists_form_of_eig (F := F) hs h5 m
  obtain ⟨ϖ, hϖ, hϖ1⟩ := hν.surj
  have key := (local_contact hν hk (fun f hf => exists_value p hp hf) hϖ hϖ1 h30 hZ0
    (onBring_model (cyclo_map hs) hm.rel) hZ hP0 (a := a) (by rw [ha]; exact hm0)
    (by rw [ha]; exact hm1)).2
  rw [← key]
  constructor
  · rintro ⟨m', hm0', hm4⟩
    obtain ⟨l, hl⟩ := exists_form_of_eig (F := F) hs h5 m'
    refine ⟨l, ?_, by rw [hl]; exact hm4⟩
    rintro ⟨c', hc'⟩
    apply hm0'
    rw [← hl, Finset.sum_congr rfl fun i _ => by rw [hc' i], ← Finset.mul_sum,
      sum_bl_eq_zero (cyclo_map hs), mul_zero]
  · rintro ⟨l, hl, hl4⟩
    obtain ⟨m', hm', hsum⟩ := exists_eig_of_form (F := F) hs h5 l
    refine ⟨m', fun h0 => hl (hm' ?_), by rw [← hsum]; exact hl4⟩
    refine funext (heigind m' ?_)
    simp only [Algebra.smul_def]
    exact h0

end RiemannRoch
