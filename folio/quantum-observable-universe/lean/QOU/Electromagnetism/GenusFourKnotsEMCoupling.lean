/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Named choice N76: what "the two torus knots of genus 4 set the coupling" assumes

Audit: `docs/audits/2027-01-02-genus-four-knots-em-coupling.md`.

N76 bundles two assumptions.

* **(A)** the two torus knots of genus `4`, `T_{2,9}` and `T_{3,5}`, set the coupling: the
  indices of `1/α = q [9]_q [10]_q` (cleared: `[9]_q [10]_q α = q⁻¹`) are their crossing numbers;
* **(B)** a knot of the model lies on Bring's surface `M₀`, i.e. a Seifert surface of smallest genus
  embeds in `M₀`; by `prop:torus-knot-generators` part 2 this is the bound `g(K) ≤ 4`.

What is proved here (Mathlib only, ring-first, no division, no fractions):

## (A) is free

* `common_solution_forces_equal`: over any commutative ring with `q qi = 1`, if one `α` solves
  `D₁ α = qi` and `D₂ α = qi`, then `D₁ = D₂`. So two index pairs with different `[a][b]` give
  different couplings in every model where both relations are solvable.
* `qInt_at_one`: `[n]_q` at `q = qi = 1` is `n`; so `[9][10]`, `[7][8]`, `[2][3]` are pairwise
  different elements of every ring in which `90`, `56`, `6` are pairwise different.
* `CouplingModel`, `model_9_10`, `model_7_8`, `model_2_3`, `index_reading_free`: three models over
  `ZMod 101`, equal in every datum the premises of `prop:em-coupling-projection` use (the half step
  `s = 3`, its inverse, `q = s²`, `q⁻¹`, the singlet eigenvalue `−s⁻¹` with square `q⁻¹`, and
  `q − q⁻¹` a unit), differing only in the index pair. The pair `(9, 10)` is N76; `(7, 8)` is the
  crossing pair of the two torus knots of genus `3` (`T_{2,7}`, `T_{3,4}`); `(2, 3)` is the braid
  index pair of the same two knots `T_{2,9}`, `T_{3,5}`. No `α` solves two of the three relations.
* `six_pairs_distinct_products`: even granting (B), the six torus knots on `M₀` give `15` pairs
  with `15` different crossing products, so (B) does not fix the pair.
* `genus_four_pair_eq_top_two_crossings`: the genus-`4` pair is also the pair of largest crossing
  numbers among the six. Two different rules give the same pair; neither is derived.

## (B) reduces to the genus bound, is not forced, and is idle in the N76 rows

* `genus_unbounded`: `T_{2, 2G+3}` is a torus knot of genus `G + 1` for every `G`; it is the
  closure of `σ^{2G+3}` on two strands of the degree-`2` strand `V` of axiom S0. So "every knot
  the category evaluates lies on `M₀`" is false; (B) can only restrict which knots are particles.
* `genus_eq_four_iff`: genus `4` holds for `(2, 9)` and `(3, 5)` only, among **all** coprime
  `2 ≤ m < n`, with no bound assumed. So (A) is stated without (B).
* `genus_four_pair_ignores_dictionary`: any two sets of torus knots that contain both genus-`4`
  knots have the same genus-`4` part. Adding `T_{2,11}` (genus `5`, off `M₀`) to the six of `M₀`
  changes nothing that (A) reads.

What is **not** proved here: the topological equivalence "a smallest Seifert surface embeds in
`Σ_G` iff `g ≤ G`" (its algebraic half is `QOU.Torsion.torus_knot_generators`), and the values of
the Seifert genus and crossing number of torus knots (cited: Seifert; Murasugi 1991).

No measured value enters any statement or proof. `0 sorry`, no new axioms, no `Matrix`, no
`LinearMap`, no `classical`.
-/

namespace QOU.Electromagnetism.GenusFourKnotsEMCoupling

open Finset

/-! ## Arithmetic of torus knots -/

/-- Seifert genus `(m - 1)(n - 1)/2` of the torus knot `T_{m,n}`. -/
def seifertGenus (m n : ℕ) : ℕ := (m - 1) * (n - 1) / 2

/-- Crossing number `min (m (n - 1)) (n (m - 1))` of `T_{m,n}` (Murasugi 1991). -/
def crossingNumber (m n : ℕ) : ℕ := min (m * (n - 1)) (n * (m - 1))

/-- Braid index `min m n` of `T_{m,n}`. -/
def braidIndex (m n : ℕ) : ℕ := min m n

/-- Coprime torus-knot pairs `2 ≤ m < n` of genus at most `g`, inside `[2, 2g+1]²`. -/
def torusKnotFinset (g : ℕ) : Finset (ℕ × ℕ) :=
  (Icc 2 (2 * g + 1) ×ˢ Icc 2 (2 * g + 1)).filter
    (fun pq => pq.1 < pq.2 ∧ Nat.Coprime pq.1 pq.2 ∧ seifertGenus pq.1 pq.2 ≤ g)

/-- The six torus knots whose smallest Seifert surface embeds in a closed surface of genus `4`. -/
def bringSix : Finset (ℕ × ℕ) := {(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)}

theorem torusKnotFinset_four : torusKnotFinset 4 = bringSix := by decide

/-- A coprime pair has `2 · g = (m - 1)(n - 1)`: one of `m, n` is odd. -/
theorem two_mul_seifertGenus {m n : ℕ} (hcop : Nat.Coprime m n) :
    2 * seifertGenus m n = (m - 1) * (n - 1) := by
  unfold seifertGenus
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · simp
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  have hodd : m % 2 = 1 ∨ n % 2 = 1 := by
    by_contra h
    push Not at h
    have h2 : 2 ∣ Nat.gcd m n :=
      Nat.dvd_gcd (Nat.dvd_of_mod_eq_zero (by omega)) (Nat.dvd_of_mod_eq_zero (by omega))
    rw [hcop.gcd_eq_one] at h2
    omega
  have hdvd : 2 ∣ (m - 1) * (n - 1) := by
    rcases hodd with h | h
    · exact dvd_mul_of_dvd_left ⟨(m - 1) / 2, by omega⟩ _
    · exact dvd_mul_of_dvd_right ⟨(n - 1) / 2, by omega⟩ _
  exact Nat.mul_div_cancel' hdvd

/-- Membership in `torusKnotFinset g` is the defining condition: the box is no restriction. -/
theorem mem_torusKnotFinset {g m n : ℕ} (hm : 2 ≤ m) (hmn : m < n) (hcop : Nat.Coprime m n)
    (hg : seifertGenus m n ≤ g) : (m, n) ∈ torusKnotFinset g := by
  have h2 := two_mul_seifertGenus hcop
  have hle : n - 1 ≤ (m - 1) * (n - 1) := Nat.le_mul_of_pos_left _ (by omega)
  simp only [torusKnotFinset, mem_filter, mem_product, mem_Icc]
  exact ⟨⟨⟨hm, by omega⟩, ⟨by omega, by omega⟩⟩, hmn, hcop, hg⟩

/-- **Genus exactly `4`, with no bound assumed.** Among all coprime `2 ≤ m < n`, the torus knot
    `T_{m,n}` has genus `4` exactly for `(2, 9)` and `(3, 5)`. -/
theorem genus_eq_four_iff {m n : ℕ} (hm : 2 ≤ m) (hmn : m < n) (hcop : Nat.Coprime m n) :
    seifertGenus m n = 4 ↔ (m = 2 ∧ n = 9) ∨ (m = 3 ∧ n = 5) := by
  constructor
  · intro h
    have hmem := mem_torusKnotFinset hm hmn hcop h.le
    rw [torusKnotFinset_four] at hmem
    simp only [bringSix, mem_insert, mem_singleton, Prod.mk.injEq] at hmem
    rcases hmem with h' | h' | h' | h' | h' | h' <;> obtain ⟨rfl, rfl⟩ := h' <;>
      simp_all [seifertGenus]
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> rfl

/-- The genus-`4` pair carries crossing numbers `9, 10` and braid indices `2, 3`; the genus-`3`
    pair `T_{2,7}, T_{3,4}` carries crossing numbers `7, 8`. -/
theorem knot_invariants :
    seifertGenus 2 9 = 4 ∧ seifertGenus 3 5 = 4 ∧
    crossingNumber 2 9 = 9 ∧ crossingNumber 3 5 = 10 ∧
    braidIndex 2 9 = 2 ∧ braidIndex 3 5 = 3 ∧
    seifertGenus 2 7 = 3 ∧ seifertGenus 3 4 = 3 ∧
    crossingNumber 2 7 = 7 ∧ crossingNumber 3 4 = 8 := by decide

/-- The genus-`3` torus knots are exactly `T_{2,7}` and `T_{3,4}`. -/
theorem genus_three_pair :
    bringSix.filter (fun pq => seifertGenus pq.1 pq.2 = 3) = {(2, 7), (3, 4)} := by decide

/-! ## (A): the choice of the pair is not fixed by (B) -/

/-- The unordered pairs of distinct knots among the six of `M₀`. -/
def sixPairs : Finset ((ℕ × ℕ) × (ℕ × ℕ)) := (bringSix ×ˢ bringSix).filter
  (fun x => x.1.1 < x.2.1 ∨ (x.1.1 = x.2.1 ∧ x.1.2 < x.2.2))

/-- Crossing product of a pair of knots: the value of `[a]_q [b]_q` at `q = 1`. -/
def crossingProduct (x : (ℕ × ℕ) × (ℕ × ℕ)) : ℕ :=
  crossingNumber x.1.1 x.1.2 * crossingNumber x.2.1 x.2.2

/-- **(B) leaves 15 readings.** The six torus knots on `M₀` form `15` pairs, and their crossing
    products are `15` different numbers, so each pair gives a different `[a][b]` already at
    `q = 1`. -/
theorem six_pairs_distinct_products :
    sixPairs.card = 15 ∧ (sixPairs.image crossingProduct).card = 15 := by decide

/-- **Two rules, one pair.** The genus-`4` knots among the six are also the two with the largest
    crossing numbers: every other knot of the six has crossing number at most `8`. -/
theorem genus_four_pair_eq_top_two_crossings :
    bringSix.filter (fun pq => seifertGenus pq.1 pq.2 = 4) = {(2, 9), (3, 5)} ∧
    bringSix.filter (fun pq => 9 ≤ crossingNumber pq.1 pq.2) = {(2, 9), (3, 5)} ∧
    ∀ pq ∈ bringSix, pq ≠ (2, 9) → pq ≠ (3, 5) → crossingNumber pq.1 pq.2 ≤ 8 := by decide

/-! ## (A): the coupling relation, over any commutative ring -/

section Ring

variable {R : Type*} [CommRing R]

/-- The `q`-integer `[n]_q = Σ_{j<n} q^j qi^{n-1-j}`, with `qi` the inverse of `q`. -/
def qInt (q qi : R) (n : ℕ) : R := ∑ j ∈ range n, q ^ j * qi ^ (n - 1 - j)

/-- At `q = qi = 1` the `q`-integer is the integer. -/
theorem qInt_at_one (n : ℕ) : qInt (1 : R) 1 n = n := by
  simp [qInt]

/-- **A common solution forces equal denominators.** If `q qi = 1` and one `α` satisfies both
    cleared relations `D₁ α = qi` and `D₂ α = qi`, then `D₁ = D₂`. -/
theorem common_solution_forces_equal {q qi D₁ D₂ α : R} (hq : q * qi = 1)
    (h₁ : D₁ * α = qi) (h₂ : D₂ * α = qi) : D₁ = D₂ := by
  linear_combination (D₂ * q) * h₁ - (D₁ * q) * h₂ - (D₁ - D₂) * hq

/-- The half-step data the premises of `prop:em-coupling-projection` use: a unit `s` with inverse
    `si`; then `q = s²`, `qi = si²`, and the singlet eigenvalue `-si` has square `qi`. -/
theorem singlet_square (s si : R) (h : s * si = 1) :
    (s * s) * (si * si) = 1 ∧ (-si) * (-si) = si * si := by
  constructor
  · linear_combination (s * si + 1) * h
  · ring

end Ring

/-- A model of the coupling premises with an index reading. Every field except `a`, `b`, `alpha`
    is a datum of the premises (half step, inverse, `q − q⁻¹` a unit); `(a, b)` is the index pair
    and `alpha` solves the cleared relation `[a]_q [b]_q α = q⁻¹`. -/
structure CouplingModel (R : Type*) [CommRing R] where
  s : R
  si : R
  hs : s * si = 1
  gap_inv : R
  hgap : (s * s - si * si) * gap_inv = 1
  a : ℕ
  b : ℕ
  alpha : R
  rel : qInt (s * s) (si * si) a * qInt (s * s) (si * si) b * alpha = si * si

/-- **N76's reading**, `(9, 10)`, over `ZMod 101` with `s = 3`. -/
def model_9_10 : CouplingModel (ZMod 101) where
  s := 3
  si := 34
  hs := by decide
  gap_inv := 14
  hgap := by decide
  a := 9
  b := 10
  alpha := 40
  rel := by decide

/-- **The genus-`3` reading**, `(7, 8)`: the same premise data. -/
def model_7_8 : CouplingModel (ZMod 101) where
  s := 3
  si := 34
  hs := by decide
  gap_inv := 14
  hgap := by decide
  a := 7
  b := 8
  alpha := 54
  rel := by decide

/-- **The braid-index reading of the same two knots**, `(2, 3)`: the same premise data. -/
def model_2_3 : CouplingModel (ZMod 101) where
  s := 3
  si := 34
  hs := by decide
  gap_inv := 14
  hgap := by decide
  a := 2
  b := 3
  alpha := 30
  rel := by decide

/-- **(A) is free.** The three models agree on every premise datum (`s`, `si`, hence `q`, `q⁻¹`,
    the singlet eigenvalue and the inverse of `q − q⁻¹`) and differ only in the index pair. Their
    couplings differ, and no single `α` solves two of the three cleared relations. -/
theorem index_reading_free :
    (model_9_10.s = model_7_8.s ∧ model_9_10.si = model_7_8.si ∧
      model_9_10.gap_inv = model_7_8.gap_inv) ∧
    (model_9_10.s = model_2_3.s ∧ model_9_10.si = model_2_3.si ∧
      model_9_10.gap_inv = model_2_3.gap_inv) ∧
    model_9_10.alpha ≠ model_7_8.alpha ∧ model_9_10.alpha ≠ model_2_3.alpha ∧
    model_7_8.alpha ≠ model_2_3.alpha ∧
    (∀ α : ZMod 101,
      ¬ (qInt (9 : ZMod 101) 45 9 * qInt 9 45 10 * α = 45 ∧ qInt (9 : ZMod 101) 45 7 * qInt 9 45 8 * α = 45)) ∧
    (∀ α : ZMod 101,
      ¬ (qInt (9 : ZMod 101) 45 9 * qInt 9 45 10 * α = 45 ∧ qInt (9 : ZMod 101) 45 2 * qInt 9 45 3 * α = 45)) := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl⟩, by decide, by decide, by decide, ?_, ?_⟩
  · rintro α ⟨h₁, h₂⟩
    exact absurd (common_solution_forces_equal (q := (9 : ZMod 101)) (by decide) h₁ h₂) (by decide)
  · rintro α ⟨h₁, h₂⟩
    exact absurd (common_solution_forces_equal (q := (9 : ZMod 101)) (by decide) h₁ h₂) (by decide)

/-- The three denominators differ already at `q = 1` in every ring of characteristic `0`:
    `[9][10] = 90`, `[7][8] = 56`, `[2][3] = 6`. -/
theorem denominators_at_one {R : Type*} [CommRing R] :
    qInt (1 : R) 1 9 * qInt 1 1 10 = 90 ∧ qInt (1 : R) 1 7 * qInt 1 1 8 = 56 ∧
    qInt (1 : R) 1 2 * qInt 1 1 3 = 6 := by
  simp only [qInt_at_one]
  norm_num

/-! ## (B): reduces to `g ≤ 4`, is not forced, and is idle for (A) -/

/-- **Torus knots of every genus.** `T_{2, 2G+3}` is a coprime torus knot of genus `G + 1`; it is
    the closure of the two-strand braid `σ^{2G+3}`. -/
theorem genus_unbounded (G : ℕ) :
    Nat.Coprime 2 (2 * G + 3) ∧ 2 < 2 * G + 3 ∧ seifertGenus 2 (2 * G + 3) = G + 1 := by
  refine ⟨?_, by omega, ?_⟩
  · exact Nat.coprime_two_left.mpr ⟨G + 1, by ring⟩
  · unfold seifertGenus
    rw [show (2 - 1) * (2 * G + 3 - 1) = 2 * (G + 1) by omega]
    omega

/-- `T_{2,11}` has genus `5`, so it does not lie on `M₀`. -/
theorem t_2_11_off_bring : seifertGenus 2 11 = 5 ∧ (2, 11) ∉ bringSix := by decide

/-- **(A) does not read (B).** Any two sets of torus knots that contain `T_{2,9}` and `T_{3,5}`
    and consist of coprime pairs `2 ≤ m < n` have the same genus-`4` part, `{(2,9), (3,5)}`.
    In particular the six of `M₀` and the six together with `T_{2,11}` give the same pair. -/
theorem genus_four_pair_ignores_dictionary (D : Finset (ℕ × ℕ))
    (hD : ∀ pq ∈ D, 2 ≤ pq.1 ∧ pq.1 < pq.2 ∧ Nat.Coprime pq.1 pq.2)
    (h29 : (2, 9) ∈ D) (h35 : (3, 5) ∈ D) :
    D.filter (fun pq => seifertGenus pq.1 pq.2 = 4) = {(2, 9), (3, 5)} := by
  ext ⟨m, n⟩
  simp only [mem_filter, mem_insert, mem_singleton, Prod.mk.injEq]
  constructor
  · rintro ⟨hmem, hg⟩
    obtain ⟨hm, hmn, hcop⟩ := hD _ hmem
    exact (genus_eq_four_iff hm hmn hcop).1 hg
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · exact ⟨h29, rfl⟩
    · exact ⟨h35, rfl⟩

theorem two_dictionaries_same_pair :
    bringSix.filter (fun pq => seifertGenus pq.1 pq.2 = 4) = {(2, 9), (3, 5)} ∧
    (insert (2, 11) bringSix).filter (fun pq => seifertGenus pq.1 pq.2 = 4) = {(2, 9), (3, 5)} := by
  decide

/-- **N76, bundled.** (A) is free: three models with the same premise data and different index
    pairs have different couplings, and (B) leaves `15` pairs with `15` different products.
    (B) is not forced: torus knots of every genus exist, closures of two-strand braids. (A) does
    not use (B): genus `4` singles out `T_{2,9}`, `T_{3,5}` among all torus knots. -/
theorem n76_verdict :
    model_9_10.alpha ≠ model_7_8.alpha ∧
    (sixPairs.image crossingProduct).card = 15 ∧
    (∀ G : ℕ, ∃ n, Nat.Coprime 2 n ∧ 2 < n ∧ seifertGenus 2 n = G + 1) ∧
    (∀ m n : ℕ, 2 ≤ m → m < n → Nat.Coprime m n →
      (seifertGenus m n = 4 ↔ (m = 2 ∧ n = 9) ∨ (m = 3 ∧ n = 5))) := by
  refine ⟨index_reading_free.2.2.1, six_pairs_distinct_products.2, fun G => ?_,
    fun _ _ hm hmn hcop => genus_eq_four_iff hm hmn hcop⟩
  exact ⟨2 * G + 3, genus_unbounded G⟩

end QOU.Electromagnetism.GenusFourKnotsEMCoupling
