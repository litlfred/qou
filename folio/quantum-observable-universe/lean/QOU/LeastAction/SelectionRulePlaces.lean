import QOU.LeastAction.AdelicCyclotomicObstruction
import QOU.LeastAction.CyclotomicTraceFactors
import Mathlib.RingTheory.Valuation.Basic

/-!
# Least action at every cyclotomic place for the two word selection rules

Two word selection rules are used in the paper: the minimum stabiliser rule, with `84` candidate words
in `σ₀, σ₁, L₊, L₋` of length at most three, and the rule of fewest crossings among the bonds in
positive letters, where the candidates are `σ₅², σ₅³` and the three-crossing words in `σ₅` and one
neighbour. This file proves, for each rule, that the selected word has the least action at every place
where the conjecture asks for it.

How. On three strands a positive word is a combination of six basis words with coefficients that are
polynomials in `h = q − q⁻¹` with natural coefficients. So its trace is `A(h) + B(h) z + C(h) z²`, and
the lists `A, B, C` are found by counting (`abc`). The `84` words have only eleven different traces
(`gluon_rows`). Each trace is, up to powers of `q` and `q² + 1`, a product of `q⁴ + 1` and the four
factors of `CyclotomicTraceFactors` (`row_identity`). No root of unity kills those four, so:

* at `Φ_n` with `n ≠ 4, 8` every word has action zero and all of them tie (`gluon_action_zero`);
* at `∞` the action is the number of crossings, so a single crossing wins (`infinity_val`);
* at `Φ₄` and `Φ₈` the set of stabiliser words is cancelling, because it contains `σ` and `σ²`
  (`PositiveCone.phi4_mixed_parity_impossible`, `phi8_cancelling`), so nothing is asked there;
* for the bonds `σ₅²` wins at every `Φ_n`, also at `n = 4` and `n = 8` (`bond_cyclotomic`), and at `∞`.

A place is an additive valuation on a commutative ring that contains `q` (`IsPlaceAt`,
`IsPlaceAtInfinity`); the case meant is `ℚ(q)`. No value of `q` is used. The list of bonds is an input:
it was found by a computation at one value of `q`, which this file does not check.
-/

set_option autoImplicit false

open Polynomial

namespace QOU.LeastAction.SelectionRulePlaces

open AdelicCyclotomicObstruction CyclotomicTraceFactors

/-! ## Words as polynomials in `h` -/

/-- The value at `h` of a polynomial given by its list of natural coefficients. -/
def ev {R : Type*} [CommRing R] (h : R) : List ℕ → R
  | [] => 0
  | a :: l => (a : R) + h * ev h l

/-- Sum of two lists of coefficients. -/
def add : List ℕ → List ℕ → List ℕ
  | [], m => m
  | l, [] => l
  | a :: l, b :: m => (a + b) :: add l m

/-- Multiplication by `h`. -/
def mulH : List ℕ → List ℕ
  | [] => []
  | l => 0 :: l

theorem ev_add {R : Type*} [CommRing R] (h : R) : ∀ l m : List ℕ, ev h (add l m) = ev h l + ev h m
  | [], m => by simp [add, ev]
  | a :: l, [] => by simp [add, ev]
  | a :: l, b :: m => by simp only [add, ev, ev_add h l m]; push_cast; ring

theorem ev_mulH {R : Type*} [CommRing R] (h : R) : ∀ l : List ℕ, ev h (mulH l) = h * ev h l
  | [] => by simp [mulH, ev]
  | a :: l => by simp [mulH, ev]

/-- Coefficients on the basis `1, T₁, T₂, T₁T₂, T₂T₁, T₁T₂T₁`. -/
structure Coeffs where
  one : List ℕ
  a : List ℕ
  b : List ℕ
  ab : List ℕ
  ba : List ℕ
  aba : List ℕ

/-- Multiplication on the right by `T₁` (`true`) or `T₂` (`false`). -/
def Coeffs.step (c : Coeffs) : Bool → Coeffs
  | true => ⟨c.a, add c.one (mulH c.a), c.ba, c.aba, add c.b (mulH c.ba), add c.ab (mulH c.aba)⟩
  | false => ⟨c.b, c.ab, add c.one (mulH c.b), add c.a (mulH c.ab), c.aba, add c.ba (mulH c.aba)⟩

/-- The coefficients of a positive word. -/
def coeffs (w : List Bool) : Coeffs := w.foldl Coeffs.step ⟨[1], [], [], [], [], []⟩

/-- The trace of a positive word is `A + B z + C z²`; these are the lists `A, B, C`. -/
def abc (w : List Bool) : List ℕ × List ℕ × List ℕ :=
  let c := coeffs w
  (c.one, add (add c.a c.b) c.aba, add (add c.ab c.ba) (mulH c.aba))

section Trace

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The element with the given coefficients. -/
def elt (M : MarkovTrace3Data R A) (c : Coeffs) : A :=
  ev (M.q - M.u) c.one • (1 : A) + ev (M.q - M.u) c.a • M.T1 + ev (M.q - M.u) c.b • M.T2 +
    ev (M.q - M.u) c.ab • (M.T1 * M.T2) + ev (M.q - M.u) c.ba • (M.T2 * M.T1) +
    ev (M.q - M.u) c.aba • (M.T1 * M.T2 * M.T1)

/-- The generator of a letter. -/
def gen (M : MarkovTrace3Data R A) : Bool → A
  | true => M.T1
  | false => M.T2

/-- The product of a word. -/
def word (M : MarkovTrace3Data R A) (w : List Bool) : A := w.foldl (fun x g => x * gen M g) 1

theorem elt_step (M : MarkovTrace3Data R A) (c : Coeffs) (g : Bool) :
    elt M (c.step g) = elt M c * gen M g := by
  have h1 := M.T1_sq
  have h2 := M.T2_sq
  have hb := M.braid
  have e1 : M.T2 * M.T1 * M.T1 = (M.q - M.u) • (M.T2 * M.T1) + M.T2 := by
    rw [mul_assoc, h1, mul_add, mul_one, mul_smul_comm]
  have e2 : M.T1 * M.T2 * M.T1 * M.T1 = (M.q - M.u) • (M.T1 * M.T2 * M.T1) + M.T1 * M.T2 := by
    rw [mul_assoc, h1, mul_add, mul_one, mul_smul_comm]
  have e3 : M.T1 * M.T2 * M.T2 = (M.q - M.u) • (M.T1 * M.T2) + M.T1 := by
    rw [mul_assoc, h2, mul_add, mul_one, mul_smul_comm]
  have e4 : M.T1 * M.T2 * M.T1 * M.T2 = (M.q - M.u) • (M.T1 * M.T2 * M.T1) + M.T2 * M.T1 := by
    rw [hb, mul_assoc, h2, mul_add, mul_one, mul_smul_comm]
  cases g
  · simp only [elt, gen, Coeffs.step, ev_add, ev_mulH, add_mul, smul_mul_assoc, one_mul, h2, e3, e4,
      ← hb, smul_add, smul_smul, add_smul, mul_comm (M.q - M.u)]
    abel
  · simp only [elt, gen, Coeffs.step, ev_add, ev_mulH, add_mul, smul_mul_assoc, one_mul, h1, e1, e2,
      smul_add, smul_smul, add_smul, mul_comm (M.q - M.u)]
    abel

theorem word_eq_elt (M : MarkovTrace3Data R A) (w : List Bool) : word M w = elt M (coeffs w) := by
  have h : ∀ (w : List Bool) (c : Coeffs),
      w.foldl (fun x g => x * gen M g) (elt M c) = elt M (w.foldl Coeffs.step c) := by
    intro w
    induction w with
    | nil => intro c; rfl
    | cons g w ih => intro c; rw [List.foldl_cons, List.foldl_cons, ← elt_step, ih]
  have h1 : elt M ⟨[1], [], [], [], [], []⟩ = 1 := by simp [elt, ev]
  rw [word, coeffs, ← h, h1]

/-- **The trace of a positive three-strand word.** -/
theorem trace_word (M : MarkovTrace3Data R A) (w : List Bool) :
    M.τ (word M w) = ev (M.q - M.u) (abc w).1 + ev (M.q - M.u) (abc w).2.1 * M.z +
      ev (M.q - M.u) (abc w).2.2 * M.z ^ 2 := by
  rw [word_eq_elt]
  simp only [elt, abc, M.τ_add, M.τ_smul, M.τ_one, M.τ_T1, M.τ_T2, M.τ_T12, M.τ_T21, M.τ_T121,
    ev_add, ev_mulH]
  ring

/-! ## The eleven traces -/

/-- A trace `A + B z + C z²` with its factorisation: `q^i (q² + 1)^J` times the trace is
`q^j (q⁴ + 1)^e₀ G₁^e₁ G₂^e₂ G₃^e₃ G₄^e₄`. -/
structure Row where
  A : List ℕ
  B : List ℕ
  C : List ℕ
  i : ℕ
  J : ℕ
  j : ℕ
  e₀ : ℕ
  e₁ : ℕ
  e₂ : ℕ
  e₃ : ℕ
  e₄ : ℕ
  deriving DecidableEq

/-- The eleven traces. -/
def rows : List Row :=
  [⟨[], [1], [], 0, 1, 3, 0, 0, 0, 0, 0⟩,
    ⟨[], [], [1], 0, 2, 6, 0, 0, 0, 0, 0⟩,
    ⟨[1], [0, 1], [], 0, 1, 0, 1, 0, 0, 0, 0⟩,
    ⟨[], [1], [0, 1], 0, 2, 3, 1, 0, 0, 0, 0⟩,
    ⟨[], [0, 1], [1, 0, 1], 0, 2, 2, 0, 1, 0, 0, 0⟩,
    ⟨[1], [0, 2], [0, 0, 1], 0, 2, 0, 2, 0, 0, 0, 0⟩,
    ⟨[0, 1], [1, 0, 1], [], 1, 1, 0, 0, 1, 0, 0, 0⟩,
    ⟨[], [1, 0, 1], [0, 2, 0, 1], 0, 2, 1, 0, 0, 1, 0, 0⟩,
    ⟨[0, 1], [1, 0, 2], [0, 1, 0, 1], 1, 2, 0, 1, 1, 0, 0, 0⟩,
    ⟨[1], [0, 3, 0, 1], [0, 0, 3, 0, 1], 0, 2, 2, 0, 0, 0, 1, 0⟩,
    ⟨[], [0, 2, 0, 1], [1, 0, 3, 0, 1], 0, 2, 0, 0, 0, 0, 0, 1⟩]

/-- The factorisation of a row, for a trace with value `t`. -/
def Row.Holds (r : Row) (q t : R) : Prop :=
  q ^ r.i * (q ^ 2 + 1) ^ r.J * t =
    q ^ r.j * (q ^ 4 + 1) ^ r.e₀ * aeval q G₁ ^ r.e₁ * aeval q G₂ ^ r.e₂ * aeval q G₃ ^ r.e₃ *
      aeval q G₄ ^ r.e₄

theorem row_identity (M : MarkovTrace3Data R A) : ∀ r ∈ rows,
    r.Holds M.q (ev (M.q - M.u) r.A + ev (M.q - M.u) r.B * M.z + ev (M.q - M.u) r.C * M.z ^ 2) := by
  have hh : M.q * (M.q - M.u) - M.q ^ 2 + 1 = 0 := by linear_combination -M.qu
  have hz := M.hz
  generalize M.q - M.u = h at hh ⊢
  simp only [rows, List.forall_mem_cons, List.not_mem_nil, false_imp_iff, implies_true, and_true,
    Row.Holds, ev, G₁, G₂, G₃, G₄, map_add, map_sub, map_pow, aeval_X, map_one, map_ofNat,
    Nat.cast_zero, Nat.cast_one, Nat.cast_ofNat, pow_zero, mul_one, one_mul, pow_one]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination (1) * hz + (0) * hh
  · linear_combination (M.q ^ 3 + M.q ^ 2*M.z + M.z) * hz + (0) * hh
  · linear_combination (h) * hz + (M.q ^ 2) * hh
  · linear_combination (h*M.q ^ 3 + h*M.q ^ 2*M.z + h*M.z + M.q ^ 2 + 1) * hz + (M.q ^ 5) * hh
  · linear_combination (h ^ 2*M.q ^ 3 + h ^ 2*M.q ^ 2*M.z + h ^ 2*M.z + h*M.q ^ 2 + h + M.q ^ 3 + M.q ^ 2*M.z + M.z) * hz + (h*M.q ^ 5 + M.q ^ 6 + M.q ^ 2) * hh
  · linear_combination (h ^ 2*M.q ^ 3 + h ^ 2*M.q ^ 2*M.z + h ^ 2*M.z + 2*h*M.q ^ 2 + 2*h) * hz + (h*M.q ^ 5 + M.q ^ 6 + M.q ^ 4 + 2*M.q ^ 2) * hh
  · linear_combination (h ^ 2*M.q + M.q) * hz + (h*M.q ^ 3 + M.q ^ 4 + 1) * hh
  · linear_combination (h ^ 3*M.q ^ 3 + h ^ 3*M.q ^ 2*M.z + h ^ 3*M.z + h ^ 2*M.q ^ 2 + h ^ 2 + 2*h*M.q ^ 3 + 2*h*M.q ^ 2*M.z + 2*h*M.z + M.q ^ 2 + 1) * hz + (h ^ 2*M.q ^ 5 + h*M.q ^ 6 + h*M.q ^ 2 + M.q ^ 7 + M.q ^ 5 + M.q ^ 3 - M.q) * hh
  · linear_combination (h ^ 3*M.q ^ 4 + h ^ 3*M.q ^ 3*M.z + h ^ 3*M.q*M.z + 2*h ^ 2*M.q ^ 3 + 2*h ^ 2*M.q + h*M.q ^ 4 + h*M.q ^ 3*M.z + h*M.q*M.z + M.q ^ 3 + M.q) * hz + (h ^ 2*M.q ^ 6 + h*M.q ^ 7 + h*M.q ^ 5 + 2*h*M.q ^ 3 + M.q ^ 8 + M.q ^ 6 + 2*M.q ^ 4 + 1) * hh
  · linear_combination (h ^ 4*M.q ^ 3 + h ^ 4*M.q ^ 2*M.z + h ^ 4*M.z + h ^ 3*M.q ^ 2 + h ^ 3 + 3*h ^ 2*M.q ^ 3 + 3*h ^ 2*M.q ^ 2*M.z + 3*h ^ 2*M.z + 3*h*M.q ^ 2 + 3*h) * hz + (h ^ 3*M.q ^ 5 + h ^ 2*M.q ^ 6 + h ^ 2*M.q ^ 2 + h*M.q ^ 7 + 2*h*M.q ^ 5 + h*M.q ^ 3 - h*M.q + M.q ^ 8 + M.q ^ 6 + 2*M.q ^ 4 + M.q ^ 2 + 1) * hh
  · linear_combination (h ^ 4*M.q ^ 3 + h ^ 4*M.q ^ 2*M.z + h ^ 4*M.z + h ^ 3*M.q ^ 2 + h ^ 3 + 3*h ^ 2*M.q ^ 3 + 3*h ^ 2*M.q ^ 2*M.z + 3*h ^ 2*M.z + 2*h*M.q ^ 2 + 2*h + M.q ^ 3 + M.q ^ 2*M.z + M.z) * hz + (h ^ 3*M.q ^ 5 + h ^ 2*M.q ^ 6 + h ^ 2*M.q ^ 2 + h*M.q ^ 7 + 2*h*M.q ^ 5 + h*M.q ^ 3 - h*M.q + M.q ^ 8 + M.q ^ 6 + M.q ^ 4 + 1) * hh

/-- The candidates of the minimum stabiliser rule: products of one, two or three of the words
`σ₀, σ₁, L₊ = σ₀σ₁, L₋ = σ₁σ₀`. -/
def gluonWords : List (List Bool) :=
  let l := [[true], [false], [true, false], [false, true]]
  let l₂ := l.flatMap fun a => l.map fun b => a ++ b
  l ++ l₂ ++ l₂.flatMap fun a => l.map fun b => a ++ b

/-- The bonds in positive letters that pass, in the letters `σ₅` (`true`) and a neighbour (`false`). -/
def bondWords : List (List Bool) :=
  [[true, true], [true, true, true], [false, true, false], [true, false, true], [true, true, false],
    [false, true, true]]

theorem gluon_length : gluonWords.length = 84 := by decide

theorem gluon_rows : ∀ w ∈ gluonWords, ∃ r ∈ rows, abc w = (r.A, r.B, r.C) := by decide +kernel

/-- A word on the list satisfies one of the eleven factorisations. -/
theorem exists_row (M : MarkovTrace3Data R A) {w : List Bool}
    (h : ∃ r ∈ rows, abc w = (r.A, r.B, r.C)) :
    ∃ r ∈ rows, abc w = (r.A, r.B, r.C) ∧ r.Holds M.q (M.τ (word M w)) := by
  obtain ⟨r, hr, hw⟩ := h
  refine ⟨r, hr, hw, ?_⟩
  have := row_identity M r hr
  rw [trace_word, hw]
  exact this

/-! ## Places -/

/-- An additive valuation that sees exactly the divisibility of integer polynomials in `q` by `Φ_n`. -/
structure IsPlaceAt (v : AddValuation R (WithTop ℤ)) (q : R) (n : ℕ) : Prop where
  pos : 0 < n
  nonneg : ∀ f : ℤ[X], 0 ≤ v (aeval q f)
  zero_iff : ∀ f : ℤ[X], v (aeval q f) = 0 ↔ ¬ cyclotomic n ℤ ∣ f

/-- An additive valuation that is minus the degree in `q`. -/
def IsPlaceAtInfinity (v : AddValuation R (WithTop ℤ)) (q : R) : Prop :=
  ∀ f : ℤ[X], f ≠ 0 → v (aeval q f) = ((-(f.natDegree : ℤ) : ℤ) : WithTop ℤ)

theorem Row.val {r : Row} {q t : R} (h : r.Holds q t) (v : AddValuation R (WithTop ℤ)) :
    r.i • v q + r.J • v (q ^ 2 + 1) + v t =
      r.j • v q + r.e₀ • v (q ^ 4 + 1) + r.e₁ • v (aeval q G₁) + r.e₂ • v (aeval q G₂) +
        r.e₃ • v (aeval q G₃) + r.e₄ • v (aeval q G₄) := by
  have := congrArg v h
  simpa only [AddValuation.map_mul, AddValuation.map_pow] using this

namespace IsPlaceAt

variable {v : AddValuation R (WithTop ℤ)} {q : R} {n : ℕ}

theorem val_q (h : IsPlaceAt v q n) : v q = 0 := by
  have := (h.zero_iff X).2 (not_dvd_X h.pos)
  rwa [aeval_X] at this

theorem val_four (h : IsPlaceAt v q n) (h4 : n ≠ 4) : v (q ^ 2 + 1) = 0 := by
  have := (h.zero_iff (X ^ 2 + 1)).2 fun hd => h4 (eq_four_of_dvd h.pos hd)
  simpa using this

theorem val_eight (h : IsPlaceAt v q n) (h8 : n ≠ 8) : v (q ^ 4 + 1) = 0 := by
  have := (h.zero_iff (X ^ 4 + 1)).2 fun hd => h8 (eq_eight_of_dvd h.pos hd)
  simpa using this

/-- At `Φ_n` only the factors `q² + 1` and `q⁴ + 1` count. -/
theorem row_val (h : IsPlaceAt v q n) {r : Row} {t : R} (hr : r.Holds q t) :
    r.J • v (q ^ 2 + 1) + v t = r.e₀ • v (q ^ 4 + 1) := by
  have := Row.val hr v
  rw [h.val_q, (h.zero_iff _).2 (not_dvd_G1 h.pos), (h.zero_iff _).2 (not_dvd_G2 h.pos),
    (h.zero_iff _).2 (not_dvd_G3 h.pos), (h.zero_iff _).2 (not_dvd_G4 h.pos)] at this
  simpa only [smul_zero, zero_add, add_zero] using this

end IsPlaceAt

/-- **At every `Φ_n` with `n ≠ 4, 8` every stabiliser word has action zero.** -/
theorem gluon_action_zero (M : MarkovTrace3Data R A) {v : AddValuation R (WithTop ℤ)} {n : ℕ}
    (h : IsPlaceAt v M.q n) (h4 : n ≠ 4) (h8 : n ≠ 8) :
    ∀ w ∈ gluonWords, v (M.τ (word M w)) = 0 := by
  intro w hw
  obtain ⟨r, -, -, hr⟩ := exists_row M (gluon_rows w hw)
  have := h.row_val hr
  rw [h.val_four h4, h.val_eight h8] at this
  simpa only [smul_zero, zero_add] using this

/-! ## The bonds -/

theorem bond_row : ∀ w ∈ bondWords, ∃ r ∈ rows, abc w = (r.A, r.B, r.C) ∧
    (r.J = 1 ∧ r.e₀ = 0 ∨ r.J = 1 ∧ r.e₀ = 1 ∨ r.J = 2 ∧ r.e₀ = 1) := by decide

/-- A pole of order one is at least as good as a pole of order one or two. -/
theorem le_of_pole {p s t : WithTop ℤ} {J : ℕ} (hp : 0 ≤ p) (hs : p + s = 0) (ht : J • p + t = 0)
    (hJ : J = 1 ∨ J = 2) : t ≤ s := by
  induction p using WithTop.recTopCoe with
  | top => rw [top_add] at hs; exact absurd hs WithTop.top_ne_zero
  | coe p =>
    induction s using WithTop.recTopCoe with
    | top => exact le_top
    | coe s =>
      induction t using WithTop.recTopCoe with
      | top => rw [add_top] at ht; exact absurd ht WithTop.top_ne_zero
      | coe t =>
        have hp' : (0 : ℤ) ≤ p := by exact_mod_cast hp
        have hs' : p + s = 0 := by exact_mod_cast hs
        have ht' : J • p + t = 0 := by exact_mod_cast ht
        rw [WithTop.coe_le_coe]
        rcases hJ with rfl | rfl
        · rw [one_smul] at ht'; omega
        · rw [two_nsmul] at ht'; omega

/-- **The bond `σ₅²` has the least action at every `Φ_n`**, also at `n = 4` and `n = 8`. -/
theorem bond_cyclotomic (M : MarkovTrace3Data R A) {v : AddValuation R (WithTop ℤ)} {n : ℕ}
    (h : IsPlaceAt v M.q n) :
    ∀ w ∈ bondWords, v (M.τ (word M w)) ≤ v (M.τ (word M [true, true])) := by
  intro w hw
  have hp : 0 ≤ v (M.q ^ 2 + 1) := by
    have := h.nonneg (X ^ 2 + 1)
    rwa [map_add, map_pow, aeval_X, map_one] at this
  have hg : 0 ≤ v (M.q ^ 4 + 1) := by
    have := h.nonneg (X ^ 4 + 1)
    rwa [map_add, map_pow, aeval_X, map_one] at this
  have hs : v (M.q ^ 2 + 1) + v (M.τ (word M [true, true])) = v (M.q ^ 4 + 1) := by
    have h2 := row_identity M ⟨[1], [0, 1], [], 0, 1, 0, 1, 0, 0, 0, 0⟩ (by decide)
    have h3 := trace_word M [true, true]
    rw [show abc [true, true] = ([1], [0, 1], []) by decide] at h3
    rw [← h3] at h2
    simpa using h.row_val h2
  obtain ⟨r, hr, hw', hc⟩ := bond_row w hw
  have h1 : r.Holds M.q (M.τ (word M w)) := by
    have := row_identity M r hr
    rw [trace_word, hw']; exact this
  have ht := h.row_val h1
  by_cases h4 : n = 4
  · have h8 : v (M.q ^ 4 + 1) = 0 := h.val_eight (by omega)
    rw [h8] at ht hs
    rw [smul_zero] at ht
    refine le_of_pole hp hs ht ?_
    rcases hc with ⟨hJ, -⟩ | ⟨hJ, -⟩ | ⟨hJ, -⟩ <;> omega
  · rw [h.val_four h4] at ht hs
    simp only [smul_zero, zero_add] at ht hs
    rw [ht, hs]
    rcases hc with ⟨-, he⟩ | ⟨-, he⟩ | ⟨-, he⟩ <;> rw [he] <;> simp [hg]

/-! ## The place at infinity -/

/-- Minus the degree of a row. -/
def Row.cost (r : Row) : ℤ :=
  r.i + 2 * r.J - r.j - 4 * r.e₀ - 6 * r.e₁ - 8 * r.e₂ - 8 * r.e₃ - 10 * r.e₄

theorem row_length : ∀ w ∈ gluonWords ++ bondWords, ∃ r ∈ rows, abc w = (r.A, r.B, r.C) ∧
    r.cost = -(w.length : ℤ) := by decide +kernel

/-- **At `∞` the action of a word of either rule is its number of crossings.** -/
theorem infinity_val (M : MarkovTrace3Data R A) {v : AddValuation R (WithTop ℤ)}
    (h : IsPlaceAtInfinity v M.q) :
    ∀ w ∈ gluonWords ++ bondWords, v (M.τ (word M w)) = ((-(w.length : ℤ) : ℤ) : WithTop ℤ) := by
  intro w hw
  obtain ⟨r, hr, hw', hc⟩ := row_length w hw
  have h1 : r.Holds M.q (M.τ (word M w)) := by
    have := row_identity M r hr
    rw [trace_word, hw']; exact this
  have val : ∀ (f : ℤ[X]) (d : ℕ), f.natDegree = d → 0 < d →
      v (aeval M.q f) = ((-(d : ℤ) : ℤ) : WithTop ℤ) := by
    intro f d hd h0
    rw [h f (by rintro rfl; simp at hd; omega), hd]
  have ht := Row.val h1 v
  have e0 := val X 1 natDegree_X (by norm_num)
  have e1 := val (X ^ 2 + 1) 2 (by compute_degree!) (by norm_num)
  have e2 := val (X ^ 4 + 1) 4 (by compute_degree!) (by norm_num)
  have e3 := val G₁ 6 (by unfold G₁; compute_degree!) (by norm_num)
  have e4 := val G₂ 8 (by unfold G₂; compute_degree!) (by norm_num)
  have e5 := val G₃ 8 (by unfold G₃; compute_degree!) (by norm_num)
  have e6 := val G₄ 10 (by unfold G₄; compute_degree!) (by norm_num)
  simp only [map_add, map_pow, aeval_X, map_one] at e0 e1 e2
  rw [e0, e1, e2, e3, e4, e5, e6] at ht
  rw [← hc]
  generalize v (M.τ (word M w)) = t at ht ⊢
  simp only [← WithTop.coe_nsmul, ← WithTop.coe_add] at ht
  induction t using WithTop.recTopCoe with
  | top => rw [add_top] at ht; exact absurd ht WithTop.top_ne_coe
  | coe t =>
    rw [← WithTop.coe_add, WithTop.coe_inj] at ht
    rw [WithTop.coe_inj, Row.cost]
    simp only [nsmul_eq_mul] at ht
    push_cast at ht
    linarith

/-- **Least action at every place, for the two selection rules.**

1. At `∞` the action of every candidate of either rule is its number of crossings. The least number
   among the stabiliser words is attained exactly by `σ₀` and `σ₁`, and among the bonds exactly by
   `σ₅²`.
2. At `Φ_n` with `n ≠ 4, 8` every stabiliser word has action zero.
3. At every `Φ_n` the bond `σ₅²` has the least action. -/
theorem least_action_at_every_place (M : MarkovTrace3Data R A) (v : AddValuation R (WithTop ℤ)) :
    (IsPlaceAtInfinity v M.q →
      (∀ w ∈ gluonWords ++ bondWords,
        v (M.τ (word M w)) = ((-(w.length : ℤ) : ℤ) : WithTop ℤ)) ∧
      (∀ w ∈ gluonWords, 1 ≤ w.length ∧ (w.length = 1 → w = [true] ∨ w = [false])) ∧
      (∀ w ∈ bondWords, 2 ≤ w.length ∧ (w.length = 2 → w = [true, true]))) ∧
    (∀ n, n ≠ 4 → n ≠ 8 → IsPlaceAt v M.q n → ∀ w ∈ gluonWords, v (M.τ (word M w)) = 0) ∧
    (∀ n, IsPlaceAt v M.q n →
      ∀ w ∈ bondWords, v (M.τ (word M w)) ≤ v (M.τ (word M [true, true]))) :=
  ⟨fun h => ⟨infinity_val M h, by decide +kernel, by decide⟩,
    fun _ h4 h8 h => gluon_action_zero M h h4 h8, fun _ h => bond_cyclotomic M h⟩

end Trace

end QOU.LeastAction.SelectionRulePlaces
