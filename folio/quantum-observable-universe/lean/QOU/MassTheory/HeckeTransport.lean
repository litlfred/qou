import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic
import QOU.MassTheory.BondRecurrence
import QOU.Core.CyclicFunctional

/-!
# Transport along an intertwiner

Generic facts used by the `QOU.Mass.TLHecke*` files, which identify each Temperley–Lieb standard
module with a two-row Hecke block. If `T · gₖ = g′ₖ · T` and `T · gₖ⁻¹ = g′ₖ⁻¹ · T` for every
generator, then `T` intertwines every braid word (`intertwine_word`). If `T` also has a two-sided
inverse up to a nonzero scalar, the word has the same trace in both models
(`trace_word_eq_of_intertwine`), and a bond cubic holds in one model exactly when it holds in the
other (`bondCubic_of_intertwine`).

Everything is over any commutative ring `R`; the two cancellation steps (trace, bond cubic)
need `R` to be a domain. (Over `ℝ` until 2026-12-04; generalised with the Hecke block files'
move to Core, bean `qou-tnz3`.)
-/

namespace QOU.Mass.HeckeTransport

open QOU.Mass.BondRecurrence

variable {n : Type*} [Fintype n] [DecidableEq n] {R : Type*} [CommRing R]
  {M : Type*} [Monoid M]

/-- A braid word: each letter is a generator index and `true` for `σₖ`, `false` for `σₖ⁻¹`. -/
def wordEval {m : ℕ} (g gi : Fin m → M) : List (Fin m × Bool) → M
  | [] => 1
  | (k, true) :: w => g k * wordEval g gi w
  | (k, false) :: w => gi k * wordEval g gi w

theorem intertwine_word {m : ℕ} {T : M} {g gi g' gi' : Fin m → M}
    (hg : ∀ k, T * g k = g' k * T) (hi : ∀ k, T * gi k = gi' k * T) :
    ∀ w, T * wordEval g gi w = wordEval g' gi' w * T
  | [] => by simp [wordEval]
  | (k, true) :: w => by
    rw [wordEval, wordEval, ← mul_assoc, hg, mul_assoc, intertwine_word hg hi w, mul_assoc]
  | (k, false) :: w => by
    rw [wordEval, wordEval, ← mul_assoc, hi, mul_assoc, intertwine_word hg hi w, mul_assoc]

/-- An intertwiner with a two-sided inverse up to a nonzero scalar preserves traces. -/
theorem trace_eq_of_intertwine [IsDomain R] {T S A B : Matrix n n R} {c : R} (hc : c ≠ 0)
    (hTS : T * S = c • 1) (hST : S * T = c • 1) (h : T * A = B * T) :
    Matrix.trace A = Matrix.trace B := by
  exact QOU.Core.CyclicFunctional.eq_of_intertwine Matrix.trace Matrix.trace_mul_comm
    (fun a x => by simp) (fun x y => mul_left_cancel₀ hc) hTS hST h

/-- **Every braid word has the same trace in both models.** -/
theorem trace_word_eq_of_intertwine [IsDomain R] {m : ℕ} {T S : Matrix n n R} {c : R} (hc : c ≠ 0)
    (hTS : T * S = c • 1) (hST : S * T = c • 1) {g gi g' gi' : Fin m → Matrix n n R}
    (hg : ∀ k, T * g k = g' k * T) (hi : ∀ k, T * gi k = gi' k * T) (w : List (Fin m × Bool)) :
    Matrix.trace (wordEval g' gi' w) = Matrix.trace (wordEval g gi w) :=
  (trace_eq_of_intertwine hc hTS hST (intertwine_word hg hi w)).symm

theorem intertwine_mul {T A B A' B' : M} (hA : T * A = A' * T)
    (hB : T * B = B' * T) : T * (A * B) = A' * B' * T := by
  rw [← mul_assoc, hA, mul_assoc, hB, mul_assoc]

theorem intertwine_pow {T A A' : M} (hA : T * A = A' * T) (m : ℕ) :
    T * A ^ m = A' ^ m * T := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ, pow_succ, intertwine_mul ih hA]

/-- **The bond cubic is carried along an intertwiner.** -/
theorem bondCubic_of_intertwine [IsDomain R] {T S X Y : Matrix n n R} {c x : R} (hc : c ≠ 0)
    (hTS : T * S = c • 1) (h : T * X = Y * T) (hX : BondCubic x X) : BondCubic x Y := by
  unfold BondCubic at *
  have hp := intertwine_pow h
  have key : (Y ^ 3 - (-(1 + x) • Y ^ 2 + (1 + x) • Y + 1)) * T =
      T * (X ^ 3 - (-(1 + x) • X ^ 2 + (1 + x) • X + 1)) := by
    simp only [sub_mul, mul_sub, add_mul, mul_add, Matrix.smul_mul, Matrix.mul_smul, one_mul,
      mul_one, hp, h]
  rw [hX, sub_self, mul_zero] at key
  have h0 := congrArg (· * S) key
  simp only [mul_assoc, hTS, Matrix.mul_smul, mul_one, zero_mul, smul_eq_zero, hc,
    false_or] at h0
  exact sub_eq_zero.mp h0

/-! ### The same on operators

The statements above for operators `Module.End R (n → R)` in place of matrices, with the trace
`LinearMap.trace`. The Hecke block files state their models on operators and use these. -/

/-- An intertwiner of operators with a two-sided inverse up to a nonzero scalar preserves
traces. -/
theorem trace_eq_of_intertwine_end [IsDomain R] {T S A B : Module.End R (n → R)} {c : R}
    (hc : c ≠ 0) (hTS : T * S = c • 1) (hST : S * T = c • 1) (h : T * A = B * T) :
    LinearMap.trace R _ A = LinearMap.trace R _ B :=
  QOU.Core.CyclicFunctional.eq_of_intertwine (LinearMap.trace R _) (LinearMap.trace_mul_comm R)
    (fun a x => by simp) (fun x y => mul_left_cancel₀ hc) hTS hST h

/-- **Every braid word has the same trace in both operator models.** -/
theorem trace_word_eq_of_intertwine_end [IsDomain R] {m : ℕ} {T S : Module.End R (n → R)} {c : R}
    (hc : c ≠ 0) (hTS : T * S = c • 1) (hST : S * T = c • 1)
    {g gi g' gi' : Fin m → Module.End R (n → R)}
    (hg : ∀ k, T * g k = g' k * T) (hi : ∀ k, T * gi k = gi' k * T) (w : List (Fin m × Bool)) :
    LinearMap.trace R _ (wordEval g' gi' w) = LinearMap.trace R _ (wordEval g gi w) :=
  (trace_eq_of_intertwine_end hc hTS hST (intertwine_word hg hi w)).symm

/-- **The bond cubic is carried along an intertwiner of operators.** -/
theorem bondCubic_of_intertwine_end [IsDomain R] {T S X Y : Module.End R (n → R)} {c x : R}
    (hc : c ≠ 0) (hTS : T * S = c • 1) (h : T * X = Y * T) (hX : BondCubic x X) :
    BondCubic x Y := by
  unfold BondCubic at *
  have hp := intertwine_pow h
  have key : (Y ^ 3 - (-(1 + x) • Y ^ 2 + (1 + x) • Y + 1)) * T =
      T * (X ^ 3 - (-(1 + x) • X ^ 2 + (1 + x) • X + 1)) := by
    simp only [sub_mul, mul_sub, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul,
      mul_one, hp, h]
  rw [hX, sub_self, mul_zero] at key
  have h0 := congrArg (· * S) key
  simp only [mul_assoc, hTS, mul_smul_comm, mul_one, zero_mul] at h0
  refine sub_eq_zero.mp (LinearMap.ext fun v => funext fun i => ?_)
  have := congrArg (fun F : Module.End R (n → R) => F v i) h0
  simp only [LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, LinearMap.zero_apply,
    Pi.zero_apply] at this
  simpa [hc] using this

/-! ### The shift `c = σ₁σ₂σ₃σ₄`

From the braid and far-commutation relations alone, `c σᵢ = σᵢ₊₁ c` for `i = 1, 2, 3`, and `c` is
invertible when each generator is. So a word in `σ₂, σ₃, σ₄` is conjugate to the same word in
`σ₁, σ₂, σ₃`. -/

section Shift

variable {M : Type*} [Monoid M] {a b c d : M}

theorem shift_one (hac : c * a = a * c) (had : d * a = a * d) (hab : a * b * a = b * a * b) :
    a * b * c * d * a = b * (a * b * c * d) := by
  calc a * b * c * d * a = a * b * c * (d * a) := by simp only [mul_assoc]
    _ = a * b * (c * a) * d := by rw [had]; simp only [mul_assoc]
    _ = a * b * a * c * d := by rw [hac]; simp only [mul_assoc]
    _ = b * a * b * c * d := by rw [hab]
    _ = b * (a * b * c * d) := by simp only [mul_assoc]

theorem shift_two (hac : a * c = c * a) (hbd : d * b = b * d) (hbc : b * c * b = c * b * c) :
    a * b * c * d * b = c * (a * b * c * d) := by
  calc a * b * c * d * b = a * b * c * (d * b) := by simp only [mul_assoc]
    _ = a * (b * c * b) * d := by rw [hbd]; simp only [mul_assoc]
    _ = a * (c * b * c) * d := by rw [hbc]
    _ = (a * c) * (b * c * d) := by simp only [mul_assoc]
    _ = c * (a * b * c * d) := by rw [hac]; simp only [mul_assoc]

theorem shift_three (had : a * d = d * a) (hbd : b * d = d * b) (hcd : c * d * c = d * c * d) :
    a * b * c * d * c = d * (a * b * c * d) := by
  calc a * b * c * d * c = a * b * (c * d * c) := by simp only [mul_assoc]
    _ = a * b * (d * c * d) := by rw [hcd]
    _ = a * (b * d) * (c * d) := by simp only [mul_assoc]
    _ = (a * d) * (b * (c * d)) := by rw [hbd]; simp only [mul_assoc]
    _ = d * (a * b * c * d) := by rw [had]; simp only [mul_assoc]

theorem mul4_inv {a' b' c' d' : M} (ha : a * a' = 1) (hb : b * b' = 1) (hc : c * c' = 1)
    (hd : d * d' = 1) : a * b * c * d * (d' * c' * b' * a') = 1 := by
  calc a * b * c * d * (d' * c' * b' * a') = a * (b * (c * (d * d') * c') * b') * a' := by
        simp only [mul_assoc]
    _ = 1 := by rw [hd, mul_one, hc, mul_one, hb, mul_one, ha]

theorem inv4_mul {a' b' c' d' : M} (ha : a' * a = 1) (hb : b' * b = 1) (hc : c' * c = 1)
    (hd : d' * d = 1) : d' * c' * b' * a' * (a * b * c * d) = 1 := by
  calc d' * c' * b' * a' * (a * b * c * d) = d' * (c' * (b' * (a' * a) * b) * c) * d := by
        simp only [mul_assoc]
    _ = 1 := by rw [ha, mul_one, hb, mul_one, hc, mul_one, hd]

end Shift

end QOU.Mass.HeckeTransport
