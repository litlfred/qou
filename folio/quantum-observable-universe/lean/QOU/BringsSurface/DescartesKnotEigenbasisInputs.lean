import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity

/-!
# Knot eigenbasis for a Descartes universe: the inputs that are specific to it

Owner ruling 2026-12-11 ("Formalise now"), block `cor:descartes-knot-eigenbasis`. The corollary
applies the cited proposition `prop:knot-eigenbasis-complete` (Jimbo; Schur–Weyl duality for
`U_q(sl₂)`, semisimplicity of `H_n(q)`, Alexander's theorem) to a Descartes universe. What the
corollary itself has to check is formalised here, over any commutative ring where possible.

* `braiding_hecke`: the braiding `Ř` of `V ⊗ V` (`V` the fundamental representation of
  `U_q(sl₂)`, standard basis) satisfies the Hecke relation `(Ř − q)(Ř + q⁻¹) = 0`, so its
  eigenvalues are `q` and `−q⁻¹`.
* `braiding_inv`: `Ř` is invertible, with inverse `Ř − (q − q⁻¹)`.
* `braid_relation`: `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂` on `V ⊗ V ⊗ V`, so `B₃` acts through `H₃(q)`.
* `not_root_of_unity`: a positive `q ≠ 1` in an ordered commutative ring (the archimedean
  realisation takes `q` real) is not a root of unity.
* `qInt_pos`: for such `q`, with inverse `qi` (`q·qi = 1`), every quantum integer `[n]_q = Σ_{k<n} q^k q^{-(n-1-k)}`, `n ≥ 1`, is
  positive, so no `[n]_q!` vanishes, which is the semisimplicity criterion for `H_n(q)`
  (Wenzl; cited).

Cited, not formalised: semisimplicity of `H_n(q)` from the criterion, Schur–Weyl duality
`V^{⊗n} = ⊕ V_λ ⊗ S_λ`, detection of each summand by the Jones–Markov trace on closures, and
Alexander's theorem; together these are `prop:knot-eigenbasis-complete` [jimbo1986].
-/

namespace QOU.BringsSurface.DescartesKnotEigenbasis

open Matrix

variable {R : Type*} [CommRing R]

/-- The braiding on `V ⊗ V` in the basis `e₀⊗e₀, e₀⊗e₁, e₁⊗e₀, e₁⊗e₁` (Jimbo's `Ř`), with
`qi` the inverse of `q`. -/
def Rmat (q qi : R) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R := fun a b =>
  if a = b ∧ a.1 = a.2 then q
  else if a.1 ≠ a.2 ∧ b = (a.2, a.1) then 1
  else if a = (1, 0) ∧ b = (1, 0) then q - qi
  else 0

/-- **The Hecke relation** `(Ř − q)(Ř + q⁻¹) = 0`. -/
theorem braiding_hecke (q qi : R) (h : q * qi = 1) :
    (Rmat q qi - q • 1) * (Rmat q qi + qi • 1) = 0 := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [Rmat, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply] <;>
    linear_combination (-1 : R) * h

/-- **`Ř` is invertible**, with inverse `Ř − (q − q⁻¹)`. -/
theorem braiding_inv (q qi : R) (h : q * qi = 1) :
    Rmat q qi * (Rmat q qi - (q - qi) • 1) = 1 := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [Rmat, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply] <;>
    linear_combination h

/-- `Ř` on the first two factors of `V ⊗ V ⊗ V`. -/
def R1 (q qi : R) : Matrix (Fin 2 × Fin 2 × Fin 2) (Fin 2 × Fin 2 × Fin 2) R := fun a b =>
  Rmat q qi (a.1, a.2.1) (b.1, b.2.1) * if a.2.2 = b.2.2 then 1 else 0

/-- `Ř` on the last two factors of `V ⊗ V ⊗ V`. -/
def R2 (q qi : R) : Matrix (Fin 2 × Fin 2 × Fin 2) (Fin 2 × Fin 2 × Fin 2) R := fun a b =>
  (if a.1 = b.1 then 1 else 0) * Rmat q qi a.2 b.2

set_option maxHeartbeats 8000000 in
/-- **The braid relation** `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂`. -/
theorem braid_relation (q qi : R) (h : q * qi = 1) :
    R1 q qi * R2 q qi * R1 q qi = R2 q qi * R1 q qi * R2 q qi := by
  ext ⟨a, b, c⟩ ⟨d, e, f⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;> fin_cases e <;> fin_cases f <;>
    simp [R1, R2, Rmat, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two] <;>
    first | ring1 | linear_combination (qi - q) * h | linear_combination (q - qi) * h

/-- **A positive `q ≠ 1` is not a root of unity**, in any ordered commutative ring. -/
theorem not_root_of_unity {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) (h1 : q ≠ 1) {n : ℕ} (hn : n ≠ 0) : q ^ n ≠ 1 := by
  intro h
  exact h1 ((pow_eq_one_iff_of_nonneg hq.le hn).1 h)

/-- The quantum integer `[n]_q = Σ_{k<n} q^k qi^{n−1−k}`, written without division. -/
def qInt (q qi : R) (n : ℕ) : R := ∑ k ∈ Finset.range n, q ^ k * qi ^ (n - 1 - k)

/-- `(q − qi) [n]_q = q^n − qi^n`: the usual quotient formula, cleared of division. -/
theorem qInt_mul (q qi : R) (n : ℕ) :
    (q - qi) * qInt q qi n = q ^ n - qi ^ n := by
  induction n with
  | zero => simp [qInt]
  | succ n ih =>
    have e : qInt q qi (n + 1) = qi * qInt q qi n + q ^ n := by
      unfold qInt
      rw [Finset.sum_range_succ, Finset.mul_sum]
      congr 1
      · refine Finset.sum_congr rfl fun k hk => ?_
        have hk' : k < n := Finset.mem_range.1 hk
        rw [show n + 1 - 1 - k = (n - 1 - k) + 1 by omega, pow_succ]; ring
      · simp
    rw [e, mul_add, ← mul_assoc, mul_comm (q - qi) qi, mul_assoc, ih]
    ring

/-- In an ordered commutative ring, the inverse `qi` of a positive `q` is positive. -/
theorem inv_pos_of_mul_eq_one {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q qi : K} (hq : 0 < q) (h : q * qi = 1) : 0 < qi :=
  pos_of_mul_pos_right (h ▸ one_pos) hq.le

/-- **No quantum integer vanishes at a positive `q`**: `[n]_q > 0` for `n ≥ 1`, in any ordered
commutative ring, with `qi` the inverse of `q`. -/
theorem qInt_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q qi : K}
    (hq : 0 < q) (h : q * qi = 1) {n : ℕ} (hn : n ≠ 0) : 0 < qInt q qi n := by
  have hqi : 0 < qi := inv_pos_of_mul_eq_one hq h
  unfold qInt
  apply Finset.sum_pos
  · intro k _; positivity
  · exact ⟨0, Finset.mem_range.2 (Nat.pos_of_ne_zero hn)⟩

/-- **`cor:descartes-knot-eigenbasis`, the Descartes-specific inputs.** The braiding satisfies
the Hecke relation with eigenvalues `q`, `−q⁻¹`, is invertible, and satisfies the braid relation,
so `B_n` acts on `V^{⊗n}` through `H_n(q)`; at a positive unit `q ≠ 1` of an ordered commutative
ring (for example a real `q`, or any positive `q ≠ 1` in an ordered field, with `qi = q⁻¹`), `q`
is not a root of unity and every quantum integer is positive. -/
theorem descartes_knot_eigenbasis_inputs {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q qi : K} (h : q * qi = 1) (hq : 0 < q) (h1 : q ≠ 1) :
    (Rmat q qi - q • 1) * (Rmat q qi + qi • 1) = 0 ∧
    Rmat q qi * (Rmat q qi - (q - qi) • 1) = 1 ∧
    R1 q qi * R2 q qi * R1 q qi = R2 q qi * R1 q qi * R2 q qi ∧
    (∀ n : ℕ, n ≠ 0 → q ^ n ≠ 1) ∧
    (∀ n : ℕ, n ≠ 0 → 0 < qInt q qi n) :=
  ⟨braiding_hecke q qi h, braiding_inv q qi h, braid_relation q qi h,
    fun _ hn => not_root_of_unity hq h1 hn, fun _ hn => qInt_pos hq h hn⟩

end QOU.BringsSurface.DescartesKnotEigenbasis
