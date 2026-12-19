/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.QInt
import MathlibExt.QuantumSixJ.SpinHalfHook
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Data.Fin.VecNotation
import Mathlib.GroupTheory.Perm.List
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.FinCases

/-!
# The Racah sum, theta, tetrahedron and the quantum `6j` symbol, division-free

Second module of the quantum `6j` infrastructure.  Over a commutative ring `R` with loop variable
`δ`, a tetrahedral network is given by its **Racah data**: four numbers `a : Fin 4 → ℕ` (one per
face: half the sum of the three colours around it) and three numbers `b : Fin 3 → ℕ` (one per pair
of opposite edges: half the sum of the four other colours), with `∑ a = ∑ b` and `a i ≤ b j`.
The six colours are `a i + a k - b j` (`tetEdge`), and the twelve differences `b j - a i` are the
strand counts at the vertices.  Stating everything in `a, b` avoids halving, covers integer and
half-integer spins at once, and makes the symmetries permutations of `a` and of `b`.

Only terminating sums occur, and every quotient is given as a (numerator, denominator) pair.

## Main definitions

* `qMult δ ps`: the quantum multinomial `[∑ ps]! / ∏ [p]!`, as a product of `qBinom`s.
* `racahTerm δ a b s`, `racahSum δ a b`: the terms and the alternating terminating sum
  `∑ₛ (-1) ^ s [s + 1]! / (∏ᵢ [s - aᵢ]! ∏ⱼ [bⱼ - s]!)` over `max a ≤ s ≤ min b`.
* `loopVal δ c = (-1) ^ c [c + 1]`, `thetaNum / thetaDen`, `tetNum / tetDen`,
  `sixJNum / sixJDen`: the Kauffman–Lins evaluations of the loop, theta and tetrahedron networks
  and the `6j` symbol `Tet · Δ / (θ · θ)`.

## Main results

* `qBinom_symm`: `qBinom δ a b = qBinom δ b a` in every commutative ring (proved in `ℤ[X]`, where
  quantum factorials can be cancelled, then specialised).
* `qMult_mul_prod`, `qMult_perm`: the multinomial clears its denominators and is symmetric.
* `racahTerm_mul_denominators`: each Racah term is the quotient it stands for, cleared.
* `racahSum_comp_perm`: the Racah sum is invariant under all permutations of `a` and of `b`.  This
  is the full symmetry group of order `144` of the `6j` symbol: the `24` tetrahedral symmetries
  and the Regge symmetries.
* `sixJ_hook₀₀` … `sixJ_hook₂₂`: the four `6j` symbols of three spin-`1/2` strands, as explicit
  pairs; their quotients are `-1 / [2]`, `[3] / [2] ^ 2`, `1`, `1 / [2]`.

## Not proved here

The general orthogonality relation and the Biedenharn–Elliott (pentagon) identity for `sixJNum /
sixJDen` are not stated in this file; see bean `qou-q6j3`.  The case of three spin-`1/2` strands
is `MathlibExt.QuantumSixJ.sum_hookF_mul_hookF`.

## References

* [kauffmanlins1994] L. H. Kauffman, S. L. Lins, *Temperley–Lieb Recoupling Theory and Invariants
  of 3-Manifolds*, Annals of Mathematics Studies 134, Princeton 1994, Ch. 6 (theta, tetrahedron),
  Ch. 7 (`6j` symbols, orthogonality, pentagon).
* [kirillovreshetikhin1989] A. N. Kirillov, N. Yu. Reshetikhin, *Representations of the algebra
  `U_q(sl(2))`, `q`-orthogonal polynomials and invariants of links*, 1989, §5 (Racah sum).
* [masbaumvogel1994] G. Masbaum, P. Vogel, *3-valent graphs and the Kauffman bracket*, Pacific J.
  Math. 164 (1994), 361–381.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSixJ

open Finset Polynomial

variable {R : Type*} [CommRing R]

/-! ## Specialising from the universal ring `ℤ[X]` -/

/-- At `δ = 2` (that is `q = 1`) the quantum integer `[n]` is `n`. -/
theorem qInt_two_eq_natCast : ∀ n : ℕ, qInt (2 : R) n = n
  | 0 => by simp
  | 1 => by simp
  | n + 2 => by
    rw [qInt_add_two, qInt_two_eq_natCast (n + 1), qInt_two_eq_natCast n]; push_cast; ring

/-- At `δ = 2` the quantum factorial `[n]!` is `n!`. -/
theorem qFact_two_eq_factorial (n : ℕ) : qFact (2 : R) n = (n.factorial : R) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [qFact_succ, ih, qInt_two_eq_natCast, Nat.factorial_succ]; push_cast; ring

/-- In the universal ring `ℤ[X]` no quantum factorial vanishes. -/
theorem qFact_X_ne_zero (n : ℕ) : qFact (X : ℤ[X]) n ≠ 0 := by
  intro h
  have h2 := congrArg (evalRingHom (2 : ℤ)) h
  rw [map_qFact, coe_evalRingHom, eval_X, qFact_two_eq_factorial, eval_zero] at h2
  exact Nat.factorial_ne_zero n (by exact_mod_cast h2)

/-- The ring homomorphism `ℤ[X] → R` sending `X` to `δ`. -/
noncomputable def specialize (δ : R) : ℤ[X] →+* R := eval₂RingHom (Int.castRingHom R) δ

@[simp] theorem specialize_X (δ : R) : specialize δ X = δ := by simp [specialize]

/-- **Symmetry of the quantum binomial**, in every commutative ring. -/
theorem qBinom_symm (δ : R) (a b : ℕ) : qBinom δ a b = qBinom δ b a := by
  have key : qBinom (X : ℤ[X]) a b = qBinom X b a := by
    have h1 := qBinom_mul_qFact (X : ℤ[X]) a b
    have h2 := qBinom_mul_qFact (X : ℤ[X]) b a
    rw [Nat.add_comm b a] at h2
    have hne : qFact (X : ℤ[X]) a * qFact X b ≠ 0 :=
      mul_ne_zero (qFact_X_ne_zero a) (qFact_X_ne_zero b)
    apply mul_right_cancel₀ hne
    linear_combination h1 - h2
  have h := congrArg (specialize δ) key
  rwa [map_qBinom, map_qBinom, specialize_X] at h

/-! ## Quantum multinomials -/

/-- The quantum multinomial `[p₁ + ⋯ + pₖ]! / ([p₁]! ⋯ [pₖ]!)` as a product of quantum
binomials; see `qMult_mul_prod`. -/
def qMult (δ : R) : List ℕ → R
  | [] => 1
  | p :: ps => qBinom δ p ps.sum * qMult δ ps

@[simp] theorem qMult_nil (δ : R) : qMult δ [] = 1 := rfl

theorem qMult_cons (δ : R) (p : ℕ) (ps : List ℕ) :
    qMult δ (p :: ps) = qBinom δ p ps.sum * qMult δ ps := rfl

/-- **The quantum multinomial clears its denominators.** -/
theorem qMult_mul_prod (δ : R) : ∀ ps : List ℕ,
    qMult δ ps * (ps.map (qFact δ)).prod = qFact δ ps.sum
  | [] => by simp
  | p :: ps => by
    have ih := qMult_mul_prod δ ps
    have h := qBinom_mul_qFact δ p ps.sum
    simp only [qMult_cons, List.map_cons, List.prod_cons, List.sum_cons]
    rw [← h, ← ih]; ring

theorem map_qMult {S : Type*} [CommRing S] (f : R →+* S) (δ : R) :
    ∀ ps : List ℕ, f (qMult δ ps) = qMult (f δ) ps
  | [] => by simp
  | p :: ps => by simp only [qMult_cons, map_mul, map_qBinom, map_qMult f δ ps]

private theorem prod_map_qFact_X_ne_zero : ∀ ps : List ℕ,
    (ps.map (qFact (X : ℤ[X]))).prod ≠ 0
  | [] => by simp
  | p :: ps => by
    simp only [List.map_cons, List.prod_cons]
    exact mul_ne_zero (qFact_X_ne_zero p) (prod_map_qFact_X_ne_zero ps)

/-- **Symmetry of the quantum multinomial**, in every commutative ring. -/
theorem qMult_perm (δ : R) {ps qs : List ℕ} (h : ps.Perm qs) : qMult δ ps = qMult δ qs := by
  have key : qMult (X : ℤ[X]) ps = qMult X qs := by
    have h1 := qMult_mul_prod (X : ℤ[X]) ps
    have h2 := qMult_mul_prod (X : ℤ[X]) qs
    rw [← h.sum_eq, ← (h.map (qFact (X : ℤ[X]))).prod_eq] at h2
    apply mul_right_cancel₀ (prod_map_qFact_X_ne_zero ps)
    rw [h1, h2]
  have h' := congrArg (specialize δ) key
  rwa [map_qMult, map_qMult, specialize_X] at h'

/-! ## The Racah sum -/

/-- The seven factorial arguments of the Racah term at summation index `s`. -/
def racahParts (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (s : ℕ) : List ℕ :=
  List.ofFn (fun i => s - a i) ++ List.ofFn (fun j => b j - s)

/-- The seven arguments add up to `s`, because every edge lies on two faces and in two of the
three pairs of opposite edges. -/
theorem racahParts_sum {a : Fin 4 → ℕ} {b : Fin 3 → ℕ} {s : ℕ} (hab : ∑ i, a i = ∑ j, b j)
    (ha : ∀ i, a i ≤ s) (hb : ∀ j, s ≤ b j) : (racahParts a b s).sum = s := by
  have h0 := ha 0; have h1 := ha 1; have h2 := ha 2; have h3 := ha 3
  have k0 := hb 0; have k1 := hb 1; have k2 := hb 2
  simp only [Fin.sum_univ_four, Fin.sum_univ_three] at hab
  simp only [racahParts, List.sum_append, List.sum_ofFn, Fin.sum_univ_four, Fin.sum_univ_three]
  omega

/-- The Racah term `[s + 1]! / (∏ᵢ [s - aᵢ]! ∏ⱼ [bⱼ - s]!)`, without division: `[s + 1]` times a
quantum multinomial. -/
def racahTerm (δ : R) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (s : ℕ) : R :=
  qInt δ (s + 1) * qMult δ (racahParts a b s)

/-- **Each Racah term is the quotient it stands for.** -/
theorem racahTerm_mul_denominators (δ : R) {a : Fin 4 → ℕ} {b : Fin 3 → ℕ} {s : ℕ}
    (hab : ∑ i, a i = ∑ j, b j) (ha : ∀ i, a i ≤ s) (hb : ∀ j, s ≤ b j) :
    racahTerm δ a b s * ((racahParts a b s).map (qFact δ)).prod = qFact δ (s + 1) := by
  rw [racahTerm, mul_assoc, qMult_mul_prod, racahParts_sum hab ha hb, qFact_succ, mul_comm]

/-- Lower end of the Racah summation range: the largest face number. -/
def racahLo (a : Fin 4 → ℕ) : ℕ := max (max (a 0) (a 1)) (max (a 2) (a 3))

/-- Upper end of the Racah summation range: the smallest pair number. -/
def racahHi (b : Fin 3 → ℕ) : ℕ := min (min (b 0) (b 1)) (b 2)

theorem mem_Icc_racah {a : Fin 4 → ℕ} {b : Fin 3 → ℕ} {s : ℕ} :
    s ∈ Icc (racahLo a) (racahHi b) ↔ (∀ i, a i ≤ s) ∧ (∀ j, s ≤ b j) := by
  simp only [mem_Icc, racahLo, racahHi, max_le_iff, le_min_iff]
  constructor
  · rintro ⟨⟨⟨h0, h1⟩, h2, h3⟩, ⟨k0, k1⟩, k2⟩
    refine ⟨fun i => ?_, fun j => ?_⟩
    · fin_cases i <;> assumption
    · fin_cases j <;> assumption
  · rintro ⟨ha, hb⟩
    exact ⟨⟨⟨ha 0, ha 1⟩, ha 2, ha 3⟩, ⟨hb 0, hb 1⟩, hb 2⟩

/-- **The Racah sum**: the terminating alternating sum
`∑ₛ (-1) ^ s [s + 1]! / (∏ᵢ [s - aᵢ]! ∏ⱼ [bⱼ - s]!)` over `max a ≤ s ≤ min b`. -/
def racahSum (δ : R) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) : R :=
  ∑ s ∈ Icc (racahLo a) (racahHi b), (-1) ^ s * racahTerm δ a b s

theorem map_racahSum {S : Type*} [CommRing S] (f : R →+* S) (δ : R) (a : Fin 4 → ℕ)
    (b : Fin 3 → ℕ) : f (racahSum δ a b) = racahSum (f δ) a b := by
  simp [racahSum, racahTerm, map_sum, map_qInt, map_qMult]

theorem racahTerm_comp_perm (δ : R) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (σ : Equiv.Perm (Fin 4))
    (τ : Equiv.Perm (Fin 3)) (s : ℕ) : racahTerm δ (a ∘ σ) (b ∘ τ) s = racahTerm δ a b s := by
  unfold racahTerm
  congr 1
  apply qMult_perm
  exact (σ.ofFn_comp_perm fun i => s - a i).append (τ.ofFn_comp_perm fun j => b j - s)

/-- **Symmetries of the Racah sum.**  It is invariant under every permutation of the four face
numbers and every permutation of the three pair numbers: the `24` tetrahedral symmetries of the
`6j` symbol together with its Regge symmetries. -/
theorem racahSum_comp_perm (δ : R) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (σ : Equiv.Perm (Fin 4))
    (τ : Equiv.Perm (Fin 3)) : racahSum δ (a ∘ σ) (b ∘ τ) = racahSum δ a b := by
  have hrange : Icc (racahLo (a ∘ σ)) (racahHi (b ∘ τ)) = Icc (racahLo a) (racahHi b) := by
    ext s
    rw [mem_Icc_racah, mem_Icc_racah]
    exact and_congr
      ⟨fun h i => by simpa using h (σ.symm i), fun h i => h (σ i)⟩
      ⟨fun h j => by simpa using h (τ.symm j), fun h j => h (τ j)⟩
  unfold racahSum
  rw [hrange]
  exact sum_congr rfl fun s _ => by rw [racahTerm_comp_perm]

/-! ## Loop, theta, tetrahedron, `6j` -/

/-- The loop of colour `c`: `Δ_c = (-1) ^ c [c + 1]`. -/
def loopVal (δ : R) (c : ℕ) : R := (-1) ^ c * qInt δ (c + 1)

/-- Numerator of the theta network with internal strand counts `m, n, p` (colours `m + n`,
`n + p`, `p + m`): `(-1) ^ (m + n + p) [m + n + p + 1]! [m]! [n]! [p]!`. -/
def thetaNum (δ : R) (m n p : ℕ) : R :=
  (-1) ^ (m + n + p) * qFact δ (m + n + p + 1) * qFact δ m * qFact δ n * qFact δ p

/-- Denominator of the theta network: `[m + n]! [n + p]! [p + m]!`. -/
def thetaDen (δ : R) (m n p : ℕ) : R := qFact δ (m + n) * qFact δ (n + p) * qFact δ (p + m)

theorem thetaNum_rotate (δ : R) (m n p : ℕ) : thetaNum δ m n p = thetaNum δ n p m := by
  simp only [thetaNum]
  rw [show n + p + m = m + n + p by omega]; ring

theorem thetaDen_rotate (δ : R) (m n p : ℕ) : thetaDen δ m n p = thetaDen δ n p m := by
  simp only [thetaDen]; ring

theorem thetaNum_swap (δ : R) (m n p : ℕ) : thetaNum δ m n p = thetaNum δ n m p := by
  simp only [thetaNum]
  rw [show n + m + p = m + n + p by omega]; ring

theorem thetaDen_swap (δ : R) (m n p : ℕ) : thetaDen δ m n p = thetaDen δ n m p := by
  simp only [thetaDen]
  rw [Nat.add_comm n m, Nat.add_comm p n, Nat.add_comm m p]; ring

/-- A theta network with one colour `0` is a loop: `θ(c, c, 0) = Δ_c`, cleared. -/
theorem thetaNum_zero_zero (δ : R) (c : ℕ) :
    thetaNum δ c 0 0 = loopVal δ c * thetaDen δ c 0 0 := by
  simp only [thetaNum, thetaDen, loopVal, Nat.add_zero, Nat.zero_add, qFact_zero, qFact_succ]
  ring

/-- The six colours `A, B, C, D, E, F` of the tetrahedron with Racah data `a, b`.  The faces are
`(A, D, E)`, `(B, C, E)`, `(A, B, F)`, `(C, D, F)`, in the order of `a`; the pairs of opposite
edges are `(A, C)`, `(B, D)`, `(E, F)`, in the order of `b`. -/
def tetEdge (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) : Fin 6 → ℕ :=
  ![a 0 + a 2 - b 0, a 1 + a 2 - b 1, a 1 + a 3 - b 0, a 0 + a 3 - b 1, a 0 + a 1 - b 2,
    a 2 + a 3 - b 2]

/-- Numerator of the tetrahedron network: `∏ᵢⱼ [bⱼ - aᵢ]!` times the Racah sum. -/
def tetNum (δ : R) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) : R :=
  (∏ i, ∏ j, qFact δ (b j - a i)) * racahSum δ a b

/-- Denominator of the tetrahedron network: the product of the six `[colour]!`. -/
def tetDen (δ : R) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) : R := ∏ k, qFact δ (tetEdge a b k)

/-- Numerator of the `6j` symbol `{A B E; C D F} = Tet · Δ_E / (θ(A, D, E) θ(B, C, E))`. -/
def sixJNum (δ : R) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) : R :=
  tetNum δ a b * loopVal δ (tetEdge a b 4) * thetaDen δ (b 0 - a 2) (b 1 - a 3) (b 2 - a 1)
    * thetaDen δ (b 1 - a 2) (b 0 - a 3) (b 2 - a 0)

/-- Denominator of the `6j` symbol. -/
def sixJDen (δ : R) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) : R :=
  tetDen δ a b * thetaNum δ (b 0 - a 2) (b 1 - a 3) (b 2 - a 1)
    * thetaNum δ (b 1 - a 2) (b 0 - a 3) (b 2 - a 0)

/-- The product `∏ᵢⱼ [bⱼ - aᵢ]!` in the tetrahedron numerator has the same symmetries as the
Racah sum. -/
theorem tetNum_comp_perm (δ : R) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (σ : Equiv.Perm (Fin 4))
    (τ : Equiv.Perm (Fin 3)) : tetNum δ (a ∘ σ) (b ∘ τ) = tetNum δ a b := by
  unfold tetNum
  rw [racahSum_comp_perm]
  congr 1
  rw [← Equiv.prod_comp σ (fun i => ∏ j, qFact δ (b j - a i))]
  exact prod_congr rfl fun i _ => Equiv.prod_comp τ (fun j => qFact δ (b j - a (σ i)))

/-! ## Three spin-`1/2` strands -/

/-- `{1 1 0; 1 1 0} = -1 / [2]`. -/
theorem sixJ_hook₀₀ (δ : R) :
    sixJNum δ ![1, 1, 1, 1] ![1, 1, 2] = -δ ∧ sixJDen δ ![1, 1, 1, 1] ![1, 1, 2] = δ ^ 2 := by
  constructor
  · simp [sixJNum, tetNum, racahSum, racahTerm, racahParts, racahLo, racahHi, loopVal, thetaDen,
      tetEdge, qMult, Fin.prod_univ_four, Fin.prod_univ_three, List.ofFn_succ]
  · simp [sixJDen, tetDen, thetaNum, tetEdge, Fin.prod_univ_six]
    ring

/-- `{1 1 0; 1 1 2} = [3] / [2] ^ 2`. -/
theorem sixJ_hook₀₂ (δ : R) :
    sixJNum δ ![1, 1, 2, 2] ![2, 2, 2] = qInt δ 3 * δ ∧
      sixJDen δ ![1, 1, 2, 2] ![2, 2, 2] = δ ^ 3 := by
  constructor
  · simp [sixJNum, tetNum, racahSum, racahTerm, racahParts, racahLo, racahHi, loopVal, thetaDen,
      tetEdge, qMult, Fin.prod_univ_four, Fin.prod_univ_three, List.ofFn_succ, qBinom_one_left]
  · simp [sixJDen, tetDen, thetaNum, tetEdge, Fin.prod_univ_six]
    ring

/-- `{1 1 2; 1 1 0} = 1`. -/
theorem sixJ_hook₂₀ (δ : R) :
    sixJNum δ ![2, 2, 1, 1] ![2, 2, 2] = qInt δ 3 ^ 2 * δ ^ 3 ∧
      sixJDen δ ![2, 2, 1, 1] ![2, 2, 2] = qInt δ 3 ^ 2 * δ ^ 3 := by
  constructor
  · simp [sixJNum, tetNum, racahSum, racahTerm, racahParts, racahLo, racahHi, loopVal, thetaDen,
      tetEdge, qMult, Fin.prod_univ_four, Fin.prod_univ_three, List.ofFn_succ, qBinom_one_left]
    ring
  · simp [sixJDen, tetDen, thetaNum, tetEdge, Fin.prod_univ_six, qFact_three, qInt_three]
    ring

/-- `{1 1 2; 1 1 2} = 1 / [2]`. -/
theorem sixJ_hook₂₂ (δ : R) :
    sixJNum δ ![2, 2, 2, 2] ![3, 3, 2] = qInt δ 3 ^ 2 * δ ^ 3 ∧
      sixJDen δ ![2, 2, 2, 2] ![3, 3, 2] = qInt δ 3 ^ 2 * δ ^ 4 := by
  constructor
  · simp [sixJNum, tetNum, racahSum, racahTerm, racahParts, racahLo, racahHi, loopVal, thetaDen,
      tetEdge, qMult, Fin.prod_univ_four, Fin.prod_univ_three, List.ofFn_succ, qBinom_one_left]
    ring
  · simp [sixJDen, tetDen, thetaNum, tetEdge, Fin.prod_univ_six, qFact_three, qInt_three]
    ring

/-- **The Kauffman–Lins `6j` symbols of three spin-`1/2` strands are the hook associator.**  The
Kauffman–Lins loop value is `-[2]` (Kauffman's sign; the vacuum loop `d = [2] = −δ` is the loop of
the sign-twisted cup, `TLRectFibre.loop_val_twisted`), so the comparison is with `hookF (-δ)`: the diagonal symbols
are `hookF (-δ) i i / (-δ)`, and the product of the two off-diagonal symbols is
`hookF (-δ) 0 1 * hookF (-δ) 1 0 / (-δ) ^ 2`.  (The off-diagonal symbols themselves depend on the
normalisation of the basis vectors; their product does not.) -/
theorem sixJ_hook_eq_hookF (δ : R) :
    sixJNum δ ![1, 1, 1, 1] ![1, 1, 2] * (-δ) = hookF (-δ) 0 0 * sixJDen δ ![1, 1, 1, 1] ![1, 1, 2] ∧
    sixJNum δ ![2, 2, 2, 2] ![3, 3, 2] * (-δ) = hookF (-δ) 1 1 * sixJDen δ ![2, 2, 2, 2] ![3, 3, 2] ∧
    sixJNum δ ![1, 1, 2, 2] ![2, 2, 2] * sixJNum δ ![2, 2, 1, 1] ![2, 2, 2] * (-δ) ^ 2 =
      hookF (-δ) 0 1 * hookF (-δ) 1 0 *
        (sixJDen δ ![1, 1, 2, 2] ![2, 2, 2] * sixJDen δ ![2, 2, 1, 1] ![2, 2, 2]) := by
  rw [(sixJ_hook₀₀ δ).1, (sixJ_hook₀₀ δ).2, (sixJ_hook₂₂ δ).1, (sixJ_hook₂₂ δ).2,
    (sixJ_hook₀₂ δ).1, (sixJ_hook₀₂ δ).2, (sixJ_hook₂₀ δ).1, (sixJ_hook₂₀ δ).2]
  refine ⟨?_, ?_, ?_⟩ <;> simp [hookF, qInt_three] <;> ring

end MathlibExt.QuantumSixJ
