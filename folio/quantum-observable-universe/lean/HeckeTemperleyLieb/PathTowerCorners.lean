/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import HeckeTemperleyLieb.PathTowerUnits
import Mathlib.Algebra.BigOperators.Fin

set_option autoImplicit false

/-!
# Algebra behind the density theorem for Jones–Wenzl braid representations

Identities in algebras over a commutative ring used by the density proof in
`QOU/Transcendental/InformationTheory/BraidDensity`: powers of an element with two eigenvalues, the
full twist on three strands in the Temperley–Lieb algebra, and the corners of an element with
respect to a multiple of an idempotent. No norm and no star is used.
-/

namespace QOU.PathTower

open Finset

universe u v

section Ring

variable {K : Type*} [CommRing K]

theorem pow_two_eigenvalues {A : Type*} [Ring A] [Algebra K A] {P : A} (hP : P * P = P) (c d : K)
    (k : ℕ) : (c • 1 + (d - c) • P) ^ k = c ^ k • 1 + (d ^ k - c ^ k) • P := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, ih]
    simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hP]
    module

/-- The full twist in the Temperley–Lieb algebra on three strands. -/
theorem twist_identity {A : Type*} [Ring A] [Algebra K A] {e f : A} {δ a x : K}
    (he : e * e = δ • e) (hf : f * f = δ • f) (hef : e * f * e = e) (hfe : f * e * f = f)
    (hr : a ^ 2 + a * x * δ + x ^ 2 = 0) :
    (a • 1 + x • e) * (a • 1 + x • f) * (a • 1 + x • e) *
      ((a • 1 + x • e) * (a • 1 + x • f) * (a • 1 + x • e)) =
      a ^ 6 • 1 + (a ^ 2 * x ^ 2 * (x ^ 2 - a ^ 2)) • (δ • (e + f) - e * f - f * e) := by
  set S := e + f with hS
  set M := e * f + f * e with hM
  have h1 : (a • 1 + x • e) * (a • 1 + x • f) * (a • 1 + x • e) =
      a ^ 3 • 1 + (a ^ 2 * x) • S + (a * x ^ 2) • M := by
    simp only [hS, hM, mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, he, hef]
    have : (x * (a ^ 2 + a * x * δ + x ^ 2)) • e = 0 := by rw [hr]; simp
    linear_combination (norm := module) this
  have c1 : e * (e * f) = δ • (e * f) := by rw [← mul_assoc, he, smul_mul_assoc]
  have c2 : e * (f * e) = e := by rw [← mul_assoc, hef]
  have c3 : f * (e * f) = f := by rw [← mul_assoc, hfe]
  have c4 : f * (f * e) = δ • (f * e) := by rw [← mul_assoc, hf, smul_mul_assoc]
  have c5 : f * e * e = δ • (f * e) := by rw [mul_assoc, he, mul_smul_comm]
  have c6 : e * f * f = δ • (e * f) := by rw [mul_assoc, hf, mul_smul_comm]
  have hSS : S * S = δ • S + M := by
    simp only [hS, hM, mul_add, add_mul, he, hf]; module
  have hSM : S * M = δ • M + S := by
    simp only [hS, hM, mul_add, add_mul, c1, c2, c3, c4]; module
  have hMS : M * S = δ • M + S := by
    simp only [hS, hM, mul_add, add_mul, c5, c6, hef, hfe]; module
  have hMM : M * M = M + δ • S := by
    have d1 : e * f * (e * f) = e * f := by rw [← mul_assoc, hef]
    have d2 : e * f * (f * e) = δ • e := by rw [mul_assoc, c4, mul_smul_comm, c2]
    have d3 : f * e * (e * f) = δ • f := by rw [mul_assoc, c1, mul_smul_comm, c3]
    have d4 : f * e * (f * e) = f * e := by rw [← mul_assoc, hfe]
    simp only [hS, hM, mul_add, add_mul, d1, d2, d3, d4]; module
  rw [h1, show δ • S - e * f - f * e = δ • S - M by rw [hM]; abel]
  simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hSS, hSM, hMS, hMM]
  have e1 : (2 * a ^ 3 * x * (a ^ 2 + a * x * δ + x ^ 2)) • S = 0 := by rw [hr]; simp
  have e2 : (2 * a ^ 2 * x ^ 2 * (a ^ 2 + a * x * δ + x ^ 2)) • M = 0 := by rw [hr]; simp
  linear_combination (norm := module) e1 + e2

/-- The coefficient `x = (b - a) / δ` of the Temperley–Lieb generator in a braid generator with
eigenvalues `a` and `b` satisfies `a ^ 2 + a x δ + x ^ 2 = 0`. Here `δ'` is the inverse of `δ`. -/
theorem param_relation {a b δ δ' : K} (hδ : δ * δ' = 1)
    (h : (b - a) ^ 2 * δ' ^ 2 = -(a * b)) :
    a ^ 2 + a * ((b - a) * δ') * δ + ((b - a) * δ') ^ 2 = 0 := by
  linear_combination h + a * (b - a) * hδ

/-- An element commutes with `u = c + (d - c) p` exactly when it commutes with `p`. -/
theorem commute_two_eigenvalues {A : Type*} [Ring A] [Algebra K A] {c d : K} (hcd : IsUnit (d - c))
    {u p : A} (hu : u = c • 1 + (d - c) • p) (y : A) : y * u = u * y ↔ y * p = p * y := by
  have e : y * u - u * y = (d - c) • (y * p - p * y) := by
    rw [hu]; simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]; module
  rw [← sub_eq_zero, e, hcd.smul_eq_zero, sub_eq_zero]

/-- An element without diagonal corners has a nonzero off-diagonal corner. -/
theorem corner_cases {A : Type*} [Ring A] [Algebra K A] {L T : A} {δ : K} (hδ : IsUnit δ)
    (hLL : L * L = δ • L) (hT0 : T ≠ 0) (t1 : L * T * L = 0)
    (t2 : (δ • 1 - L) * T * (δ • 1 - L) = 0) :
    (L * T * (δ • 1 - L) ≠ 0 ∧ L * (L * T * (δ • 1 - L)) = δ • (L * T * (δ • 1 - L)) ∧
      L * T * (δ • 1 - L) * L = 0) ∨
    ((δ • 1 - L) * T * L ≠ 0 ∧ L * ((δ • 1 - L) * T * L) = 0 ∧
      (δ • 1 - L) * T * L * L = δ • ((δ • 1 - L) * T * L)) := by
  by_cases hz : L * T * (δ • 1 - L) = 0
  · refine Or.inr ⟨fun h => hT0 ?_, ?_, ?_⟩
    · have : (δ * δ) • T = (δ • 1 - L) * T * (δ • 1 - L) + L * T * (δ • 1 - L) +
          (δ • 1 - L) * T * L + L * T * L := by
        simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]; module
      rw [t1, t2, hz, h] at this
      exact ((hδ.mul hδ).smul_eq_zero).1 (this.trans (by simp))
    · rw [← mul_assoc, ← mul_assoc, mul_sub, hLL, mul_smul_comm, mul_one, sub_self, zero_mul,
        zero_mul]
    · rw [mul_assoc, hLL, mul_smul_comm]
  · refine Or.inl ⟨hz, ?_, ?_⟩
    · rw [← mul_assoc, ← mul_assoc, hLL, smul_mul_assoc, smul_mul_assoc]
    · rw [mul_assoc, sub_mul, hLL, smul_mul_assoc, one_mul, sub_self, mul_zero]

/-- In a commutative block an element without diagonal corners vanishes. -/
theorem eq_zero_of_corners {A : Type*} [Ring A] [Algebra K A] (hc : ∀ f g : A, f * g = g * f)
    {L T : A} {δ : K} (hδ : IsUnit δ) (hLL : L * L = δ • L) (t1 : L * T * L = 0)
    (t2 : (δ • 1 - L) * T * (δ • 1 - L) = 0) : T = 0 := by
  by_contra hT0
  have h : L * T * (δ • 1 - L) = 0 := by
    rw [hc, ← mul_assoc, sub_mul, hLL, smul_mul_assoc, one_mul, sub_self, zero_mul]
  have h' : (δ • 1 - L) * T * L = 0 := by
    rw [hc, ← mul_assoc, mul_sub, hLL, mul_smul_comm, mul_one, sub_self, zero_mul]
  rcases corner_cases hδ hLL hT0 t1 t2 with h1 | h1
  · exact h1.1 h
  · exact h1.1 h'

/-- Endomorphisms of functions on a set with at most one element commute. -/
theorem comm_of_subsingleton {X : Type*} (h : ∀ x y : X, x = y) (f g : Module.End K (X → K)) :
    f * g = g * f := by
  have hs : ∀ f : Module.End K (X → K), ∀ x w, f w x = w x * f 1 x := by
    intro f x w
    have : w = w x • (1 : X → K) := by funext y; rw [h y x]; simp
    conv_lhs => rw [this, map_smul]
    rfl
  refine LinearMap.ext fun w => funext fun x => ?_
  show f (g w) x = g (f w) x
  rw [hs f, hs g, hs g (w := f w), hs f x w]; ring

end Ring

/-- The neighbours of a vertex of the linear graph. -/
theorem sum_neighbours {m : ℕ} (c : Fin m) {K : Type*} [AddCommMonoid K] (f : ℕ → K) (h0 : f 0 = 0) (hm : f (m + 1) = 0)
    [DecidablePred fun x : Fin m => x.val + 1 = c.val ∨ c.val + 1 = x.val] :
    ∑ x : {x : Fin m // x.val + 1 = c.val ∨ c.val + 1 = x.val}, f (x.1.val + 1) =
      f c.val + f (c.val + 2) := by
  rw [← Finset.sum_subtype (univ.filter fun x : Fin m => x.val + 1 = c.val ∨ c.val + 1 = x.val)
    (by simp) fun x : Fin m => f (x.val + 1), sum_filter]
  have h : ∀ x : Fin m, (if x.val + 1 = c.val ∨ c.val + 1 = x.val then f (x.val + 1) else 0) =
      (if x.val + 1 = c.val then f (x.val + 1) else 0) +
        if c.val + 1 = x.val then f (x.val + 1) else 0 := by
    intro x
    by_cases h1 : x.val + 1 = c.val
    · rw [if_pos (Or.inl h1), if_pos h1, if_neg (by omega), add_zero]
    · by_cases h2 : c.val + 1 = x.val
      · rw [if_pos (Or.inr h2), if_neg h1, if_pos h2, zero_add]
      · rw [if_neg (by tauto), if_neg h1, if_neg h2, add_zero]
  rw [sum_congr rfl fun x _ => h x, sum_add_distrib]
  congr 1
  · by_cases hc : c.val = 0
    · rw [hc, h0]; exact sum_eq_zero fun x _ => if_neg (by omega)
    · rw [sum_eq_single (⟨c.val - 1, by omega⟩ : Fin m)]
      · have : c.val - 1 + 1 = c.val := by omega
        simp only [this, if_true]
      · intro x _ hx; exact if_neg fun e => hx (Fin.ext (by simp; omega))
      · simp
  · by_cases hc : c.val + 1 = m
    · rw [show c.val + 2 = m + 1 by omega, hm]; exact sum_eq_zero fun x _ => if_neg (by omega)
    · rw [sum_eq_single (⟨c.val + 1, by omega⟩ : Fin m)]
      · simp
      · intro x _ hx; exact if_neg fun e => hx (Fin.ext (by simp; omega))
      · simp

theorem three_le {r : ℕ} (h5 : 5 ≤ r) : 3 ≤ r := by omega

section Paths

variable {K : Type v} [CommRing K] [IsDomain K] {V : Type u} [Fintype V] [DecidableEq V]
  {D : Data K V}

/-- Two paths, a diagonal generator `F` and a generator `L` of rank one, and a nonzero element with
only one corner for `L`: all entries of the element are nonzero, so the corners of `F` are multiples
of the two off-diagonal units, and a nonzero multiple of each lies in `S`. -/
theorem units_of_corner {n : ℕ} {c : V} {S : Submodule K (Alg D n)} {p q : P D n c} (hpq : p ≠ q)
    (hall : ∀ u, u = p ∨ u = q) {F L Z : Alg D n} {δ αp αq : K} (hδ : δ ≠ 0) (hp : αp ≠ 0)
    (hq : αq ≠ 0) (hFp : ∀ w, F c w p = δ * w p) (hFq : ∀ w, F c w q = 0)
    (hLp : ∀ w, L c w p = αp * (αp * w p + αq * w q))
    (hLq : ∀ w, L c w q = αq * (αp * w p + αq * w q))
    (hS : ∀ X ∈ S, F * X * (δ • 1 - F) ∈ S ∧ (δ • 1 - F) * X * F ∈ S) (hZ : Z ∈ S) (hZ0 : Z ≠ 0)
    (hZd : ∀ d, d ≠ c → Z d = 0)
    (h : (L * Z = δ • Z ∧ Z * L = 0) ∨ (L * Z = 0 ∧ Z * L = δ • Z)) :
    (∃ s : K, s ≠ 0 ∧ s • E p q ∈ S) ∧ ∃ s : K, s ≠ 0 ∧ s • E q p ∈ S := by
  have hw : ∀ w : P D n c → K, w = w p • sg p + w q • sg q := fun w => by
    funext u
    rcases hall u with rfl | rfl
    · simp [sg_self, sg_ne hpq]
    · simp [sg_self, sg_ne (Ne.symm hpq)]
  -- the entries
  set z : P D n c → P D n c → K := fun u v => Z c (sg v) u with hz
  have hZw : ∀ w u, Z c w u = w p * z u p + w q * z u q := fun w u => by
    conv_lhs => rw [hw w, map_add, map_smul, map_smul]
    rfl
  have e : ∀ (X Y : Alg D n), X = Y → ∀ w u, X c w u = Y c w u := fun X Y h w u => by rw [h]
  have hne : z p q ≠ 0 ∧ z q p ≠ 0 := by
    have hsome : ¬ (z p p = 0 ∧ z p q = 0 ∧ z q p = 0 ∧ z q q = 0) := by
      rintro ⟨h1, h2, h3, h4⟩
      refine hZ0 (alg_ext c (fun w => ?_) hZd)
      funext u
      rcases hall u with rfl | rfl
      · rw [hZw, h1, h2]; simp
      · rw [hZw, h3, h4]; simp
    have sp : (sg p : P D n c → K) p = 1 := sg_self p
    have sq : (sg q : P D n c → K) q = 1 := sg_self q
    have spq : (sg p : P D n c → K) q = 0 := sg_ne (Ne.symm hpq)
    have sqp : (sg q : P D n c → K) p = 0 := sg_ne hpq
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · -- columns are multiples of `(αp, αq)`, rows vanish on it
      have c1 : ∀ v, αq * z p v = αp * z q v := fun v => by
        have a1 : L c (Z c (sg v)) p = δ * Z c (sg v) p := e _ _ h1 (sg v) p
        have a2 : L c (Z c (sg v)) q = δ * Z c (sg v) q := e _ _ h1 (sg v) q
        rw [hLp] at a1; rw [hLq] at a2
        apply mul_left_cancel₀ hδ
        show δ * (αq * Z c (sg v) p) = δ * (αp * Z c (sg v) q)
        linear_combination αp * a2 - αq * a1
      have c2 : ∀ u, αp * z u p + αq * z u q = 0 := fun u => by
        have a1 : Z c (L c (sg p)) u = 0 := e _ _ h2 (sg p) u
        rw [hZw, hLp, hLq, sp, spq] at a1
        apply mul_left_cancel₀ hp
        linear_combination a1
      constructor
      · intro h0
        have b1 : z p p = 0 := by
          have := c2 p; rw [h0, mul_zero, add_zero] at this; exact (mul_eq_zero.1 this).resolve_left hp
        have b2 : z q p = 0 := by
          have := c1 p; rw [b1, mul_zero] at this; exact (mul_eq_zero.1 this.symm).resolve_left hp
        have b3 : z q q = 0 := by
          have := c1 q; rw [h0, mul_zero] at this; exact (mul_eq_zero.1 this.symm).resolve_left hp
        exact hsome ⟨b1, h0, b2, b3⟩
      · intro h0
        have b1 : z p p = 0 := by
          have := c1 p; rw [h0, mul_zero] at this; exact (mul_eq_zero.1 this).resolve_left hq
        have b2 : z q q = 0 := by
          have := c2 q; rw [h0, mul_zero, zero_add] at this
          exact (mul_eq_zero.1 this).resolve_left hq
        have b3 : z p q = 0 := by
          have := c1 q; rw [b2, mul_zero] at this; exact (mul_eq_zero.1 this).resolve_left hq
        exact hsome ⟨b1, b3, h0, b2⟩
    · have c1 : ∀ v, αp * z p v + αq * z q v = 0 := fun v => by
        have a1 : L c (Z c (sg v)) p = 0 := e _ _ h1 (sg v) p
        rw [hLp] at a1
        exact (mul_eq_zero.1 a1).resolve_left hp
      have c2 : ∀ u, αq * z u p = αp * z u q := fun u => by
        have a1 : Z c (L c (sg p)) u = δ * Z c (sg p) u := e _ _ h2 (sg p) u
        have a2 : Z c (L c (sg q)) u = δ * Z c (sg q) u := e _ _ h2 (sg q) u
        rw [hZw, hLp, hLq, sp, spq] at a1
        rw [hZw, hLp, hLq, sq, sqp] at a2
        apply mul_left_cancel₀ hδ
        show δ * (αq * Z c (sg p) u) = δ * (αp * Z c (sg q) u)
        linear_combination αp * a2 - αq * a1
      constructor
      · intro h0
        have b1 : z p p = 0 := by
          have := c2 p; rw [h0, mul_zero] at this; exact (mul_eq_zero.1 this).resolve_left hq
        have b2 : z q p = 0 := by
          have := c1 p; rw [b1, mul_zero, zero_add] at this
          exact (mul_eq_zero.1 this).resolve_left hq
        have b3 : z q q = 0 := by
          have := c1 q; rw [h0, mul_zero, zero_add] at this
          exact (mul_eq_zero.1 this).resolve_left hq
        exact hsome ⟨b1, h0, b2, b3⟩
      · intro h0
        have b1 : z p p = 0 := by
          have := c1 p; rw [h0, mul_zero, add_zero] at this
          exact (mul_eq_zero.1 this).resolve_left hp
        have b2 : z q q = 0 := by
          have := c2 q; rw [h0, mul_zero] at this; exact (mul_eq_zero.1 this.symm).resolve_left hp
        have b3 : z p q = 0 := by
          have := c2 p; rw [b1, mul_zero] at this; exact (mul_eq_zero.1 this.symm).resolve_left hp
        exact hsome ⟨b1, b3, h0, b2⟩
  have hd1 : ∀ d, d ≠ c → (F * Z * (δ • 1 - F)) d = 0 := fun d hd => by
    show F d * Z d * _ = 0
    rw [hZd d hd, mul_zero, zero_mul]
  have hd2 : ∀ d, d ≠ c → ((δ • 1 - F) * Z * F) d = 0 := fun d hd => by
    show _ * Z d * F d = 0
    rw [hZd d hd, mul_zero, zero_mul]
  have k1 : F * Z * (δ • 1 - F) = (δ * δ * z p q) • E p q := by
    refine alg_ext c (fun w => ?_) (fun d hd => by rw [hd1 d hd, Pi.smul_apply, E_ne hd, smul_zero])
    funext u
    show F c (Z c (δ • w - F c w)) u = (δ * δ * z p q) * E p q c w u
    rw [E_self]
    rcases hall u with rfl | rfl
    · rw [hFp, hZw, Pi.sub_apply, Pi.sub_apply, hFp, hFq, Pi.smul_apply, Pi.smul_apply,
        Pi.smul_apply, sg_self]
      simp only [smul_eq_mul]; ring
    · rw [hFq, Pi.smul_apply, sg_ne (Ne.symm hpq)]; simp
  have k2 : (δ • 1 - F) * Z * F = (δ * δ * z q p) • E q p := by
    refine alg_ext c (fun w => ?_) (fun d hd => by rw [hd2 d hd, Pi.smul_apply, E_ne hd, smul_zero])
    funext u
    show δ * Z c (F c w) u - F c (Z c (F c w)) u = (δ * δ * z q p) * E q p c w u
    rw [E_self]
    rcases hall u with rfl | rfl
    · rw [hFp, Pi.smul_apply, sg_ne hpq]; simp
    · rw [hFq, hZw, hFp, hFq, Pi.smul_apply, sg_self]
      simp only [smul_eq_mul]; ring
  obtain ⟨m1, m2⟩ := hS Z hZ
  rw [k1] at m1
  rw [k2] at m2
  exact ⟨⟨_, mul_ne_zero (mul_ne_zero hδ hδ) hne.1, m1⟩,
    ⟨_, mul_ne_zero (mul_ne_zero hδ hδ) hne.2, m2⟩⟩

end Paths

end QOU.PathTower
