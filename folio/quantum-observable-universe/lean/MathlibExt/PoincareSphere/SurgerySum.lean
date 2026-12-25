/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.PoincareSphere.GaussSum
import Mathlib.Algebra.GroupWithZero.Units.Basic

/-!
# The surgery sum of the Poincaré sphere: the legs

The Poincaré sphere is surgery on an unknot with framing `0` and three meridians with framings `-2`,
`3`, `5`. In the Reshetikhin-Turaev sum the colour `k` of the meridian with framing `q` gives

`leg q l = ∑_{0 < k < N} E (30 q k²) (a^k - a^{-k}) (a^{lk} - a^{-lk})`, `a = E 60 = e^{πi/N}`,

where `l` is the colour of the central unknot, and the whole sum is
`S = ∑_{0 < l < N} leg (-2) l · leg 3 l · leg 5 l / (a^l - a^{-l})`.

This file rewrites it as a single quadratic sum (`surgerySum_mul`):

`2 S · G₂ G₃ G₅ = (2N)³ E (-1) ∑_{k < 60N, N ∤ k} E (-k²) ∏_{p = 2,3,5} (E (60k/p) - E (-60k/p)) / (a^k - a^{-k})`,

with the Gauss sums `G_p` of `leg_mul_gauss`. Each leg becomes a sum over the residues modulo `p`, and
the Chinese remainder theorem joins `l` and the three residues to one `k` modulo `60N`.
-/

set_option autoImplicit false

namespace MathlibExt.PoincareSphere

open Finset MathlibExt.PeriodicSum

variable {R : Type*} [CommRing R]

/-- The sum over the colours of the meridian with framing `q`; `l` is the colour of the centre. -/
def leg (N : ℕ) (ω : Rˣ) (q l : ℤ) : R :=
  ∑ k ∈ Ico 1 N, E ω (30 * q * k ^ 2) * (E ω (60 * k) - E ω (-(60 * k))) *
    (E ω (60 * (l * k)) - E ω (-(60 * (l * k))))

/-- `1 / (a^k - a^{-k})`, with the value `0` where `N ∣ k`. -/
noncomputable def invSin (N : ℕ) (ω : Rˣ) (k : ℤ) : R :=
  if (N : ℤ) ∣ k then 0 else Ring.inverse (E ω (60 * k) - E ω (-(60 * k)))

/-- The numerator `∏_{p = 2,3,5} (E (60k/p) - E (-60k/p))`. -/
def numer (ω : Rˣ) (k : ℤ) : R :=
  (E ω (30 * k) - E ω (-(30 * k))) * (E ω (20 * k) - E ω (-(20 * k))) *
    (E ω (12 * k) - E ω (-(12 * k)))

/-- The Reshetikhin-Turaev sum over the colours of the surgery link, without its constant factors. -/
noncomputable def surgerySum (N : ℕ) (ω : Rˣ) : R :=
  ∑ l ∈ Ico 1 N, leg N ω (-2) l * leg N ω 3 l * leg N ω 5 l * invSin N ω l

/-- The Gauss sum `∑_{x < 2pN} E (-c x²)`. -/
def gauss (N : ℕ) (ω : Rˣ) (c : ℤ) (p : ℕ) : R := ∑ x ∈ range (p * (2 * N)), E ω (-c * x ^ 2)

namespace IsRoot

variable {N : ℕ} {ω : Rˣ} (h : IsRoot N ω)

include h

theorem isUnit_sin {k : ℤ} (hk : ¬ (N : ℤ) ∣ k) : IsUnit (E ω (60 * k) - E ω (-(60 * k))) := by
  have h1 : E ω (60 * k) - E ω (-(60 * k)) = E ω (-(60 * k)) * (E ω (120 * k) - 1) := by
    rw [mul_sub, ← E_add, mul_one]; congr 2; ring
  rw [h1]
  exact (ω ^ (-(60 * k)) : Rˣ).isUnit.mul (h.unit k hk)

theorem mul_invSin {k : ℤ} (hk : ¬ (N : ℤ) ∣ k) :
    (E ω (60 * k) - E ω (-(60 * k))) * invSin N ω k = 1 := by
  rw [invSin, if_neg hk]; exact Ring.mul_inverse_cancel _ (h.isUnit_sin hk)

theorem invSin_neg (k : ℤ) : invSin N ω (-k) = -invSin N ω k := by
  by_cases hk : (N : ℤ) ∣ k
  · rw [invSin, invSin, if_pos hk, if_pos ((dvd_neg).mpr hk), neg_zero]
  · refine (h.isUnit_sin hk).mul_left_cancel ?_
    have h1 := h.mul_invSin (k := -k) (by rwa [dvd_neg])
    rw [mul_neg 60 k, neg_neg] at h1
    linear_combination h.mul_invSin hk - h1

theorem invSin_periodic : Function.Periodic (invSin N ω) ((2 * N : ℕ) : ℤ) := fun k => by
  have h1 : (N : ℤ) ∣ k + ((2 * N : ℕ) : ℤ) ↔ (N : ℤ) ∣ k := dvd_add_left ⟨2, by push_cast; ring⟩
  rw [invSin, invSin]
  simp only [h1]
  rw [h.E_eq (x := 60 * (k + ((2 * N : ℕ) : ℤ))) (y := 60 * k) ⟨1, by push_cast; ring⟩,
    h.E_eq (x := -(60 * (k + ((2 * N : ℕ) : ℤ)))) (y := -(60 * k)) ⟨-1, by push_cast; ring⟩]

/-- A leg is a difference of two sums over all `2N` residues. -/
theorem leg_eq (q l : ℤ) :
    leg N ω q l = ∑ k ∈ range (2 * N), E ω (30 * q * k ^ 2 - 60 * (l + 1) * k)
      - ∑ k ∈ range (2 * N), E ω (30 * q * k ^ 2 - 60 * (l - 1) * k) := by
  have hper : ∀ m : ℤ, Function.Periodic (fun k : ℤ => E ω (30 * q * k ^ 2 - 60 * m * k))
      ((2 * N : ℕ) : ℤ) := fun m => by
    have := h.quad_periodic (a := 30 * q) (b := -(60 * m)) (L := ((2 * N : ℕ) : ℤ))
      ⟨q, by push_cast; ring⟩ ⟨q * N, by push_cast; ring⟩ ⟨-m, by push_cast; ring⟩
    simpa only [neg_mul, ← sub_eq_add_neg] using this
  rw [sum_fold h.pos (hper (l + 1)), sum_fold h.pos (hper (l - 1)),
    h.E_eq (x := 30 * q * (N : ℤ) ^ 2 - 60 * (l + 1) * N)
      (y := 30 * q * (N : ℤ) ^ 2 - 60 * (l - 1) * N) ⟨-1, by ring⟩,
    show (30 * q * 0 ^ 2 - 60 * (l + 1) * 0 : ℤ) = 30 * q * 0 ^ 2 - 60 * (l - 1) * 0 by ring,
    add_sub_add_left_eq_sub, ← sum_sub_distrib, leg]
  refine sum_congr rfl fun k _ => ?_
  simp only [mul_sub, sub_mul, ← E_add]
  ring_nf

/-- `leg q l` times its Gauss sum is a sum over the residues modulo `p = |q|`. -/
theorem leg_mul {c q s : ℤ} {p : ℕ} (hcq : c * q = 30) (hq : (p : ℤ) = s * q)
    (hp : 0 < p) (l : ℤ) :
    leg N ω q l * gauss N ω c p = 2 * N * ∑ n ∈ range p,
      (E ω (-c * (2 * N * n + l + 1) ^ 2) - E ω (-c * (2 * N * n + l - 1) ^ 2)) := by
  rw [h.leg_eq, sub_mul, gauss, h.leg_mul_gauss hcq hq hp, h.leg_mul_gauss hcq hq hp,
    ← mul_sub, ← sum_sub_distrib]
  simp only [add_assoc, add_sub_assoc]

/-- The three residue sums join to one sum modulo `30`. -/
theorem legs_mul (l : ℤ) :
    leg N ω (-2) l * leg N ω 3 l * leg N ω 5 l *
        (gauss N ω (-15) 2 * gauss N ω 10 3 * gauss N ω 6 5)
      = (2 * N) ^ 3 * E ω (-1) * ∑ t ∈ range 30,
        E ω (-(2 * N * t + l) ^ 2) * numer ω (2 * N * t + l) := by
  have hper : ∀ (c b : ℤ) (p : ℤ), (30 : ℤ) ∣ c * p →
      Function.Periodic (fun n : ℤ => E ω (-c * (2 * N * n + l + b) ^ 2)) p := fun c b p hd n => by
    obtain ⟨d, hd⟩ := hd
    exact h.E_eq ⟨-d * (2 * N * n + l + b + N * p), by
      linear_combination (-(4 * N * (2 * N * n + l + b)) - 4 * N ^ 2 * p : ℤ) * hd⟩
  have hF : ∀ c p : ℤ, (30 : ℤ) ∣ c * p → Function.Periodic (fun n : ℤ =>
      E ω (-c * (2 * N * n + l + 1) ^ 2) - E ω (-c * (2 * N * n + l - 1) ^ 2)) p := fun c p hd =>
    (hper c 1 p hd).sub (by simpa only [← sub_eq_add_neg] using hper c (-1) p hd)
  have hcrt := sum_range_thirty (hF (-15) 2 ⟨-1, by norm_num⟩) (hF 10 3 ⟨1, by norm_num⟩)
    (hF 6 5 ⟨1, by norm_num⟩)
  have h2 := h.leg_mul (c := -15) (q := -2) (s := -1) (p := 2) (by norm_num) (by norm_num)
    (by norm_num) l
  have h3 := h.leg_mul (c := 10) (q := 3) (s := 1) (p := 3) (by norm_num) (by norm_num)
    (by norm_num) l
  have h5 := h.leg_mul (c := 6) (q := 5) (s := 1) (p := 5) (by norm_num) (by norm_num)
    (by norm_num) l
  have hT : ∀ t ∈ range 30,
      (E ω (-(-15) * (2 * N * t + l + 1) ^ 2) - E ω (-(-15) * (2 * N * t + l - 1) ^ 2)) *
        (E ω (-10 * (2 * N * t + l + 1) ^ 2) - E ω (-10 * (2 * N * t + l - 1) ^ 2)) *
        (E ω (-6 * (2 * N * t + l + 1) ^ 2) - E ω (-6 * (2 * N * t + l - 1) ^ 2))
      = E ω (-1) * (E ω (-(2 * N * t + l) ^ 2) * numer ω (2 * N * t + l)) := fun t _ => by
    generalize (2 * N * t + l : ℤ) = k
    rw [numer]
    simp only [mul_sub, sub_mul, ← E_add]
    ring_nf
  beta_reduce at hcrt
  rw [sum_congr rfl hT, ← mul_sum] at hcrt
  have h235 := congrArg₂ (· * ·) (congrArg₂ (· * ·) h2 h3) h5
  beta_reduce at h235
  linear_combination h235 - (2 * N) ^ 3 * hcrt

/-- **The surgery sum as one quadratic sum modulo `60N`.** -/
theorem surgerySum_mul :
    2 * surgerySum N ω * (gauss N ω (-15) 2 * gauss N ω 10 3 * gauss N ω 6 5)
      = (2 * N) ^ 3 * E ω (-1) *
        ∑ k ∈ range (30 * (2 * N)), E ω (-(k : ℤ) ^ 2) * numer ω k * invSin N ω k := by
  let U : ℤ → R := fun k => E ω (-k ^ 2) * numer ω k * invSin N ω k
  have hU : ∀ k, U k = E ω (-k ^ 2) * numer ω k * invSin N ω k := fun _ => rfl
  have hneg : ∀ k, U (-k) = U k := fun k => by
    rw [hU, hU, h.invSin_neg, neg_sq, numer, numer]
    simp only [mul_neg, neg_neg]
    ring
  have hper : ∀ i : ℤ, Function.Periodic (fun t : ℤ => U (((2 * N : ℕ) : ℤ) * t + i)) (30 : ℕ) := by
    intro i t
    have e : ∀ b : ℤ, E ω (b * (((2 * N : ℕ) : ℤ) * (t + (30 : ℕ)) + i))
        = E ω (b * (((2 * N : ℕ) : ℤ) * t + i)) ∨ ¬ (2 : ℤ) ∣ b := fun b => by
      by_cases hb : (2 : ℤ) ∣ b
      · obtain ⟨d, rfl⟩ := hb
        exact Or.inl (h.E_eq ⟨d, by push_cast; ring⟩)
      · exact Or.inr hb
    have e' : ∀ b : ℤ, (2 : ℤ) ∣ b → E ω (b * (((2 * N : ℕ) : ℤ) * (t + (30 : ℕ)) + i))
        = E ω (b * (((2 * N : ℕ) : ℤ) * t + i)) := fun b hb => (e b).resolve_right (not_not.mpr hb)
    have e1 : E ω (-(((2 * N : ℕ) : ℤ) * (t + (30 : ℕ)) + i) ^ 2)
        = E ω (-(((2 * N : ℕ) : ℤ) * t + i) ^ 2) := h.E_eq
      ⟨-(((2 * N : ℕ) : ℤ) * t + i) - 30 * N, by push_cast; ring⟩
    have e2 : invSin N ω (((2 * N : ℕ) : ℤ) * (t + (30 : ℕ)) + i)
        = invSin N ω (((2 * N : ℕ) : ℤ) * t + i) :=
      eq_of_dvd h.invSin_periodic ⟨30, by push_cast; ring⟩
    simp only [hU, numer, e1, e2, ← neg_mul, e' 30 ⟨15, by norm_num⟩, e' (-30) ⟨-15, by norm_num⟩,
      e' 20 ⟨10, by norm_num⟩, e' (-20) ⟨-10, by norm_num⟩, e' 12 ⟨6, by norm_num⟩,
      e' (-12) ⟨-6, by norm_num⟩]
  have hzero : ∀ k : ℤ, (N : ℤ) ∣ k → U k = 0 := fun k hk => by
    rw [hU, invSin, if_pos hk, mul_zero]
  have hsum : ∑ k ∈ range (30 * (2 * N)), U k
      = 2 * ∑ l ∈ Ico 1 N, ∑ t ∈ range 30, U (((2 * N : ℕ) : ℤ) * t + l) := by
    rw [sum_range_mul U 30 (2 * N), sum_comm]
    have hfold := sum_fold (f := fun i : ℤ => ∑ t ∈ range 30, U (((2 * N : ℕ) : ℤ) * t + i)) h.pos
      (fun i => by
        have := sum_shift (by norm_num) (hper i) 1
        beta_reduce at this ⊢
        rw [← this]
        refine sum_congr rfl fun t _ => congrArg U ?_
        ring)
    beta_reduce at hfold
    have hz : ∀ c : ℤ, ∑ t ∈ range 30, U (((2 * N : ℕ) : ℤ) * t + N * c) = 0 := fun c =>
      sum_eq_zero fun t _ => hzero _ ⟨2 * t + c, by push_cast; ring⟩
    have hz0 := hz 0
    have hz1 := hz 1
    rw [mul_zero] at hz0
    rw [mul_one] at hz1
    rw [hfold, mul_sum, hz0, hz1, zero_add, zero_add]
    refine sum_congr rfl fun l _ => ?_
    refine Eq.trans (congrArg _ ?_) (two_mul _).symm
    rw [← sum_neg (by norm_num) (hper l)]
    refine sum_congr rfl fun t _ => ?_
    rw [← hneg]
    congr 1
    ring
  rw [show ∑ k ∈ range (30 * (2 * N)), E ω (-(k : ℤ) ^ 2) * numer ω k * invSin N ω k
      = ∑ k ∈ range (30 * (2 * N)), U k from rfl, hsum, surgerySum, mul_sum, mul_sum, sum_mul,
    mul_sum]
  refine sum_congr rfl fun l _ => ?_
  have h1 := h.legs_mul l
  have h2 : ∀ t ∈ range 30, U (((2 * N : ℕ) : ℤ) * t + l)
      = E ω (-(2 * N * t + l : ℤ) ^ 2) * numer ω (2 * N * t + l) * invSin N ω l := fun t _ => by
    rw [hU, eq_of_dvd h.invSin_periodic (x := ((2 * N : ℕ) : ℤ) * t + l) (y := l)
      ⟨t, by ring⟩]
    push_cast
    rfl
  rw [sum_congr rfl h2, ← sum_mul]
  linear_combination 2 * invSin N ω l * h1

end IsRoot

end MathlibExt.PoincareSphere
