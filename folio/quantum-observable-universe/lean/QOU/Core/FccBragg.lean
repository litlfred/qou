/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Tactic

/-!
# Bragg reflection from the face-centred cubic lattice

Lengths are measured in half the edge of the conventional cube, so the face-centred cubic (FCC)
lattice is the set of integer points `(x, y, z)` with `x + y + z` even. This is the lattice
`a(1,1,0) + b(1,0,1) + c(0,1,1)` that `MathlibExt.CitedLattice` uses for its bond counts
(`isFcc_iff_span`). A wave vector is written in units of `1/A`, `A` the cube edge, as Miller
indices `(h, k, l)`; its phase at the site `x` is `exp(iπ (hx + ky + lz))`.

The file proves, with no number from experiment:

* `inRecip_iff`: the reciprocal lattice of FCC is the body-centred cubic lattice: `(h, k, l)`
  gives phase `1` at every site exactly when `h, k, l` are all even or all odd;
* `structureFactor_eq`: the structure factor of the four-site cubic cell is `4` on those indices
  and `0` on the others (the FCC extinction rule), in any commutative ring;
* `laueAmp_eq_zero_of_not_dvd`, `laueAmp_mul`, `laueAmp_fcc`: the Laue sum over every site of a
  periodic block of `N³` cubic cells, with `ω` a primitive `2N`-th root of unity in a domain, is
  `4N³` at the reciprocal-lattice points and `0` at every other wave vector of the block;
* `bragg_law`: if the scattered wave vector differs from the incident one by `n` times a
  reciprocal vector of length `1/d`, the scattering is elastic and the glancing angle has sine
  `s`, then `n²λ² = 4d²s²` (Bragg's law `nλ = 2d sin θ`, squared), in any commutative ring;
* `cubic_spacing`: the planes `(h, k, l)` of a cubic lattice with edge `A` have spacing `d`
  with `d²(h² + k² + l²) = A²`;
* `fcc_sumSq_mod`, `fcc_sumSq_ge_three`: on the allowed indices `h² + k² + l²` is `3 mod 8` or
  divisible by `4`, and at least `3` unless all are zero, so the widest spacing is
  `d₁₁₁ = A/√3`.

The statements are ring identities with denominators cleared: `1/λ`, `1/d` and `1/A` enter as
hypotheses `λ²K = 1`, `d²|G|² = 1` and `A·g = 1`.
-/

open Finset

namespace QOU.Core.FccBragg

/-! ### The lattice and its reciprocal -/

/-- An integer point, in units of half the cube edge, is an FCC site when its coordinate sum is
even. -/
def IsFcc (x y z : ℤ) : Prop := 2 ∣ x + y + z

/-- The FCC sites are the integer combinations `a(1,1,0) + b(1,0,1) + c(0,1,1)`, the
parametrisation of `MathlibExt.CitedLattice`. -/
theorem isFcc_iff_span (x y z : ℤ) :
    IsFcc x y z ↔ ∃ a b c : ℤ, x = a + b ∧ y = a + c ∧ z = b + c := by
  constructor
  · rintro ⟨m, hm⟩
    exact ⟨m - z, m - y, m - x, by omega, by omega, by omega⟩
  · rintro ⟨a, b, c, rfl, rfl, rfl⟩
    exact ⟨a + b + c, by ring⟩

/-- Miller indices `(h, k, l)` lie in the reciprocal lattice of FCC when the phase
`exp(iπ(hx + ky + lz))` is `1` at every site, that is when `hx + ky + lz` is even. -/
def InRecip (h k l : ℤ) : Prop := ∀ x y z : ℤ, IsFcc x y z → 2 ∣ h * x + k * y + l * z

/-- **The reciprocal lattice of FCC is body-centred cubic**: `(h, k, l)` is a reciprocal vector
exactly when `h, k, l` are all even or all odd. -/
theorem inRecip_iff (h k l : ℤ) : InRecip h k l ↔ (2 ∣ h - k ∧ 2 ∣ k - l) := by
  constructor
  · intro H
    have h1 := H 1 1 0 ⟨1, by ring⟩
    have h2 := H 0 1 1 ⟨1, by ring⟩
    constructor <;> omega
  · rintro ⟨⟨p, hp⟩, ⟨r, hr⟩⟩ x y z hx
    obtain ⟨a, b, c, rfl, rfl, rfl⟩ := (isFcc_iff_span x y z).1 hx
    obtain rfl : h = k + 2 * p := by omega
    obtain rfl : l = k - 2 * r := by omega
    exact ⟨k * a + k * b + k * c + p * a + p * b - r * b - r * c, by ring⟩

/-! ### The structure factor of the cubic cell -/

/-- The four FCC sites of one conventional cube, in units of half its edge. -/
def basis : Finset (ℕ × ℕ × ℕ) := {(0, 0, 0), (1, 1, 0), (1, 0, 1), (0, 1, 1)}

/-- The phase `ω^(m·x)` of the wave vector `m` at the point `x`. -/
def phase {R : Type*} [CommRing R] (ω : R) (m x : ℕ × ℕ × ℕ) : R :=
  ω ^ (m.1 * x.1 + m.2.1 * x.2.1 + m.2.2 * x.2.2)

/-- The structure factor of the cubic cell: the phases `(−1)^(h·b)` summed over its four sites
`b`, which is `exp(2πi G·b)` for `G = (h, k, l)/A` and `b` in units of `A`. -/
def structureFactor {R : Type*} [CommRing R] (h : ℕ × ℕ × ℕ) : R :=
  ∑ b ∈ basis, phase (-1 : R) h b

/-- `(−1)^n` read from the parity of `n`. -/
private theorem neg_one_pow_ite {R : Type*} [CommRing R] (n : ℕ) :
    (-1 : R) ^ n = if n % 2 = 0 then 1 else -1 := by
  split_ifs with hn
  · exact Even.neg_one_pow (Nat.even_iff.2 hn)
  · exact Odd.neg_one_pow (Nat.odd_iff.2 (by omega))

/-- **The FCC extinction rule**: the structure factor is `4` when `h, k, l` are all even or all
odd, and `0` otherwise. -/
theorem structureFactor_eq {R : Type*} [CommRing R] (h : ℕ × ℕ × ℕ) :
    structureFactor (R := R) h =
      if h.1 % 2 = h.2.1 % 2 ∧ h.2.1 % 2 = h.2.2 % 2 then 4 else 0 := by
  obtain ⟨h1, h2, h3⟩ := h
  simp only [structureFactor, basis, phase]
  rw [sum_insert (by decide), sum_insert (by decide), sum_insert (by decide), sum_singleton]
  simp only [mul_zero, mul_one, add_zero, zero_add, pow_zero]
  simp only [neg_one_pow_ite]
  split_ifs <;> first | (exfalso; omega) | norm_num

/-! ### The Laue sum over a periodic crystal -/

/-- What the Laue sum needs of `ω`, over any commutative ring: `ω^N = -1`, and `ω^(2j) - 1` is not a
zero divisor for `0 < j < N`. In a domain a primitive `2N`-th root of unity is such an element
(`LaueRoot.of_isPrimitiveRoot`). -/
structure LaueRoot {R : Type*} [CommRing R] (ω : R) (N : ℕ) : Prop where
  pow_eq : ω ^ N = -1
  regular : ∀ j, 0 < j → j < N → (ω ^ 2) ^ j - 1 ∈ nonZeroDivisors R

theorem LaueRoot.sq_pow {R : Type*} [CommRing R] {ω : R} {N : ℕ} (h : LaueRoot ω N) :
    (ω ^ 2) ^ N = 1 := by rw [← pow_mul, mul_comm, pow_mul, h.pow_eq, neg_one_sq]

theorem LaueRoot.of_isPrimitiveRoot {R : Type*} [CommRing R] [NoZeroDivisors R] {ω : R} {N : ℕ}
    (hN : N ≠ 0) (hω : IsPrimitiveRoot ω (2 * N)) : LaueRoot ω N where
  pow_eq := by
    have h2 : IsPrimitiveRoot (ω ^ N) 2 := by
      simpa [hN] using hω.pow_of_dvd hN (dvd_mul_left N 2)
    exact h2.eq_neg_one_of_two_right
  regular j h0 hj := by
    have hζ : IsPrimitiveRoot (ω ^ 2) N := by
      simpa using hω.pow_of_dvd two_ne_zero (dvd_mul_right 2 N)
    have hne : (ω ^ 2) ^ j - 1 ≠ 0 := sub_ne_zero.2 (hζ.pow_ne_one_of_pos_of_lt h0.ne' hj)
    rw [mem_nonZeroDivisors_iff_right]
    exact fun x hx => (mul_eq_zero.1 hx).resolve_right hne

/-- **The Laue sum on a line**, over any commutative ring: the phases `ω^(2mj)`, `0 ≤ j < N`, add to
`N` when `N ∣ m` and cancel otherwise. -/
theorem laue_line {R : Type*} [CommRing R] {ω : R} {N : ℕ} (hN : N ≠ 0) (hω : LaueRoot ω N)
    (m : ℕ) : ∑ j ∈ range N, (ω ^ 2) ^ (m * j) = if N ∣ m then (N : R) else 0 := by
  simp only [pow_mul (ω ^ 2)]
  have hmod : (ω ^ 2) ^ m = (ω ^ 2) ^ (m % N) := by
    conv_lhs => rw [← Nat.div_add_mod m N, pow_add, pow_mul, hω.sq_pow, one_pow, one_mul]
  split_ifs with hm
  · rw [hmod, Nat.mod_eq_zero_of_dvd hm]
    simp
  · have key := mul_geom_sum ((ω ^ 2) ^ m) N
    have hx : ((ω ^ 2) ^ m) ^ N = 1 := by rw [← pow_mul, mul_comm, pow_mul, hω.sq_pow, one_pow]
    rw [hx, sub_self, mul_comm] at key
    refine (mem_nonZeroDivisors_iff_right.1 ?_) _ key
    rw [hmod]
    exact hω.regular _ (Nat.pos_of_ne_zero fun h => hm (Nat.dvd_of_mod_eq_zero h))
      (Nat.mod_lt _ (Nat.pos_of_ne_zero hN))

/-- The `N³` cubic cells of a periodic block. -/
def cells (N : ℕ) : Finset (ℕ × ℕ × ℕ) := range N ×ˢ range N ×ˢ range N

/-- The site `2n + b`: basis site `b` of cell `n`, in units of half the cube edge. -/
def site (n b : ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ := (2 * n.1 + b.1, 2 * n.2.1 + b.2.1, 2 * n.2.2 + b.2.2)

/-- Every site `2n + b` is an FCC point. -/
theorem site_isFcc (n b : ℕ × ℕ × ℕ) (hb : b ∈ basis) :
    IsFcc (site n b).1 (site n b).2.1 (site n b).2.2 := by
  simp only [basis, mem_insert, mem_singleton] at hb
  simp only [IsFcc, site]
  push_cast
  rcases hb with rfl | rfl | rfl | rfl
  · exact ⟨(n.1 : ℤ) + n.2.1 + n.2.2, by push_cast; ring⟩
  · exact ⟨(n.1 : ℤ) + n.2.1 + n.2.2 + 1, by push_cast; ring⟩
  · exact ⟨(n.1 : ℤ) + n.2.1 + n.2.2 + 1, by push_cast; ring⟩
  · exact ⟨(n.1 : ℤ) + n.2.1 + n.2.2 + 1, by push_cast; ring⟩

/-- Every FCC point of the block `[0, 2N)³` is a site `2n + b` with `n` a cell and `b` a basis
site. -/
theorem exists_site (N : ℕ) (x : ℕ × ℕ × ℕ)
    (hx : x.1 < 2 * N ∧ x.2.1 < 2 * N ∧ x.2.2 < 2 * N) (hf : IsFcc x.1 x.2.1 x.2.2) :
    ∃ n ∈ cells N, ∃ b ∈ basis, site n b = x := by
  obtain ⟨x1, x2, x3⟩ := x
  obtain ⟨m, hm⟩ := hf
  simp only at hx hm
  refine ⟨(x1 / 2, x2 / 2, x3 / 2), ?_, (x1 % 2, x2 % 2, x3 % 2), ?_, ?_⟩
  · simp only [cells, mem_product, mem_range]; omega
  · simp only [basis, mem_insert, mem_singleton, Prod.mk.injEq]; omega
  · simp only [site, Prod.mk.injEq]; omega

/-- Distinct pairs (cell, basis site) give distinct sites, so the Laue sum counts each FCC point of
the block once. -/
theorem site_injOn (n b n' b' : ℕ × ℕ × ℕ) (hb : b ∈ basis) (hb' : b' ∈ basis)
    (h : site n b = site n' b') : n = n' ∧ b = b' := by
  obtain ⟨n1, n2, n3⟩ := n
  obtain ⟨m1, m2, m3⟩ := n'
  simp only [basis, mem_insert, mem_singleton] at hb hb'
  rcases hb with rfl | rfl | rfl | rfl <;> rcases hb' with rfl | rfl | rfl | rfl <;>
    simp only [site, Prod.mk.injEq, and_true, true_and] at h ⊢ <;> omega

/-- The Laue amplitude of wave vector `m`: the phases `ω^(m·x)` summed over every FCC site `x` of
a block of `N³` cubic cells. -/
def laueAmp {R : Type*} [CommRing R] (ω : R) (N : ℕ) (m : ℕ × ℕ × ℕ) : R :=
  ∑ n ∈ cells N, ∑ b ∈ basis, phase ω m (site n b)

/-- The amplitude factors as (sum over cells) × (sum over the basis of one cell). -/
theorem laueAmp_factor {R : Type*} [CommRing R] (ω : R) (N : ℕ) (m : ℕ × ℕ × ℕ) :
    laueAmp ω N m =
      (∑ j ∈ range N, (ω ^ 2) ^ (m.1 * j)) * (∑ j ∈ range N, (ω ^ 2) ^ (m.2.1 * j)) *
        (∑ j ∈ range N, (ω ^ 2) ^ (m.2.2 * j)) * ∑ b ∈ basis, phase ω m b := by
  have hsite : ∀ n b : ℕ × ℕ × ℕ, phase ω m (site n b) =
      (ω ^ 2) ^ (m.1 * n.1) * (ω ^ 2) ^ (m.2.1 * n.2.1) * (ω ^ 2) ^ (m.2.2 * n.2.2) *
        phase ω m b := by
    intro n b
    simp only [phase, site, ← pow_mul, ← pow_add]
    congr 1
    ring
  have hc : ∑ n ∈ cells N,
      (ω ^ 2) ^ (m.1 * n.1) * (ω ^ 2) ^ (m.2.1 * n.2.1) * (ω ^ 2) ^ (m.2.2 * n.2.2) =
      (∑ j ∈ range N, (ω ^ 2) ^ (m.1 * j)) * (∑ j ∈ range N, (ω ^ 2) ^ (m.2.1 * j)) *
        (∑ j ∈ range N, (ω ^ 2) ^ (m.2.2 * j)) := by
    rw [cells, sum_product, sum_mul_sum, sum_mul]
    refine sum_congr rfl fun i _ => ?_
    rw [sum_product, sum_mul]
    refine sum_congr rfl fun j _ => ?_
    rw [mul_sum]
  simp_rw [laueAmp, hsite, ← mul_sum]
  rw [← sum_mul, hc]

/-- **Laue condition, off the reciprocal lattice**: if `N` fails to divide some component of `m`,
the phases over the block cancel. -/
theorem laueAmp_eq_zero_of_not_dvd {R : Type*} [CommRing R] {ω : R} {N : ℕ}
    (hN : N ≠ 0) (hω : LaueRoot ω N) (m : ℕ × ℕ × ℕ)
    (hm : ¬ (N ∣ m.1 ∧ N ∣ m.2.1 ∧ N ∣ m.2.2)) : laueAmp ω N m = 0 := by
  rw [laueAmp_factor, laue_line hN hω, laue_line hN hω, laue_line hN hω]
  by_cases h1 : N ∣ m.1 <;> by_cases h2 : N ∣ m.2.1 <;> by_cases h3 : N ∣ m.2.2 <;>
    simp_all

/-- **Laue condition, on the lattice of the block**: at `m = N·h` the amplitude is `N³` times the
structure factor of `h`. -/
theorem laueAmp_mul {R : Type*} [CommRing R] {ω : R} {N : ℕ}
    (hN : N ≠ 0) (hω : LaueRoot ω N) (h : ℕ × ℕ × ℕ) :
    laueAmp ω N (N * h.1, N * h.2.1, N * h.2.2) = (N : R) ^ 3 * structureFactor h := by
  rw [laueAmp_factor, laue_line hN hω, laue_line hN hω, laue_line hN hω]
  simp only [dvd_mul_right, if_true]
  have hb : ∑ b ∈ basis, phase ω (N * h.1, N * h.2.1, N * h.2.2) b = structureFactor h := by
    simp only [structureFactor]
    refine sum_congr rfl fun b _ => ?_
    simp only [phase]
    rw [show N * h.1 * b.1 + N * h.2.1 * b.2.1 + N * h.2.2 * b.2.2 =
        N * (h.1 * b.1 + h.2.1 * b.2.1 + h.2.2 * b.2.2) by ring, pow_mul, hω.pow_eq]
  rw [hb]
  ring

/-- **Laue's theorem for FCC**: on the reciprocal lattice of the block the amplitude is `4N³` at
indices of one parity and `0` at mixed parity. -/
theorem laueAmp_fcc {R : Type*} [CommRing R] {ω : R} {N : ℕ}
    (hN : N ≠ 0) (hω : LaueRoot ω N) (h : ℕ × ℕ × ℕ) :
    laueAmp ω N (N * h.1, N * h.2.1, N * h.2.2) =
      if h.1 % 2 = h.2.1 % 2 ∧ h.2.1 % 2 = h.2.2 % 2 then 4 * (N : R) ^ 3 else 0 := by
  rw [laueAmp_mul hN hω, structureFactor_eq]
  split_ifs <;> ring

/-! ### Bragg's law and the plane spacing -/

/-- The dot product on `R³`. -/
def dot {R : Type*} [CommRing R] (u v : Fin 3 → R) : R := u 0 * v 0 + u 1 * v 1 + u 2 * v 2

/-- **Bragg's law**, in a commutative ring. The incident and scattered wave vectors `k, k'` have
the same squared length `K = 1/λ²` (elastic scattering); the angle between them is twice the
glancing angle `θ`, so `k·k' = K cos 2θ = K(1 − 2s²)` with `s = sin θ`; and `k' − k = n G` for a
reciprocal vector `G` with `|G|² = 1/d²`. Then `n²λ² = 4d²s²`, the square of `nλ = 2d sin θ`. -/
theorem bragg_law {R : Type*} [CommRing R] (k k' G : Fin 3 → R) (K lam d s n : R)
    (hk : dot k k = K) (hk' : dot k' k' = K) (hang : dot k k' = K * (1 - 2 * s ^ 2))
    (hG : k' - k = n • G) (hlam : lam ^ 2 * K = 1) (hd : d ^ 2 * dot G G = 1) :
    n ^ 2 * lam ^ 2 = 4 * d ^ 2 * s ^ 2 := by
  have hdiff : dot (k' - k) (k' - k) = 4 * K * s ^ 2 := by
    simp only [dot, Pi.sub_apply] at hk hk' hang ⊢
    linear_combination hk' + hk - 2 * hang
  have hnG : dot (k' - k) (k' - k) = n ^ 2 * dot G G := by
    rw [hG]
    simp only [dot, Pi.smul_apply, smul_eq_mul]
    ring
  have e1 : n ^ 2 * dot G G = 4 * K * s ^ 2 := hnG.symm.trans hdiff
  linear_combination (lam ^ 2 * d ^ 2) * e1 - (n ^ 2 * lam ^ 2) * hd + (4 * d ^ 2 * s ^ 2) * hlam

/-- **The spacing of the planes `(h, k, l)` of a cubic lattice** with edge `A`: the reciprocal
vector is `g(h, k, l)` with `A g = 1`, and a spacing `d` with `d²|G|² = 1` satisfies
`d²(h² + k² + l²) = A²`. -/
theorem cubic_spacing {R : Type*} [CommRing R] (A g d : R) (h k l : ℤ) (G : Fin 3 → R)
    (hAg : A * g = 1) (hG0 : G 0 = g * h) (hG1 : G 1 = g * k) (hG2 : G 2 = g * l)
    (hd : d ^ 2 * dot G G = 1) :
    d ^ 2 * ((h : R) ^ 2 + (k : R) ^ 2 + (l : R) ^ 2) = A ^ 2 := by
  simp only [dot, hG0, hG1, hG2] at hd
  linear_combination A ^ 2 * hd -
    d ^ 2 * ((h : R) ^ 2 + (k : R) ^ 2 + (l : R) ^ 2) * (A * g + 1) * hAg

/-- On the reciprocal lattice of FCC, `h² + k² + l²` is `3 mod 8` (all odd) or a multiple of `4`
(all even): the allowed values are `3, 4, 8, 11, 12, 16, 19, 20, 24, …`. -/
theorem fcc_sumSq_mod (h k l : ℤ) (hr : InRecip h k l) :
    (h ^ 2 + k ^ 2 + l ^ 2) % 8 = 3 ∨ 4 ∣ h ^ 2 + k ^ 2 + l ^ 2 := by
  rw [inRecip_iff] at hr
  rcases Int.even_or_odd' h with ⟨a, rfl | rfl⟩
  · right
    obtain ⟨b, rfl⟩ : ∃ b, k = 2 * b := ⟨k / 2, by omega⟩
    obtain ⟨c, rfl⟩ : ∃ c, l = 2 * c := ⟨l / 2, by omega⟩
    exact ⟨a ^ 2 + b ^ 2 + c ^ 2, by ring⟩
  · left
    obtain ⟨b, rfl⟩ : ∃ b, k = 2 * b + 1 := ⟨k / 2, by omega⟩
    obtain ⟨c, rfl⟩ : ∃ c, l = 2 * c + 1 := ⟨l / 2, by omega⟩
    obtain ⟨p, hp⟩ := Int.even_mul_succ_self a
    obtain ⟨q, hq⟩ := Int.even_mul_succ_self b
    obtain ⟨r, hr⟩ := Int.even_mul_succ_self c
    have : (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2 = 8 * (p + q + r) + 3 := by
      linear_combination 4 * hp + 4 * hq + 4 * hr
    omega

/-- **The widest FCC planes are `(111)`**: a nonzero reciprocal vector of FCC has
`h² + k² + l² ≥ 3`, with equality at `(1, 1, 1)`, so `d² ≤ A²/3`. -/
theorem fcc_sumSq_ge_three (h k l : ℤ) (hr : InRecip h k l) (h0 : (h, k, l) ≠ (0, 0, 0)) :
    3 ≤ h ^ 2 + k ^ 2 + l ^ 2 := by
  have hpos : h ^ 2 + k ^ 2 + l ^ 2 ≠ 0 := by
    intro hz
    apply h0
    have hh : h = 0 := by nlinarith [sq_nonneg h, sq_nonneg k, sq_nonneg l]
    have hk : k = 0 := by nlinarith [sq_nonneg h, sq_nonneg k, sq_nonneg l]
    have hl : l = 0 := by nlinarith [sq_nonneg h, sq_nonneg k, sq_nonneg l]
    simp [hh, hk, hl]
  have hnn : 0 ≤ h ^ 2 + k ^ 2 + l ^ 2 := by positivity
  rcases fcc_sumSq_mod h k l hr with h8 | ⟨t, ht⟩ <;> omega

/-- `(1, 1, 1)` is a reciprocal vector of FCC with `h² + k² + l² = 3`. -/
theorem inRecip_one_one_one : InRecip 1 1 1 ∧ (1 : ℤ) ^ 2 + 1 ^ 2 + 1 ^ 2 = 3 :=
  ⟨(inRecip_iff 1 1 1).2 ⟨⟨0, by ring⟩, ⟨0, by ring⟩⟩, by norm_num⟩

/-- **Bragg reflection from FCC** (`prop:fcc-bragg-reflection`), the four parts in one statement:
(1) the reciprocal lattice is body-centred cubic; (2) the Laue sum over a periodic block vanishes
off the block's reciprocal lattice and is `4N³` or `0` on it by parity; (3) Bragg's law
`n²λ² = 4d²s²`; (4) the cubic spacing `d²(h² + k² + l²) = A²`, and on the FCC reciprocal lattice
`h² + k² + l²` is `3 mod 8` or a multiple of `4`, and at least `3` when nonzero. -/
theorem fcc_bragg_reflection :
    (∀ h k l : ℤ, InRecip h k l ↔ (2 ∣ h - k ∧ 2 ∣ k - l)) ∧
    (∀ n b : ℕ × ℕ × ℕ, b ∈ basis → IsFcc (site n b).1 (site n b).2.1 (site n b).2.2) ∧
    (∀ N : ℕ, ∀ x : ℕ × ℕ × ℕ, x.1 < 2 * N ∧ x.2.1 < 2 * N ∧ x.2.2 < 2 * N →
      IsFcc x.1 x.2.1 x.2.2 → ∃ n ∈ cells N, ∃ b ∈ basis, site n b = x) ∧
    (∀ n b n' b' : ℕ × ℕ × ℕ, b ∈ basis → b' ∈ basis → site n b = site n' b' →
      n = n' ∧ b = b') ∧
    (∀ {R : Type*} [CommRing R] {ω : R} {N : ℕ}, N ≠ 0 → LaueRoot ω N →
      (∀ m : ℕ × ℕ × ℕ, ¬ (N ∣ m.1 ∧ N ∣ m.2.1 ∧ N ∣ m.2.2) → laueAmp ω N m = 0) ∧
      (∀ h : ℕ × ℕ × ℕ, laueAmp ω N (N * h.1, N * h.2.1, N * h.2.2) =
        if h.1 % 2 = h.2.1 % 2 ∧ h.2.1 % 2 = h.2.2 % 2 then 4 * (N : R) ^ 3 else 0)) ∧
    (∀ {R : Type*} [CommRing R] (k k' G : Fin 3 → R) (K lam d s n : R),
      dot k k = K → dot k' k' = K → dot k k' = K * (1 - 2 * s ^ 2) → k' - k = n • G →
      lam ^ 2 * K = 1 → d ^ 2 * dot G G = 1 → n ^ 2 * lam ^ 2 = 4 * d ^ 2 * s ^ 2) ∧
    (∀ {R : Type*} [CommRing R] (A g d : R) (h k l : ℤ) (G : Fin 3 → R), A * g = 1 →
      G 0 = g * h → G 1 = g * k → G 2 = g * l → d ^ 2 * dot G G = 1 →
      d ^ 2 * ((h : R) ^ 2 + (k : R) ^ 2 + (l : R) ^ 2) = A ^ 2) ∧
    (∀ h k l : ℤ, InRecip h k l →
      ((h ^ 2 + k ^ 2 + l ^ 2) % 8 = 3 ∨ 4 ∣ h ^ 2 + k ^ 2 + l ^ 2) ∧
      ((h, k, l) ≠ (0, 0, 0) → 3 ≤ h ^ 2 + k ^ 2 + l ^ 2)) ∧
    (InRecip 1 1 1 ∧ (1 : ℤ) ^ 2 + 1 ^ 2 + 1 ^ 2 = 3) :=
  ⟨inRecip_iff, site_isFcc, exists_site, site_injOn,
   fun hN hω => ⟨laueAmp_eq_zero_of_not_dvd hN hω, laueAmp_fcc hN hω⟩,
   fun k k' G K lam d s n => bragg_law k k' G K lam d s n,
   fun A g d h k l G => cubic_spacing A g d h k l G,
   fun h k l hr => ⟨fcc_sumSq_mod h k l hr, fcc_sumSq_ge_three h k l hr⟩,
   inRecip_one_one_one⟩

end QOU.Core.FccBragg
