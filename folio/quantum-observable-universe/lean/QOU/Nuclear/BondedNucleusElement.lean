/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.BraidedBlockShiftTrace
import HeckeTemperleyLieb.MarkovBondLetter
import QOU.Nuclear.BondWordReadingsTrace
import QOU.StandardModel.Particles.Composites

/-!
# The bonded nucleus as an element of the Hecke tower

`QOU.StandardModel.Particles.Nucleus.freeWord` gives a nucleus its nucleon words and no bonds.
The bond between two nucleons is the Temperley–Lieb cup–cap `E = q − g`. It is a linear
combination of braids and not a braid, so a bonded nucleus is an element of the Hecke tower and
not a braid word. This file builds it.

Nucleon `k` is the Borromean word `(g_{3k} g_{3k+1}⁻¹)³` on strands `3k, 3k+1, 3k+2`. Nucleon `A`
is joined to the ones before it at the generator `3A − 1`, the only one that crosses from strand
`3A − 1` to strand `3A`. A bond between two other strands is the same cup–cap carried there by a
braid: `u E u⁻¹`, with `u` a braid that does not use the joining generator (`Transport`). Which
earlier nucleon is joined, by which of its strands, by which strand of the new nucleon, and over or
under what, is all in `u`.

* `bondAt_sq`, `tr_bondAt`: every such bond satisfies `B² = (q + q⁻¹) B` and `tr B = q − z`.
* `Nucleus.bondedElement`: the nucleus joined into a tree, one bond for each nucleon after the first.
* `tr_bondedElement`: its trace is `(q − z)^(A−1) · tr(nucleon)^A`, whatever the routing `u`. At the
  corpus parameter `(q² + 1) z = q³` this is `(q² + 1)^(A−1) · tr = q^(A−1) · tr(nucleon)^A`.
* `deuteron_bonded`: the deuteron, one bond, trace `q / (q² + 1)` times the square of a nucleon's.
* `triton_helion_bonded`: with the same routing the triton and the helion have the same element.

Not here: a bond that closes a cycle. With a triangle or a tetrahedron of bonds the trace depends
on the routing, so a nucleus with such bonds needs its routing as further data
(`QOU.Nuclear.BondWordReadingsTrace`, `QOU.Nuclear.CupCapCycleTerm`).

Any commutative ring `R`, any `R`-algebra `A`; no division, no order, no measured value.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondedNucleusElement

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
open QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.BraidedBlockShiftTrace
open QOU.Hecke.MarkovBondLetter
open QOU.Nuclear.BondWordReadingsTrace (cupCap)
open QOU.StandardModel.Particles (Nucleus deuteron triton helion alphaParticle)

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A)

/-- A braid that carries the joining bond of nucleon `k + 1` to other strands: an invertible
element made of generators below `3k + 5` (the strands of nucleons `0, …, k + 1`) other than the
joining generator `3k + 2`. -/
structure Transport (k : ℕ) where
  /-- The braid. -/
  u : A
  /-- Its inverse. -/
  uinv : A
  mul_inv : u * uinv = 1
  inv_mul : uinv * u = 1
  avoid : u ∈ avoiding T (3 * k + 2)
  avoid_inv : uinv ∈ avoiding T (3 * k + 2)
  low : u ∈ below T (3 * k + 5)
  low_inv : uinv ∈ below T (3 * k + 5)

/-- No transport: the bond joins the neighbouring strands `3k + 2` and `3k + 3`. -/
def Transport.refl (k : ℕ) : Transport T k where
  u := 1
  uinv := 1
  mul_inv := one_mul 1
  inv_mul := one_mul 1
  avoid := Subalgebra.one_mem _
  avoid_inv := Subalgebra.one_mem _
  low := Subalgebra.one_mem _
  low_inv := Subalgebra.one_mem _

instance (k : ℕ) : Inhabited (Transport T k) := ⟨Transport.refl T k⟩

/-- The bond that joins nucleon `k + 1` to the earlier ones along the transport `t`: the cup–cap
`q − g` at the joining generator, conjugated by the transport. -/
def bondAt (q : R) {k : ℕ} (t : Transport T k) : A := t.u * cupCap T q (3 * k + 2) * t.uinv

/-- The cup–cap is `[2]` times an idempotent, without dividing: `E² = (q + q⁻¹) E`. -/
theorem cupCap_sq {q qi : R} (hq : q * qi = 1) (i : ℕ)
    (hquad : T.g i * T.g i = (q - qi) • T.g i + 1) :
    cupCap T q i * cupCap T q i = (q + qi) • cupCap T q i := by
  have e : cupCap T q i * cupCap T q i
      = (q * q) • (1 : A) - (2 * q) • T.g i + T.g i * T.g i := by
    simp only [cupCap, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    module
  have e2 : (q + qi) • cupCap T q i = (q * q + 1) • (1 : A) - (q + qi) • T.g i := by
    rw [cupCap, smul_sub, smul_smul, add_mul, mul_comm qi q, hq]
  rw [e, e2, hquad]
  module

/-- Every transported bond satisfies the same relation. -/
theorem bondAt_sq {q qi : R} (hq : q * qi = 1) {k : ℕ} (t : Transport T k)
    (hquad : T.g (3 * k + 2) * T.g (3 * k + 2) = (q - qi) • T.g (3 * k + 2) + 1) :
    bondAt T q t * bondAt T q t = (q + qi) • bondAt T q t := by
  calc bondAt T q t * bondAt T q t
      = t.u * cupCap T q (3 * k + 2) * (t.uinv * t.u) * cupCap T q (3 * k + 2) * t.uinv := by
        simp only [bondAt, mul_assoc]
    _ = t.u * (cupCap T q (3 * k + 2) * cupCap T q (3 * k + 2)) * t.uinv := by
        rw [t.inv_mul, mul_one]; simp only [mul_assoc]
    _ = (q + qi) • bondAt T q t := by
        rw [cupCap_sq T hq _ hquad, mul_smul_comm, smul_mul_assoc, bondAt]

/-- The trace of a bond is `q − z`, wherever it is carried. -/
theorem tr_bondAt (q : R) {k : ℕ} (t : Transport T k) : T.tr (bondAt T q t) = q - T.z := by
  rw [bondAt, T.tr_mul_comm, ← mul_assoc, t.inv_mul, one_mul, cupCap, map_sub, map_smul,
    T.tr_one, T.tr_gen, smul_eq_mul, mul_one]

/-- The strands of nucleons `0, …, n` joined into a tree: nucleon blocks `blk`, and for each
nucleon after the first one bond, carried by the transport `t k`. -/
def bondedTree (q : R) (blk : ℕ → A) (t : ∀ k, Transport T k) : ℕ → A
  | 0 => blk 0
  | n + 1 => bondedTree q blk t n * blk (n + 1) * bondAt T q (t n)

theorem below_mono {i j : ℕ} (h : i ≤ j) : below T i ≤ below T j := by
  refine Algebra.adjoin_mono ?_
  rintro _ ⟨s, hs, rfl⟩
  exact ⟨s, by omega, rfl⟩

theorem below_le_avoiding (i : ℕ) : below T i ≤ avoiding T i := by
  refine Algebra.adjoin_mono ?_
  rintro _ ⟨s, hs, rfl⟩
  exact ⟨s, by omega, rfl⟩

theorem above_le_avoiding (i : ℕ) : above T i ≤ avoiding T i := by
  refine Algebra.adjoin_mono ?_
  rintro _ ⟨s, hs, rfl⟩
  exact ⟨s, by omega, rfl⟩

theorem g_mem_below {s i : ℕ} (h : s < i) : T.g s ∈ below T i :=
  Algebra.subset_adjoin ⟨s, h, rfl⟩

theorem g_mem_above {s i : ℕ} (h : i < s) : T.g s ∈ above T i :=
  Algebra.subset_adjoin ⟨s, h, rfl⟩

theorem bondedTree_mem (q : R) (blk : ℕ → A) (t : ∀ k, Transport T k)
    (hlow : ∀ k, blk k ∈ below T (3 * k + 2)) : ∀ n, bondedTree T q blk t n ∈ below T (3 * n + 2)
  | 0 => hlow 0
  | n + 1 => by
      have hE : cupCap T q (3 * n + 2) ∈ below T (3 * (n + 1) + 2) :=
        Subalgebra.sub_mem _ (Subalgebra.smul_mem _ (Subalgebra.one_mem _) _)
          (g_mem_below T (by omega))
      exact Subalgebra.mul_mem _ (Subalgebra.mul_mem _
        (below_mono T (by omega) (bondedTree_mem q blk t hlow n)) (hlow (n + 1)))
        (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (t n).low hE) (t n).low_inv)

variable [hbt : BraidedTower T]

/-- **Each bond of a tree multiplies the trace by `q − z`, whatever its routing.** For nucleon
blocks in their own strand windows, the trace of the bonded tree on `n + 1` nucleons is
`(q − z)^n` times the product of the traces of the blocks. -/
theorem tr_bondedTree (q : R) (blk : ℕ → A) (t : ∀ k, Transport T k)
    (hlow : ∀ k, blk k ∈ below T (3 * k + 2)) (hup : ∀ k, blk (k + 1) ∈ above T (3 * k + 2)) :
    ∀ n, T.tr (bondedTree T q blk t n)
      = (q - T.z) ^ n * ∏ k ∈ Finset.range (n + 1), T.tr (blk k)
  | 0 => by simp [bondedTree]
  | n + 1 => by
      have hX := bondedTree_mem T q blk t hlow n
      have ha : bondedTree T q blk t n * blk (n + 1) * (t n).u ∈ avoiding T (3 * n + 2) :=
        Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (below_le_avoiding T _ hX)
          (above_le_avoiding T _ (hup n))) (t n).avoid
      have hE : cupCap T q (3 * n + 2) = (-1 : R) • T.g (3 * n + 2) + q • (1 : A) := by
        rw [cupCap, neg_one_smul]; abel
      have hdis : T.tr (bondedTree T q blk t n * blk (n + 1))
          = T.tr (bondedTree T q blk t n) * T.tr (blk (n + 1)) :=
        disjointBlock_of_braided T _ _ (below_le_H T _ hX) _ (above_le_shifted' T _ (hup n))
      have key := tr_bond_letter T ha (t n).avoid_inv (-1) q
      rw [← hE] at key
      calc T.tr (bondedTree T q blk t (n + 1))
          = T.tr (bondedTree T q blk t n * blk (n + 1) * (t n).u * cupCap T q (3 * n + 2)
              * (t n).uinv) := by simp only [bondedTree, bondAt, mul_assoc]
        _ = (-1 * T.z + q) * T.tr (bondedTree T q blk t n * blk (n + 1)) := by
            rw [key, mul_assoc _ (t n).u, (t n).mul_inv, mul_one]
        _ = _ := by
            rw [hdis, tr_bondedTree q blk t hlow hup n, Finset.prod_range_succ _ (n + 1), pow_succ]
            ring

/-! ## The nucleon block -/

/-- The nucleon word `(g₀ g₁⁻¹)³` as a list of affine letters, with `g₁⁻¹ = g₁ − (q − q⁻¹)`. -/
def nucleonLetters (q qi : R) : List (ℕ × R × R) :=
  [(0, 0, 1), (1, -(q - qi), 1), (0, 0, 1), (1, -(q - qi), 1), (0, 0, 1), (1, -(q - qi), 1)]

/-- Nucleon `k`: the Borromean word on strands `3k, 3k + 1, 3k + 2`. -/
def nucleon (k : ℕ) : A := (T.g (3 * k) * T.ginv (3 * k + 1)) ^ 3

omit hbt in
theorem nucleon_eq_word {q qi : R} (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1) (k : ℕ) :
    nucleon T k = wordVal T (3 * k) (nucleonLetters q qi) := by
  have h0 : letterVal T (3 * k) (0, (0 : R), 1) = T.g (3 * k) := by simp [letterVal]
  simp only [nucleon, nucleonLetters, wordVal_cons, wordVal_nil, mul_one, h0,
    ← ginv_letter T (3 * k) 1 (q - qi) (hquad _), pow_succ, pow_zero, one_mul, mul_assoc]

omit hbt in
theorem nucleon_letters_le (q qi : R) : ∀ l ∈ nucleonLetters q qi, l.1 ≤ 1 := by
  intro l hl
  simp only [nucleonLetters, List.mem_cons, List.not_mem_nil, or_false] at hl
  rcases hl with h | h | h | h | h | h <;> simp [h]

omit hbt in
theorem ginv_mem {q qi : R} (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1) (m : ℕ)
    {S : Subalgebra R A} (h : T.g m ∈ S) : T.ginv m ∈ S := by
  rw [T.gen_inv_eq_of_quadratic m _ (hquad m)]
  exact Subalgebra.sub_mem _ h (Subalgebra.smul_mem _ (Subalgebra.one_mem _) _)

omit hbt in
theorem nucleon_low {q qi : R} (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1) (k : ℕ) :
    nucleon T k ∈ below T (3 * k + 2) :=
  Subalgebra.pow_mem _ (Subalgebra.mul_mem _ (g_mem_below T (by omega))
    (ginv_mem T hquad _ (g_mem_below T (by omega)))) _

omit hbt in
theorem nucleon_up {q qi : R} (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1) (k : ℕ) :
    nucleon T (k + 1) ∈ above T (3 * k + 2) :=
  Subalgebra.pow_mem _ (Subalgebra.mul_mem _ (g_mem_above T (by omega))
    (ginv_mem T hquad _ (g_mem_above T (by omega)))) _

/-- Every nucleon has the same trace, wherever its strands lie. -/
theorem tr_nucleon {q qi : R} (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1) (k : ℕ) :
    T.tr (nucleon T k) = T.tr (nucleon T 0) := by
  rw [nucleon_eq_word T hquad k, nucleon_eq_word T hquad 0,
    tr_wordVal_shift T 1 _ (nucleon_letters_le q qi) (3 * k),
    tr_wordVal_shift T 1 _ (nucleon_letters_le q qi) (3 * 0)]

/-! ## Nuclei -/

/-- **The bonded nucleus.** The nucleon words of `X` and one cup–cap for each nucleon after the
first, carried by the transports `t`. The empty nucleus is `1`. Protons and neutrons have the same
word, so `X` enters through its mass number. -/
def _root_.QOU.StandardModel.Particles.Nucleus.bondedElement (X : Nucleus) (q : R)
    (t : ∀ k, Transport T k) : A :=
  match X.A with
  | 0 => 1
  | n + 1 => bondedTree T q (nucleon T) t n

/-- **The trace of a bonded nucleus does not depend on the routing of its bonds**: it is
`(q − z)^n · tr(nucleon)^(n+1)` for `n + 1` nucleons. -/
theorem tr_bondedElement {q qi : R} (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1)
    (X : Nucleus) {n : ℕ} (hA : X.A = n + 1) (t : ∀ k, Transport T k) :
    T.tr (X.bondedElement T q t) = (q - T.z) ^ n * T.tr (nucleon T 0) ^ (n + 1) := by
  have e : X.bondedElement T q t = bondedTree T q (nucleon T) t n := by
    simp only [Nucleus.bondedElement, hA]
  rw [e, tr_bondedTree T q (nucleon T) t (nucleon_low T hquad) (nucleon_up T hquad) n,
    Finset.prod_congr rfl fun k _ => tr_nucleon T hquad k, Finset.prod_const, Finset.card_range]

/-- At the corpus parameter `(q² + 1) z = q³` each bond of the tree is worth `q / (q² + 1)`,
which is `1/[2]`. -/
theorem tr_bondedElement_corpus {q qi : R}
    (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1) (hz : (q ^ 2 + 1) * T.z = q ^ 3)
    (X : Nucleus) {n : ℕ} (hA : X.A = n + 1) (t : ∀ k, Transport T k) :
    (q ^ 2 + 1) ^ n * T.tr (X.bondedElement T q t) = q ^ n * T.tr (nucleon T 0) ^ (n + 1) := by
  have h : (q ^ 2 + 1) * (q - T.z) = q := by linear_combination -hz
  rw [tr_bondedElement T hquad X hA t, ← mul_assoc, ← mul_pow, h]

/-- **The deuteron** is one proton word, one neutron word and one bond, and its trace is
`q / (q² + 1)` times the square of a nucleon's. -/
theorem deuteron_bonded {q qi : R} (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1)
    (hz : (q ^ 2 + 1) * T.z = q ^ 3) (t : ∀ k, Transport T k) :
    deuteron.bondedElement T q t = nucleon T 0 * nucleon T 1 * bondAt T q (t 0) ∧
      (q ^ 2 + 1) * T.tr (deuteron.bondedElement T q t) = q * T.tr (nucleon T 0) ^ 2 :=
  ⟨rfl, by simpa using tr_bondedElement_corpus T hquad hz deuteron (n := 1) rfl t⟩

omit hbt in
/-- The triton and the helion have the same bonded element for the same routing: the word does not
see which nucleon is a proton. They differ in their strand weights (`triton_helion_mirror`). -/
theorem triton_helion_bonded (q : R) (t : ∀ k, Transport T k) :
    triton.bondedElement T q t = helion.bondedElement T q t := rfl

/-- The alpha particle joined into a tree has three bonds. -/
theorem alphaParticle_bonded {q qi : R} (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1)
    (hz : (q ^ 2 + 1) * T.z = q ^ 3) (t : ∀ k, Transport T k) :
    (q ^ 2 + 1) ^ 3 * T.tr (alphaParticle.bondedElement T q t)
      = q ^ 3 * T.tr (nucleon T 0) ^ 4 :=
  tr_bondedElement_corpus T hquad hz alphaParticle (n := 3) rfl t

end QOU.Nuclear.BondedNucleusElement
