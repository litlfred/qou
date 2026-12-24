import QOU.MassTheory.MTower.CableSymmetriserEq

/-!
# The colour antisymmetriser on a generic braided tower: the N30 word factor

Pure algebra over a commutative ring; no measured value; no division. Audit:
`docs/audits/2026-12-07-colour-antisymmetriser-n30-factor.md` (preregistration first).

On a braided Markov tower with `g_m² = h g_m + 1` and `q h + 1 = q²`, put `q̄ := h − q`
(in `H_n(q)`: `q̄ = −q⁻¹`). Then `q̄` satisfies the same relation `q̄ h + 1 = q̄²` with **no further
hypothesis**, so the cable symmetriser at weight `q̄` is the `q`-antisymmetriser
`Alt b k = Sym T q̄ b k`, and every theorem of `CableSymmetriser` applies to it.

**Results.**

* `qbar_hqh`: `q̄ h + 1 = q̄²`.
* `alt_mul_g`, `alt_mul_ginv`: `Alt · g_i = q̄ · Alt`, `Alt · g_i⁻¹ = (−q) · Alt` on the cable.
* **`alt_mul_word`** (the N30 factor): for a signed word `w` in the cable generators with `n₊`
  positive and `n₋` negative letters, `Alt · w = q̄^{n₊} (−q)^{n₋} · Alt`; in `H_n(q)` this is
  `(−q⁻¹)^{n₊}(−q)^{n₋}`.
* `tr_alt`: `tr(Alt b k) = Π_{m<k} (1 + z q̄ Σ_{j≤m} q̄^{2j})`, any `z`.
* `alt_cable_cut`, `alt_cable_chain`: the cut and the chain with antisymmetriser interfaces.
* `z2_sub_z3`: `(q²+1)(q⁴+q²+1)(z₂ − z₃) = q³` from the two Wenzl relations (eightfold item 9).
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableSymmetriser

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.OcneanuExpectationLadder
  QOU.MassTheory.MTower.CableCut Finset

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A}

/-- **`q̄ = h − q` satisfies the symmetriser relation.** No invertibility hypothesis:
`q̄² − q̄ h = q̄ (q̄ − h) = (h − q)(−q) = q² − q h = 1`. -/
theorem qbar_hqh (q h : R) (hqh : q * h + 1 = q * q) : (h - q) * h + 1 = (h - q) * (h - q) := by
  linear_combination hqh

/-- The antisymmetriser absorbs a positive cable crossing as `q̄ = h − q`. -/
theorem alt_mul_g [BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) (k b i : ℕ) (h1 : b ≤ i) (h2 : i < b + k) :
    Sym T (h - q) b k * T.g i = (h - q) • Sym T (h - q) b k :=
  sym_mul_g (h - q) h hq (qbar_hqh q h hqh) k b i h1 h2

/-- The antisymmetriser absorbs a negative cable crossing as `−q`. -/
theorem alt_mul_ginv [BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) (k b i : ℕ) (h1 : b ≤ i) (h2 : i < b + k) :
    Sym T (h - q) b k * T.ginv i = (-q) • Sym T (h - q) b k := by
  rw [sym_mul_ginv (h - q) h hq (qbar_hqh q h hqh) k b i h1 h2]
  congr 1; ring

/-- A signed letter: `(i, true)` is `g_i`, `(i, false)` is `g_i⁻¹`. -/
def letter (T : MarkovTrace R A) (x : ℕ × Bool) : A := if x.2 then T.g x.1 else T.ginv x.1

/-- The signed word `g_{i₁}^{ε₁} ⋯ g_{i_r}^{ε_r}`. -/
def signedWord (T : MarkovTrace R A) (w : List (ℕ × Bool)) : A := (w.map (letter T)).prod

/-- **The N30 factor.** For a signed word in the cable generators `b, …, b + k − 1`,
`Alt · w = q̄^{n₊} (−q)^{n₋} · Alt`, with `n₊` (resp. `n₋`) the number of positive (negative)
letters. -/
theorem alt_mul_word [BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) (k b : ℕ) :
    ∀ w : List (ℕ × Bool), (∀ x ∈ w, b ≤ x.1 ∧ x.1 < b + k) →
      Sym T (h - q) b k * signedWord T w =
        ((h - q) ^ (w.countP fun x => x.2) * (-q) ^ (w.countP fun x => !x.2)) •
          Sym T (h - q) b k
  | [], _ => by simp [signedWord]
  | (i, s) :: w, hw => by
    have hx := hw (i, s) (List.mem_cons_self ..)
    have ih := alt_mul_word q h hq hqh k b w fun y hy => hw y (List.mem_cons_of_mem _ hy)
    show Sym T (h - q) b k * (letter T (i, s) * signedWord T w) = _
    rw [← mul_assoc]
    cases s
    · rw [show letter T (i, false) = T.ginv i from rfl,
        alt_mul_ginv q h hq hqh k b i hx.1 hx.2, smul_mul_assoc, ih, smul_smul]
      congr 1
      simp only [List.countP_cons, Bool.not_false, if_true, Bool.false_eq_true, if_false,
        add_zero, pow_succ]
      ring
    · rw [show letter T (i, true) = T.g i from rfl,
        alt_mul_g q h hq hqh k b i hx.1 hx.2, smul_mul_assoc, ih, smul_smul]
      congr 1
      simp only [List.countP_cons, Bool.not_true, if_true, Bool.false_eq_true, if_false,
        add_zero, pow_succ]
      ring

/-- **The trace of the antisymmetriser at any Markov parameter.** -/
theorem tr_alt [BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) (b k : ℕ) :
    T.tr (Sym T (h - q) b k) =
      ∏ m ∈ range k, (1 + T.z * (h - q) * ∑ j ∈ range (m + 1), (h - q) ^ (2 * j)) :=
  tr_sym (h - q) h hq (qbar_hqh q h hqh) b k

/-- **The cut through an antisymmetrised colour cable.** -/
theorem alt_cable_cut [BraidedTower T] (OE : OcneanuExpectation T) (q h : R)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q) (b k j : ℕ)
    (a : A) (ha : a ∈ shiftedUpTo T 0 (b + k)) (c : A) (hc : c ∈ shiftedUpTo T b (b + k + j)) :
    T.tr (a * Sym T (h - q) b (k + 1) * c) * T.tr (Sym T (h - q) b (k + 1))
      = T.tr (a * Sym T (h - q) b (k + 1)) * T.tr (Sym T (h - q) b (k + 1) * c) :=
  colour_cable_cut OE (h - q) h hq (qbar_hqh q h hqh) b k j a ha c hc

/-- **The chain glued along antisymmetrised colour cables.** -/
theorem alt_cable_chain [BraidedTower T] (OE : OcneanuExpectation T) (q h : R)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q)
    (a : ℕ → A) (n c : ℕ → ℕ) (hn : Monotone n) (hL : Monotone fun i => n i + c i)
    (ha0 : a 0 ∈ shiftedUpTo T 0 (n 0 + c 0))
    (ha : ∀ i, a (i + 1) ∈ shiftedUpTo T (n i) (n (i + 1) + c (i + 1))) (m : ℕ) :
    T.tr (cableChain a (fun i => Sym T (h - q) (n i) (c i + 1)) m *
        Sym T (h - q) (n m) (c m + 1)) * ∏ i ∈ range m, T.tr (Sym T (h - q) (n i) (c i + 1))
      = T.tr (a 0 * Sym T (h - q) (n 0) (c 0 + 1)) *
        ∏ i ∈ range m, T.tr (Sym T (h - q) (n i) (c i + 1) * a (i + 1) *
          Sym T (h - q) (n (i + 1)) (c (i + 1) + 1)) :=
  colour_cable_chain OE (h - q) h hq (qbar_hqh q h hqh) a n c hn hL ha0 ha m

/-- **Eightfold item 9, division-free.** From the Wenzl relations `(q²+1) z₂ = q³` and
`(q⁴+q²+1) z₃ = q⁵`: `(q²+1)(q⁴+q²+1)(z₂ − z₃) = q³`. -/
theorem z2_sub_z3 (q z₂ z₃ : R) (h2 : (q ^ 2 + 1) * z₂ = q ^ 3)
    (h3 : (q ^ 4 + q ^ 2 + 1) * z₃ = q ^ 5) :
    (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * (z₂ - z₃) = q ^ 3 := by
  linear_combination (q ^ 4 + q ^ 2 + 1) * h2 - (q ^ 2 + 1) * h3

end QOU.MassTheory.MTower.CableSymmetriser
