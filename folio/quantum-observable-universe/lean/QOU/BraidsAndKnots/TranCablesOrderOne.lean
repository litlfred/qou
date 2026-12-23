/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.BraidsAndKnots.TranCables

/-!
# Tran, cables of torus knots: Lemma 4.1 and Propositions 4.2, 5.1 and 6.1

A. T. Tran, *The strong AJ conjecture for cables of torus knots* (arXiv:1404.0331), §§4–6. The definitions are
those of `TranCables.lean`.

* `torusJones_two_rec`: for `q = 2` the recurrence has order one, `J(n+1) + t^{-2p(2n+1)} J(n) = t^{-2pn} [2n+1]`.
  Morton's sum for the colour `n + 1` is minus the sum for the colour `n` read backwards, plus one term.
* `lemma_4_1`: `(L^m - (-1)^m t^{-2pm²} M^{-2pm}) J_T ∈ ℛ[M^{±1}]`.
* `cable_step` and `symmetric_of_step`: the three propositions are one statement. If
  `J(x + s) - u t^{-κs² - 2κsx} J(x)` is a Laurent polynomial in `t^{2x}`, for a unit `u`, then with
  `G(n) = t^{2εr(n+1)} J(s(n+1) + ε)`, `ε = ±1`, and `c = ε(2r - 2κs) - κs²`,
  `(L M^{κs²} + L⁻¹ M^{-κs²} - u t^c - u⁻¹ t^{-c + 2κs²}) G ∈ ℛ[M^{±1}]`.
  Proposition 4.2 is `κ = 2p`, `u = -1`, `s` odd. Proposition 5.1 is `κ = pq`, `u = 1`, `s` even. Proposition 6.1 is
  `κ = pq`, `u = 1`, `s = 2`, `r = 0`, `ε = -1`.

The source has `s > 2` in the first two; the statements need only the parity of `s`.

-- Ref: [tran2014] Lemma 4.1, Propositions 4.2, 5.1, 6.1
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.TranCables
open Finset

variable {R : Type*} [CommRing R] (t e : Rˣ)

theorem mortonTerm_two_neg (p u : ℤ) : mortonTerm t e p 2 (-u - 1) = -mortonTerm t e p 2 u := by
  rw [mortonTerm, mortonTerm, show 2 * (-u - 1) + 1 = -(2 * u + 1) by ring, br_neg, mul_neg]
  exact congrArg (fun x => -(x * _)) (T_congr t (by ring))

theorem torusJonesNat_two_succ (p : ℤ) (n : ℕ) : torusJonesNat t e p 2 (n + 1)
    + T t (-(2 * p * (2 * n + 1))) * torusJonesNat t e p 2 n = T t (-(2 * p * n)) * br t e (2 * n + 1) := by
  have h1 : ∑ i ∈ range (n + 1), mortonTerm t e p 2 (2 * i - (n + 1 : ℕ) + 1)
      = mortonTerm t e p 2 n - ∑ i ∈ range n, mortonTerm t e p 2 (2 * i - n + 1) := by
    rw [sum_range_succ, ← sum_range_reflect, ← sub_eq_zero]
    have h : ∑ j ∈ range n, mortonTerm t e p 2 (2 * ((n - 1 - j : ℕ) : ℤ) - (n + 1 : ℕ) + 1)
        = -∑ i ∈ range n, mortonTerm t e p 2 (2 * i - n + 1) := by
      rw [← sum_neg_distrib]
      refine sum_congr rfl fun j hj => ?_
      rw [← mortonTerm_two_neg]
      refine congrArg _ ?_
      have := mem_range.1 hj
      omega
    rw [h, show 2 * (n : ℤ) - (n + 1 : ℕ) + 1 = n by push_cast; ring]
    ring
  unfold torusJonesNat
  have h2 : T t (-(2 * p * (2 * n + 1))) * T t (-(p * 2 * ((n : ℤ) ^ 2 - 1)))
      = T t (-(p * 2 * (((n + 1 : ℕ) : ℤ) ^ 2 - 1))) := by
    rw [← T_add]; exact T_congr t (by push_cast; ring)
  have h3 : T t (-(p * 2 * (((n + 1 : ℕ) : ℤ) ^ 2 - 1))) * mortonTerm t e p 2 n
      = T t (-(2 * p * n)) * br t e (2 * n + 1) := by
    rw [mortonTerm, ← mul_assoc, ← T_add]
    exact congrArg (· * _) (T_congr t (by push_cast; ring))
  rw [h1, ← mul_assoc, h2, ← h3]
  ring

/-- **The recurrence of the torus knot `T(p,2)`** has order one:
`J(n+1) + t^{-2p(2n+1)} J(n) = t^{-2pn} [2n+1]`, at every `n ∈ ℤ`. -/
theorem torusJones_two_rec (p n : ℤ) : torusJones t e p 2 (n + 1) + T t (-(2 * p * (2 * n + 1))) * torusJones t e p 2 n
    = T t (-(2 * p * n)) * br t e (2 * n + 1) := by
  rcases le_or_gt 0 n with h | h
  · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le h
    exact torusJonesNat_two_succ t e p m
  · obtain ⟨m, hm⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ -n - 1 by omega)
    obtain rfl : n = -(m + 1) := by omega
    have h1 := torusJonesNat_two_succ t e p m
    change torusJones t e p 2 ((m : ℤ) + 1) + _ * torusJones t e p 2 (m : ℤ) = _ at h1
    rw [show -((m : ℤ) + 1) + 1 = -(m : ℤ) by ring, torusJones_neg, torusJones_neg,
      show 2 * -((m : ℤ) + 1) + 1 = -(2 * m + 1) by ring, br_neg]
    have h2 : T t (-(2 * p * -(2 * m + 1))) * T t (-(2 * p * (2 * m + 1))) = 1 := by
      rw [← T_add, ← T_zero t]; exact T_congr t (by ring)
    have h3 : T t (-(2 * p * -(2 * m + 1))) * T t (-(2 * p * m)) = T t (-(2 * p * -((m : ℤ) + 1))) := by
      rw [← T_add]; exact T_congr t (by ring)
    linear_combination -T t (-(2 * p * -(2 * m + 1))) * h1 + torusJones t e p 2 (m : ℤ) * h2 - br t e (2 * m + 1) * h3

/-- Lemma 4.1 in values: `J(x + m) - (-1)^m t^{-2pm² - 4pmx} J(x)` is a Laurent polynomial in `t^{2x}`. -/
theorem torusJones_two_shift (p : ℤ) (m : ℕ) :
    (fun x => torusJones t e p 2 (x + m) - (((-1) ^ m : Rˣ) : R) * T t (-(2 * p * m ^ 2) - 2 * (2 * p) * m * x)
      * torusJones t e p 2 x) ∈ laurent t := by
  induction m with
  | zero =>
    convert (laurent t).zero_mem using 1
    funext x; simp [T_zero]
  | succ m ih =>
    have hb : (fun x : ℤ => T t (-(2 * p * (1 * x + m))) * br t e (2 * (1 * x + m) + 1)) ∈ laurent t := by
      refine comp_affine_mem t (h := fun x => T t (-(2 * p * x)) * br t e (2 * x + 1)) ?_ 1 m
      convert (laurent t).smul_mem ((laurent t).sub_mem (affine_mem t (-p + 2) 2) (affine_mem t (-p - 2) (-2))) ((e⁻¹ : Rˣ) : R) using 1
      funext x
      simp only [Pi.smul_apply, Pi.sub_apply, smul_eq_mul, br]
      rw [mul_left_comm, mul_sub, ← T_add, ← T_add]
      exact congrArg _ (congrArg₂ _ (T_congr t (by ring)) (T_congr t (by ring)))
    convert (laurent t).sub_mem hb ((laurent t).mul_mem (affine_mem t (-(2 * p)) (-(2 * p * (2 * m + 1)))) ih) using 1
    funext x
    simp only [Pi.mul_apply, Pi.sub_apply, one_mul]
    rw [← torusJones_two_rec, show x + ((m + 1 : ℕ) : ℤ) = x + m + 1 by push_cast; ring]
    have e1 : T t (2 * -(2 * p) * x + -(2 * p * (2 * m + 1))) = T t (-(2 * p * (2 * (x + m) + 1))) := T_congr t (by ring)
    have e2 : T t (-(2 * p * ((m + 1 : ℕ) : ℤ) ^ 2) - 2 * (2 * p) * ((m + 1 : ℕ) : ℤ) * x)
        = T t (-(2 * p * (2 * (x + m) + 1))) * T t (-(2 * p * m ^ 2) - 2 * (2 * p) * m * x) := by
      rw [← T_add]; exact T_congr t (by push_cast; ring)
    rw [e1, e2, pow_succ, Units.val_mul, Units.val_neg, Units.val_one]
    ring

/-- **Tran, Lemma 4.1**, for `q = 2`: `(L^m - (-1)^m t^{-2pm²} M^{-2pm}) J_T ∈ ℛ[M^{±1}]`.
Cited result: arxiv-1404.0331v1#lemma:4.1 -/
theorem lemma_4_1 (p : ℤ) (m : ℕ) : L m (torusJones t e p 2)
    - ((-1) ^ m * T t (-(2 * p * m ^ 2))) • M t (-(2 * p * m)) (torusJones t e p 2) ∈ laurent t := by
  convert torusJones_two_shift t e p m using 1
  funext x
  simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, L, M]
  rw [sub_eq_add_neg (-(2 * p * (m : ℤ) ^ 2)), T_add, T_congr t (show 2 * -(2 * p * m) * x = -(2 * (2 * p) * m * x) by ring)]
  push_cast; ring

/-- `G(n) = t^{2εr(n+1)} J(s(n+1) + ε)` for a function `J` of the colour. -/
def piece (J : ℤ → R) (r s ε : ℤ) : ℤ → R := fun n => T t (2 * (ε * r) * (n + 1)) * J (s * (n + 1) + ε)

/-- The step from `J` to `G`: `(L M^{κs²} - u t^c) G ∈ ℛ[M^{±1}]` with `c = ε(2r - 2κs) - κs²`. -/
theorem cable_step {J : ℤ → R} {κ s : ℤ} {u : Rˣ}
    (h : (fun x => J (x + s) - (u : R) * T t (-(κ * s ^ 2) - 2 * κ * s * x) * J x) ∈ laurent t) (r ε : ℤ) :
    L 1 (M t (κ * s ^ 2) (piece t J r s ε)) - ((u : R) * T t (ε * (2 * r - 2 * κ * s) - κ * s ^ 2)) • piece t J r s ε
      ∈ laurent t := by
  convert (laurent t).mul_mem (affine_mem t (κ * s ^ 2 + ε * r) (2 * κ * s ^ 2 + 4 * (ε * r)))
    (comp_affine_mem t h s (s + ε)) using 1
  funext n
  simp only [Pi.mul_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, L, M, piece]
  have e1 : T t (2 * (κ * s ^ 2) * (n + 1)) * T t (2 * (ε * r) * (n + 1 + 1))
      = T t (2 * (κ * s ^ 2 + ε * r) * n + (2 * κ * s ^ 2 + 4 * (ε * r))) := by
    rw [← T_add]; exact T_congr t (by ring)
  have e2 : T t (ε * (2 * r - 2 * κ * s) - κ * s ^ 2) * T t (2 * (ε * r) * (n + 1))
      = T t (2 * (κ * s ^ 2 + ε * r) * n + (2 * κ * s ^ 2 + 4 * (ε * r))) *
        T t (-(κ * s ^ 2) - 2 * κ * s * (s * n + (s + ε))) := by
    rw [← T_add, ← T_add]; exact T_congr t (by ring)
  rw [show s * (n + 1 + 1) + ε = s * n + (s + ε) + s by ring, show s * (n + 1) + ε = s * n + (s + ε) by ring]
  linear_combination J (s * n + (s + ε) + s) * e1 - (u : R) * J (s * n + (s + ε)) * e2

/-- Symmetrisation: from `(L M^b - u t^c) G` to `(L M^b + L⁻¹ M^{-b} - u t^c - u⁻¹ t^{-c+2b}) G`. -/
theorem symmetric_of_step {G : ℤ → R} {b c : ℤ} {u : Rˣ}
    (h : L 1 (M t b G) - ((u : R) * T t c) • G ∈ laurent t) :
    L 1 (M t b G) + L (-1) (M t (-b) G) - ((u : R) * T t c) • G - (((u⁻¹ : Rˣ) : R) * T t (-c + 2 * b)) • G
      ∈ laurent t := by
  have h1 := (laurent t).smul_mem ((laurent t).mul_mem (affine_mem t (-b) (-c + 2 * b)) (comp_affine_mem t h 1 (-1)))
    ((u⁻¹ : Rˣ) : R)
  convert (laurent t).sub_mem h h1 using 1
  funext n
  simp only [Pi.add_apply, Pi.mul_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, L, M]
  rw [show 1 * n + -1 + 1 = n by ring, show 1 * n + -1 = n + -1 by ring]
  have e1 : T t (2 * -b * n + (-c + 2 * b)) * T t (2 * b * n) = T t (-c + 2 * b) := by
    rw [← T_add]; exact T_congr t (by ring)
  have e2 : T t (2 * -b * n + (-c + 2 * b)) * T t c = T t (2 * -b * (n + -1)) := by
    rw [← T_add]; exact T_congr t (by ring)
  linear_combination ((u⁻¹ : Rˣ) : R) * G n * e1 - ((u⁻¹ : Rˣ) : R) * u * G (n + -1) * e2
    - T t (2 * -b * (n + -1)) * G (n + -1) * u.inv_mul

/-- **Tran, Proposition 4.2**, for `q = 2` and `s` odd, both parts at once: with
`c = ε(2r - 4ps) - 2ps²`, `ε = 1` for `G₁` and `ε = -1` for `G₂`,
`(L M^{2ps²} + L⁻¹ M^{-2ps²} + t^c + t^{-c + 4ps²}) G ∈ ℛ[M^{±1}]`. So `c = 2r - 2ps(s+2)` for `G₁` and
`c = -2r - 2ps(s-2)` for `G₂`.
Cited result: arxiv-1404.0331v1#proposition:4.2 -/
theorem prop_4_2 (p r : ℤ) {s : ℕ} (hs : Odd s) (ε : ℤ) :
    L 1 (M t (2 * p * s ^ 2) (cablePiece t e p 2 r s ε)) + L (-1) (M t (-(2 * p * s ^ 2)) (cablePiece t e p 2 r s ε))
      + T t (ε * (2 * r - 4 * p * s) - 2 * p * s ^ 2) • cablePiece t e p 2 r s ε
      + T t (-(ε * (2 * r - 4 * p * s) - 2 * p * s ^ 2) + 4 * p * s ^ 2) • cablePiece t e p 2 r s ε ∈ laurent t := by
  have h := symmetric_of_step t (cable_step t (κ := 2 * p) (torusJones_two_shift t e p s) r ε)
  rw [hs.neg_one_pow] at h
  convert h using 1
  rw [T_congr t (show ε * (2 * r - 4 * p * s) - 2 * p * s ^ 2 = ε * (2 * r - 2 * (2 * p) * s) - 2 * p * s ^ 2 by ring),
    T_congr t (show -(ε * (2 * r - 4 * p * s) - 2 * p * s ^ 2) + 4 * p * (s : ℤ) ^ 2
      = -(ε * (2 * r - 2 * (2 * p) * s) - 2 * p * s ^ 2) + 2 * (2 * p * s ^ 2) by ring)]
  simp only [inv_neg, inv_one, Units.val_neg, Units.val_one, neg_mul, one_mul, neg_smul, sub_neg_eq_add]
  rfl

/-- Lemma 3.1 in values, for an even shift `s`. -/
theorem torusJones_even_shift (p q : ℤ) {s : ℤ} (hs : Even s) (h0 : 0 ≤ s) :
    (fun x => torusJones t e p q (x + s) - ((1 : Rˣ) : R) * T t (-(p * q * s ^ 2) - 2 * (p * q) * s * x)
      * torusJones t e p q x) ∈ laurent t := by
  obtain ⟨m, rfl⟩ := hs
  obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ m by omega)
  convert lemma_3_1 t e p q m using 1
  funext x
  simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, L, M, Units.val_one, one_mul]
  rw [← mul_assoc (T t _), ← T_add, show x + ((m : ℤ) + m) = x + 2 * m by ring,
    T_congr t (show -(p * q * ((m : ℤ) + m) ^ 2) - 2 * (p * q) * (m + m) * x
      = -(4 * p * q * m ^ 2) + 2 * -(2 * p * q * m) * x by ring)]

/-- **Tran, Proposition 5.1**, for `s` even, both parts at once: with `c = ε(2r - 2pqs) - pqs²`,
`(L M^{pqs²} + L⁻¹ M^{-pqs²} - t^c - t^{-c + 2pqs²}) G ∈ ℛ[M^{±1}]`. So `c = 2r - pqs(s+2)` for `G₁` and
`c = -2r - pqs(s-2)` for `G₂`.
Cited result: arxiv-1404.0331v1#proposition:5.1 -/
theorem prop_5_1 (p q r : ℤ) {s : ℕ} (hs : Even s) (ε : ℤ) :
    L 1 (M t (p * q * s ^ 2) (cablePiece t e p q r s ε)) + L (-1) (M t (-(p * q * s ^ 2)) (cablePiece t e p q r s ε))
      - T t (ε * (2 * r - 2 * (p * q) * s) - p * q * s ^ 2) • cablePiece t e p q r s ε
      - T t (-(ε * (2 * r - 2 * (p * q) * s) - p * q * s ^ 2) + 2 * (p * q * s ^ 2)) • cablePiece t e p q r s ε
        ∈ laurent t := by
  have h := symmetric_of_step t (cable_step t (κ := p * q)
    (torusJones_even_shift t e p q (by exact_mod_cast hs) (Int.natCast_nonneg s)) r ε)
  simp only [inv_one, Units.val_one, one_mul] at h
  exact h

/-- **Tran, Proposition 6.1**: for `G(n) = J_T(2n + 1)`,
`(L M^{4pq} + L⁻¹ M^{-4pq} - 1 - t^{8pq}) G ∈ ℛ[M^{±1}]`.
Cited result: arxiv-1404.0331v1#proposition:6.1 -/
theorem prop_6_1 (p q : ℤ) (G : ℤ → R) (hG : ∀ n, G n = torusJones t e p q (2 * n + 1)) :
    L 1 (M t (4 * p * q) G) + L (-1) (M t (-(4 * p * q)) G) - G - T t (8 * p * q) • G ∈ laurent t := by
  have h := symmetric_of_step t (cable_step t (κ := p * q)
    (torusJones_even_shift t e p q (s := 2) (by decide) (by decide)) 0 (-1))
  have hp : piece t (torusJones t e p q) 0 2 (-1) = G := by
    funext n
    rw [piece, hG, mul_zero, mul_zero, zero_mul, T_zero, one_mul]
    exact congrArg _ (by ring)
  rw [hp, T_congr t (show -1 * (2 * 0 - 2 * (p * q) * 2) - p * q * 2 ^ 2 = 0 by ring), T_zero,
    T_congr t (show -(-1 * (2 * 0 - 2 * (p * q) * 2) - p * q * 2 ^ 2) + 2 * (p * q * 2 ^ 2) = 8 * p * q by ring),
    show p * q * 2 ^ 2 = 4 * p * q by ring] at h
  simpa using h

end QOU.BraidsAndKnots.TranCables
