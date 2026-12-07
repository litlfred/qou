import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import HeckeTemperleyLieb.Common

/-!
# QOU.HeckeAlgebra.Formal — pre-archimedean Hecke layer over ℤ[q, q⁻¹]

The **pre-archimedean** Hecke algebra layer, parameterised over
a commutative ring `R` so that:

* `R := ℤ` gives `ℤ[q, q⁻¹]` — the canonical integer-coefficient
  formal Hecke algebra.  This is the **preferred** ground ring
  because it admits clean reduction to F_p for every prime p
  (via `ZMod.castRingHom`), making categorical statements
  about character / trace / structure constants hold in finite
  characteristic.

* `R := ℚ` gives `ℚ[q, q⁻¹]` — needed when denominators force
  rationality (e.g. some Hoefsmit seminormal matrix entries).
  Loses clean F_p reduction at primes dividing the
  denominators.

* `R := ZMod p` gives `F_p[q, q⁻¹]` — direct F_p formal Hecke,
  obtained from `R := ℤ` by reduction mod p.

* `R := ℝ` recovers the archimedean form via realification at
  the QOU substrate value `q_0` (see
  `QOU.HeckeAlgebra.Realification`).

## Design philosophy: F_p compatibility

Per user direction "we want as many stmts to hold in F_p":
state every statement we can over `ℤ[q, q⁻¹]`, falling back
to `ℚ[q, q⁻¹]` only when denominators are unavoidable.
Statements over `ℤ[q, q⁻¹]` reduce automatically to F_p for
every prime; statements with rational denominators only reduce
at primes coprime to those denominators.

## What this module provides

* `HeckeFormalElement R n` — a formal Hecke element as a
  function-space vector over `LaurentPolynomial R`.

* Constructive `[CommRing R]` `T`-basis multiplication `heckeFormalMul`,
  unit `heckeFormalOne`, generator `heckeFormalGenerator`, and proved
  quadratic theorem `heckeFormalGenerator_T_relation` (`0` axioms, `0` opaques).

* Reduction maps to F_p via `AddMonoidAlgebra.mapRangeRingHom`.

## ⚠ Archimedean wall

This module lives ENTIRELY on the **pre-archimedean side**.
No real-valued analysis, no PSD machinery, no inner products.
The realification `Hecke_formal R → Hecke_archimedean ℝ` lives
in `QOU.HeckeAlgebra.Realification` and is what crosses the wall.

## References

- [kazhdan-lusztig-1979] *Representations of Coxeter groups and
  Hecke algebras*, Invent. Math. 53 — KL basis with integer
  structure constants over ℤ[q, q⁻¹].
- [geckpfeiffer2000] *Characters of Finite Coxeter Groups and
  Iwahori-Hecke Algebras*, Oxford LMS Mono. 21, §4.4.
- [hoefsmit1974] Hoefsmit's seminormal form — denominators
  introduce ℚ.
- [wenzl1988] Wenzl's y_λ Jones-Markov coefficients —
  rational-in-q.
-/

namespace QOU.HeckeAlgebra.Formal

open scoped BigOperators

/-- **Formal Hecke element** over a commutative ring `R`,
    represented as a vector of Laurent polynomials in `R[q, q⁻¹]`.

    For `R := ℤ`, this is the canonical integer-coefficient
    Hecke element — admits clean reduction to F_p for every p.

    Dimension uses the same `heckeDim n = n!` count as the
    archimedean form. -/
abbrev HeckeFormalElement (R : Type*) [CommRing R] (n : ℕ) : Type _ :=
  Fin (QOU.HeckeAlgebra.heckeDim n) → LaurentPolynomial R

/-- The formal Hecke variable `q` as a `LaurentPolynomial`. -/
noncomputable abbrev formalQ (R : Type*) [CommRing R] : LaurentPolynomial R :=
  LaurentPolynomial.T 1

/-- The formal Hecke variable `q⁻¹` as a `LaurentPolynomial`. -/
noncomputable abbrev formalQInv (R : Type*) [CommRing R] : LaurentPolynomial R :=
  LaurentPolynomial.T (-1)

/-- `q · q⁻¹ = 1` in `R[q, q⁻¹]`. -/
theorem formalQ_mul_formalQInv (R : Type*) [CommRing R] :
    formalQ R * formalQInv R = 1 := by
  unfold formalQ formalQInv
  rw [← LaurentPolynomial.T_add]
  norm_num

/-! ### F_p reduction maps

For the `R := ℤ` case, the canonical reduction mod p gives
maps `ℤ[q, q⁻¹] → F_p[q, q⁻¹]`, lifting any statement over ℤ
to one in characteristic p. -/

/-- **Reduction mod p** on Laurent polynomials: applies
    `Int.castRingHom (ZMod p)` coefficient-wise. -/
noncomputable def reduceModP (p : ℕ) [Fact p.Prime] :
    LaurentPolynomial ℤ →+* LaurentPolynomial (ZMod p) :=
  AddMonoidAlgebra.mapRangeRingHom ℤ (Int.castRingHom (ZMod p))

/-- Reduction mod p preserves zero. -/
theorem reduceModP_zero (p : ℕ) [Fact p.Prime] :
    reduceModP p 0 = 0 := (reduceModP p).map_zero

/-- Reduction mod p preserves one. -/
theorem reduceModP_one (p : ℕ) [Fact p.Prime] :
    reduceModP p 1 = 1 := (reduceModP p).map_one

/-- Reduction mod p of the formal variable `q`. -/
theorem reduceModP_formalQ (p : ℕ) [Fact p.Prime] :
    reduceModP p (formalQ ℤ) = formalQ (ZMod p) := by
  unfold reduceModP formalQ LaurentPolynomial.T
  rw [AddMonoidAlgebra.mapRangeRingHom_single]
  simp

/-- **Element-wise F_p reduction** of a Hecke formal element
    over ℤ. -/
noncomputable def reduceModP_HeckeFormalElement
    (p : ℕ) [Fact p.Prime] {n : ℕ}
    (x : HeckeFormalElement ℤ n) :
    HeckeFormalElement (ZMod p) n :=
  fun i => reduceModP p (x i)

/-! ### Constructive `[CommRing R]` Iwahori–Hecke `T`-basis algebra structure

We index `Fin (heckeDim n) = Fin n!` by `Equiv.Perm (Fin n)` with identity
permutation `1` pinned to index `⟨0, Nat.factorial_pos n⟩` so `heckeFormalOne`
is `δ_{1}`. Right multiplication by simple generator `T_i` (`s_i = swap i (i+1)`)
follows Geck–Pfeiffer §4.4 (`T_w · T_i = T_{w s_i}` when `w(i) < w(i+1)`, and
`q T_{w s_i} + (q - 1) T_w` when `w(i) > w(i+1)`), extended to all `w ∈ S_n` via
canonical Coxeter right-descent reduced words. -/

/-- Left strand `⟨i, _⟩` of adjacent Coxeter generator `i : Fin (n - 1)`. -/
def adjIdx0 {n : ℕ} (i : Fin (n - 1)) : Fin n := ⟨i.1, by omega⟩

/-- Right strand `⟨i + 1, _⟩` of adjacent Coxeter generator `i : Fin (n - 1)`. -/
def adjIdx1 {n : ℕ} (i : Fin (n - 1)) : Fin n := ⟨i.1 + 1, by omega⟩

theorem adj_idx0_lt_adj_idx1 {n : ℕ} (i : Fin (n - 1)) : adjIdx0 i < adjIdx1 i := by
  simp [adjIdx0, adjIdx1, Fin.lt_def]

theorem adj_idx0_ne_adj_idx1 {n : ℕ} (i : Fin (n - 1)) : adjIdx0 i ≠ adjIdx1 i :=
  (adj_idx0_lt_adj_idx1 i).ne

/-- Adjacent Coxeter transposition `s_i = (i, i + 1) ∈ S_n`. -/
def adjSwap {n : ℕ} (i : Fin (n - 1)) : Equiv.Perm (Fin n) :=
  Equiv.swap (adjIdx0 i) (adjIdx1 i)

@[simp]
theorem adj_swap_mul_self {n : ℕ} (i : Fin (n - 1)) :
    adjSwap i * adjSwap i = 1 := by
  ext k
  simp [adjSwap]

@[simp]
theorem mul_adj_swap_cancel {n : ℕ} (u : Equiv.Perm (Fin n)) (i : Fin (n - 1)) :
    u * adjSwap i * adjSwap i = u := by
  rw [mul_assoc, adj_swap_mul_self, mul_one]

theorem adj_swap_apply_idx0 {n : ℕ} (i : Fin (n - 1)) :
    adjSwap i (adjIdx0 i) = adjIdx1 i :=
  Equiv.swap_apply_left (adjIdx0 i) (adjIdx1 i)

theorem adj_swap_apply_idx1 {n : ℕ} (i : Fin (n - 1)) :
    adjSwap i (adjIdx1 i) = adjIdx0 i :=
  Equiv.swap_apply_right (adjIdx0 i) (adjIdx1 i)

/-- Identity-preserving equivalence `Equiv.Perm (Fin n) ≃ Fin (heckeDim n)` sending
`1 ↦ ⟨0, n! > 0⟩`. -/
noncomputable def permFinEquiv (n : ℕ) :
    Equiv.Perm (Fin n) ≃ Fin (QOU.HeckeAlgebra.heckeDim n) :=
  let e0 : Equiv.Perm (Fin n) ≃ Fin (QOU.HeckeAlgebra.heckeDim n) :=
    Fintype.equivFinOfCardEq (by simp [QOU.HeckeAlgebra.heckeDim, Fintype.card_perm])
  e0.trans (Equiv.swap (e0 1) ⟨0, Nat.factorial_pos n⟩)

@[simp]
theorem perm_fin_equiv_one (n : ℕ) :
    permFinEquiv n 1 = ⟨0, Nat.factorial_pos n⟩ := by
  simp [permFinEquiv]

/-- Right multiplication operator `x ↦ x · T_i` in the `T_w`-basis of `H_n(q)` over
`LaurentPolynomial R` (Geck–Pfeiffer §4.4). -/
noncomputable def mulRightTi {R : Type*} [CommRing R] {n : ℕ} (q : LaurentPolynomial R)
    (i : Fin (n - 1)) (x : Equiv.Perm (Fin n) → LaurentPolynomial R)
    (u : Equiv.Perm (Fin n)) : LaurentPolynomial R :=
  if u (adjIdx0 i) < u (adjIdx1 i) then
    q * x (u * adjSwap i)
  else
    x (u * adjSwap i) + (q - 1) * x u

/-- Pointwise quadratic identity `(x · T_i) · T_i = (q - 1) (x · T_i) + q x`. -/
theorem mul_right_ti_sq {R : Type*} [CommRing R] {n : ℕ} (q : LaurentPolynomial R)
    (i : Fin (n - 1)) (x : Equiv.Perm (Fin n) → LaurentPolynomial R)
    (u : Equiv.Perm (Fin n)) :
    mulRightTi q i (mulRightTi q i x) u =
      (q - 1) * mulRightTi q i x u + q * x u := by
  have hne : u (adjIdx0 i) ≠ u (adjIdx1 i) :=
    u.injective.ne (adj_idx0_ne_adj_idx1 i)
  have hv0 : (u * adjSwap i) (adjIdx0 i) = u (adjIdx1 i) := by
    simp [Equiv.Perm.mul_apply, adj_swap_apply_idx0]
  have hv1 : (u * adjSwap i) (adjIdx1 i) = u (adjIdx0 i) := by
    simp [Equiv.Perm.mul_apply, adj_swap_apply_idx1]
  by_cases hlt : u (adjIdx0 i) < u (adjIdx1 i)
  · have hnot : ¬ (u * adjSwap i) (adjIdx0 i) < (u * adjSwap i) (adjIdx1 i) := by
      rw [hv0, hv1]
      exact not_lt.mpr hlt.le
    simp only [mulRightTi, hlt, hnot, ↓reduceIte, mul_adj_swap_cancel]
    ring
  · have hgt : (u * adjSwap i) (adjIdx0 i) < (u * adjSwap i) (adjIdx1 i) := by
      rw [hv0, hv1]
      exact lt_of_le_of_ne (not_lt.mp hlt) hne.symm
    simp only [mulRightTi, hlt, hgt, ↓reduceIte, mul_adj_swap_cancel]
    ring

/-- Acting on the identity indicator `δ_1` by `T_i` produces the generator indicator `δ_{s_i}`. -/
theorem mul_right_ti_delta_one {R : Type*} [CommRing R] {n : ℕ} (q : LaurentPolynomial R)
    (i : Fin (n - 1)) :
    mulRightTi q i (Pi.single (1 : Equiv.Perm (Fin n)) (1 : LaurentPolynomial R)) =
      Pi.single (adjSwap i) 1 := by
  classical
  funext u
  have hs1 : adjSwap i ≠ (1 : Equiv.Perm (Fin n)) := by
    intro h1
    have := congrArg (fun p : Equiv.Perm (Fin n) => p (adjIdx0 i)) h1
    simp only [adj_swap_apply_idx0, Equiv.Perm.one_apply] at this
    exact adj_idx0_ne_adj_idx1 i this.symm
  by_cases hu : u = adjSwap i
  · subst hu
    have hnot : ¬ adjSwap i (adjIdx0 i) < adjSwap i (adjIdx1 i) := by
      rw [adj_swap_apply_idx0, adj_swap_apply_idx1]
      exact not_lt.mpr (adj_idx0_lt_adj_idx1 i).le
    unfold mulRightTi
    rw [if_neg hnot, adj_swap_mul_self, Pi.single_eq_same, Pi.single_eq_same,
      Pi.single_eq_of_ne hs1, mul_zero, add_zero]
  · have hprod : u * adjSwap i ≠ (1 : Equiv.Perm (Fin n)) := by
      intro h1
      apply hu
      calc u = u * adjSwap i * adjSwap i := (mul_adj_swap_cancel u i).symm
        _ = 1 * adjSwap i := by rw [h1]
        _ = adjSwap i := one_mul _
    by_cases hu1 : u = 1
    · subst hu1
      have hlt : (1 : Equiv.Perm (Fin n)) (adjIdx0 i) < (1 : Equiv.Perm (Fin n)) (adjIdx1 i) :=
        adj_idx0_lt_adj_idx1 i
      unfold mulRightTi
      rw [if_pos hlt, one_mul, Pi.single_eq_of_ne hs1, Pi.single_eq_of_ne hs1.symm, mul_zero]
    · simp only [mulRightTi, Pi.single_eq_of_ne hprod, Pi.single_eq_of_ne hu1, Pi.single_eq_of_ne hu]
      split_ifs <;> ring

/-- Scan from `m - 1` down to `0` for the largest right Coxeter descent `j` of `w`. -/
def lastRightDescentAux {n : ℕ} (w : Equiv.Perm (Fin n)) : ℕ → Option (Fin (n - 1))
  | 0 => none
  | k + 1 =>
    if hk : k < n - 1 then
      let j : Fin (n - 1) := ⟨k, hk⟩
      if w (adjIdx1 j) < w (adjIdx0 j) then some j
      else lastRightDescentAux w k
    else lastRightDescentAux w k

/-- Largest right Coxeter descent of `w ∈ S_n` (`none` iff `w = 1`). -/
def lastRightDescent {n : ℕ} (w : Equiv.Perm (Fin n)) : Option (Fin (n - 1)) :=
  lastRightDescentAux w (n - 1)

theorem last_right_descent_aux_eq_none {n : ℕ} {w : Equiv.Perm (Fin n)}
    (h : ∀ j : Fin (n - 1), ¬ w (adjIdx1 j) < w (adjIdx0 j)) :
    ∀ m : ℕ, lastRightDescentAux w m = none
  | 0 => rfl
  | k + 1 => by
    unfold lastRightDescentAux
    by_cases hk : k < n - 1
    · rw [dif_pos hk]
      dsimp only
      rw [if_neg (h ⟨k, hk⟩)]
      exact last_right_descent_aux_eq_none h k
    · rw [dif_neg hk]
      exact last_right_descent_aux_eq_none h k

theorem last_right_descent_one (n : ℕ) :
    lastRightDescent (1 : Equiv.Perm (Fin n)) = none := by
  unfold lastRightDescent
  apply last_right_descent_aux_eq_none
  intro j
  exact not_lt.mpr (adj_idx0_lt_adj_idx1 j).le

theorem adj_swap_descent_unique {n : ℕ} (i j : Fin (n - 1)) (hij : j ≠ i) :
    ¬ adjSwap i (adjIdx1 j) < adjSwap i (adjIdx0 j) := by
  have hval : j.1 ≠ i.1 := Fin.val_ne_of_ne hij
  by_cases h1 : j.1 + 1 < i.1
  · have ha0 : adjIdx0 j ≠ adjIdx0 i := Fin.ne_of_val_ne (by simp [adjIdx0]; omega)
    have ha1 : adjIdx0 j ≠ adjIdx1 i := Fin.ne_of_val_ne (by simp [adjIdx0, adjIdx1]; omega)
    have hb0 : adjIdx1 j ≠ adjIdx0 i := Fin.ne_of_val_ne (by simp [adjIdx0, adjIdx1]; omega)
    have hb1 : adjIdx1 j ≠ adjIdx1 i := Fin.ne_of_val_ne (by simp [adjIdx1]; omega)
    rw [adjSwap, Equiv.swap_apply_of_ne_of_ne ha0 ha1, Equiv.swap_apply_of_ne_of_ne hb0 hb1]
    exact not_lt.mpr (adj_idx0_lt_adj_idx1 j).le
  · by_cases h2 : j.1 + 1 = i.1
    · have ha0 : adjIdx0 j ≠ adjIdx0 i := Fin.ne_of_val_ne (by simp [adjIdx0]; omega)
      have ha1 : adjIdx0 j ≠ adjIdx1 i := Fin.ne_of_val_ne (by simp [adjIdx0, adjIdx1]; omega)
      have hb : adjIdx1 j = adjIdx0 i := Fin.ext (by simp [adjIdx1, adjIdx0, h2])
      rw [hb, adj_swap_apply_idx0, adjSwap, Equiv.swap_apply_of_ne_of_ne ha0 ha1]
      simp [adjIdx0, adjIdx1, Fin.lt_def]
      omega
    · by_cases h3 : j.1 = i.1 + 1
      · have ha : adjIdx0 j = adjIdx1 i := Fin.ext (by simp [adjIdx0, adjIdx1, h3])
        have hb0 : adjIdx1 j ≠ adjIdx0 i := Fin.ne_of_val_ne (by simp [adjIdx1, adjIdx0]; omega)
        have hb1 : adjIdx1 j ≠ adjIdx1 i := Fin.ne_of_val_ne (by simp [adjIdx1]; omega)
        rw [ha, adj_swap_apply_idx1, adjSwap, Equiv.swap_apply_of_ne_of_ne hb0 hb1]
        simp [adjIdx0, adjIdx1, Fin.lt_def]
        omega
      · have h4 : i.1 + 1 < j.1 := by omega
        have ha0 : adjIdx0 j ≠ adjIdx0 i := Fin.ne_of_val_ne (by simp [adjIdx0]; omega)
        have ha1 : adjIdx0 j ≠ adjIdx1 i := Fin.ne_of_val_ne (by simp [adjIdx0, adjIdx1]; omega)
        have hb0 : adjIdx1 j ≠ adjIdx0 i := Fin.ne_of_val_ne (by simp [adjIdx1, adjIdx0]; omega)
        have hb1 : adjIdx1 j ≠ adjIdx1 i := Fin.ne_of_val_ne (by simp [adjIdx1]; omega)
        rw [adjSwap, Equiv.swap_apply_of_ne_of_ne ha0 ha1, Equiv.swap_apply_of_ne_of_ne hb0 hb1]
        exact not_lt.mpr (adj_idx0_lt_adj_idx1 j).le

theorem last_right_descent_aux_eq_some_of_unique {n : ℕ} {w : Equiv.Perm (Fin n)}
    (i : Fin (n - 1)) (hi : w (adjIdx1 i) < w (adjIdx0 i))
    (huniq : ∀ j : Fin (n - 1), j ≠ i → ¬ w (adjIdx1 j) < w (adjIdx0 j)) :
    ∀ m : ℕ, i.1 < m → lastRightDescentAux w m = some i
  | 0, hm => absurd hm (Nat.not_lt_zero _)
  | k + 1, hm => by
    unfold lastRightDescentAux
    by_cases hki : k = i.1
    · subst hki
      have hk : i.1 < n - 1 := i.2
      simp [hk, hi]
    · have hklt : i.1 < k := by omega
      by_cases hk : k < n - 1
      · rw [dif_pos hk]
        dsimp only
        rw [if_neg (huniq ⟨k, hk⟩ (Fin.ne_of_val_ne hki))]
        exact last_right_descent_aux_eq_some_of_unique i hi huniq k hklt
      · rw [dif_neg hk]
        exact last_right_descent_aux_eq_some_of_unique i hi huniq k hklt

theorem last_right_descent_adj_swap {n : ℕ} (i : Fin (n - 1)) :
    lastRightDescent (adjSwap i) = some i := by
  unfold lastRightDescent
  apply last_right_descent_aux_eq_some_of_unique i
  · rw [adj_swap_apply_idx1, adj_swap_apply_idx0]
    exact adj_idx0_lt_adj_idx1 i
  · exact adj_swap_descent_unique i
  · exact i.2

/-- Fuel-bounded Coxeter reduced-word extractor peeling right descents. -/
def reducedWordFuel {n : ℕ} : ℕ → Equiv.Perm (Fin n) → List (Fin (n - 1))
  | 0, _ => []
  | f + 1, w =>
    match lastRightDescent w with
    | none => []
    | some j => reducedWordFuel f (w * adjSwap j) ++ [j]

/-- Canonical Coxeter reduced word of `w ∈ S_n` (`n² + 2` exceeds `n(n - 1)/2 ≥ ℓ(w)`). -/
def reducedWord (n : ℕ) (w : Equiv.Perm (Fin n)) : List (Fin (n - 1)) :=
  reducedWordFuel (n * n + 2) w

@[simp]
theorem reduced_word_fuel_one {n : ℕ} :
    ∀ f : ℕ, reducedWordFuel f (1 : Equiv.Perm (Fin n)) = []
  | 0 => rfl
  | f + 1 => by simp [reducedWordFuel, last_right_descent_one]

@[simp]
theorem reduced_word_one (n : ℕ) :
    reducedWord n (1 : Equiv.Perm (Fin n)) = [] :=
  reduced_word_fuel_one (n * n + 2)

@[simp]
theorem reduced_word_adj_swap {n : ℕ} (i : Fin (n - 1)) :
    reducedWord n (adjSwap i) = [i] := by
  unfold reducedWord
  rw [show n * n + 2 = (n * n + 1) + 1 from rfl, reducedWordFuel, last_right_descent_adj_swap i]
  dsimp only
  rw [adj_swap_mul_self, reduced_word_fuel_one, List.nil_append]

/-- Right action of a word `w = [i₁, …, i_k]` of simple generators `T_{i_r}`. -/
noncomputable def mulRightWord {R : Type*} [CommRing R] {n : ℕ} (q : LaurentPolynomial R)
    (word : List (Fin (n - 1)))
    (x : Equiv.Perm (Fin n) → LaurentPolynomial R) :
    Equiv.Perm (Fin n) → LaurentPolynomial R :=
  word.foldl (fun acc j => mulRightTi q j acc) x

/-- Multiplication on `Equiv.Perm (Fin n) → LaurentPolynomial R` in the `T_w`-basis. -/
noncomputable def heckePermMul {R : Type*} [CommRing R] {n : ℕ}
    (x y : Equiv.Perm (Fin n) → LaurentPolynomial R) :
    Equiv.Perm (Fin n) → LaurentPolynomial R :=
  fun u => ∑ w : Equiv.Perm (Fin n), y w * mulRightWord (formalQ R) (reducedWord n w) x u

/-- **Formal Iwahori-Hecke algebra multiplication** over `R`.
    Constructed in the `T_w`-basis over `R[q, q⁻¹]` (`T_i² = (q - 1) T_i + q`,
    integer-coefficient when `R = ℤ`). -/
-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001 §4.4 (Iwahori-Hecke algebra over ℤ[q,q⁻¹])
noncomputable def heckeFormalMul
    {R : Type*} [CommRing R] {n : ℕ}
    (x y : HeckeFormalElement R n) : HeckeFormalElement R n :=
  fun k =>
    heckePermMul (fun w => x (permFinEquiv n w)) (fun w => y (permFinEquiv n w))
      ((permFinEquiv n).symm k)

/-- **Formal Hecke-algebra unit** — the multiplicative identity.
    CLOSED: indicator function `δ_{id}` in the group algebra basis,
    placing `1 ∈ R[q,q⁻¹]` at the identity permutation (index 0). -/
-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001 §4.4 (Hecke algebra unit)
noncomputable def heckeFormalOne
    {R : Type*} [CommRing R] (n : ℕ) : HeckeFormalElement R n :=
  Pi.single ⟨0, Nat.factorial_pos n⟩ 1

/-- **T-form Hecke generator** `T_i ∈ Hecke_formal R n`:
    basis indicator at the adjacent transposition `s_i = (i, i + 1)`. -/
-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001 §4.4 (T-form generators T_i)
noncomputable def heckeFormalGenerator
    {R : Type*} [CommRing R] {n : ℕ} (i : Fin (n - 1)) :
    HeckeFormalElement R n :=
  Pi.single (permFinEquiv n (adjSwap i)) 1

/-- **Scalar action** of `R[q, q⁻¹]` on `HeckeFormalElement R n`:
    formal scalar multiplication by a Laurent polynomial.
    CLOSED: pointwise multiplication on the function space. -/
-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001 §4.4 (scalar action of R[q,q⁻¹])
noncomputable def heckeFormalSMul
    {R : Type*} [CommRing R] {n : ℕ}
    (c : LaurentPolynomial R) (v : HeckeFormalElement R n) :
    HeckeFormalElement R n :=
  fun i => c * v i

theorem to_perm_hecke_formal_one {R : Type*} [CommRing R] (n : ℕ) :
    (fun w => heckeFormalOne (R := R) n (permFinEquiv n w)) =
      Pi.single (1 : Equiv.Perm (Fin n)) 1 := by
  classical
  funext w
  unfold heckeFormalOne
  rw [← perm_fin_equiv_one n]
  by_cases hw : w = 1
  · subst hw; simp
  · have hne : permFinEquiv n w ≠ permFinEquiv n 1 := (permFinEquiv n).injective.ne hw
    simp [Pi.single_eq_of_ne hw, Pi.single_eq_of_ne hne]

theorem to_perm_hecke_formal_generator {R : Type*} [CommRing R] {n : ℕ} (i : Fin (n - 1)) :
    (fun w => heckeFormalGenerator (R := R) (n := n) i (permFinEquiv n w)) =
      Pi.single (adjSwap i) 1 := by
  classical
  funext w
  unfold heckeFormalGenerator
  by_cases hw : w = adjSwap i
  · subst hw; simp
  · have hne : permFinEquiv n w ≠ permFinEquiv n (adjSwap i) := (permFinEquiv n).injective.ne hw
    simp [Pi.single_eq_of_ne hw, Pi.single_eq_of_ne hne]

/-- Right unit law `x · 1 = x` for `heckeFormalMul`. -/
theorem hecke_formal_mul_one {R : Type*} [CommRing R] {n : ℕ}
    (x : HeckeFormalElement R n) :
    heckeFormalMul x (heckeFormalOne n) = x := by
  classical
  funext k
  unfold heckeFormalMul heckePermMul
  rw [to_perm_hecke_formal_one]
  rw [Finset.sum_eq_single (1 : Equiv.Perm (Fin n))]
  · simp [mulRightWord, reduced_word_one]
  · intro w _ hw
    simp [Pi.single_eq_of_ne hw]
  · intro h
    exact absurd (Finset.mem_univ _) h

/-- **T-form Hecke relation** (the F_p-friendly form, proved constructively):
    `T_i² = (q − 1) · T_i + q · 1`.

    Integer-coefficient when `R = ℤ`: `q − 1, q ∈ ℤ[q, q⁻¹]`.
    Reducing mod p (when `R = ℤ` then `R = ZMod p`) preserves
    the relation since coefficients are integers — making the
    Hecke relation hold uniformly across all primes (`0` axioms, `0` opaques). -/
-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001 §4.4 (T-form Hecke relation T_i² = (q−1)T_i + q)
theorem heckeFormalGenerator_T_relation :
    ∀ {R : Type*} [CommRing R] {n : ℕ} (i : Fin (n - 1)),
      heckeFormalMul (heckeFormalGenerator (R := R) (n := n) i)
                     (heckeFormalGenerator (R := R) (n := n) i) =
      (heckeFormalSMul (formalQ R - 1) (heckeFormalGenerator i)) +
        (heckeFormalSMul (formalQ R) (heckeFormalOne n)) := by
  classical
  intro R _ n i
  funext k
  unfold heckeFormalMul heckePermMul
  rw [to_perm_hecke_formal_generator, Finset.sum_eq_single (adjSwap i)]
  · simp only [Pi.single_eq_same, one_mul, reduced_word_adj_swap, mulRightWord, List.foldl]
    rw [← mul_right_ti_delta_one (formalQ R) i, mul_right_ti_sq, mul_right_ti_delta_one]
    have hgen := congrFun (to_perm_hecke_formal_generator (R := R) i) ((permFinEquiv n).symm k)
    have hone := congrFun (to_perm_hecke_formal_one (R := R) n) ((permFinEquiv n).symm k)
    simp only [Equiv.apply_symm_apply] at hgen hone
    simp only [Pi.add_apply, heckeFormalSMul, hgen, hone]
  · intro w _ hw
    simp [Pi.single_eq_of_ne hw]
  · intro h
    exact absurd (Finset.mem_univ _) h

/-! ### F_p validity of the T-relation

Because `heckeFormalGenerator_T_relation` holds over every `[CommRing R]` — including
both `ℤ` and `ZMod p` — reducing the `ℤ` quadratic relation mod `p` holds identically. -/

/-- Element-wise `𝔽_p` reduction preserves the `T`-form quadratic relation over `ℤ`. -/
theorem reduce_mod_p_hecke_formal_t_relation (p : ℕ) [Fact p.Prime] {n : ℕ}
    (i : Fin (n - 1)) :
    reduceModP_HeckeFormalElement p
        (heckeFormalMul (heckeFormalGenerator (R := ℤ) (n := n) i)
                        (heckeFormalGenerator (R := ℤ) (n := n) i)) =
      reduceModP_HeckeFormalElement p
        (heckeFormalSMul (formalQ ℤ - 1) (heckeFormalGenerator i) +
          heckeFormalSMul (formalQ ℤ) (heckeFormalOne n)) :=
  congrArg (reduceModP_HeckeFormalElement p) (heckeFormalGenerator_T_relation i)

end QOU.HeckeAlgebra.Formal
