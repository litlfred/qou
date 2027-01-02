/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Computational Universality of Toffoli and Hadamard (`prop:toffoli-hadamard-universality`)

Stage-`T2` ring-first formalisation of **Toffoli and Hadamard are universal for quantum
computation** (`prop:toffoli-hadamard-universality`; Hadamard case of Shi 2002 Thm. 1.1, Aharonov 2003 Thm. 2;
bean `qou-12h1`) over arbitrary commutative rings `[CommRing R]` and ordered commutative rings
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` equipped with a dyadic Hadamard witness
`s : R` (`2 * s ^ 2 = 1`), with zero analytic or field imports (`0` real/complex/field/matrix
tokens, `0` excluded-middle tactics, `0 sorry`).

## Main Results

1. **Exact `k`-Qubit Toffoli + Hadamard Circuit Semantics & Norm Preservation (`§1`):**
   `evalTHGate_involution` and `evalTHCircuit_normSq_preserved` prove over any `[CommRing R]` with
   `2 * s ^ 2 = 1` that every Toffoli and Hadamard gate is involutive and every finite circuit
   `C : THCircuit k` preserves total Born norm-square `∑ x, (Φ x) ^ 2`.
2. **Exact `(m + 1)`-Qubit Real-Amplitude Simulation of `m`-Qubit Quantum Circuits (`§2`):**
   `encodeReal_simulates_circuit` and `marginalBorn_encodeReal_eq_complexBorn` prove over any
   `[CommRing R]` that adding one ancilla qubit (`Fin.last m`) simulates any `T`-gate `m`-qubit
   quantum circuit over `R × R` gate amplitudes identically and preserves the exact output Born
   distribution on the first `m` qubits.
3. **A 12-Gate 3-Qubit Toffoli + Hadamard Rotation of Infinite Order (`§3`):**
   `four_mul_aharonov_u3`, `four_mul_aharonov_w3`, and `aharonov_toffoli_hadamard_infinite_order`
   construct the explicit 12-gate 3-qubit Toffoli+Hadamard operator
   `W_Ah = H^{⊗ 3} ∘ CCZ ∘ H^{⊗ 3} ∘ CCZ` (`aharonovCircuit3`), prove its invariant-plane action
   `4 W_Ah u = -3 u - w`, `4 W_Ah w = 7 u - 3 w` (`(2 W_Ah² + 3 W_Ah + 2 I) u = 0`), and prove via
   parity induction (`ahQ k % 2 ≠ 0`) that `W_Ah^n |111⟩ ≠ |111⟩` for every `n ≥ 1`.
4. **Reduction to a Per-Gate Compiler (`§4`, `toffoli_hadamard_computational_universality`):**
   Using Lagrange–Cauchy–Schwarz (`cauchy_schwarz_sq`), the square-root-free `L²` Minkowski
   triangle inequality (`L2Within_triangle`), the `L²`-to-Born total-variation inequality
   (`totalVariation_marginalBorn_le_of_L2Within`), and the division-free dyadic per-gate budget
   `δ = (s ^ 2) ^ T * ε` (`(T : R) * δ ≤ ε`), every `m`-qubit quantum circuit `C` of size `T` and
   every `ε > 0` compiles, given a per-gate compiler `THUniversalGateCompiler`, to an `(m + 1)`-qubit Toffoli+Hadamard circuit of size
   `≤ T * c_SK * (T + logInvEps) ^ d` (polynomial in `T` and `log(1/ε)`) whose output Born
   distribution on the first `m` qubits is within `ε` of `C` in total variation.

-- Ref: [shi2002] Y. Shi, Quantum Information and Computation 3(1), 84–92 (2003), arXiv:quant-ph/0205115, Thm. 1.1.
-- The rotation of `§3` is a variant of the one in Shi's proof that the two gates generate a dense group;
-- the names `aharonov…` of its declarations are historical.
-- Ref: [aharonov2003] D. Aharonov, arXiv:quant-ph/0301040 (2003), Thm. 2.
-/

namespace QOU.InformationTheory.ToffoliHadamard

open scoped BigOperators

/-- Computational-basis bitstrings on `k` qubits. -/
abbrev BitVec (k : Nat) : Type := Fin k → Bool

/-- Real-amplitude `k`-qubit state vector over a commutative ring `R`. -/
abbrev RealQState (R : Type*) (k : Nat) : Type _ := BitVec k → R

/-- Complex-pair amplitude `m`-qubit state vector `(Re, Im) ∈ R × R`. -/
abbrev ComplexQState (R : Type*) (m : Nat) : Type _ := BitVec m → R × R

/-! ## §1. Exact `k`-Qubit Toffoli + Hadamard Circuits & Norm Preservation -/

section THCircuits

/-- Flip bit `i` of a `k`-qubit computational basis index. -/
def flipBit {k : Nat} (i : Fin k) (x : BitVec k) : BitVec k :=
  Function.update x i (!x i)

@[simp]
lemma flipBit_same {k : Nat} (i : Fin k) (x : BitVec k) :
    flipBit i x i = !x i := by
  simp [flipBit]

lemma flipBit_of_ne {k : Nat} (i j : Fin k) (h : j ≠ i) (x : BitVec k) :
    flipBit i x j = x j := by
  simp [flipBit, h]

lemma flipBit_involutive {k : Nat} (i : Fin k) (x : BitVec k) :
    flipBit i (flipBit i x) = x := by
  funext j
  by_cases hj : j = i
  · subst hj; simp [flipBit]
  · simp [flipBit, hj]

lemma update_flipBit {k : Nat} (i : Fin k) (x : BitVec k) (b : Bool) :
    Function.update (flipBit i x) i b = Function.update x i b := by
  simp [flipBit]

lemma update_eq_self_of_eq {k : Nat} (i : Fin k) (x : BitVec k) (b : Bool) (h : x i = b) :
    Function.update x i b = x := by
  funext j
  by_cases hj : j = i
  · subst hj; simp [h]
  · simp [hj]

lemma update_eq_flipBit_of_eq_not {k : Nat} (i : Fin k) (x : BitVec k) (b : Bool)
    (h : (!x i) = b) :
    Function.update x i b = flipBit i x := by
  funext j
  by_cases hj : j = i
  · subst hj; simp [flipBit, h]
  · simp [flipBit, hj]

/-- Pairwise bitstring sum decomposition along wire `i`. -/
lemma sum_bitVec_pair {R : Type*} [CommRing R] {k : Nat} (i : Fin k) (F : BitVec k → R) :
    ∑ x : BitVec k, F x =
      ∑ x ∈ Finset.univ.filter (fun x : BitVec k => x i = false),
        (F x + F (flipBit i x)) := by
  rw [← Finset.sum_filter_add_sum_filter_not Finset.univ (fun x : BitVec k => x i = false),
    Finset.sum_add_distrib]
  congr 1
  refine Finset.sum_bij' (fun x _ => flipBit i x) (fun y _ => flipBit i y) ?_ ?_ ?_ ?_ ?_
  · intro x hx
    have hxi : x i = true := by
      cases h : x i
      · exact False.elim ((Finset.mem_filter.mp hx).2 h)
      · rfl
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by simp [flipBit, hxi]⟩
  · intro y hy
    have hyi : y i = false := (Finset.mem_filter.mp hy).2
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by simp [flipBit, hyi]⟩
  · intro x _; exact flipBit_involutive i x
  · intro y _; exact flipBit_involutive i y
  · intro x _; rw [flipBit_involutive]

/-- Reversible 3-wire Toffoli basis permutation on `BitVec k`. -/
def toffoliPerm {k : Nat} (c1 c2 t : Fin k) (x : BitVec k) : BitVec k :=
  if x c1 && x c2 then flipBit t x else x

lemma toffoliPerm_involutive {k : Nat} (c1 c2 t : Fin k) (h13 : c1 ≠ t) (h23 : c2 ≠ t)
    (x : BitVec k) :
    toffoliPerm c1 c2 t (toffoliPerm c1 c2 t x) = x := by
  unfold toffoliPerm
  by_cases hc : (x c1 && x c2) = true
  · rw [if_pos hc]
    have hc' : (flipBit t x c1 && flipBit t x c2) = true := by
      rw [flipBit_of_ne t c1 h13, flipBit_of_ne t c2 h23, hc]
    rw [if_pos hc', flipBit_involutive]
  · rw [if_neg hc, if_neg hc]

/-- Elementary gate in the Toffoli + Hadamard universal gate set on `k` qubits. -/
inductive THGate (k : Nat) : Type
  | hadamard (wire : Fin k) : THGate k
  | toffoli (c1 c2 target : Fin k) (hc1 : c1 ≠ target) (hc2 : c2 ≠ target) : THGate k

/-- A finite Toffoli + Hadamard circuit on `k` qubits, applied left-to-right. -/
abbrev THCircuit (k : Nat) : Type := List (THGate k)

/-- Action of a single Hadamard gate with dyadic scale `s` (`2 * s ^ 2 = 1`) on wire `i`. -/
def evalHadamard {R : Type*} [CommRing R] {k : Nat} (s : R) (i : Fin k)
    (Φ : RealQState R k) : RealQState R k :=
  fun x =>
    s * (Φ (Function.update x i false) +
      (if x i then (-1 : R) else 1) * Φ (Function.update x i true))

/-- Action of a 3-wire Toffoli gate on `RealQState R k`. -/
def evalToffoli {R : Type*} {k : Nat} (c1 c2 t : Fin k)
    (Φ : RealQState R k) : RealQState R k :=
  fun x => Φ (toffoliPerm c1 c2 t x)

/-- Action of an elementary Toffoli or Hadamard gate. -/
def evalTHGate {R : Type*} [CommRing R] {k : Nat} (s : R) (g : THGate k)
    (Φ : RealQState R k) : RealQState R k :=
  match g with
  | .hadamard i => evalHadamard s i Φ
  | .toffoli c1 c2 t _ _ => evalToffoli c1 c2 t Φ

/-- Sequential evaluation of a `THCircuit k` from left to right. -/
def evalTHCircuit {R : Type*} [CommRing R] {k : Nat} (s : R) (C : THCircuit k)
    (Φ : RealQState R k) : RealQState R k :=
  C.foldl (fun ψ g => evalTHGate s g ψ) Φ

@[simp]
lemma evalTHCircuit_nil {R : Type*} [CommRing R] {k : Nat} (s : R) (Φ : RealQState R k) :
    evalTHCircuit s [] Φ = Φ := rfl

@[simp]
lemma evalTHCircuit_cons {R : Type*} [CommRing R] {k : Nat} (s : R) (g : THGate k)
    (C : THCircuit k) (Φ : RealQState R k) :
    evalTHCircuit s (g :: C) Φ = evalTHCircuit s C (evalTHGate s g Φ) := rfl

lemma evalTHCircuit_append {R : Type*} [CommRing R] {k : Nat} (s : R)
    (C₁ C₂ : THCircuit k) (Φ : RealQState R k) :
    evalTHCircuit s (C₁ ++ C₂) Φ = evalTHCircuit s C₂ (evalTHCircuit s C₁ Φ) :=
  List.foldl_append

/-- Total Born norm-square `∑_{x ∈ {0,1}^k} (Φ x)²` of a `k`-qubit real state. -/
def normSq {R : Type*} [CommRing R] {k : Nat} (Φ : RealQState R k) : R :=
  ∑ x : BitVec k, (Φ x) ^ 2

lemma evalTHGate_linear {R : Type*} [CommRing R] {k : Nat} (s : R) (g : THGate k)
    (a b : R) (Φ Ψ : RealQState R k) (x : BitVec k) :
    evalTHGate s g (fun y => a * Φ y + b * Ψ y) x =
      a * evalTHGate s g Φ x + b * evalTHGate s g Ψ x := by
  cases g with
  | hadamard i =>
    dsimp [evalTHGate, evalHadamard]
    ring
  | toffoli c1 c2 t _ _ =>
    dsimp [evalTHGate, evalToffoli]

lemma evalTHGate_sub {R : Type*} [CommRing R] {k : Nat} (s : R) (g : THGate k)
    (Φ Ψ : RealQState R k) :
    evalTHGate s g (fun y => Φ y - Ψ y) = fun y => evalTHGate s g Φ y - evalTHGate s g Ψ y := by
  funext x
  have h := evalTHGate_linear s g 1 (-1) Φ Ψ x
  have h1 : (fun y => (1 : R) * Φ y + (-1 : R) * Ψ y) = (fun y => Φ y - Ψ y) := by
    funext y; ring
  rw [h1] at h
  rw [h]; ring

lemma evalTHCircuit_sub {R : Type*} [CommRing R] {k : Nat} (s : R) (C : THCircuit k)
    (Φ Ψ : RealQState R k) :
    evalTHCircuit s C (fun y => Φ y - Ψ y) =
      fun y => evalTHCircuit s C Φ y - evalTHCircuit s C Ψ y := by
  induction C generalizing Φ Ψ with
  | nil => rfl
  | cons g C ih =>
    simp only [evalTHCircuit_cons, evalTHGate_sub, ih]

/-- Every Toffoli or Hadamard gate is an exact involution whenever `2 * s ^ 2 = 1`. -/
theorem evalTHGate_involution {R : Type*} [CommRing R] {k : Nat} {s : R}
    (hs : 2 * s ^ 2 = 1) (g : THGate k) (Φ : RealQState R k) :
    evalTHGate s g (evalTHGate s g Φ) = Φ := by
  funext x
  cases g with
  | hadamard i =>
    dsimp [evalTHGate, evalHadamard]
    have h0 : Function.update (Function.update x i false) i false = Function.update x i false := by
      simp
    have h1 : Function.update (Function.update x i false) i true = Function.update x i true := by
      simp
    have h2 : Function.update (Function.update x i true) i false = Function.update x i false := by
      simp
    have h3 : Function.update (Function.update x i true) i true = Function.update x i true := by
      simp
    simp only [Function.update_self, h0, h1, h2, h3]
    cases hxi : x i
    · have hux : Function.update x i false = x := update_eq_self_of_eq i x false hxi
      calc
        s * (s * (Φ (Function.update x i false) + 1 * Φ (Function.update x i true)) +
            1 * (s * (Φ (Function.update x i false) + -1 * Φ (Function.update x i true))))
          = (2 * s ^ 2) * Φ (Function.update x i false) := by ring
        _ = Φ x := by rw [hs, one_mul, hux]
    · have hux : Function.update x i true = x := update_eq_self_of_eq i x true hxi
      calc
        s * (s * (Φ (Function.update x i false) + 1 * Φ (Function.update x i true)) +
            -1 * (s * (Φ (Function.update x i false) + -1 * Φ (Function.update x i true))))
          = (2 * s ^ 2) * Φ (Function.update x i true) := by ring
        _ = Φ x := by rw [hs, one_mul, hux]
  | toffoli c1 c2 t hc1 hc2 =>
    dsimp [evalTHGate, evalToffoli]
    rw [toffoliPerm_involutive c1 c2 t hc1 hc2 x]

/-- Every Toffoli or Hadamard gate preserves total Born norm-square. -/
theorem evalTHGate_normSq_preserved {R : Type*} [CommRing R] {k : Nat} {s : R}
    (hs : 2 * s ^ 2 = 1) (g : THGate k) (Φ : RealQState R k) :
    normSq (evalTHGate s g Φ) = normSq Φ := by
  cases g with
  | hadamard i =>
    unfold normSq
    rw [sum_bitVec_pair i (fun x => (evalTHGate s (.hadamard i) Φ x) ^ 2),
      sum_bitVec_pair i (fun x => (Φ x) ^ 2)]
    refine Finset.sum_congr rfl fun x hx => ?_
    have hxi : x i = false := (Finset.mem_filter.mp hx).2
    have hux0 : Function.update x i false = x := update_eq_self_of_eq i x false hxi
    have hux1 : Function.update x i true = flipBit i x :=
      update_eq_flipBit_of_eq_not i x true (by simp [hxi])
    dsimp [evalTHGate, evalHadamard]
    rw [update_flipBit, update_flipBit, flipBit_same, hxi, hux0, hux1]
    simp only [Bool.false_eq_true, ↓reduceIte, Bool.not_false]
    calc
      (s * (Φ x + 1 * Φ (flipBit i x))) ^ 2 + (s * (Φ x + -1 * Φ (flipBit i x))) ^ 2
        = (2 * s ^ 2) * ((Φ x) ^ 2 + (Φ (flipBit i x)) ^ 2) := by ring
      _ = (Φ x) ^ 2 + (Φ (flipBit i x)) ^ 2 := by rw [hs, one_mul]
  | toffoli c1 c2 t hc1 hc2 =>
    unfold normSq
    dsimp [evalTHGate, evalToffoli]
    refine Finset.sum_bij' (fun x _ => toffoliPerm c1 c2 t x)
      (fun y _ => toffoliPerm c1 c2 t y) ?_ ?_ ?_ ?_ ?_
    · intro _ _; exact Finset.mem_univ _
    · intro _ _; exact Finset.mem_univ _
    · intro x _; exact toffoliPerm_involutive c1 c2 t hc1 hc2 x
    · intro y _; exact toffoliPerm_involutive c1 c2 t hc1 hc2 y
    · intro _ _; rfl

/-- Every finite Toffoli + Hadamard circuit preserves total Born norm-square. -/
theorem evalTHCircuit_normSq_preserved {R : Type*} [CommRing R] {k : Nat} {s : R}
    (hs : 2 * s ^ 2 = 1) (C : THCircuit k) (Φ : RealQState R k) :
    normSq (evalTHCircuit s C Φ) = normSq Φ := by
  induction C generalizing Φ with
  | nil => rfl
  | cons g C ih =>
    rw [evalTHCircuit_cons, ih, evalTHGate_normSq_preserved hs]

end THCircuits

/-! ## §2. Exact `(m + 1)`-Qubit Real-Amplitude Simulation of `m`-Qubit Complex Circuits -/

section RealEncoding

/-- Ring-first complex multiplication `(a, b) * (c, d) = (ac - bd, ad + bc)` on `R × R`. -/
def complexMul {R : Type*} [CommRing R] (z w : R × R) : R × R :=
  (z.1 * w.1 - z.2 * w.2, z.1 * w.2 + z.2 * w.1)

/-- Born probability weight `a² + b²` of an `m`-qubit complex state at bitstring `x`. -/
def complexBorn {R : Type*} [CommRing R] {m : Nat} (ψ : ComplexQState R m) : BitVec m → R :=
  fun x => (ψ x).1 ^ 2 + (ψ x).2 ^ 2

/-- An `m`-qubit complex gate represented as an operator kernel `BitVec m → BitVec m → R × R`. -/
abbrev ComplexGate (R : Type*) (m : Nat) : Type _ := BitVec m → BitVec m → R × R

/-- Linear action of an `m`-qubit complex gate on `ComplexQState R m`. -/
def applyComplexGate {R : Type*} [CommRing R] {m : Nat} (U : ComplexGate R m)
    (ψ : ComplexQState R m) : ComplexQState R m :=
  fun x => ∑ y : BitVec m, complexMul (U x y) (ψ y)

/-- Sequential left-to-right evaluation of an `m`-qubit complex circuit. -/
def evalComplexCircuit {R : Type*} [CommRing R] {m : Nat} (C : List (ComplexGate R m))
    (ψ : ComplexQState R m) : ComplexQState R m :=
  C.foldl (fun φ U => applyComplexGate U φ) ψ

/-- First `m` bits of an `(m + 1)`-qubit bitstring. -/
def initBits {m : Nat} (z : BitVec (m + 1)) : BitVec m :=
  fun j => z j.castSucc

/-- Append ancilla bit `b` at wire `Fin.last m` to an `m`-qubit bitstring `x`. -/
def snocBits {m : Nat} (x : BitVec m) (b : Bool) : BitVec (m + 1) :=
  fun i => if h : i.val < m then x ⟨i.val, h⟩ else b

@[simp]
lemma initBits_snocBits {m : Nat} (x : BitVec m) (b : Bool) :
    initBits (snocBits x b) = x := by
  funext j
  simp [initBits, snocBits, j.isLt]

@[simp]
lemma snocBits_last {m : Nat} (x : BitVec m) (b : Bool) :
    snocBits x b (Fin.last m) = b := by
  simp [snocBits]

lemma flipBit_last_snocBits {m : Nat} (x : BitVec m) (b : Bool) :
    flipBit (Fin.last m) (snocBits x b) = snocBits x (!b) := by
  funext i
  by_cases hi : i.val < m
  · have hne : i ≠ Fin.last m := fun h => by subst h; exact Nat.lt_irrefl m hi
    simp [flipBit, snocBits, hi, hne]
  · have heq : i = Fin.last m := Fin.ext (by simp [Fin.val_last]; have := i.isLt; omega)
    subst heq
    simp [flipBit, snocBits]

lemma snocBits_initBits {m : Nat} (z : BitVec (m + 1)) :
    snocBits (initBits z) (z (Fin.last m)) = z := by
  funext i
  by_cases hi : i.val < m
  · simp [snocBits, initBits, hi]
  · have heq : i = Fin.last m := Fin.ext (by simp [Fin.val_last]; have := i.isLt; omega)
    subst heq
    simp [snocBits]

lemma sum_bitVec_succ {R : Type*} [CommRing R] {m : Nat} (G : BitVec (m + 1) → R) :
    ∑ z : BitVec (m + 1), G z =
      ∑ x : BitVec m, (G (snocBits x false) + G (snocBits x true)) := by
  rw [sum_bitVec_pair (Fin.last m) G]
  refine Finset.sum_bij' (fun z _ => initBits z) (fun x _ => snocBits x false) ?_ ?_ ?_ ?_ ?_
  · intro _ _; exact Finset.mem_univ _
  · intro x _; exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, snocBits_last x false⟩
  · intro z hz
    have hzl : z (Fin.last m) = false := (Finset.mem_filter.mp hz).2
    conv_rhs => rw [← snocBits_initBits z, hzl]
  · intro x _; exact initBits_snocBits x false
  · intro z hz
    have hzl : z (Fin.last m) = false := (Finset.mem_filter.mp hz).2
    have hz0 : z = snocBits (initBits z) false := by
      conv_lhs => rw [← snocBits_initBits z, hzl]
    conv_lhs => rw [hz0, flipBit_last_snocBits]
    rfl

/-- Aharonov–Shi `(m + 1)`-qubit real-amplitude encoding of an `m`-qubit complex state:
ancilla `false` stores `Re(ψ x)` and ancilla `true` stores `Im(ψ x)`. -/
def encodeReal {R : Type*} {m : Nat} (ψ : ComplexQState R m) : RealQState R (m + 1) :=
  fun z => if z (Fin.last m) then (ψ (initBits z)).2 else (ψ (initBits z)).1

/-- Marginal Born distribution on the first `m` qubits of an `(m + 1)`-qubit real state. -/
def marginalBorn {R : Type*} [CommRing R] {m : Nat} (Φ : RealQState R (m + 1)) : BitVec m → R :=
  fun x => (Φ (snocBits x false)) ^ 2 + (Φ (snocBits x true)) ^ 2

/-- Marginalizing `encodeReal ψ` over the `(m + 1)`-st ancilla qubit recovers the exact `m`-qubit
complex Born distribution `complexBorn ψ`. -/
theorem marginalBorn_encodeReal_eq_complexBorn {R : Type*} [CommRing R] {m : Nat}
    (ψ : ComplexQState R m) :
    marginalBorn (encodeReal ψ) = complexBorn ψ := by
  funext x
  simp [marginalBorn, encodeReal, complexBorn]

lemma normSq_encodeReal_eq_sum_complexBorn {R : Type*} [CommRing R] {m : Nat}
    (ψ : ComplexQState R m) :
    normSq (encodeReal ψ) = ∑ x : BitVec m, complexBorn ψ x := by
  unfold normSq
  rw [sum_bitVec_succ]
  refine Finset.sum_congr rfl fun x _ => ?_
  simp [encodeReal, complexBorn]

/-- `(m + 1)`-qubit real operator kernel encoding an `m`-qubit complex gate `U` via the real
representation `(a, b) ↦ [[a, -b], [b, a]]` on the ancilla wire. -/
def encodeRealGate {R : Type*} [CommRing R] {m : Nat} (U : ComplexGate R m) :
    BitVec (m + 1) → BitVec (m + 1) → R :=
  fun z w =>
    let u := U (initBits z) (initBits w)
    match z (Fin.last m), w (Fin.last m) with
    | false, false => u.1
    | false, true => -u.2
    | true, false => u.2
    | true, true => u.1

/-- Linear action of an `(m + 1)`-qubit real operator kernel. -/
def applyRealOp {R : Type*} [CommRing R] {k : Nat} (M : BitVec k → BitVec k → R)
    (Φ : RealQState R k) : RealQState R k :=
  fun z => ∑ w : BitVec k, M z w * Φ w

lemma applyRealOp_sub {R : Type*} [CommRing R] {k : Nat} (M : BitVec k → BitVec k → R)
    (Φ Ψ : RealQState R k) :
    applyRealOp M (fun w => Φ w - Ψ w) = fun z => applyRealOp M Φ z - applyRealOp M Ψ z := by
  funext z
  unfold applyRealOp
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun w _ => ?_
  ring

/-- Sequential left-to-right evaluation of real operator kernels. -/
def evalRealOpCircuit {R : Type*} [CommRing R] {k : Nat}
    (C : List (BitVec k → BitVec k → R)) (Φ : RealQState R k) : RealQState R k :=
  C.foldl (fun ψ M => applyRealOp M ψ) Φ

private lemma prod_fst_sum {R : Type*} [CommRing R] {α : Type*} [DecidableEq α]
    (s : Finset α) (f : α → R × R) :
    (∑ a ∈ s, f a).1 = ∑ a ∈ s, (f a).1 := by
  induction s using Finset.induction_on with
  | empty => rfl
  | @insert a s ha ih => simp [Finset.sum_insert ha, ih]

private lemma prod_snd_sum {R : Type*} [CommRing R] {α : Type*} [DecidableEq α]
    (s : Finset α) (f : α → R × R) :
    (∑ a ∈ s, f a).2 = ∑ a ∈ s, (f a).2 := by
  induction s using Finset.induction_on with
  | empty => rfl
  | @insert a s ha ih => simp [Finset.sum_insert ha, ih]

/-- **Single-Gate Real Simulation (`aharonov2003`, real form of a gate):** `encodeRealGate U`
acts on `encodeReal ψ` identically as `encodeReal (applyComplexGate U ψ)`. -/
theorem encodeReal_simulates_gate {R : Type*} [CommRing R] {m : Nat}
    (U : ComplexGate R m) (ψ : ComplexQState R m) :
    applyRealOp (encodeRealGate U) (encodeReal ψ) = encodeReal (applyComplexGate U ψ) := by
  funext z
  unfold applyRealOp
  rw [sum_bitVec_succ]
  cases hzl : z (Fin.last m)
  · simp only [encodeReal, hzl, Bool.false_eq_true, ↓reduceIte, applyComplexGate]
    rw [prod_fst_sum]
    refine Finset.sum_congr rfl fun y _ => ?_
    simp only [encodeRealGate, initBits_snocBits, snocBits_last, hzl, Bool.false_eq_true,
      ↓reduceIte, complexMul]
    ring
  · simp only [encodeReal, hzl, ↓reduceIte, applyComplexGate]
    rw [prod_snd_sum]
    refine Finset.sum_congr rfl fun y _ => ?_
    simp only [encodeRealGate, initBits_snocBits, snocBits_last, hzl, Bool.false_eq_true,
      ↓reduceIte, complexMul]
    ring

/-- **Circuit-Level Real Simulation (`aharonov2003`, real form of a gate):** Encoding an `m`-qubit
complex circuit gate-by-gate on `m + 1` qubits simulates the entire `T`-step complex evolution
and preserves the first-`m`-qubit marginal Born distribution identically. -/
theorem encodeReal_simulates_circuit {R : Type*} [CommRing R] {m : Nat}
    (C : List (ComplexGate R m)) (ψ : ComplexQState R m) :
    evalRealOpCircuit (C.map encodeRealGate) (encodeReal ψ) =
      encodeReal (evalComplexCircuit C ψ) ∧
    marginalBorn (evalRealOpCircuit (C.map encodeRealGate) (encodeReal ψ)) =
      complexBorn (evalComplexCircuit C ψ) := by
  have hsim : evalRealOpCircuit (C.map encodeRealGate) (encodeReal ψ) =
      encodeReal (evalComplexCircuit C ψ) := by
    induction C generalizing ψ with
    | nil => rfl
    | cons U C ih =>
      simp only [List.map_cons, evalRealOpCircuit, evalComplexCircuit, List.foldl_cons,
        encodeReal_simulates_gate]
      exact ih (applyComplexGate U ψ)
  exact ⟨hsim, by rw [hsim, marginalBorn_encodeReal_eq_complexBorn]⟩

end RealEncoding

/-! ## §3. A 12-Gate 3-Qubit Toffoli + Hadamard Rotation of Infinite Order -/

section AharonovInfiniteOrder

/-- Explicit 3-bit basis constructor on `BitVec 3`. -/
def mkBit3 (b0 b1 b2 : Bool) : BitVec 3 :=
  fun i =>
    match i.val with
    | 0 => b0
    | 1 => b1
    | _ => b2

lemma bitVec3_eq_mkBit3 (x : BitVec 3) : x = mkBit3 (x 0) (x 1) (x 2) := by
  funext i
  fin_cases i <;> rfl

/-- 3-gate realization `CCZ = H₂ ∘ Toffoli(0, 1, 2) ∘ H₂` on 3 qubits. -/
def cczCircuit3 : THCircuit 3 :=
  [.hadamard 2, .toffoli 0 1 2 (by decide) (by decide), .hadamard 2]

/-- 3-gate parallel Hadamard layer `H^{⊗ 3} = H₂ ∘ H₁ ∘ H₀` on 3 qubits. -/
def hadamardAll3 : THCircuit 3 :=
  [.hadamard 0, .hadamard 1, .hadamard 2]

/-- The 12-gate 3-qubit Toffoli + Hadamard circuit
`W_Ah = H^{⊗ 3} ∘ CCZ ∘ H^{⊗ 3} ∘ CCZ`. -/
def aharonovCircuit3 : THCircuit 3 :=
  cczCircuit3 ++ hadamardAll3 ++ cczCircuit3 ++ hadamardAll3

@[simp]
lemma aharonovCircuit3_length : aharonovCircuit3.length = 12 := rfl

/-- Basis state `u₃ = |111⟩` on 3 qubits. -/
def u3 {R : Type*} [CommRing R] : RealQState R 3 :=
  fun x => if x 0 && x 1 && x 2 then 1 else 0

/-- Signed Hamming-parity vector `(-1)^{x₀ + x₁ + x₂}` on 3 qubits. -/
def paritySign3 {R : Type*} [CommRing R] : RealQState R 3 :=
  fun x =>
    (if x 0 then (-1 : R) else 1) *
      (if x 1 then (-1 : R) else 1) *
      (if x 2 then (-1 : R) else 1)

/-- Orthogonal complement vector `w₃ = ∑_{x ≠ 111} (-1)^{|x|} |x⟩ = u₃ + paritySign3` in
the 2-dimensional invariant plane. -/
def w3 {R : Type*} [CommRing R] : RealQState R 3 :=
  fun x => if x 0 && x 1 && x 2 then 0 else paritySign3 x

lemma w3_eq_u3_add_paritySign3 {R : Type*} [CommRing R] (x : BitVec 3) :
    w3 (R := R) x = u3 x + paritySign3 x := by
  unfold w3 u3 paritySign3
  cases hx0 : x 0 <;> cases hx1 : x 1 <;> cases hx2 : x 2 <;> simp

lemma evalCCZ3 {R : Type*} [CommRing R] {s : R} (hs : 2 * s ^ 2 = 1)
    (Φ : RealQState R 3) (x : BitVec 3) :
    evalTHCircuit s cczCircuit3 Φ x = if x 0 && x 1 && x 2 then -Φ x else Φ x := by
  dsimp [cczCircuit3, evalTHCircuit, evalTHGate, evalToffoli, evalHadamard]
  have h00 : Function.update (Function.update x 2 false) 2 false = Function.update x 2 false := by
    simp
  have h01 : Function.update (Function.update x 2 false) 2 true = Function.update x 2 true := by
    simp
  have h10 : Function.update (Function.update x 2 true) 2 false = Function.update x 2 false := by
    simp
  have h11 : Function.update (Function.update x 2 true) 2 true = Function.update x 2 true := by
    simp
  have hc0 : ∀ b : Bool, Function.update x 2 b 0 = x 0 := fun _ => by simp
  have hc1 : ∀ b : Bool, Function.update x 2 b 1 = x 1 := fun _ => by simp
  have hc2 : ∀ b : Bool, Function.update x 2 b 2 = b := fun _ => by simp
  have hflipF : flipBit 2 (Function.update x 2 false) = Function.update x 2 true := by
    funext j; fin_cases j <;> simp [flipBit]
  have hflipT : flipBit 2 (Function.update x 2 true) = Function.update x 2 false := by
    funext j; fin_cases j <;> simp [flipBit]
  unfold toffoliPerm
  simp only [hc0, hc1]
  cases hx0 : x 0 <;> cases hx1 : x 1 <;> cases hx2 : x 2
  all_goals
    simp only [Bool.false_and, Bool.true_and, Bool.false_eq_true, ↓reduceIte,
      hflipF, hflipT, hc2, h00, h01, h10, h11]
  · have hux : Function.update x 2 false = x := update_eq_self_of_eq 2 x false hx2
    calc
      s * (s * (Φ (Function.update x 2 false) + 1 * Φ (Function.update x 2 true)) +
          1 * (s * (Φ (Function.update x 2 false) + -1 * Φ (Function.update x 2 true))))
        = (2 * s ^ 2) * Φ (Function.update x 2 false) := by ring
      _ = Φ x := by rw [hs, one_mul, hux]
  · have hux : Function.update x 2 true = x := update_eq_self_of_eq 2 x true hx2
    calc
      s * (s * (Φ (Function.update x 2 false) + 1 * Φ (Function.update x 2 true)) +
          -1 * (s * (Φ (Function.update x 2 false) + -1 * Φ (Function.update x 2 true))))
        = (2 * s ^ 2) * Φ (Function.update x 2 true) := by ring
      _ = Φ x := by rw [hs, one_mul, hux]
  · have hux : Function.update x 2 false = x := update_eq_self_of_eq 2 x false hx2
    calc
      s * (s * (Φ (Function.update x 2 false) + 1 * Φ (Function.update x 2 true)) +
          1 * (s * (Φ (Function.update x 2 false) + -1 * Φ (Function.update x 2 true))))
        = (2 * s ^ 2) * Φ (Function.update x 2 false) := by ring
      _ = Φ x := by rw [hs, one_mul, hux]
  · have hux : Function.update x 2 true = x := update_eq_self_of_eq 2 x true hx2
    calc
      s * (s * (Φ (Function.update x 2 false) + 1 * Φ (Function.update x 2 true)) +
          -1 * (s * (Φ (Function.update x 2 false) + -1 * Φ (Function.update x 2 true))))
        = (2 * s ^ 2) * Φ (Function.update x 2 true) := by ring
      _ = Φ x := by rw [hs, one_mul, hux]
  · have hux : Function.update x 2 false = x := update_eq_self_of_eq 2 x false hx2
    calc
      s * (s * (Φ (Function.update x 2 false) + 1 * Φ (Function.update x 2 true)) +
          1 * (s * (Φ (Function.update x 2 false) + -1 * Φ (Function.update x 2 true))))
        = (2 * s ^ 2) * Φ (Function.update x 2 false) := by ring
      _ = Φ x := by rw [hs, one_mul, hux]
  · have hux : Function.update x 2 true = x := update_eq_self_of_eq 2 x true hx2
    calc
      s * (s * (Φ (Function.update x 2 false) + 1 * Φ (Function.update x 2 true)) +
          -1 * (s * (Φ (Function.update x 2 false) + -1 * Φ (Function.update x 2 true))))
        = (2 * s ^ 2) * Φ (Function.update x 2 true) := by ring
      _ = Φ x := by rw [hs, one_mul, hux]
  · have hux : Function.update x 2 false = x := update_eq_self_of_eq 2 x false hx2
    calc
      s * (s * (Φ (Function.update x 2 false) + -1 * Φ (Function.update x 2 true)) +
          1 * (s * (Φ (Function.update x 2 false) + 1 * Φ (Function.update x 2 true))))
        = (2 * s ^ 2) * Φ (Function.update x 2 false) := by ring
      _ = Φ x := by rw [hs, one_mul, hux]
  · have hux : Function.update x 2 true = x := update_eq_self_of_eq 2 x true hx2
    calc
      s * (s * (Φ (Function.update x 2 false) + -1 * Φ (Function.update x 2 true)) +
          -1 * (s * (Φ (Function.update x 2 false) + 1 * Φ (Function.update x 2 true))))
        = -((2 * s ^ 2) * Φ (Function.update x 2 true)) := by ring
      _ = -Φ x := by rw [hs, one_mul, hux]

lemma two_mul_hadamardAll3_u3 {R : Type*} [CommRing R] {s : R} (hs : 2 * s ^ 2 = 1)
    (x : BitVec 3) :
    2 * evalTHCircuit s hadamardAll3 (u3 (R := R)) x = s * (w3 x - u3 x) := by
  have h2s3 : 2 * s ^ 3 = s := by linear_combination s * hs
  rw [bitVec3_eq_mkBit3 x]
  cases x 0 <;> cases x 1 <;> cases x 2
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, w3, paritySign3,
      mkBit3, Function.update]
    linear_combination h2s3
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, w3, paritySign3,
      mkBit3, Function.update]
    linear_combination -h2s3
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, w3, paritySign3,
      mkBit3, Function.update]
    linear_combination -h2s3
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, w3, paritySign3,
      mkBit3, Function.update]
    linear_combination h2s3
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, w3, paritySign3,
      mkBit3, Function.update]
    linear_combination -h2s3
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, w3, paritySign3,
      mkBit3, Function.update]
    linear_combination h2s3
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, w3, paritySign3,
      mkBit3, Function.update]
    linear_combination h2s3
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, w3, paritySign3,
      mkBit3, Function.update]
    linear_combination -h2s3

lemma hadamardAll3_paritySign3 {R : Type*} [CommRing R] {s : R} (hs : 2 * s ^ 2 = 1)
    (x : BitVec 3) :
    evalTHCircuit s hadamardAll3 (paritySign3 (R := R)) x = 4 * s * u3 x := by
  rw [bitVec3_eq_mkBit3 x]
  cases x 0 <;> cases x 1 <;> cases x 2
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, paritySign3,
      mkBit3, Function.update]; ring
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, paritySign3,
      mkBit3, Function.update]; ring
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, paritySign3,
      mkBit3, Function.update]; ring
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, paritySign3,
      mkBit3, Function.update]; ring
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, paritySign3,
      mkBit3, Function.update]; ring
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, paritySign3,
      mkBit3, Function.update]; ring
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, paritySign3,
      mkBit3, Function.update]; ring
  · dsimp [hadamardAll3, evalTHCircuit, evalTHGate, evalHadamard, u3, paritySign3,
      mkBit3, Function.update]
    linear_combination 4 * s * hs

lemma evalTHCircuit_linear {R : Type*} [CommRing R] {k : Nat} (s : R) (C : THCircuit k)
    (a b : R) (Φ Ψ : RealQState R k) :
    evalTHCircuit s C (fun y => a * Φ y + b * Ψ y) =
      fun y => a * evalTHCircuit s C Φ y + b * evalTHCircuit s C Ψ y := by
  induction C generalizing Φ Ψ with
  | nil => rfl
  | cons g C ih =>
    simp only [evalTHCircuit_cons]
    have hg : evalTHGate s g (fun y => a * Φ y + b * Ψ y) =
        fun y => a * evalTHGate s g Φ y + b * evalTHGate s g Ψ y :=
      funext (evalTHGate_linear s g a b Φ Ψ)
    rw [hg, ih]

lemma two_mul_hadamardAll3_w3 {R : Type*} [CommRing R] {s : R} (hs : 2 * s ^ 2 = 1)
    (x : BitVec 3) :
    2 * evalTHCircuit s hadamardAll3 (w3 (R := R)) x = 7 * s * u3 x + s * w3 x := by
  have hw : (w3 (R := R)) = fun y => (1 : R) * u3 y + (1 : R) * paritySign3 y := by
    funext y; simp [w3_eq_u3_add_paritySign3]
  have hlin := congr_fun (evalTHCircuit_linear s hadamardAll3 1 1 u3 paritySign3) x
  rw [← hw] at hlin
  rw [hlin]
  have hu := two_mul_hadamardAll3_u3 (R := R) hs x
  have hp := hadamardAll3_paritySign3 (R := R) hs x
  linear_combination hu + 2 * hp

/-- **Invariant-Plane Action on `u₃ = |111⟩` (after `shi2002`):**
`4 * W_Ah(|111⟩) = -3 |111⟩ - w₃` (`cos θ = -3/4`). -/
theorem four_mul_aharonov_u3 {R : Type*} [CommRing R] {s : R} (hs : 2 * s ^ 2 = 1)
    (x : BitVec 3) :
    4 * evalTHCircuit s aharonovCircuit3 (u3 (R := R)) x = -3 * u3 x - w3 x := by
  unfold aharonovCircuit3
  simp only [evalTHCircuit_append]
  have hccz1 : evalTHCircuit s cczCircuit3 (u3 (R := R)) =
      fun y => (-1 : R) * u3 y + (0 : R) * w3 y := by
    funext y; rw [evalCCZ3 hs]; unfold u3
    cases y 0 <;> cases y 1 <;> cases y 2 <;> simp
  rw [hccz1, evalTHCircuit_linear]
  have h2step : (fun y =>
      (-1 : R) * evalTHCircuit s hadamardAll3 u3 y + 0 * evalTHCircuit s hadamardAll3 w3 y) =
      evalTHCircuit s hadamardAll3 (fun y => (-1 : R) * u3 y + 0 * w3 y) :=
    (evalTHCircuit_linear s hadamardAll3 (-1) 0 u3 w3).symm
  -- multiply intermediate state by 2 using linearity
  have hscale : ∀ (C : THCircuit 3) (Φ : RealQState R 3) (c : R),
      c * evalTHCircuit s C Φ x = evalTHCircuit s C (fun y => c * Φ y) x := by
    intro C Φ c
    have hl := congr_fun (evalTHCircuit_linear s C c 0 Φ u3) x
    simp only [zero_mul, add_zero] at hl
    exact hl.symm
  clear h2step
  have hstep4 : 4 * evalTHCircuit s hadamardAll3
      (evalTHCircuit s cczCircuit3
        (fun y => -1 * evalTHCircuit s hadamardAll3 u3 y +
          0 * evalTHCircuit s hadamardAll3 w3 y)) x =
    2 * evalTHCircuit s hadamardAll3
      (fun z => 2 * evalTHCircuit s cczCircuit3
        (fun y => -1 * evalTHCircuit s hadamardAll3 u3 y +
          0 * evalTHCircuit s hadamardAll3 w3 y) z) x := by
    rw [← hscale hadamardAll3 _ 2]
    ring
  rw [hstep4]
  have hmid : (fun z => 2 * evalTHCircuit s cczCircuit3
      (fun y => -1 * evalTHCircuit s hadamardAll3 u3 y +
        0 * evalTHCircuit s hadamardAll3 w3 y) z) =
      fun z => (-s) * u3 z + (-s) * w3 z := by
    funext z
    rw [evalCCZ3 hs]
    have hu := two_mul_hadamardAll3_u3 (R := R) hs z
    cases hz : (z 0 && z 1 && z 2)
    · have hu0 : u3 (R := R) z = 0 := by simp [u3, hz]
      simp only [Bool.false_eq_true, ↓reduceIte]
      linear_combination -hu + 2 * s * hu0
    · have hw0 : w3 (R := R) z = 0 := by simp [w3, hz]
      simp only [↓reduceIte]
      linear_combination hu + 2 * s * hw0
  rw [hmid, evalTHCircuit_linear]
  dsimp
  have hu2 := two_mul_hadamardAll3_u3 (R := R) hs x
  have hw2 := two_mul_hadamardAll3_w3 (R := R) hs x
  calc
    2 * (-s * evalTHCircuit s hadamardAll3 u3 x + -s * evalTHCircuit s hadamardAll3 w3 x)
      = -s * (2 * evalTHCircuit s hadamardAll3 u3 x) -
          s * (2 * evalTHCircuit s hadamardAll3 w3 x) := by ring
    _ = -s * (s * (w3 x - u3 x)) - s * (7 * s * u3 x + s * w3 x) := by rw [hu2, hw2]
    _ = (2 * s ^ 2) * (-3 * u3 x - w3 x) := by ring
    _ = -3 * u3 x - w3 x := by rw [hs, one_mul]

/-- **Invariant-Plane Action on `w₃` (after `shi2002`):**
`4 * W_Ah(w₃) = 7 |111⟩ - 3 w₃` (`3² + (√7)² = 16 = 4²`). -/
theorem four_mul_aharonov_w3 {R : Type*} [CommRing R] {s : R} (hs : 2 * s ^ 2 = 1)
    (x : BitVec 3) :
    4 * evalTHCircuit s aharonovCircuit3 (w3 (R := R)) x = 7 * u3 x - 3 * w3 x := by
  unfold aharonovCircuit3
  simp only [evalTHCircuit_append]
  have hccz1 : evalTHCircuit s cczCircuit3 (w3 (R := R)) = w3 := by
    funext y; rw [evalCCZ3 hs]; unfold w3
    cases y 0 <;> cases y 1 <;> cases y 2 <;> simp
  rw [hccz1]
  have hscale : ∀ (C : THCircuit 3) (Φ : RealQState R 3) (c : R),
      c * evalTHCircuit s C Φ x = evalTHCircuit s C (fun y => c * Φ y) x := by
    intro C Φ c
    have hl := congr_fun (evalTHCircuit_linear s C c 0 Φ u3) x
    simp only [zero_mul, add_zero] at hl
    exact hl.symm
  have hstep4 : 4 * evalTHCircuit s hadamardAll3
      (evalTHCircuit s cczCircuit3 (evalTHCircuit s hadamardAll3 w3)) x =
    2 * evalTHCircuit s hadamardAll3
      (fun z => 2 * evalTHCircuit s cczCircuit3 (evalTHCircuit s hadamardAll3 w3) z) x := by
    rw [← hscale hadamardAll3 _ 2]
    ring
  rw [hstep4]
  have hmid : (fun z => 2 * evalTHCircuit s cczCircuit3 (evalTHCircuit s hadamardAll3 w3) z) =
      fun z => (-7 * s) * u3 z + s * w3 z := by
    funext z
    rw [evalCCZ3 hs]
    have hw := two_mul_hadamardAll3_w3 (R := R) hs z
    cases hz : (z 0 && z 1 && z 2)
    · have hu0 : u3 (R := R) z = 0 := by simp [u3, hz]
      simp only [Bool.false_eq_true, ↓reduceIte]
      linear_combination hw + 14 * s * hu0
    · have hw0 : w3 (R := R) z = 0 := by simp [w3, hz]
      simp only [↓reduceIte]
      linear_combination -hw - 2 * s * hw0
  rw [hmid, evalTHCircuit_linear]
  dsimp
  have hu2 := two_mul_hadamardAll3_u3 (R := R) hs x
  have hw2 := two_mul_hadamardAll3_w3 (R := R) hs x
  calc
    2 * (-7 * s * evalTHCircuit s hadamardAll3 u3 x + s * evalTHCircuit s hadamardAll3 w3 x)
      = -7 * s * (2 * evalTHCircuit s hadamardAll3 u3 x) +
          s * (2 * evalTHCircuit s hadamardAll3 w3 x) := by ring
    _ = -7 * s * (s * (w3 x - u3 x)) + s * (7 * s * u3 x + s * w3 x) := by rw [hu2, hw2]
    _ = (2 * s ^ 2) * (7 * u3 x - 3 * w3 x) := by ring
    _ = 7 * u3 x - 3 * w3 x := by rw [hs, one_mul]

/-- `n`-fold iteration of a `k`-qubit `THCircuit k`. -/
def iterTHCircuit {R : Type*} [CommRing R] {k : Nat} (s : R) :
    Nat → THCircuit k → RealQState R k → RealQState R k
  | 0, _, Φ => Φ
  | n + 1, C, Φ => evalTHCircuit s C (iterTHCircuit s n C Φ)

/-- Integer Chebyshev-type coefficients `(p_k, q_k)` for `2^{k+2} W_Ah^{k+1} |111⟩ = p_k u₃ + q_k w₃`. -/
def ahPQ : Nat → Int × Int
  | 0 => (-3, -1)
  | 1 => (1, 3)
  | k + 2 =>
    let p1 := (ahPQ (k + 1)).1
    let q1 := (ahPQ (k + 1)).2
    let p0 := (ahPQ k).1
    let q0 := (ahPQ k).2
    (-3 * p1 - 4 * p0, -3 * q1 - 4 * q0)

lemma ahPQ_step (k : Nat) :
    2 * (ahPQ (k + 1)).1 = -3 * (ahPQ k).1 + 7 * (ahPQ k).2 ∧
    2 * (ahPQ (k + 1)).2 = -(ahPQ k).1 - 3 * (ahPQ k).2 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rcases ih with ⟨ih1, ih2⟩
    dsimp [ahPQ] at ih1 ih2 ⊢
    omega

lemma ahPQ_snd_odd (k : Nat) : (ahPQ k).2 % 2 ≠ 0 := by
  have hpair : (ahPQ k).2 % 2 ≠ 0 ∧ (ahPQ (k + 1)).2 % 2 ≠ 0 := by
    induction k with
    | zero => decide
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      dsimp [ahPQ]
      have h1 := ih.2
      omega
  exact hpair.1

lemma ahPQ_snd_ne_zero (k : Nat) : (ahPQ k).2 ≠ 0 := by
  intro h0
  have := ahPQ_snd_odd k
  rw [h0] at this
  exact this rfl

lemma pow_two_mul_iter_aharonov_u3 {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {s : R} (hs : 2 * s ^ 2 = 1) (k : Nat) :
    ∀ x : BitVec 3,
      (2 : R) ^ (k + 2) * iterTHCircuit s (k + 1) aharonovCircuit3 u3 x =
        ((ahPQ k).1 : R) * u3 x + ((ahPQ k).2 : R) * w3 x := by
  induction k with
  | zero =>
    intro x
    dsimp [iterTHCircuit, ahPQ]
    push_cast
    have h4 := four_mul_aharonov_u3 (R := R) hs x
    linarith
  | succ k ih =>
    intro x
    have hprev : iterTHCircuit s (k + 1 + 1) aharonovCircuit3 u3 x =
        evalTHCircuit s aharonovCircuit3 (iterTHCircuit s (k + 1) aharonovCircuit3 u3) x := rfl
    rw [hprev]
    have hscale : (2 : R) ^ (k + 2) *
        evalTHCircuit s aharonovCircuit3 (iterTHCircuit s (k + 1) aharonovCircuit3 u3) x =
        evalTHCircuit s aharonovCircuit3
          (fun y => (2 : R) ^ (k + 2) * iterTHCircuit s (k + 1) aharonovCircuit3 u3 y) x := by
      have hl := congr_fun (evalTHCircuit_linear s aharonovCircuit3 ((2 : R) ^ (k + 2)) 0
        (iterTHCircuit s (k + 1) aharonovCircuit3 u3) u3) x
      simp only [zero_mul, add_zero] at hl
      exact hl.symm
    have hfun : (fun y => (2 : R) ^ (k + 2) * iterTHCircuit s (k + 1) aharonovCircuit3 u3 y) =
        fun y => ((ahPQ k).1 : R) * u3 y + ((ahPQ k).2 : R) * w3 y :=
      funext ih
    have h4 : 4 * ((2 : R) ^ (k + 2) *
        evalTHCircuit s aharonovCircuit3 (iterTHCircuit s (k + 1) aharonovCircuit3 u3) x) =
        ((ahPQ k).1 : R) * (-3 * u3 x - w3 x) + ((ahPQ k).2 : R) * (7 * u3 x - 3 * w3 x) := by
      rw [hscale, hfun, evalTHCircuit_linear]
      dsimp
      have hu := four_mul_aharonov_u3 (R := R) hs x
      have hw := four_mul_aharonov_w3 (R := R) hs x
      linear_combination ((ahPQ k).1 : R) * hu + ((ahPQ k).2 : R) * hw
    obtain ⟨hp_step, hq_step⟩ := ahPQ_step k
    have hpR : (2 : R) * ((ahPQ (k + 1)).1 : R) =
        -3 * ((ahPQ k).1 : R) + 7 * ((ahPQ k).2 : R) := by exact_mod_cast hp_step
    have hqR : (2 : R) * ((ahPQ (k + 1)).2 : R) =
        -((ahPQ k).1 : R) - 3 * ((ahPQ k).2 : R) := by exact_mod_cast hq_step
    have hpow : (2 : R) * ((2 : R) ^ (k + 3) *
        evalTHCircuit s aharonovCircuit3 (iterTHCircuit s (k + 1) aharonovCircuit3 u3) x) =
        4 * ((2 : R) ^ (k + 2) *
          evalTHCircuit s aharonovCircuit3 (iterTHCircuit s (k + 1) aharonovCircuit3 u3) x) := by
      ring
    have h2 : (2 : R) * ((2 : R) ^ (k + 3) *
        evalTHCircuit s aharonovCircuit3 (iterTHCircuit s (k + 1) aharonovCircuit3 u3) x) =
        (2 : R) * (((ahPQ (k + 1)).1 : R) * u3 x + ((ahPQ (k + 1)).2 : R) * w3 x) := by
      linear_combination hpow + h4 - u3 x * hpR - w3 x * hqR
    linarith

/-- **Infinite-Order Irrational Rotation Theorem (after `shi2002`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `2 * s ^ 2 = 1`, the 12-gate
3-qubit Toffoli + Hadamard operator `aharonovCircuit3` has strictly infinite order on `|111⟩`:
`W_Ah^n |111⟩ ≠ |111⟩` for every `n ≥ 1`. -/
theorem aharonov_toffoli_hadamard_infinite_order {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {s : R} (hs : 2 * s ^ 2 = 1) (n : Nat) (hn : 1 ≤ n) :
    iterTHCircuit s n aharonovCircuit3 (u3 (R := R)) ≠ u3 := by
  obtain ⟨k, rfl⟩ : ∃ k : Nat, n = k + 1 := ⟨n - 1, by omega⟩
  intro heq
  have hval := pow_two_mul_iter_aharonov_u3 hs k (fun _ => false)
  rw [heq] at hval
  have hu0 : u3 (R := R) (fun _ => false) = 0 := rfl
  have hw0 : w3 (R := R) (fun _ => false) = 1 := by simp [w3, paritySign3]
  simp only [hu0, hw0, mul_zero, zero_add, mul_one] at hval
  have hq0 : ((ahPQ k).2 : R) = 0 := hval.symm
  exact ahPQ_snd_ne_zero k (Int.cast_eq_zero.mp hq0)

end AharonovInfiniteOrder

/-! ## §4. Total Variation, Square-Root-Free `L²` Hybrid Compilation, & Universality -/

section ComputationalUniversality

/-- Total-variation distance `(1/2) ∑_{x ∈ {0,1}^m} |P(x) - Q(x)|` using `s² = 1/2`. -/
def totalVariation {R : Type*} [CommRing R] [LinearOrder R] {m : Nat} (s : R)
    (P Q : BitVec m → R) : R :=
  s ^ 2 * ∑ x : BitVec m, |P x - Q x|

/-- Square-root-free `L²` proximity `‖Φ - Ψ‖₂ ≤ η` (`0 ≤ η ∧ ∑_z (Φ z - Ψ z)² ≤ η²`). -/
def L2Within {R : Type*} [CommRing R] [LinearOrder R] {k : Nat}
    (Φ Ψ : RealQState R k) (η : R) : Prop :=
  0 ≤ η ∧ normSq (fun z => Φ z - Ψ z) ≤ η ^ 2

lemma s_sq_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s : R} (hs : 2 * s ^ 2 = 1) : 0 < s ^ 2 := by
  have hnn : 0 ≤ s ^ 2 := sq_nonneg s
  rcases lt_or_eq_of_le hnn with hlt | heq
  · exact hlt
  · exfalso
    rw [← heq, mul_zero] at hs
    exact zero_ne_one hs

lemma le_of_sq_le_sq_nonneg {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x y : R} (hy : 0 ≤ y) (h : x ^ 2 ≤ y ^ 2) : x ≤ y := by
  rcases le_or_gt x y with hle | hgt
  · exact hle
  · exfalso
    have hsub : 0 < x - y := sub_pos.mpr hgt
    have hadd : 0 < x + y := by linarith
    have hprod : 0 < (x - y) * (x + y) := mul_pos hsub hadd
    have hid : (x - y) * (x + y) = x ^ 2 - y ^ 2 := by ring
    linarith

/-- **Polynomial Lagrange–Cauchy–Schwarz Inequality (`(∑ a_x b_x)² ≤ (∑ a_x²)(∑ b_x²)`):**
Proved over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` via
`∑_{x,y} (a_x b_y - a_y b_x)² = 2 ((∑ a_x²)(∑ b_x²) - (∑ a_x b_x)²) ≥ 0`. -/
theorem cauchy_schwarz_sq {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {α : Type*} [Fintype α] (a b : α → R) :
    (∑ x : α, a x * b x) ^ 2 ≤ (∑ x : α, (a x) ^ 2) * (∑ x : α, (b x) ^ 2) := by
  have hlagrange :
      ∑ x : α, ∑ y : α, (a x * b y - a y * b x) ^ 2 =
        2 * ((∑ x : α, (a x) ^ 2) * (∑ x : α, (b x) ^ 2) - (∑ x : α, a x * b x) ^ 2) := by
    have hexp : ∀ x y : α,
        (a x * b y - a y * b x) ^ 2 =
          (a x) ^ 2 * (b y) ^ 2 + (b x) ^ 2 * (a y) ^ 2 - 2 * ((a x * b x) * (a y * b y)) := by
      intro x y; ring
    simp_rw [hexp, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
      ← Finset.sum_mul]
    ring
  have hnonneg : 0 ≤ ∑ x : α, ∑ y : α, (a x * b y - a y * b x) ^ 2 :=
    Finset.sum_nonneg fun x _ => Finset.sum_nonneg fun y _ => sq_nonneg _
  linarith

/-- **Square-Root-Free Minkowski `L²` Triangle Inequality:**
`L2Within Φ₁ Φ₂ η₁ → L2Within Φ₂ Φ₃ η₂ → L2Within Φ₁ Φ₃ (η₁ + η₂)`. -/
theorem L2Within_triangle {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {k : Nat} {Φ₁ Φ₂ Φ₃ : RealQState R k} {η₁ η₂ : R}
    (h12 : L2Within Φ₁ Φ₂ η₁) (h23 : L2Within Φ₂ Φ₃ η₂) :
    L2Within Φ₁ Φ₃ (η₁ + η₂) := by
  rcases h12 with ⟨hη1, hsq1⟩
  rcases h23 with ⟨hη2, hsq2⟩
  refine ⟨by linarith, ?_⟩
  set a : BitVec k → R := fun z => Φ₁ z - Φ₂ z
  set b : BitVec k → R := fun z => Φ₂ z - Φ₃ z
  have hdecomp : normSq (fun z => Φ₁ z - Φ₃ z) =
      normSq a + 2 * (∑ z : BitVec k, a z * b z) + normSq b := by
    unfold normSq
    have hpt : ∀ z : BitVec k,
        (Φ₁ z - Φ₃ z) ^ 2 = (a z) ^ 2 + 2 * (a z * b z) + (b z) ^ 2 := fun z => by
      dsimp [a, b]; ring
    simp_rw [hpt, Finset.sum_add_distrib, ← Finset.mul_sum]
  have hcs : (∑ z : BitVec k, a z * b z) ^ 2 ≤ (η₁ * η₂) ^ 2 := by
    have h1 : (∑ z : BitVec k, a z * b z) ^ 2 ≤ normSq a * normSq b :=
      cauchy_schwarz_sq a b
    have h2 : normSq a * normSq b ≤ η₁ ^ 2 * η₂ ^ 2 :=
      mul_le_mul hsq1 hsq2 (Finset.sum_nonneg fun _ _ => sq_nonneg _) (sq_nonneg η₁)
    calc (∑ z : BitVec k, a z * b z) ^ 2 ≤ η₁ ^ 2 * η₂ ^ 2 := le_trans h1 h2
      _ = (η₁ * η₂) ^ 2 := by ring
  have hinner : ∑ z : BitVec k, a z * b z ≤ η₁ * η₂ :=
    le_of_sq_le_sq_nonneg (mul_nonneg hη1 hη2) hcs
  calc
    normSq (fun z => Φ₁ z - Φ₃ z) = normSq a + 2 * (∑ z : BitVec k, a z * b z) + normSq b :=
      hdecomp
    _ ≤ η₁ ^ 2 + 2 * (η₁ * η₂) + η₂ ^ 2 := by linarith
    _ = (η₁ + η₂) ^ 2 := by ring

/-- **`L²`-to-Marginal-Born Total-Variation Bound (`TV(P_Φ, P_Ψ) ≤ ‖Φ - Ψ‖₂`):**
For normalized `(m + 1)`-qubit real states `normSq Φ = 1` and `normSq Ψ = 1`, `L2Within Φ Ψ η`
implies `totalVariation s (marginalBorn Φ) (marginalBorn Ψ) ≤ η`. -/
theorem totalVariation_marginalBorn_le_of_L2Within
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {m : Nat} {s : R}
    (hs : 2 * s ^ 2 = 1) {Φ Ψ : RealQState R (m + 1)} {η : R}
    (hΦ : normSq Φ = 1) (hΨ : normSq Ψ = 1) (hL2 : L2Within Φ Ψ η) :
    totalVariation s (marginalBorn Φ) (marginalBorn Ψ) ≤ η := by
  have htv_le_full :
      ∑ x : BitVec m, |marginalBorn Φ x - marginalBorn Ψ x| ≤
        ∑ z : BitVec (m + 1), |Φ z - Ψ z| * |Φ z + Ψ z| := by
    rw [sum_bitVec_succ]
    refine Finset.sum_le_sum fun x _ => ?_
    unfold marginalBorn
    have hdiff : ((Φ (snocBits x false)) ^ 2 + (Φ (snocBits x true)) ^ 2) -
        ((Ψ (snocBits x false)) ^ 2 + (Ψ (snocBits x true)) ^ 2) =
        ((Φ (snocBits x false)) ^ 2 - (Ψ (snocBits x false)) ^ 2) +
          ((Φ (snocBits x true)) ^ 2 - (Ψ (snocBits x true)) ^ 2) := by ring
    rw [hdiff]
    have htri := abs_add_le
      ((Φ (snocBits x false)) ^ 2 - (Ψ (snocBits x false)) ^ 2)
      ((Φ (snocBits x true)) ^ 2 - (Ψ (snocBits x true)) ^ 2)
    have hfacF : |(Φ (snocBits x false)) ^ 2 - (Ψ (snocBits x false)) ^ 2| =
        |Φ (snocBits x false) - Ψ (snocBits x false)| *
          |Φ (snocBits x false) + Ψ (snocBits x false)| := by
      rw [← abs_mul]; congr 1; ring
    have hfacT : |(Φ (snocBits x true)) ^ 2 - (Ψ (snocBits x true)) ^ 2| =
        |Φ (snocBits x true) - Ψ (snocBits x true)| *
          |Φ (snocBits x true) + Ψ (snocBits x true)| := by
      rw [← abs_mul]; congr 1; ring
    linarith
  have htv_nonneg : 0 ≤ ∑ x : BitVec m, |marginalBorn Φ x - marginalBorn Ψ x| :=
    Finset.sum_nonneg fun _ _ => abs_nonneg _
  have hcs_abs :
      (∑ z : BitVec (m + 1), |Φ z - Ψ z| * |Φ z + Ψ z|) ^ 2 ≤
        normSq (fun z => Φ z - Ψ z) * (∑ z : BitVec (m + 1), (Φ z + Ψ z) ^ 2) := by
    have h1 := cauchy_schwarz_sq (fun z => |Φ z - Ψ z|) (fun z => |Φ z + Ψ z|)
    simpa only [sq_abs, normSq] using h1
  have hsum_plus : ∑ z : BitVec (m + 1), (Φ z + Ψ z) ^ 2 ≤ 4 := by
    have hpt : ∀ z : BitVec (m + 1), (Φ z + Ψ z) ^ 2 ≤ 2 * (Φ z) ^ 2 + 2 * (Ψ z) ^ 2 := by
      intro z
      have hsq : 0 ≤ (Φ z - Ψ z) ^ 2 := sq_nonneg _
      linarith [show 2 * (Φ z) ^ 2 + 2 * (Ψ z) ^ 2 - (Φ z + Ψ z) ^ 2 = (Φ z - Ψ z) ^ 2 by ring]
    have hle := Finset.sum_le_sum fun z (_ : z ∈ Finset.univ) => hpt z
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum] at hle
    change ∑ z : BitVec (m + 1), (Φ z + Ψ z) ^ 2 ≤ 2 * normSq Φ + 2 * normSq Ψ at hle
    linarith
  have hdiff_nonneg : 0 ≤ normSq (fun z => Φ z - Ψ z) :=
    Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hsq_tv :
      (totalVariation s (marginalBorn Φ) (marginalBorn Ψ)) ^ 2 ≤ η ^ 2 := by
    unfold totalVariation
    have hmul1 : (∑ x : BitVec m, |marginalBorn Φ x - marginalBorn Ψ x|) ^ 2 ≤
        (∑ z : BitVec (m + 1), |Φ z - Ψ z| * |Φ z + Ψ z|) ^ 2 := by
      simpa only [sq] using mul_le_mul htv_le_full htv_le_full htv_nonneg
        (le_trans htv_nonneg htv_le_full)
    have hmul2 : normSq (fun z => Φ z - Ψ z) * (∑ z : BitVec (m + 1), (Φ z + Ψ z) ^ 2) ≤
        η ^ 2 * 4 := by
      calc
        normSq (fun z => Φ z - Ψ z) * (∑ z : BitVec (m + 1), (Φ z + Ψ z) ^ 2)
          ≤ normSq (fun z => Φ z - Ψ z) * 4 :=
            mul_le_mul_of_nonneg_left hsum_plus hdiff_nonneg
        _ ≤ η ^ 2 * 4 := by linarith [hL2.2]
    have hcomb : (∑ x : BitVec m, |marginalBorn Φ x - marginalBorn Ψ x|) ^ 2 ≤ η ^ 2 * 4 :=
      le_trans hmul1 (le_trans hcs_abs hmul2)
    have hs4 : (s ^ 2) ^ 2 * 4 = 1 := by
      calc (s ^ 2) ^ 2 * 4 = (2 * s ^ 2) ^ 2 := by ring
        _ = 1 := by rw [hs, one_pow]
    calc
      (s ^ 2 * ∑ x : BitVec m, |marginalBorn Φ x - marginalBorn Ψ x|) ^ 2
        = (s ^ 2) ^ 2 * (∑ x : BitVec m, |marginalBorn Φ x - marginalBorn Ψ x|) ^ 2 := by ring
      _ ≤ (s ^ 2) ^ 2 * (η ^ 2 * 4) :=
          mul_le_mul_of_nonneg_left hcomb (sq_nonneg (s ^ 2))
      _ = ((s ^ 2) ^ 2 * 4) * η ^ 2 := by ring
      _ = η ^ 2 := by rw [hs4, one_mul]
  exact le_of_sq_le_sq_nonneg hL2.1 hsq_tv

lemma nat_le_two_pow (n : Nat) : n ≤ 2 ^ n := by
  induction n with
  | zero => decide
  | succ n ih =>
    have hpos : 1 ≤ 2 ^ n := Nat.one_le_pow n 2 (by decide)
    calc n + 1 ≤ 2 ^ n + 2 ^ n := by omega
      _ = 2 ^ (n + 1) := by ring

lemma dyadic_budget_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s ε : R} (hs : 2 * s ^ 2 = 1) (hε : 0 < ε) (T : Nat) :
    0 < (s ^ 2) ^ T * ε :=
  mul_pos (pow_pos (s_sq_pos hs) T) hε

lemma dyadic_budget_mul_le {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s ε : R} (hs : 2 * s ^ 2 = 1) (hε : 0 < ε) (T : Nat) :
    (T : R) * ((s ^ 2) ^ T * ε) ≤ ε := by
  have h2pos : 0 < (2 : R) := by linarith [zero_lt_one (α := R)]
  have h2T_pos : 0 < (2 : R) ^ T := pow_pos h2pos T
  have hprod1 : (2 : R) ^ T * (s ^ 2) ^ T = 1 := by
    rw [← mul_pow, hs, one_pow]
  have hT_le : (T : R) ≤ (2 : R) ^ T := by
    have hnat : (T : R) ≤ ((2 ^ T : Nat) : R) := Nat.cast_le.mpr (nat_le_two_pow T)
    simpa only [Nat.cast_pow, Nat.cast_ofNat] using hnat
  have hscaled : (2 : R) ^ T * ((T : R) * ((s ^ 2) ^ T * ε)) ≤ (2 : R) ^ T * ε := by
    calc
      (2 : R) ^ T * ((T : R) * ((s ^ 2) ^ T * ε))
        = (T : R) * ((2 : R) ^ T * (s ^ 2) ^ T) * ε := by ring
      _ = (T : R) * ε := by rw [hprod1, mul_one]
      _ ≤ (2 : R) ^ T * ε := mul_le_mul_of_nonneg_right hT_le (le_of_lt hε)
  exact le_of_mul_le_mul_left hscaled h2T_pos

/-- A finite `m`-qubit gate set `Γ` equipped with norm-preserving unitary gate kernels and a
per-gate Solovay–Kitaev `(m + 1)`-qubit Toffoli + Hadamard compiler of polylogarithmic overhead
`≤ c_SK * logInv ^ d`. -/
structure THUniversalGateCompiler (R : Type*) [CommRing R] [LinearOrder R]
    (s : R) (m : Nat) (Γ : Type*) where
  /-- Exact `m`-qubit complex unitary kernel of each elementary gate `g : Γ`. -/
  gateKernel : Γ → ComplexGate R m
  /-- Each exact gate `g : Γ` preserves `(m + 1)`-qubit real `normSq` on arbitrary real states. -/
  gate_normSq : ∀ (g : Γ) (Φ : RealQState R (m + 1)),
    normSq (applyRealOp (encodeRealGate (gateKernel g)) Φ) = normSq Φ
  /-- Solovay–Kitaev polynomial degree `d` (`O(log^d(1/δ))`). -/
  d : Nat
  /-- Solovay–Kitaev constant prefactor `c_SK`. -/
  c_SK : Nat
  /-- Per-gate compiler producing a concrete `(m + 1)`-qubit Toffoli + Hadamard circuit. -/
  compileGate : Γ → R → Nat → THCircuit (m + 1)
  /-- Polylogarithmic per-gate circuit size bound `|C_g| ≤ c_SK * logInv ^ d`. -/
  compileGate_length : ∀ (g : Γ) (δ : R) (logInv : Nat),
    (compileGate g δ logInv).length ≤ c_SK * logInv ^ d
  /-- Per-gate `L²` operator-norm approximation accuracy `‖V_g Φ - U_g Φ‖₂ ≤ δ` on unit states
  when `logInv` bounds `log₂(1/δ)`, that is `1 ≤ 2 ^ logInv * δ`. Without that premise the length
  bound would not depend on `δ`, and over `ℝ` only gates realised exactly would have a compiler. -/
  compileGate_approx : ∀ (g : Γ) (δ : R) (logInv : Nat),
    0 < δ → 1 ≤ 2 ^ logInv * δ → ∀ Φ : RealQState R (m + 1), normSq Φ = 1 →
      L2Within (evalTHCircuit s (compileGate g δ logInv) Φ)
        (applyRealOp (encodeRealGate (gateKernel g)) Φ) δ

/-- Gate-by-gate compilation of an `m`-qubit circuit `C : List Γ` into an `(m + 1)`-qubit
Toffoli + Hadamard circuit at uniform per-gate precision `(δ, logInv)`. -/
def compileCircuitUniform {R : Type*} [CommRing R] [LinearOrder R] {s : R} {m : Nat} {Γ : Type*}
    (comp : THUniversalGateCompiler R s m Γ) (δ : R) (logInv : Nat) :
    List Γ → THCircuit (m + 1)
  | [] => []
  | g :: rest => comp.compileGate g δ logInv ++ compileCircuitUniform comp δ logInv rest

lemma compileCircuitUniform_length_le {R : Type*} [CommRing R] [LinearOrder R] {s : R} {m : Nat}
    {Γ : Type*} (comp : THUniversalGateCompiler R s m Γ) (δ : R) (logInv : Nat) (C : List Γ) :
    (compileCircuitUniform comp δ logInv C).length ≤ C.length * (comp.c_SK * logInv ^ comp.d) := by
  induction C with
  | nil => simp [compileCircuitUniform]
  | cons g rest ih =>
    simp only [compileCircuitUniform, List.length_append, List.length_cons]
    have hg := comp.compileGate_length g δ logInv
    calc
      (comp.compileGate g δ logInv).length + (compileCircuitUniform comp δ logInv rest).length
        ≤ comp.c_SK * logInv ^ comp.d + rest.length * (comp.c_SK * logInv ^ comp.d) :=
          Nat.add_le_add hg ih
      _ = (rest.length + 1) * (comp.c_SK * logInv ^ comp.d) := by ring

lemma compileCircuitUniform_append_singleton {R : Type*} [CommRing R] [LinearOrder R] {s : R}
    {m : Nat} {Γ : Type*} (comp : THUniversalGateCompiler R s m Γ) (δ : R) (logInv : Nat)
    (C : List Γ) (g : Γ) :
    compileCircuitUniform comp δ logInv (C ++ [g]) =
      compileCircuitUniform comp δ logInv C ++ comp.compileGate g δ logInv := by
  induction C with
  | nil => simp [compileCircuitUniform]
  | cons h rest ih => simp [compileCircuitUniform, ih, List.append_assoc]

/-- Telescopic `T`-step hybrid `L²` error bound (`‖V_C Φ₀ - U_C Φ₀‖₂ ≤ T · δ`). -/
lemma compileCircuitUniform_L2Within {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {s : R} (hs : 2 * s ^ 2 = 1) {m : Nat} {Γ : Type*}
    (comp : THUniversalGateCompiler R s m Γ) {δ : R} (hδ : 0 < δ) (logInv : Nat)
    (hlog : 1 ≤ 2 ^ logInv * δ) :
    ∀ (C : List Γ) (Φ₀ : RealQState R (m + 1)),
      normSq Φ₀ = 1 →
      L2Within (evalTHCircuit s (compileCircuitUniform comp δ logInv C) Φ₀)
        (evalRealOpCircuit ((C.map comp.gateKernel).map encodeRealGate) Φ₀)
        ((C.length : R) * δ) := by
  intro C
  induction C using List.reverseRecOn with
  | nil =>
    intro Φ₀ _
    simp only [compileCircuitUniform, List.length_nil, Nat.cast_zero, zero_mul, List.map_nil,
      evalTHCircuit_nil, evalRealOpCircuit, List.foldl_nil]
    refine ⟨le_rfl, ?_⟩
    simp [normSq]
  | append_singleton C g ih =>
    intro Φ₀ hΦ₀
    rw [compileCircuitUniform_append_singleton, evalTHCircuit_append]
    simp only [List.map_append, List.map_cons, List.map_nil, evalRealOpCircuit, List.foldl_append,
      List.foldl_cons, List.foldl_nil, List.length_append, List.length_singleton, Nat.cast_add,
      Nat.cast_one]
    set VC := evalTHCircuit s (compileCircuitUniform comp δ logInv C) Φ₀
    set UC := (List.map encodeRealGate (List.map comp.gateKernel C)).foldl
      (fun ψ M => applyRealOp M ψ) Φ₀
    have hVC_norm : normSq VC = 1 := by
      rw [evalTHCircuit_normSq_preserved hs, hΦ₀]
    have hstep1 : L2Within (evalTHCircuit s (comp.compileGate g δ logInv) VC)
        (applyRealOp (encodeRealGate (comp.gateKernel g)) VC) δ :=
      comp.compileGate_approx g δ logInv hδ hlog VC hVC_norm
    have hih : L2Within VC UC ((C.length : R) * δ) := ih Φ₀ hΦ₀
    have hstep2 : L2Within (applyRealOp (encodeRealGate (comp.gateKernel g)) VC)
        (applyRealOp (encodeRealGate (comp.gateKernel g)) UC) ((C.length : R) * δ) := by
      refine ⟨hih.1, ?_⟩
      have hsub := applyRealOp_sub (encodeRealGate (comp.gateKernel g)) VC UC
      rw [← hsub, comp.gate_normSq g]
      exact hih.2
    have htri := L2Within_triangle hstep1 hstep2
    refine ⟨by linarith [htri.1], ?_⟩
    have hrad : (δ + (C.length : R) * δ) ^ 2 = (((C.length : R) + 1) * δ) ^ 2 := by ring
    rw [← hrad]
    exact htri.2

/-- **Universality, given a compiler (Hadamard case of Shi 2002 Thm. 1.1, Aharonov 2003 Thm. 2):** for every `m`-qubit quantum circuit `C : List Γ` of size `T = C.length` over a
universal gate set `Γ`, every normalized initial `m`-qubit state `ψ₀`, and every tolerance `ε > 0`
(with `1 ≤ 2 ^ logInvEps * ε`), there exists a concrete Toffoli + Hadamard circuit
`C_TH : THCircuit (m + 1)` on `m + 1` qubits of size
`C_TH.length ≤ T * c_SK * (T + logInvEps) ^ d` (polynomial in `T` and `log(1/ε)`) whose output Born
distribution on the first `m` qubits is within `ε` of `C` in total variation. This is the reduction to
a per-gate compiler `comp`, over any ordered commutative ring. The compiler is constructed over `ℝ`
in `QOU.Transcendental.InformationTheory.ToffoliHadamard`, whose theorem
`toffoli_hadamard_universality` has no such hypothesis. -/
theorem toffoli_hadamard_computational_universality
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s : R} (hs : 2 * s ^ 2 = 1) {m : Nat} {Γ : Type*}
    (comp : THUniversalGateCompiler R s m Γ)
    (C : List Γ) (ψ₀ : ComplexQState R m)
    (hψ₀ : ∑ x : BitVec m, complexBorn ψ₀ x = 1)
    {ε : R} (hε : 0 < ε) (logInvEps : Nat) (hlog : 1 ≤ 2 ^ logInvEps * ε) :
    ∃ C_TH : THCircuit (m + 1),
      C_TH.length ≤ C.length * (comp.c_SK * (C.length + logInvEps) ^ comp.d) ∧
      totalVariation s
        (marginalBorn (evalTHCircuit s C_TH (encodeReal ψ₀)))
        (complexBorn (evalComplexCircuit (C.map comp.gateKernel) ψ₀)) ≤ ε := by
  set T := C.length
  set δ : R := (s ^ 2) ^ T * ε
  have hδ_pos : 0 < δ := dyadic_budget_pos hs hε T
  set C_TH := compileCircuitUniform comp δ (T + logInvEps) C
  refine ⟨C_TH, compileCircuitUniform_length_le comp δ (T + logInvEps) C, ?_⟩
  have hΦ₀_norm : normSq (encodeReal ψ₀) = 1 := by
    rw [normSq_encodeReal_eq_sum_complexBorn, hψ₀]
  have hlogδ : 1 ≤ 2 ^ (T + logInvEps) * δ := by
    have h2T : (2 : R) ^ T * (s ^ 2) ^ T = 1 := by rw [← mul_pow, hs, one_pow]
    calc (1 : R) ≤ 2 ^ logInvEps * ε := hlog
      _ = ((2 : R) ^ T * (s ^ 2) ^ T) * (2 ^ logInvEps * ε) := by rw [h2T, one_mul]
      _ = 2 ^ (T + logInvEps) * δ := by rw [pow_add]; ring
  have hL2_T := compileCircuitUniform_L2Within hs comp hδ_pos (T + logInvEps) hlogδ C
    (encodeReal ψ₀) hΦ₀_norm
  have hbudget : (T : R) * δ ≤ ε := dyadic_budget_mul_le hs hε T
  have hL2_ε : L2Within (evalTHCircuit s C_TH (encodeReal ψ₀))
      (evalRealOpCircuit (((C.map comp.gateKernel).map encodeRealGate)) (encodeReal ψ₀)) ε := by
    refine ⟨le_of_lt hε, le_trans hL2_T.2 ?_⟩
    simpa only [sq] using mul_le_mul hbudget hbudget hL2_T.1 (le_of_lt hε)
  obtain ⟨_, hborn⟩ := encodeReal_simulates_circuit (C.map comp.gateKernel) ψ₀
  have hU_norm :
      normSq (evalRealOpCircuit ((C.map comp.gateKernel).map encodeRealGate) (encodeReal ψ₀)) = 1 := by
    have hpres : ∀ (L : List Γ) (Φ : RealQState R (m + 1)),
        normSq (evalRealOpCircuit ((L.map comp.gateKernel).map encodeRealGate) Φ) = normSq Φ := by
      intro L
      induction L with
      | nil => intro Φ; rfl
      | cons g rest ihr =>
        intro Φ
        change normSq (evalRealOpCircuit ((rest.map comp.gateKernel).map encodeRealGate)
          (applyRealOp (encodeRealGate (comp.gateKernel g)) Φ)) = normSq Φ
        rw [ihr (applyRealOp (encodeRealGate (comp.gateKernel g)) Φ), comp.gate_normSq g]
    rw [hpres C (encodeReal ψ₀), hΦ₀_norm]
  have hCTH_norm : normSq (evalTHCircuit s C_TH (encodeReal ψ₀)) = 1 := by
    rw [evalTHCircuit_normSq_preserved hs, hΦ₀_norm]
  rw [← hborn]
  exact totalVariation_marginalBorn_le_of_L2Within hs hCTH_norm hU_norm hL2_ε

end ComputationalUniversality

end QOU.InformationTheory.ToffoliHadamard
