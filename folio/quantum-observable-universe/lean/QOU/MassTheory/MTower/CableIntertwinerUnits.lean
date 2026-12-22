/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# Units of a Hecke block from Jucys–Murphy intertwiners

`CableBlockCut.block_cable_cut` cuts the trace through a cable window of any shape,
given matrix units of one block of `H_{p+1}(q)`. This file builds such units, one
adjacent swap at a time, from the Jucys–Murphy elements, without matrices.

* **Intertwiner.** For `s` with `s² = h s + 1` and `L' = s L s` commuting with `L`,
  `Φ = s (L − L') + h L'` swaps the two: `Φ L = L' Φ`, `Φ L' = L Φ`, and
  `Φ² = h² L L' − (L − L')²`. With `s = σ_k`, `L = L_k`, `L' = L_{k+1}` this is the
  Hecke intertwiner; it moves a joint eigenvector of `(L_k, L_{k+1})` with eigenvalues
  `(α, β)` to one with `(β, α)`, and squares to the scalar `h² α β − (α − β)²`.
* **Arrows.** An arrow `p ⟶ p'` between idempotents is a pair `a ∈ p' B p`,
  `b ∈ p B p'` with `b a = p`, `a b = p'`. Arrows compose and invert. An intertwiner
  whose square is a unit scalar on `p` and `p'` gives an arrow (`intertwinerArrow`).
* **Star units.** Arrows `p₀ ⟶ p_k` from one base idempotent to each member of an
  orthogonal family give matrix units `u_ik = a_i b_k` (`starUnits_mul`), with
  `u_kk = p_k`. If `Σ p_k` is central and `p₀` is primitive (`p₀ h p₀ ∈ R p₀`), these
  are exactly the hypotheses of `block_cable_cut` (`block_cable_cut_of_arrows`).

So the cut for a block reduces to: Jucys–Murphy idempotents `π_T` of the block,
orthogonal, summing to a central element, `π_{T₀}` primitive, and one intertwiner
arrow along each edge of a path of admissible swaps from `T₀` to every `T`.

Ring first: commutative base ring, units given as `d * di = 1`, no division,
no matrices.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [okounkov-vershik1996] A. Okounkov, A. Vershik, A new approach to the
--      representation theory of the symmetric groups, Selecta Math. 2 (1996) 581–605.
-- Ref: [ram2003] A. Ram, Affine Hecke algebras and generalized standard Young
--      tableaux, J. Algebra 260 (2003) 367–415 (intertwiners τ_i).
-/
import QOU.MassTheory.MTower.CableBlockCut
import Mathlib.Tactic.NoncommRing

namespace QOU.MassTheory.MTower.CableIntertwinerUnits

open QOU.SchurWeyl QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
open QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.OcneanuExpectationLadder
open QOU.MassTheory.MTower.CableBlockCut

section Intertwiner

variable {R : Type*} [CommRing R] {B : Type*} [Ring B] [Algebra R B]
variable (h : R) (s L L' : B)

/-- The intertwiner `Φ = s (L − L') + h L'`. -/
def phi : B := s * (L - L') + h • L'

/-- From `L' = s L s` and `s² = h s + 1`: `s L = L' s − h L'`. -/
theorem rel_left (hquad : s * s = h • s + 1) (hL' : L' = s * L * s) :
    s * L = L' * s - h • L' := by
  have e : L' * (s - h • (1 : B)) = s * L := by
    rw [hL', mul_sub, mul_assoc, mul_assoc, hquad]
    simp only [mul_add, mul_smul_comm, mul_assoc, mul_one]
    abel
  rw [← e]
  simp only [mul_sub, mul_smul_comm, mul_one]

/-- From `L' = s L s` and `s² = h s + 1`: `s L' = L s + h L'`. -/
theorem rel_right (hquad : s * s = h • s + 1) (hL' : L' = s * L * s) :
    s * L' = L * s + h • L' := by
  have e : (s - h • (1 : B)) * L' = L * s := by
    rw [hL', sub_mul, ← mul_assoc, ← mul_assoc, hquad]
    simp only [add_mul, smul_mul_assoc, one_mul]
    abel
  have e' : s * L' = (s - h • (1 : B)) * L' + h • L' := by
    simp only [sub_mul, smul_mul_assoc, one_mul]; abel
  rw [e', e]

section Relations

variable {h s L L'}
variable (hl : s * L = L' * s - h • L') (hr : s * L' = L * s + h • L') (hc : L * L' = L' * L)
include hl hr hc

theorem phi_mul_L : phi h s L L' * L = L' * phi h s L L' := by
  have hlX : ∀ X, s * (L * X) = L' * (s * X) - h • (L' * X) := fun X => by
    rw [← mul_assoc, hl, sub_mul, smul_mul_assoc, mul_assoc]
  have hrX : ∀ X, s * (L' * X) = L * (s * X) + h • (L' * X) := fun X => by
    rw [← mul_assoc, hr, add_mul, smul_mul_assoc, mul_assoc]
  have hcX : ∀ X, L * (L' * X) = L' * (L * X) := fun X => by rw [← mul_assoc, hc, mul_assoc]
  unfold phi
  simp only [mul_add, add_mul, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc,
    hl, hr, hcX, hc]
  abel

theorem phi_mul_L' : phi h s L L' * L' = L * phi h s L L' := by
  have hlX : ∀ X, s * (L * X) = L' * (s * X) - h • (L' * X) := fun X => by
    rw [← mul_assoc, hl, sub_mul, smul_mul_assoc, mul_assoc]
  have hrX : ∀ X, s * (L' * X) = L * (s * X) + h • (L' * X) := fun X => by
    rw [← mul_assoc, hr, add_mul, smul_mul_assoc, mul_assoc]
  have hcX : ∀ X, L * (L' * X) = L' * (L * X) := fun X => by rw [← mul_assoc, hc, mul_assoc]
  unfold phi
  simp only [mul_add, add_mul, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc,
    hl, hr, hcX, hc]
  abel

/-- **The intertwiner squares into the commutative part:** `Φ² = h² L L' − (L − L')²`. -/
theorem phi_sq (hquad : s * s = h • s + 1) :
    phi h s L L' * phi h s L L' = (h ^ 2) • (L * L') - (L - L') * (L - L') := by
  have hlX : ∀ X, s * (L * X) = L' * (s * X) - h • (L' * X) := fun X => by
    rw [← mul_assoc, hl, sub_mul, smul_mul_assoc, mul_assoc]
  have hrX : ∀ X, s * (L' * X) = L * (s * X) + h • (L' * X) := fun X => by
    rw [← mul_assoc, hr, add_mul, smul_mul_assoc, mul_assoc]
  have hcX : ∀ X, L * (L' * X) = L' * (L * X) := fun X => by rw [← mul_assoc, hc, mul_assoc]
  have hqX : ∀ X, s * (s * X) = h • (s * X) + X := fun X => by
    rw [← mul_assoc, hquad, add_mul, smul_mul_assoc, one_mul]
  unfold phi
  simp only [pow_two, mul_add, add_mul, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc,
    mul_assoc, mul_one, smul_add, smul_sub, smul_smul, hlX, hrX, hl, hr, hcX, hc, hquad]
  abel

/-- **Eigenvalues are swapped.** If `L p = α p` and `L' p = β p` then `Φ p` has
`L`-eigenvalue `β` and `L'`-eigenvalue `α`. -/
theorem phi_eigen {p : B} {α β : R} (hα : L * p = α • p) (hβ : L' * p = β • p) :
    L * (phi h s L L' * p) = β • (phi h s L L' * p)
      ∧ L' * (phi h s L L' * p) = α • (phi h s L L' * p) := by
  constructor
  · rw [← mul_assoc, ← phi_mul_L' hl hr hc, mul_assoc, hβ, mul_smul_comm]
  · rw [← mul_assoc, ← phi_mul_L hl hr hc, mul_assoc, hα, mul_smul_comm]

/-- **The square on an eigenvector is the scalar** `h² α β − (α − β)²`. -/
theorem phi_sq_eigen (hquad : s * s = h • s + 1) {p : B} {α β : R}
    (hα : L * p = α • p) (hβ : L' * p = β • p) :
    phi h s L L' * (phi h s L L' * p) = (h ^ 2 * α * β - (α - β) ^ 2) • p := by
  rw [← mul_assoc, phi_sq hl hr hc hquad]
  have hLL : L * (L' * p) = (α * β) • p := by
    rw [hβ, mul_smul_comm, hα, smul_smul, mul_comm]
  simp only [sub_mul, mul_assoc, smul_mul_assoc, hα, hβ, mul_sub, mul_smul_comm, smul_smul,
    sub_smul, pow_two]
  module

end Relations

end Intertwiner

section Arrows

variable {R : Type*} [CommRing R] {B : Type*} [Ring B] [Algebra R B]

/-- **An arrow** `p ⟶ p'` between idempotents: `a ∈ p' B p`, `b ∈ p B p'`,
`b a = p`, `a b = p'`. -/
structure Arrow (p p' : B) where
  a : B
  b : B
  a_right : a * p = a
  a_left : p' * a = a
  b_right : b * p' = b
  b_left : p * b = b
  ba : b * a = p
  ab : a * b = p'

namespace Arrow

/-- The identity arrow on an idempotent. -/
def refl (p : B) (hp : p * p = p) : Arrow p p :=
  ⟨p, p, hp, hp, hp, hp, hp, hp⟩

/-- The inverse arrow. -/
def symm {p p' : B} (f : Arrow p p') : Arrow p' p :=
  ⟨f.b, f.a, f.b_right, f.b_left, f.a_right, f.a_left, f.ab, f.ba⟩

/-- Composition of arrows. -/
def comp {p p' p'' : B} (f : Arrow p p') (g : Arrow p' p'') : Arrow p p'' where
  a := g.a * f.a
  b := f.b * g.b
  a_right := by rw [mul_assoc, f.a_right]
  a_left := by rw [← mul_assoc, g.a_left]
  b_right := by rw [mul_assoc, g.b_right]
  b_left := by rw [← mul_assoc, f.b_left]
  ba := by
    rw [show f.b * g.b * (g.a * f.a) = f.b * (g.b * g.a) * f.a by noncomm_ring, g.ba,
      f.b_right, f.ba]
  ab := by
    rw [show g.a * f.a * (f.b * g.b) = g.a * (f.a * f.b) * g.b by noncomm_ring, f.ab,
      g.a_right, g.ab]

end Arrow

/-- **An intertwiner gives an arrow.** If `Φ` maps `p` into `p'` and `p'` into `p`
(`Φ p = p' Φ p`, `Φ p' = p Φ p'`) and `Φ² = d` on both, with `d` a unit, then
`(Φ p, d⁻¹ Φ p')` is an arrow `p ⟶ p'`. -/
def intertwinerArrow {p p' Φ : B} {d di : R} (hd : d * di = 1)
    (hp : p * p = p) (hp' : p' * p' = p')
    (h1 : p' * (Φ * p) = Φ * p) (h2 : p * (Φ * p') = Φ * p')
    (hsq : Φ * (Φ * p) = d • p) (hsq' : Φ * (Φ * p') = d • p') : Arrow p p' where
  a := Φ * p
  b := di • (Φ * p')
  a_right := by rw [mul_assoc, hp]
  a_left := h1
  b_right := by rw [smul_mul_assoc, mul_assoc, hp']
  b_left := by rw [mul_smul_comm, h2]
  ba := by
    rw [smul_mul_assoc, show Φ * p' * (Φ * p) = Φ * (p' * (Φ * p)) by noncomm_ring, h1, hsq,
      smul_smul, mul_comm, hd, one_smul]
  ab := by
    rw [mul_smul_comm, show Φ * p * (Φ * p') = Φ * (p * (Φ * p')) by noncomm_ring, h2, hsq',
      smul_smul, mul_comm, hd, one_smul]

variable {d : ℕ} [NeZero d] (p : Fin d → B) (arr : ∀ k, Arrow (p 0) (p k))

/-- **Star units** `u_ik = a_i b_k` from arrows out of `p₀`. -/
def starUnits (i k : Fin d) : B := (arr i).a * (arr k).b

theorem starUnits_diag (k : Fin d) : starUnits p arr k k = p k := (arr k).ab

variable {p}

theorem starUnits_mul (horth : ∀ i j, i ≠ j → p i * p j = 0) (i k l m : Fin d) :
    starUnits p arr i k * starUnits p arr l m
      = if k = l then starUnits p arr i m else 0 := by
  unfold starUnits
  split_ifs with hkl
  · subst hkl
    rw [mul_assoc, ← mul_assoc (arr k).b, (arr k).ba, ← mul_assoc, (arr i).a_right]
  · have : (arr k).b * (arr l).a = 0 := by
      rw [← (arr k).b_right, ← (arr l).a_left, mul_assoc, ← mul_assoc (p k), horth k l hkl,
        zero_mul, mul_zero]
    rw [mul_assoc, ← mul_assoc (arr k).b, this, zero_mul, mul_zero]

theorem starUnits_full (horth : ∀ i j, i ≠ j → p i * p j = 0)
    (hidem : p 0 * p 0 = p 0) (hcent : ∀ x : B, (∑ k, p k) * x = x * ∑ k, p k) (x : B) :
    starUnits p arr 0 0 * x = ∑ k, starUnits p arr 0 0 * x * starUnits p arr k k := by
  simp only [starUnits_diag]
  have h0 : p 0 * ∑ k, p k = p 0 := by
    rw [Finset.mul_sum, Finset.sum_eq_single (0 : Fin d)]
    · exact hidem
    · intro k _ hk; exact horth 0 k (Ne.symm hk)
    · intro h; exact absurd (Finset.mem_univ _) h
  calc p 0 * x = p 0 * (∑ k, p k) * x := by rw [h0]
    _ = p 0 * x * ∑ k, p k := by rw [mul_assoc, hcent, ← mul_assoc]
    _ = ∑ k, p 0 * x * p k := by rw [Finset.mul_sum]

end Arrows

section Cut

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A} [hbt : BraidedTower T]
variable {q qi : R} (hq : q * qi = 1)
variable (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1)

/-- **The cable cut from arrows.** Let `p₀, …, p_{d−1}` be orthogonal idempotents of
`H_{p+1}(q)` whose sum is central, with `p₀` primitive, and an arrow `p₀ ⟶ p_k` for
each `k` (for Jucys–Murphy idempotents: a product of intertwiner arrows along a path of
admissible swaps). Then the trace cuts through the window:
`tr(a e₀₀ b) tr(e₀₀) = Σ_k tr(a e₀ₖ) tr(eₖ₀ b)`. -/
theorem block_cable_cut_of_arrows (OE : OcneanuExpectation T) (n p j : ℕ) (d : ℕ) [NeZero d]
    (P : Fin d → Hecke R q qi (p + 1)) (arr : ∀ k, Arrow (P 0) (P k))
    (horth : ∀ i k, i ≠ k → P i * P k = 0) (hidem : P 0 * P 0 = P 0)
    (hcent : ∀ x, (∑ k, P k) * x = x * ∑ k, P k)
    (hmin : ∀ x, ∃ μ : R, P 0 * x * P 0 = μ • P 0)
    (a : A) (ha : a ∈ shiftedUpTo T 0 (n + p)) (b : A) (hb : b ∈ shiftedUpTo T n (n + p + j)) :
    T.tr (a * shiftHom hq hquad n p (starUnits P arr 0 0) * b)
        * T.tr (shiftHom hq hquad n p (starUnits P arr 0 0))
      = ∑ k, T.tr (a * shiftHom hq hquad n p (starUnits P arr 0 k))
          * T.tr (shiftHom hq hquad n p (starUnits P arr k 0) * b) :=
  block_cable_cut hq hquad OE n p j d (starUnits P arr)
    (starUnits_mul arr horth) (starUnits_full arr horth hidem hcent)
    (fun x => by rw [starUnits_diag]; exact hmin x) a ha b hb

end Cut

end QOU.MassTheory.MTower.CableIntertwinerUnits
