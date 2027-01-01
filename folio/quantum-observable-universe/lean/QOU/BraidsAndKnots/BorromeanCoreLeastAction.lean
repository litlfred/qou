import QOU.PreTranscription.T2PhotonLeastAction
import QOU.MassTheory.BorromeanSL2ZFibre
import Mathlib.NumberTheory.Zsqrtd.GaussianInt

/-!
# The Borromean core is the braid of least action among the linking-free ones

The action of a three-strand braid is the `q`-degree of its Markov trace. Let `g ≠ 1` be a pure
three-strand braid whose three pairwise linking numbers are zero. Then its action is at least `4`,
and it is `4` exactly when `g` is conjugate to the Borromean core `(σ₀σ₁⁻¹)³`.

* `first_order`: the reduced Burau matrix of such a braid is `1` modulo `(t - 1)²`. To first order
  at `t = 1` the matrix sees only the linking numbers.
* `chi_factor`: so its trace is `2 + (t - 1)⁴ t⁻² E`, with `E` unchanged under `t ↦ t⁻¹`.
* `const_zero`: at a primitive cube root of one the trace is `2`, so `E` vanishes there.
* `eq_one_of_chi_two`: if `E = 0` the trace is `2` and the braid is trivial.
* `top_term`: so `E` has a term `tⁿ` with `n ≥ 1`, and the scaled trace has degree at least
  `2n + 6 ≥ 8`, that is, action at least `4`.
* `chi_i_bound`: at `t = i` the Burau matrices preserve a positive definite Hermitian form, so the
  trace has real part between `-2` and `2`.
* `chi_eq_core`: for action `4`, `E = a (t + 1 + t⁻¹)` with `a ≠ 0`, and the trace at `t = i` is
  `2 + 4a`. So `a = -1` and the trace is that of the core.
* `borromean_core_least_action`: the theorem. At `t = -1` the trace is `18`, so the braid is
  conjugate to the core or to `σ₀⁴σ₁⁻⁴` (`fibre_trace18`); at `t = i` the first has trace `-2`
  and the second `2`.

No measured value enters.
-/

set_option autoImplicit false
-- The twenty-four cases of the strand tracker share one script; not every step is needed in each.
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false

namespace QOU.BraidsAndKnots.BorromeanCoreLeastAction

open QOU.MathlibExt.Braid QOU.Mass.BorromeanWordForcing QOU.Mass.GammaGammaWordSelection
open QOU.Mass.BorromeanWordForcing.KernelProof
open QOU.BurauB3 hiding chi
open QOU.Mass.BorromeanSL2ZFibre (fibre_trace18 positiveRepresentatives r4l4 toWord)
open QOU.PreTranscription.PhotonVertexInversion QOU.PreTranscription.PhotonLeastAction

section Ring

variable {R : Type*} [CommRing R]

/-- First-order form of the Burau matrix at `t = 1`, in terms of the strand tracker. -/
def Inv (t : R) (st : St) (a b c d : R) : Prop :=
  ∃ k01 k02 k12 : ℤ,
    (st = ⟨0, 1, 2, 2 * k01, 2 * k02, 2 * k12⟩ ∧
      a = 1 + (t - 1) * ((2) * (k01 : R) + (1) * (k02 : R)) ∧
      b = 0 + (t - 1) * ((-1) * (k01 : R) + (1) * (k02 : R)) ∧
      c = 0 + (t - 1) * ((1) * (k02 : R) + (-1) * (k12 : R)) ∧
      d = 1 + (t - 1) * ((1) * (k02 : R) + (2) * (k12 : R))) ∨
    (st = ⟨1, 0, 2, 2 * k01 + 1, 2 * k02, 2 * k12⟩ ∧
      a = -1 + (t - 1) * ((-1 : R) + (-2) * (k01 : R) + (-1) * (k02 : R)) ∧
      b = 1 + (t - 1) * ((1) * (k01 : R) + (2) * (k02 : R)) ∧
      c = 0 + (t - 1) * ((-1) * (k02 : R) + (1) * (k12 : R)) ∧
      d = 1 + (t - 1) * ((2) * (k02 : R) + (1) * (k12 : R))) ∨
    (st = ⟨0, 2, 1, 2 * k01, 2 * k02, 2 * k12 + 1⟩ ∧
      a = 1 + (t - 1) * ((1) * (k01 : R) + (2) * (k02 : R)) ∧
      b = 0 + (t - 1) * ((1) * (k01 : R) + (-1) * (k02 : R)) ∧
      c = 1 + (t - 1) * ((1 : R) + (2) * (k02 : R) + (1) * (k12 : R)) ∧
      d = -1 + (t - 1) * ((-1 : R) + (-1) * (k02 : R) + (-2) * (k12 : R))) ∨
    (st = ⟨1, 2, 0, 2 * k01 + 1, 2 * k02 + 1, 2 * k12⟩ ∧
      a = 0 + (t - 1) * ((-1) * (k01 : R) + (1) * (k02 : R)) ∧
      b = -1 + (t - 1) * ((-1 : R) + (-1) * (k01 : R) + (-2) * (k02 : R)) ∧
      c = 1 + (t - 1) * ((1 : R) + (1) * (k02 : R) + (2) * (k12 : R)) ∧
      d = -1 + (t - 1) * ((-1 : R) + (-2) * (k02 : R) + (-1) * (k12 : R))) ∨
    (st = ⟨2, 0, 1, 2 * k01, 2 * k02 + 1, 2 * k12 + 1⟩ ∧
      a = -1 + (t - 1) * ((-1 : R) + (-1) * (k01 : R) + (-2) * (k02 : R)) ∧
      b = 1 + (t - 1) * ((2) * (k01 : R) + (1) * (k02 : R)) ∧
      c = -1 + (t - 1) * ((-2 : R) + (-2) * (k02 : R) + (-1) * (k12 : R)) ∧
      d = 0 + (t - 1) * ((1) * (k02 : R) + (-1) * (k12 : R))) ∨
    (st = ⟨2, 1, 0, 2 * k01 + 1, 2 * k02 + 1, 2 * k12 + 1⟩ ∧
      a = 0 + (t - 1) * ((1) * (k01 : R) + (-1) * (k02 : R)) ∧
      b = -1 + (t - 1) * ((-1 : R) + (-2) * (k01 : R) + (-1) * (k02 : R)) ∧
      c = -1 + (t - 1) * ((-2 : R) + (-1) * (k02 : R) + (-2) * (k12 : R)) ∧
      d = 0 + (t - 1) * ((-1) * (k02 : R) + (1) * (k12 : R)))

theorem inv_s0 (t u : R) (htu : t * u = 1) (e2 : (t - 1) ^ 2 = 0) {st : St} {a b c d : R}
    (h : Inv t st a b c d) : Inv t (step st ⟨0, true⟩) (-(a * t)) (a + b) (-(c * t)) (c + d) := by
  have hu : u = 2 - t := by linear_combination u * e2 - (t - 2) * htu
  clear htu hu
  obtain ⟨k01, k02, k12, h | h | h | h | h | h⟩ := h <;> obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := h
  · refine ⟨k01, k02, k12, Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (-2*(k01 : R) - (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) (-(k02 : R) + (k12 : R)) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
  · refine ⟨k01 + 1, k02, k12, Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (2*(k01 : R) + (k02 : R) + 1) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) ((k02 : R) - (k12 : R)) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
  · refine ⟨k01, k02, k12, Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (-(k01 : R) - 2*(k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) (-2*(k02 : R) - (k12 : R) - 1) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
  · refine ⟨k01, k02, k12, Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr <| ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) ((k01 : R) - (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) (-(k02 : R) - 2*(k12 : R) - 1) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
  · refine ⟨k01, k02 + 1, k12, Or.inr <| Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) ((k01 : R) + 2*(k02 : R) + 1) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) (2*(k02 : R) + (k12 : R) + 2) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
  · refine ⟨k01, k02, k12 + 1, Or.inr <| Or.inr <| Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (-(k01 : R) + (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) ((k02 : R) + 2*(k12 : R) + 2) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2

theorem inv_s0i (t u : R) (htu : t * u = 1) (e2 : (t - 1) ^ 2 = 0) {st : St} {a b c d : R}
    (h : Inv t st a b c d) : Inv t (step st ⟨0, false⟩) (-(a * u)) (a * u + b) (-(c * u)) (c * u + d) := by
  have hu : u = 2 - t := by linear_combination u * e2 - (t - 2) * htu
  subst hu
  obtain ⟨k01, k02, k12, h | h | h | h | h | h⟩ := h <;> obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := h
  · refine ⟨k01 - 1, k02, k12, Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (2*(k01 : R) + (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (-2*(k01 : R) - (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) ((k02 : R) - (k12 : R)) * e2
    · push_cast; linear_combination (exp := 1) (-(k02 : R) + (k12 : R)) * e2
  · refine ⟨k01, k02, k12, Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (-2*(k01 : R) - (k02 : R) - 1) * e2
    · push_cast; linear_combination (exp := 1) (2*(k01 : R) + (k02 : R) + 1) * e2
    · push_cast; linear_combination (exp := 1) (-(k02 : R) + (k12 : R)) * e2
    · push_cast; linear_combination (exp := 1) ((k02 : R) - (k12 : R)) * e2
  · refine ⟨k01, k02 - 1, k12, Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) ((k01 : R) + 2*(k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (-(k01 : R) - 2*(k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (2*(k02 : R) + (k12 : R) + 1) * e2
    · push_cast; linear_combination (exp := 1) (-2*(k02 : R) - (k12 : R) - 1) * e2
  · refine ⟨k01, k02, k12 - 1, Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr <| ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (-(k01 : R) + (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) ((k01 : R) - (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) ((k02 : R) + 2*(k12 : R) + 1) * e2
    · push_cast; linear_combination (exp := 1) (-(k02 : R) - 2*(k12 : R) - 1) * e2
  · refine ⟨k01, k02, k12, Or.inr <| Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (-(k01 : R) - 2*(k02 : R) - 1) * e2
    · push_cast; linear_combination (exp := 1) ((k01 : R) + 2*(k02 : R) + 1) * e2
    · push_cast; linear_combination (exp := 1) (-2*(k02 : R) - (k12 : R) - 2) * e2
    · push_cast; linear_combination (exp := 1) (2*(k02 : R) + (k12 : R) + 2) * e2
  · refine ⟨k01, k02, k12, Or.inr <| Or.inr <| Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) ((k01 : R) - (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (-(k01 : R) + (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (-(k02 : R) - 2*(k12 : R) - 2) * e2
    · push_cast; linear_combination (exp := 1) ((k02 : R) + 2*(k12 : R) + 2) * e2

theorem inv_s1 (t u : R) (htu : t * u = 1) (e2 : (t - 1) ^ 2 = 0) {st : St} {a b c d : R}
    (h : Inv t st a b c d) : Inv t (step st ⟨1, true⟩) (a + b * t) (-(b * t)) (c + d * t) (-(d * t)) := by
  have hu : u = 2 - t := by linear_combination u * e2 - (t - 2) * htu
  clear htu hu
  obtain ⟨k01, k02, k12, h | h | h | h | h | h⟩ := h <;> obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := h
  · refine ⟨k01, k02, k12, Or.inr <| Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (-(k01 : R) + (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) ((k01 : R) - (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) ((k02 : R) + 2*(k12 : R)) * e2
    · push_cast; linear_combination (exp := 1) (-(k02 : R) - 2*(k12 : R)) * e2
  · refine ⟨k01, k02, k12, Or.inr <| Or.inr <| Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) ((k01 : R) + 2*(k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (-(k01 : R) - 2*(k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (2*(k02 : R) + (k12 : R)) * e2
    · push_cast; linear_combination (exp := 1) (-2*(k02 : R) - (k12 : R)) * e2
  · refine ⟨k01, k02, k12 + 1, Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) ((k01 : R) - (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (-(k01 : R) + (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (-(k02 : R) - 2*(k12 : R) - 1) * e2
    · push_cast; linear_combination (exp := 1) ((k02 : R) + 2*(k12 : R) + 1) * e2
  · refine ⟨k01, k02 + 1, k12, Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (-(k01 : R) - 2*(k02 : R) - 1) * e2
    · push_cast; linear_combination (exp := 1) ((k01 : R) + 2*(k02 : R) + 1) * e2
    · push_cast; linear_combination (exp := 1) (-2*(k02 : R) - (k12 : R) - 1) * e2
    · push_cast; linear_combination (exp := 1) (2*(k02 : R) + (k12 : R) + 1) * e2
  · refine ⟨k01, k02, k12, Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr <| ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (2*(k01 : R) + (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (-2*(k01 : R) - (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) ((k02 : R) - (k12 : R)) * e2
    · push_cast; linear_combination (exp := 1) (-(k02 : R) + (k12 : R)) * e2
  · refine ⟨k01 + 1, k02, k12, Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (-2*(k01 : R) - (k02 : R) - 1) * e2
    · push_cast; linear_combination (exp := 1) (2*(k01 : R) + (k02 : R) + 1) * e2
    · push_cast; linear_combination (exp := 1) (-(k02 : R) + (k12 : R)) * e2
    · push_cast; linear_combination (exp := 1) ((k02 : R) - (k12 : R)) * e2

theorem inv_s1i (t u : R) (htu : t * u = 1) (e2 : (t - 1) ^ 2 = 0) {st : St} {a b c d : R}
    (h : Inv t st a b c d) : Inv t (step st ⟨1, false⟩) (a + b) (-(b * u)) (c + d) (-(d * u)) := by
  have hu : u = 2 - t := by linear_combination u * e2 - (t - 2) * htu
  subst hu
  obtain ⟨k01, k02, k12, h | h | h | h | h | h⟩ := h <;> obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := h
  · refine ⟨k01, k02, k12 - 1, Or.inr <| Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) (-(k01 : R) + (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) ((k02 : R) + 2*(k12 : R)) * e2
  · refine ⟨k01, k02 - 1, k12, Or.inr <| Or.inr <| Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) ((k01 : R) + 2*(k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) (2*(k02 : R) + (k12 : R)) * e2
  · refine ⟨k01, k02, k12, Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) ((k01 : R) - (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) (-(k02 : R) - 2*(k12 : R) - 1) * e2
  · refine ⟨k01, k02, k12, Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) (-(k01 : R) - 2*(k02 : R) - 1) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) (-2*(k02 : R) - (k12 : R) - 1) * e2
  · refine ⟨k01 - 1, k02, k12, Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr <| ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) (2*(k01 : R) + (k02 : R)) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) ((k02 : R) - (k12 : R)) * e2
  · refine ⟨k01, k02, k12, Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · simp [step, bump] <;> ring
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) (-2*(k01 : R) - (k02 : R) - 1) * e2
    · push_cast; linear_combination (exp := 1) (0) * e2
    · push_cast; linear_combination (exp := 1) (-(k02 : R) + (k12 : R)) * e2

theorem evalLetter_cases (c : Crossing) : ∃ b, (∀ s, step s c = step s ⟨if c.gen = 0 then 0 else 1, b⟩) ∧
    evalLetter c = evalLetter ⟨if c.gen = 0 then 0 else 1, b⟩ := by
  refine ⟨c.pos, fun s => ?_, ?_⟩ <;> by_cases h : c.gen = 0 <;> simp [step, evalLetter, h]

theorem run_append (w : Word) (c : Crossing) : run (w ++ [c]) = step (run w) c := by
  simp [run, List.foldl_append]

theorem eval_append (w : Word) (c : Crossing) : eval (w ++ [c]) = eval w * evalLetter c := by
  simp [eval]

theorem inv_word (t : Rˣ) (e2 : ((t : R) - 1) ^ 2 = 0) (w : Word) :
    Inv (t : R) (run w) (en t (eval w) 0 0) (en t (eval w) 0 1) (en t (eval w) 1 0)
      (en t (eval w) 1 1) := by
  have hu : (t : R) * ((t⁻¹ : Rˣ) : R) = 1 := t.mul_inv
  induction w using List.reverseRecOn with
  | nil =>
    refine ⟨0, 0, 0, Or.inl ⟨rfl, ?_, ?_, ?_, ?_⟩⟩ <;> simp [eval, en_one]
  | append_singleton w c ih =>
    obtain ⟨b, h1, h2⟩ := evalLetter_cases c
    rw [run_append, eval_append, h2, h1]
    by_cases h : c.gen = 0 <;> cases b <;> simp only [h, if_true, if_false]
    · have := inv_s0i _ _ hu e2 ih
      convert this using 1 <;> simp [evalLetter, en_mul, en_s0i]
    · have := inv_s0 _ _ hu e2 ih
      convert this using 1 <;> simp [evalLetter, en_mul, en_s0]
    · have := inv_s1i _ _ hu e2 ih
      convert this using 1 <;> simp [evalLetter, en_mul, en_s1i]
    · have := inv_s1 _ _ hu e2 ih
      convert this using 1 <;> simp [evalLetter, en_mul, en_s1]

/-- **To first order at `t = 1` the Burau matrix sees only the linking numbers.** For a pure braid with
every linking number zero it is `1` as soon as `(t - 1)² = 0`. -/
theorem first_order (t : Rˣ) (e2 : ((t : R) - 1) ^ 2 = 0) {w : Word} (h : run w = St.init) :
    en t (eval w) 0 0 = 1 ∧ en t (eval w) 0 1 = 0 ∧ en t (eval w) 1 0 = 0 ∧
      en t (eval w) 1 1 = 1 := by
  obtain ⟨k1, k2, k3, H⟩ := inv_word t e2 w
  rw [h] at H
  simp only [St.init, St.mk.injEq] at H
  rcases H with ⟨⟨-, -, -, h1, h2, h3⟩, ha, hb, hc, hd⟩ | H | H | H | H | H
  · obtain rfl : k1 = 0 := by omega
    obtain rfl : k2 = 0 := by omega
    obtain rfl : k3 = 0 := by omega
    exact ⟨by simpa using ha, by simpa using hb, by simpa using hc, by simpa using hd⟩
  all_goals (exfalso; omega)

theorem en_map {S : Type*} [CommRing S] (f : R →+* S) (t : Rˣ) (g : BraidGroup 2) (i j : Fin 2) :
    f (en t g i j) = en (Units.map f.toMonoidHom t) g i j := by
  unfold en
  rw [← burau_map]; rfl

end Ring

/-- The exponent sum is the sum of the pairwise counts. -/
theorem expSum_word (w : Word) : expSum (eval w) = (run w).l01 + (run w).l02 + (run w).l12 := by
  induction w using List.reverseRecOn with
  | nil => simp [eval, run, St.init, expSum]
  | append_singleton w c ih =>
    rw [run_append, eval_append, expSum_mul, ih]
    have h1 : expSum (evalLetter c) = if c.pos then 1 else -1 := by
      unfold evalLetter; split_ifs <;> simp [expSum_inv, expSum_σ]
    rw [h1]
    simp only [step, bump]
    split_ifs <;> simp <;> ring

/-! ### Trace two -/

theorem φ_s0_zpow (n : ℤ) : φ (σ 0 ^ n) 0 0 = 1 ∧ φ (σ 0 ^ n) 0 1 = n ∧ φ (σ 0 ^ n) 1 0 = 0 ∧
    φ (σ 0 ^ n) 1 1 = 1 := by
  obtain ⟨p1, p2, p3, p4⟩ := φ_s0
  obtain ⟨q1, q2, q3, q4⟩ := φ_inv (σ 0)
  rw [p4] at q1; rw [p2] at q2; rw [p3] at q3; rw [p1] at q4
  induction n using Int.induction_on with
  | zero => simp [φ_one]
  | succ n ih =>
    obtain ⟨a, b, c, d⟩ := ih
    rw [zpow_add_one]; simp only [φ_entry, a, b, c, d, p1, p2, p3, p4]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> ring
  | pred n ih =>
    obtain ⟨a, b, c, d⟩ := ih
    rw [zpow_sub_one]; simp only [φ_entry, a, b, c, d, q1, q2, q3, q4]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

theorem φ_s1_zpow (n : ℤ) : φ (σ 1 ^ n) 0 0 = 1 ∧ φ (σ 1 ^ n) 0 1 = 0 ∧ φ (σ 1 ^ n) 1 0 = -n ∧
    φ (σ 1 ^ n) 1 1 = 1 := by
  obtain ⟨p1, p2, p3, p4⟩ := φ_s1
  obtain ⟨q1, q2, q3, q4⟩ := φ_inv (σ 1)
  rw [p4] at q1; rw [p2] at q2; rw [p3] at q3; rw [p1] at q4
  induction n using Int.induction_on with
  | zero => simp [φ_one]
  | succ n ih =>
    obtain ⟨a, b, c, d⟩ := ih
    rw [zpow_add_one]; simp only [φ_entry, a, b, c, d, p1, p2, p3, p4]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> ring
  | pred n ih =>
    obtain ⟨a, b, c, d⟩ := ih
    rw [zpow_sub_one]; simp only [φ_entry, a, b, c, d, q1, q2, q3, q4]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

theorem en_s0_zpow {R : Type*} [CommRing R] (t : Rˣ) (n : ℤ) :
    en t (σ 0 ^ n) 0 0 = (((-t) ^ n : Rˣ) : R) ∧ en t (σ 0 ^ n) 1 0 = 0 ∧ en t (σ 0 ^ n) 1 1 = 1 := by
  induction n using Int.induction_on with
  | zero => simp [en_one]
  | succ n ih =>
    obtain ⟨a, c, d⟩ := ih
    rw [zpow_add_one, zpow_add_one]
    simp only [en_mul, a, c, d, en_s0, Units.val_mul, Units.val_neg]
    refine ⟨?_, ?_, ?_⟩ <;> ring
  | pred n ih =>
    obtain ⟨a, c, d⟩ := ih
    rw [zpow_sub_one, zpow_sub_one]
    simp only [en_mul, a, c, d, en_s0i, Units.val_mul, inv_neg, Units.val_neg]
    refine ⟨?_, ?_, ?_⟩ <;> ring

theorem en_s1_zpow {R : Type*} [CommRing R] (t : Rˣ) (n : ℤ) :
    en t (σ 1 ^ n) 0 0 = 1 ∧ en t (σ 1 ^ n) 0 1 = 0 ∧ en t (σ 1 ^ n) 1 1 = (((-t) ^ n : Rˣ) : R) := by
  induction n using Int.induction_on with
  | zero => simp [en_one]
  | succ n ih =>
    obtain ⟨a, c, d⟩ := ih
    rw [zpow_add_one, zpow_add_one]
    simp only [en_mul, a, c, d, en_s1, Units.val_mul, Units.val_neg]
    refine ⟨?_, ?_, ?_⟩ <;> ring
  | pred n ih =>
    obtain ⟨a, c, d⟩ := ih
    rw [zpow_sub_one, zpow_sub_one]
    simp only [en_mul, a, c, d, en_s1i, Units.val_mul, inv_neg, Units.val_neg]
    refine ⟨?_, ?_, ?_⟩ <;> ring

/-- The integer matrices of trace `2` and determinant `1` that no conjugation by a generator brings closer
to the diagonal are triangular. -/
theorem flat {a b c d : ℤ} (h2 : a + d = 2) (hd : a * d - b * c = 1)
    (hc : ¬ (c ≠ 0 ∧ c.natAbs < (a - d).natAbs)) (hb : ¬ (b ≠ 0 ∧ b.natAbs < (a - d).natAbs)) :
    a = 1 ∧ d = 1 ∧ (b = 0 ∨ c = 0) := by
  obtain rfl : d = 2 - a := by omega
  have disc : (a - 1) * (a - 1) + b * c = 0 := by linear_combination -hd
  by_cases nz : b * c = 0
  · have : a - 1 = 0 := mul_self_eq_zero.mp (by omega)
    exact ⟨by omega, by omega, mul_eq_zero.mp nz⟩
  exfalso
  have b0 : b ≠ 0 := left_ne_zero_of_mul nz
  have c0 : c ≠ 0 := right_ne_zero_of_mul nz
  have lc : 2 * (a - 1).natAbs ≤ c.natAbs := by by_contra h; exact hc ⟨c0, by omega⟩
  have lb : 2 * (a - 1).natAbs ≤ b.natAbs := by by_contra h; exact hb ⟨b0, by omega⟩
  have h1 := Nat.mul_le_mul lb lc
  have h3 : (b * c).natAbs = (a - 1).natAbs * (a - 1).natAbs := by
    rw [← Int.natAbs_mul]; omega
  rw [← Int.natAbs_mul, h3] at h1
  have h4 : (a - 1).natAbs * (a - 1).natAbs = 0 := by nlinarith
  rw [h4] at h3
  exact nz (Int.natAbs_eq_zero.mp h3)

open LaurentPolynomial

theorem ap_add (f g : LaurentPolynomial ℤ) (n : ℤ) : (f + g).coeff n = f.coeff n + g.coeff n := rfl

theorem ap_sub (f g : LaurentPolynomial ℤ) (n : ℤ) : (f - g).coeff n = f.coeff n - g.coeff n := rfl

theorem ap_T (k n : ℤ) : (T k : LaurentPolynomial ℤ).coeff n = if k = n then 1 else 0 :=
  Finsupp.single_apply

theorem ap_C (c n : ℤ) : (C c : LaurentPolynomial ℤ).coeff n = if 0 = n then c else 0 :=
  Finsupp.single_apply

theorem ap_C_mul (c n : ℤ) (f : LaurentPolynomial ℤ) :
    (C c * f : LaurentPolynomial ℤ).coeff n = c * f.coeff n := by
  have e : n = 0 + n := by ring
  conv_lhs => rw [e]
  exact AddMonoidAlgebra.coeff_single_mul_eq_mul_coeff (r := c) n (fun _ _ => add_right_inj 0)

theorem T_mul_apply (k n : ℤ) (f : LaurentPolynomial ℤ) :
    (T k * f : LaurentPolynomial ℤ).coeff n = f.coeff (n - k) := by
  have e : n = k + (n - k) := by ring
  conv_lhs => rw [e]
  exact (AddMonoidAlgebra.coeff_single_mul_eq_mul_coeff (r := (1 : ℤ)) (n - k)
    (fun _ _ => add_right_inj k)).trans (one_mul _)

/-- A braid with the integer image of a power of a generator, exponent sum zero and generic trace two is
trivial. -/
theorem eq_one_of_same_image {g : BraidGroup 2} (hw : expSum g = 0)
    (hchi : chi (tL : (LaurentPolynomial ℤ)ˣ) g = 2) (i : Fin 2) (n : ℤ)
    (h : ∀ j k, φ g j k = φ (σ i ^ n) j k) : g = 1 := by
  have he : burauNeg g = burauNeg (σ i ^ n) := Subtype.ext (funext fun j => funext fun k => h j k)
  obtain ⟨k, hk⟩ := kernelIsDeltaFour (g * (σ i ^ n)⁻¹) (by rw [map_mul, map_inv, he, mul_inv_cancel])
  have hg : g = (delta ^ 2) ^ (2 * k) * σ i ^ n := by
    rw [zpow_mul, show ((delta ^ 2 : BraidGroup 2)) ^ (2 : ℤ) = delta ^ 4 by
      rw [zpow_ofNat, ← pow_mul], ← hk]; group
  have hn : n = -(12 * k) := by
    have h1 : expSum g = 12 * k + n := by
      rw [hg]; simp [expSum, delta]; ring
    omega
  obtain ⟨a, b, c, d⟩ := en_zpow_delta_sq (tL : (LaurentPolynomial ℤ)ˣ) (2 * k)
  have hs : ((tL ^ 3) ^ (2 * k) : (LaurentPolynomial ℤ)ˣ) = tL ^ (6 * k) := by
    rw [← zpow_natCast, ← zpow_mul]; congr 1; push_cast; ring
  have hs2 : ((-tL) ^ n : (LaurentPolynomial ℤ)ˣ) = tL ^ (-(12 * k)) := by
    rw [hn]; exact Even.neg_zpow ⟨-(6 * k), by ring⟩ _
  have key : (T (6 * k) + T (-(6 * k)) : LaurentPolynomial ℤ) = 2 := by
    rw [← hchi, hg]
    have e1 : (T (6 * k) : LaurentPolynomial ℤ) * T (-(12 * k)) = T (-(6 * k)) := by
      rw [← T_add]; congr 1; ring
    fin_cases i
    · obtain ⟨p, q, r⟩ := en_s0_zpow (tL : (LaurentPolynomial ℤ)ˣ) n
      simp only [Fin.zero_eta, chi, en_mul, a, b, c, d, p, q, r, hs, hs2, qL_zpow, e1]; ring
    · obtain ⟨p, q, r⟩ := en_s1_zpow (tL : (LaurentPolynomial ℤ)ˣ) n
      simp only [Fin.mk_one, chi, en_mul, a, b, c, d, p, q, r, hs, hs2, qL_zpow, e1]; ring
  have hk0 : k = 0 := by
    by_contra h0
    have := congrArg (fun f : LaurentPolynomial ℤ => f.coeff 0) key
    have e2 : (2 : LaurentPolynomial ℤ) = C 2 := by simp
    have h6 : 6 * k ≠ 0 := by omega
    have h7 : -(6 * k) ≠ 0 := by omega
    simp only [e2, ap_add, ap_T, ap_C, h6, h7, ite_false, ite_true] at this
    omega
  rw [hg, hn, hk0]; simp

/-- **Generic trace two.** A braid of exponent sum zero with `χ = 2` over `ℤ[t, t⁻¹]` is trivial. -/
theorem eq_one_of_chi_two_aux : ∀ (N : ℕ) (g : BraidGroup 2),
    (φ g 0 0 - φ g 1 1).natAbs ≤ N → expSum g = 0 → φ g 0 0 + φ g 1 1 = 2 →
      chi (tL : (LaurentPolynomial ℤ)ˣ) g = 2 → g = 1 := by
  intro N
  induction N with
  | zero | succ N ih =>
    intro g hN hw h3 hchi
    have hd := φ_det g
    have fin : ¬ (φ g 1 0 ≠ 0 ∧ (φ g 1 0).natAbs < (φ g 0 0 - φ g 1 1).natAbs) →
        ¬ (φ g 0 1 ≠ 0 ∧ (φ g 0 1).natAbs < (φ g 0 0 - φ g 1 1).natAbs) → g = 1 := by
      intro hc hb
      obtain ⟨ha, hdd, hbc | hbc⟩ := flat h3 hd hc hb
      · refine eq_one_of_same_image hw hchi 1 (-φ g 1 0) (fun i j => ?_)
        obtain ⟨a, b, c, d⟩ := φ_s1_zpow (-φ g 1 0)
        fin_cases i <;> fin_cases j <;>
          simp only [Fin.zero_eta, Fin.mk_one, a, b, c, d, ha, hdd, hbc, neg_neg]
      · refine eq_one_of_same_image hw hchi 0 (φ g 0 1) (fun i j => ?_)
        obtain ⟨a, b, c, d⟩ := φ_s0_zpow (φ g 0 1)
        fin_cases i <;> fin_cases j <;>
          simp only [Fin.zero_eta, Fin.mk_one, a, b, c, d, ha, hdd, hbc]
    first
    | exact fin (by omega) (by omega)
    | (
      have step : ∀ x : BraidGroup 2,
          (φ (x * g * x⁻¹) 0 0 - φ (x * g * x⁻¹) 1 1).natAbs ≤ N →
          φ (x * g * x⁻¹) 0 0 + φ (x * g * x⁻¹) 1 1 = 2 → g = 1 := by
        intro x h1 h2
        have := ih _ h1 (by rw [expSum_conj, hw]) h2 (by
          rw [← chi_conj _ (isConj_iff.mpr ⟨x, rfl⟩ : IsConj g (x * g * x⁻¹)), hchi])
        rwa [conj_eq_one_iff] at this
      obtain ⟨p1, p2, p3, p4⟩ := φ_s0
      obtain ⟨m1, m2, m3, m4⟩ := φ_s1
      obtain ⟨p1', p2', p3', p4'⟩ := φ_inv (σ 0)
      obtain ⟨m1', m2', m3', m4'⟩ := φ_inv (σ 1)
      rw [p4] at p1'; rw [p2] at p2'; rw [p3] at p3'; rw [p1] at p4'
      rw [m4] at m1'; rw [m2] at m2'; rw [m3] at m3'; rw [m1] at m4'
      obtain ⟨A0, -, -, A1⟩ := φ_conj (σ 0) g
      obtain ⟨B0, -, -, B1⟩ := φ_conj (σ 0)⁻¹ g
      obtain ⟨C0, -, -, C1⟩ := φ_conj (σ 1) g
      obtain ⟨D0, -, -, D1⟩ := φ_conj (σ 1)⁻¹ g
      replace A0 : φ (σ 0 * g * (σ 0)⁻¹) 0 0 = φ g 0 0 + φ g 1 0 := by
        rw [A0, p1, p2, p3, p4]; ring
      replace A1 : φ (σ 0 * g * (σ 0)⁻¹) 1 1 = φ g 1 1 - φ g 1 0 := by
        rw [A1, p1, p2, p3, p4]; ring
      replace B0 : φ ((σ 0)⁻¹ * g * ((σ 0)⁻¹)⁻¹) 0 0 = φ g 0 0 - φ g 1 0 := by
        rw [B0, p1', p2', p3', p4']; ring
      replace B1 : φ ((σ 0)⁻¹ * g * ((σ 0)⁻¹)⁻¹) 1 1 = φ g 1 1 + φ g 1 0 := by
        rw [B1, p1', p2', p3', p4']; ring
      replace C0 : φ (σ 1 * g * (σ 1)⁻¹) 0 0 = φ g 0 0 + φ g 0 1 := by
        rw [C0, m1, m2, m3, m4]; ring
      replace C1 : φ (σ 1 * g * (σ 1)⁻¹) 1 1 = φ g 1 1 - φ g 0 1 := by
        rw [C1, m1, m2, m3, m4]; ring
      replace D0 : φ ((σ 1)⁻¹ * g * ((σ 1)⁻¹)⁻¹) 0 0 = φ g 0 0 - φ g 0 1 := by
        rw [D0, m1', m2', m3', m4']; ring
      replace D1 : φ ((σ 1)⁻¹ * g * ((σ 1)⁻¹)⁻¹) 1 1 = φ g 1 1 + φ g 0 1 := by
        rw [D1, m1', m2', m3', m4']; ring
      have arith : ∀ a d c : ℤ, a + d = 2 → (a - d).natAbs ≤ N + 1 → c ≠ 0 →
          c.natAbs < (a - d).natAbs →
          (a + c - (d - c)).natAbs ≤ N ∨ (a - c - (d + c)).natAbs ≤ N := by
        intro a d c _ _ _ _; omega
      by_cases hc : φ g 1 0 ≠ 0 ∧ (φ g 1 0).natAbs < (φ g 0 0 - φ g 1 1).natAbs
      · rcases arith _ _ _ h3 hN hc.1 hc.2 with r | r
        · exact step (σ 0) (by rw [A0, A1]; exact r) (by rw [A0, A1]; linear_combination h3)
        · exact step (σ 0)⁻¹ (by rw [B0, B1]; exact r) (by rw [B0, B1]; linear_combination h3)
      by_cases hb : φ g 0 1 ≠ 0 ∧ (φ g 0 1).natAbs < (φ g 0 0 - φ g 1 1).natAbs
      · rcases arith _ _ _ h3 hN hb.1 hb.2 with r | r
        · exact step (σ 1) (by rw [C0, C1]; exact r) (by rw [C0, C1]; linear_combination h3)
        · exact step (σ 1)⁻¹ (by rw [D0, D1]; exact r) (by rw [D0, D1]; linear_combination h3)
      exact fin hc hb)

theorem eq_one_of_chi_two {g : BraidGroup 2} (hw : expSum g = 0)
    (h : chi (tL : (LaurentPolynomial ℤ)ˣ) g = 2) : g = 1 := by
  refine eq_one_of_chi_two_aux _ g le_rfl hw ?_ h
  have h2 := burau_specialise evNeg evNeg_tL g
  have h3 : ∀ i j, evNeg (en tL g i j) = φ g i j := fun i j =>
    congrArg (fun U => (Units.val U) i j) h2
  have h4 := congrArg evNeg h
  simpa only [chi, map_add, h3, map_ofNat] using h4

/-! ### The factor `(t - 1)⁴` -/

/-- `(t - 1)⁴ t⁻²`. -/
noncomputable def W : LaurentPolynomial ℤ := T 2 - 4 * T 1 + 6 - 4 * T (-1) + T (-2)

theorem W_eq : W = (T 1 - 1) ^ 4 * T (-2) := by
  have h1 : (T 2 : LaurentPolynomial ℤ) = T 1 ^ 2 := by rw [T_pow]; norm_num
  have h2 : (T (-2) : LaurentPolynomial ℤ) = T (-1) ^ 2 := by rw [T_pow]; norm_num
  have h3 : (T 1 : LaurentPolynomial ℤ) * T (-1) = 1 := by rw [← T_add]; simp
  rw [W, h1, h2]
  linear_combination (-(T 1 ^ 3 * T (-1)) - T 1 ^ 2 + 4 * T 1 ^ 2 * T (-1) + 4 * T 1
    - 6 * T 1 * T (-1) - 6 + 4 * T (-1)) * h3

theorem W_ne_zero : W ≠ 0 := by
  intro h
  have := congrArg evNeg h
  have h1 : evNeg (T 1) = -1 := evNeg_tL
  rw [W_eq, map_mul, map_pow, map_sub, h1, map_one, map_zero] at this
  simp [evNeg] at this

theorem invert_W : invert W = W := by
  simp only [W, map_add, map_sub, map_mul, invert_T, map_ofNat, neg_neg]; ring

theorem dvd_entry {w : Word} (h : run w = St.init) :
    (T 1 - 1 : LaurentPolynomial ℤ) ^ 2 ∣ en tL (eval w) 0 0 - 1 ∧
    (T 1 - 1 : LaurentPolynomial ℤ) ^ 2 ∣ en tL (eval w) 0 1 ∧
    (T 1 - 1 : LaurentPolynomial ℤ) ^ 2 ∣ en tL (eval w) 1 0 ∧
    (T 1 - 1 : LaurentPolynomial ℤ) ^ 2 ∣ en tL (eval w) 1 1 - 1 := by
  let I := Ideal.span {(T 1 - 1 : LaurentPolynomial ℤ) ^ 2}
  let f := Ideal.Quotient.mk I
  have hf : ∀ x, f x = 0 → (T 1 - 1 : LaurentPolynomial ℤ) ^ 2 ∣ x := fun x hx =>
    Ideal.mem_span_singleton.mp (Ideal.Quotient.eq_zero_iff_mem.mp hx)
  have e2 : (((Units.map f.toMonoidHom tL : _ˣ) : LaurentPolynomial ℤ ⧸ I) - 1) ^ 2 = 0 := by
    show (f (T 1) - 1) ^ 2 = 0
    rw [← map_one f, ← map_sub, ← map_pow]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self _)
  obtain ⟨a, b, c, d⟩ := first_order _ e2 h
  refine ⟨hf _ ?_, hf _ ?_, hf _ ?_, hf _ ?_⟩
  · rw [map_sub, en_map, a, map_one, sub_self]
  · rw [en_map, b]
  · rw [en_map, c]
  · rw [map_sub, en_map, d, map_one, sub_self]

/-- For a linking-free braid, `χ = 2 + (t - 1)⁴ t⁻² E` with `E` unchanged under `t ↦ t⁻¹`. -/
theorem chi_factor {w : Word} (h : run w = St.init) :
    ∃ E : LaurentPolynomial ℤ, chi tL (eval w) = 2 + W * E ∧ ∀ n, E.coeff (-n) = E.coeff n := by
  have hw : expSum (eval w) = 0 := by rw [expSum_word, h]; rfl
  obtain ⟨⟨A, hA⟩, ⟨B, hB⟩, ⟨C', hC⟩, ⟨D, hD⟩⟩ := dvd_entry h
  have hdet := dt_zero (tL : (LaurentPolynomial ℤ)ˣ) hw
  rw [dt, hB, hC, eq_add_of_sub_eq hA, eq_add_of_sub_eq hD] at hdet
  have hT : (T (-2) : LaurentPolynomial ℤ) * T 2 = 1 := by rw [← T_add]; simp
  have hchi : chi tL (eval w) = 2 + W * (-(A * D - B * C') * T 2) := by
    rw [chi, eq_add_of_sub_eq hA, eq_add_of_sub_eq hD, W_eq]
    linear_combination hdet + (T 1 - 1) ^ 4 * (A * D - B * C') * hT
  refine ⟨_, hchi, fun n => ?_⟩
  rw [← invert_apply]
  refine congrArg (fun f : LaurentPolynomial ℤ => f.coeff n) ?_
  refine mul_left_cancel₀ W_ne_zero ?_
  have := reciprocal hw
  rw [hchi, map_add, map_mul, invert_W, map_ofNat] at this
  exact add_left_cancel this

/-- At a primitive cube root of one `χ = 2`, `W = 9` and `t + 1 + t⁻¹ = 0`. So if
`E = a (t + 1 + t⁻¹) + c`, then `c = 0`. -/
theorem const_zero {g : BraidGroup 2} (h : expSum g = 0) {a c : ℤ}
    (hc : chi tL g = 2 + W * (C a * (T 1 + 1 + T (-1)) + C c)) : c = 0 := by
  set N : ℕ := 9 * c.natAbs + 1 with hN
  set m : ℕ := N ^ 2 + N + 1 with hm
  have hz : ((N : ZMod m)) ^ 2 + (N : ZMod m) + 1 = 0 := by
    have : ((m : ℕ) : ZMod m) = 0 := ZMod.natCast_self m
    rw [← this, hm]; push_cast; ring
  let t : (ZMod m)ˣ := ⟨(N : ZMod m), -((N : ZMod m) + 1),
    by linear_combination (-1 : ZMod m) * hz, by linear_combination (-1 : ZMod m) * hz⟩
  let f : LaurentPolynomial ℤ →+* ZMod m := eval₂ (Int.castRingHom (ZMod m)) t
  have ft : Units.map f.toMonoidHom tL = t := by
    apply Units.ext
    show f (T 1) = t
    simp [f]
  have h1 := congrArg f hc
  have h2 : f (chi tL g) = 2 := by rw [chi_map, ft]; exact chi_root t hz h
  have h3 : f (T 1) = (N : ZMod m) := by simp [f, t]
  have h4 : f (T (-1)) = -((N : ZMod m) + 1) := by simp [f, t]
  have h5 : f (C c) = (c : ZMod m) := by simp [f]
  have h0 : f (T 1 + 1 + T (-1)) = 0 := by rw [map_add, map_add, h3, h4, map_one]; ring
  have h6 : f (T 2) = (N : ZMod m) ^ 2 := by rw [← h3, ← map_pow, T_pow]; norm_num
  have h7 : f (T (-2)) = ((N : ZMod m) + 1) ^ 2 := by
    rw [← neg_sq, ← h4, ← map_pow, T_pow]; norm_num
  rw [h2, map_add, map_mul, map_add, map_mul, h0, mul_zero, zero_add, h5, W] at h1
  simp only [map_add, map_sub, map_mul, map_ofNat, h3, h4, h6, h7] at h1
  have h8 : ((9 * c : ℤ) : ZMod m) = 0 := by
    push_cast; linear_combination (-1 : ZMod m) * h1 - 2 * (c : ZMod m) * hz
  have h9 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h8
  have h10 : (9 * c).natAbs < m := by
    have : (9 * c).natAbs = 9 * c.natAbs := by omega
    have : 0 ≤ N ^ 2 := Nat.zero_le _
    omega
  have := Int.eq_zero_of_abs_lt_dvd h9 (by rw [Int.abs_eq_natAbs]; exact_mod_cast h10)
  omega

/-- For a non-trivial linking-free braid `E` has a highest term `tⁿ` with `n ≥ 1`, and the scaled trace
has degree at least `2n + 6`. -/
theorem top_term {w : Word} (h : run w = St.init) (h1 : eval w ≠ 1) :
    ∃ (E : LaurentPolynomial ℤ) (n : ℤ), chi tL (eval w) = 2 + W * E ∧
      (∀ m, E.coeff (-m) = E.coeff m) ∧
      1 ≤ n ∧ E.coeff n ≠ 0 ∧ (∀ m, n < m → E.coeff m = 0) ∧
      ((2 * n + 6 : ℤ) : WithBot ℤ) ≤ (trace qL (eval w)).degree := by
  have hw : expSum (eval w) = 0 := by rw [expSum_word, h]; rfl
  obtain ⟨E, hE, sym⟩ := chi_factor h
  obtain ⟨n, hn1, hn, htop⟩ : ∃ n : ℤ, 1 ≤ n ∧ E.coeff n ≠ 0 ∧ ∀ m, n < m → E.coeff m = 0 := by
    have hne : E.coeff.support.Nonempty := by
      rw [Finsupp.support_nonempty_iff]
      intro hE0
      have hEzero : E = 0 := by
        ext m
        exact congrArg (fun g : ℤ →₀ ℤ => g m) hE0
      exact h1 (eq_one_of_chi_two hw (by rw [hE, hEzero, mul_zero, add_zero]))
    refine ⟨E.coeff.support.max' hne, ?_, Finsupp.mem_support_iff.mp (Finset.max'_mem _ hne), ?_⟩
    · by_contra hlt
      have hz : ∀ m : ℤ, 1 ≤ m → E.coeff m = 0 := by
        intro m hm
        by_contra h0
        have := Finset.le_max' E.coeff.support m (Finsupp.mem_support_iff.mpr h0)
        omega
      have hc : E = C (E.coeff 0) := by
        ext m
        rw [ap_C]
        split_ifs with h0
        · rw [← h0]
        · rcases lt_or_gt_of_ne h0 with h2 | h2
          · exact hz m (by omega)
          · rw [← sym]; exact hz _ (by omega)
      have := const_zero (a := 0) (c := E.coeff 0) hw (by rw [hE, map_zero, zero_mul, zero_add, ← hc])
      rw [this, map_zero] at hc
      exact h1 (eq_one_of_chi_two hw (by rw [hE, hc, mul_zero, add_zero]))
    · intro m hm
      by_contra h0
      have := Finset.le_max' E.coeff.support m (Finsupp.mem_support_iff.mpr h0)
      omega
  have hcoef : (shifted (eval w)).coeff (n + 2) = E.coeff n := by
    have e : shifted (eval w) = T 0 * C 2 + T 1 + T (-1) + (T 2 * E - T 1 * (4 * E) + T 0 * (6 * E)
        - T (-1) * (4 * E) + T (-2) * E) := by
      rw [shifted, hE, W, T_zero]; simp only [map_ofNat]; ring
    have m4 : ∀ m, (4 * E : LaurentPolynomial ℤ).coeff m = 4 * E.coeff m := fun m => by
      rw [← ap_C_mul, map_ofNat]
    have m6 : ∀ m, (6 * E : LaurentPolynomial ℤ).coeff m = 6 * E.coeff m := fun m => by
      rw [← ap_C_mul, map_ofNat]
    rw [e]
    simp only [ap_add, ap_sub, T_mul_apply, m4, m6, ap_T, ap_C]
    rw [htop (n + 2 - 1) (by omega), htop (n + 2 - 0) (by omega), htop (n + 2 - -1) (by omega),
      htop (n + 2 - -2) (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega),
      show n + 2 - 2 = n by ring]
    ring
  have h2 : (trace qL (eval w)).coeff (2 * (n + 2) + 2) = E.coeff n := by
    rw [trace_shifted hw, T_mul_apply, ← hcoef, ← shifted_symm hw, ← sqInvSub_coeff (shifted (eval w)),
      show 2 * (n + 2) + 2 - 2 = -2 * -(n + 2) by ring]
  refine ⟨E, n, hE, sym, hn1, hn, htop, ?_⟩
  rw [show 2 * n + 6 = 2 * (n + 2) + 2 by ring]
  exact Finset.le_max (Finsupp.mem_support_iff.mpr (by rw [h2]; exact hn))

/-- **The bound.** A non-trivial pure three-strand braid with every pairwise linking number zero has
scaled trace of degree at least `8`. The scaling factor `(q² + 1)²` has degree `4`, so its action is
at least `4`. -/
theorem linkingFree_action {w : Word} (h : run w = St.init) (h1 : eval w ≠ 1) :
    ((8 : ℤ) : WithBot ℤ) ≤ (trace qL (eval w)).degree := by
  obtain ⟨E, n, -, -, hn, -, -, hd⟩ := top_term h h1
  exact (WithBot.coe_le_coe.mpr (by omega)).trans hd

/-! ### The core has exactly this action -/

theorem chi_cube {R : Type*} [CommRing R] (t : Rˣ) {g : BraidGroup 2} (h : dt t g = 1) :
    chi t (g ^ 3) = chi t g ^ 3 - 3 * chi t g := by
  rw [show g ^ 3 = g * g * g by rw [pow_succ, pow_two]]
  simp only [chi, en_mul]
  rw [dt] at h
  linear_combination (-3 * (en t g 0 0 + en t g 1 1)) * h

/-- Two letters on different generators with opposite signs, three times over. -/
theorem core_degree {g : BraidGroup 2} (hw : expSum g = 0)
    (h : chi (tL : (LaurentPolynomial ℤ)ˣ) g = 1 - T 1 - T (-1)) :
    (trace qL (g ^ 3)).degree = ((8 : ℤ) : WithBot ℤ) := by
  have hw3 : expSum (g ^ 3) = 0 := by
    rw [show g ^ 3 = g * g * g by rw [pow_succ, pow_two], expSum_mul, expSum_mul, hw]; rfl
  have h3 : (T 1 : LaurentPolynomial ℤ) * T (-1) = 1 := by rw [← T_add]; simp
  have e : shifted (g ^ 3) = -T 3 + 3 * T 2 - 2 * T 1 + 4 - 2 * T (-1) + 3 * T (-2) - T (-3) := by
    rw [shifted, chi_cube _ (dt_zero _ hw), h]
    have p2 : (T 2 : LaurentPolynomial ℤ) = T 1 ^ 2 := by rw [T_pow]; norm_num
    have p3 : (T 3 : LaurentPolynomial ℤ) = T 1 ^ 3 := by rw [T_pow]; norm_num
    have m2 : (T (-2) : LaurentPolynomial ℤ) = T (-1) ^ 2 := by rw [T_pow]; norm_num
    have m3 : (T (-3) : LaurentPolynomial ℤ) = T (-1) ^ 3 := by rw [T_pow]; norm_num
    rw [p2, p3, m2, m3]
    linear_combination (6 - 3 * T 1 - 3 * T (-1)) * h3
  have e2 : trace qL (g ^ 3) = T 8 * C (-1) + T 6 * C 3 + T 4 * C (-2) + T 2 * C 4 + T 0 * C (-2)
      + T (-2) * C 3 + T (-4) * C (-1) := by
    rw [trace_shifted hw3, e]
    simp only [map_add, map_sub, map_neg, map_mul, sqInvSub_T, map_ofNat, map_one, mul_add, mul_sub]
    have f : ∀ j k : ℤ, j = k + 2 → (T j : LaurentPolynomial ℤ) = T 2 * T k := fun j k h => by
      rw [← T_add]; congr 1; omega
    rw [f 8 (2 * 3) (by norm_num), f 6 (2 * 2) (by norm_num), f 4 (2 * 1) (by norm_num),
      f 0 (2 * -1) (by norm_num), f (-2) (2 * -2) (by norm_num), f (-4) (2 * -3) (by norm_num)]
    ring
  rw [e2]
  refine degree_eq_of_top ?_ ?_
  · simp only [ap_add, T_mul_apply, ap_C]; norm_num
  · intro m hm
    simp only [ap_add, T_mul_apply, ap_C]
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega),
      if_neg (by omega), if_neg (by omega), if_neg (by omega)]
    norm_num

/-- **The four alternating words of six letters have action exactly `4`.** The first is the Borromean
core `(σ₀σ₁⁻¹)³`. -/
theorem core_action : ∀ w ∈ borOrbit, (trace qL (eval w)).degree = ((8 : ℤ) : WithBot ℤ) := by
  have t1 : ((tL : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T 1 := rfl
  have t2 : ((tL⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T (-1) := rfl
  have h3 : (T 1 : LaurentPolynomial ℤ) * T (-1) = 1 := by rw [← T_add]; simp
  have hs : ∀ i j : Fin 2, expSum (σ i * (σ j)⁻¹ : BraidGroup 2) = 0 ∧
      expSum ((σ i)⁻¹ * σ j : BraidGroup 2) = 0 := fun i j => by
    constructor <;> rw [expSum_mul, expSum_inv, expSum_σ, expSum_σ] <;> rfl
  have c1 := core_degree (hs 0 1).1 (by
    simp only [chi, en_mul, en_s0, en_s1i, t1, t2]; ring)
  have c2 := core_degree (hs 1 0).2 (by
    simp only [chi, en_mul, en_s0, en_s1i, t1, t2]; ring)
  have c3 := core_degree (hs 0 1).2 (by
    simp only [chi, en_mul, en_s0i, en_s1, t1, t2]; linear_combination h3)
  have c4 := core_degree (hs 1 0).1 (by
    simp only [chi, en_mul, en_s0i, en_s1, t1, t2]; linear_combination h3)
  intro w hw
  simp only [borOrbit, List.mem_cons, List.not_mem_nil, or_false] at hw
  rcases hw with rfl | rfl | rfl | rfl
  · convert c1 using 3; simp [eval, evalLetter, a, b, a', b', pow_succ]; group
  · convert c2 using 3; simp [eval, evalLetter, a, b, a', b', pow_succ]; group
  · convert c3 using 3; simp [eval, evalLetter, a, b, a', b', pow_succ]; group
  · convert c4 using 3; simp [eval, evalLetter, a, b, a', b', pow_succ]; group

/-! ### At `t = i` the trace is bounded -/

/-- The unit `i` of `ℤ[i]`. -/
def iU : GaussianIntˣ := ⟨⟨0, 1⟩, ⟨0, -1⟩, by decide, by decide⟩

/-- The Hermitian form `|x|² + |y|² + Re((1 + i) x̄ y)` on a pair of Gaussian integers. -/
def herm (x y : GaussianInt) : ℤ :=
  x.re ^ 2 + x.im ^ 2 + y.re ^ 2 + y.im ^ 2
    + (x.re * y.re + x.im * y.im - x.re * y.im + x.im * y.re)

/-- **At `t = i` each row of the Burau matrix has form value `1`.** -/
theorem herm_row (g : BraidGroup 2) (j : Fin 2) : herm (en iU g j 0) (en iU g j 1) = 1 := by
  induction g using word_induction with
  | one =>
    fin_cases j <;> simp [herm, en_one]
  | h0 g ih | h1 g ih | h0i g ih | h1i g ih =>
    refine Eq.trans ?_ ih
    simp only [en_mul, en_s0, en_s1, en_s0i, en_s1i, herm, iU, Units.inv_mk, Zsqrtd.re_add,
      Zsqrtd.im_add, Zsqrtd.re_mul, Zsqrtd.im_mul, Zsqrtd.re_neg, Zsqrtd.im_neg, Zsqrtd.re_one,
      Zsqrtd.im_one, Zsqrtd.re_zero, Zsqrtd.im_zero]
    ring

/-- The form is positive definite: on a pair of value `1` every coordinate is `-1`, `0` or `1`. -/
theorem herm_bound {x y : GaussianInt} (h : herm x y = 1) :
    (-1 ≤ x.re ∧ x.re ≤ 1) ∧ (-1 ≤ y.re ∧ y.re ≤ 1) := by
  unfold herm at h
  have hx : x.re ^ 2 + x.im ^ 2 ≤ 2 := by
    nlinarith [sq_nonneg (y.re - y.im + x.re), sq_nonneg (y.re + y.im + x.im)]
  have hy : y.re ^ 2 + y.im ^ 2 ≤ 2 := by
    nlinarith [sq_nonneg (x.re + x.im + y.re), sq_nonneg (x.im - x.re + y.im)]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> nlinarith [sq_nonneg x.im, sq_nonneg y.im]

/-- At `t = i` the trace of every braid has real part between `-2` and `2`. -/
theorem chi_i_bound (g : BraidGroup 2) : -2 ≤ (chi iU g).re ∧ (chi iU g).re ≤ 2 := by
  have h0 := (herm_bound (herm_row g 0)).1
  have h1 := (herm_bound (herm_row g 1)).2
  rw [chi, Zsqrtd.re_add]
  omega

/-! ### Action four -/

/-- The trace of the core, `2 - (t - 1)⁴ t⁻² (t + 1 + t⁻¹)`. -/
theorem chi_core : chi tL (eval [a, b', a, b', a, b']) = 2 + W * (C (-1) * (T 1 + 1 + T (-1))) := by
  have h3 : (T 1 : LaurentPolynomial ℤ) * T (-1) = 1 := by rw [← T_add]; simp
  have p2 : (T 2 : LaurentPolynomial ℤ) = T 1 ^ 2 := by rw [T_pow]; norm_num
  have m2 : (T (-2) : LaurentPolynomial ℤ) = T (-1) ^ 2 := by rw [T_pow]; norm_num
  have t1 : ((tL : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T 1 := rfl
  have t2 : ((tL⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T (-1) := rfl
  have e : eval [a, b', a, b', a, b'] = V ^ 3 := by
    simp [eval, evalLetter, V, pow_succ, mul_assoc]
  rw [e, chi_cube _ (dt_zero _ exponentSum_V), chi_V, t1, t2, W, p2, m2, map_neg, map_one]
  linear_combination (-2 - 2 * T 1 - 2 * T (-1)) * h3

/-- **Action four forces the trace of the core.** -/
theorem chi_eq_core {w : Word} (h : run w = St.init) (h1 : eval w ≠ 1)
    (h8 : (trace qL (eval w)).degree = ((8 : ℤ) : WithBot ℤ)) :
    chi tL (eval w) = chi tL (eval [a, b', a, b', a, b']) := by
  have hw : expSum (eval w) = 0 := by rw [expSum_word, h]; rfl
  obtain ⟨E, n, hE, sym, hn1, hn, htop, hd⟩ := top_term h h1
  rw [h8] at hd
  obtain rfl : n = 1 := by
    have := WithBot.coe_le_coe.mp hd
    omega
  have hform : E = C (E.coeff 1) * (T 1 + 1 + T (-1)) + C (E.coeff 0 - E.coeff 1) := by
    ext m
    rw [ap_add, ap_C_mul, ap_add, ap_add, ap_T, ap_T, ← T_zero, ap_T, ap_C]
    rcases lt_trichotomy m 0 with hm | rfl | hm
    · rcases eq_or_ne m (-1) with rfl | hm1
      · rw [sym]; norm_num
      · rw [← sym, htop (-m) (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega),
          if_neg (by omega)]
        ring
    · norm_num
    · rcases eq_or_ne m 1 with rfl | hm1
      · norm_num
      · rw [htop m (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega),
          if_neg (by omega)]
        ring
  have hc := const_zero hw (hform ▸ hE)
  rw [hc, map_zero, add_zero] at hform
  let f : LaurentPolynomial ℤ →+* GaussianInt := eval₂ (Int.castRingHom GaussianInt) iU
  have ft : Units.map f.toMonoidHom tL = iU := by
    apply Units.ext
    show f (T 1) = iU
    simp [f]
  have h3 : f (T 1) = ⟨0, 1⟩ := congrArg Units.val ft
  have h4 : f (T (-1)) = ⟨0, -1⟩ := by simp [f]; rfl
  have h6 : f (T 2) = -1 := by
    rw [show (T 2 : LaurentPolynomial ℤ) = T 1 ^ 2 by rw [T_pow]; norm_num, map_pow, h3]; decide
  have h7 : f (T (-2)) = -1 := by
    rw [show (T (-2) : LaurentPolynomial ℤ) = T (-1) ^ 2 by rw [T_pow]; norm_num, map_pow, h4]
    decide
  have hW : f W = 4 := by
    simp only [W, map_add, map_sub, map_mul, map_ofNat, h3, h4, h6, h7]; decide
  have hS : f (T 1 + 1 + T (-1)) = 1 := by
    simp only [map_add, map_one, h3, h4]; decide
  have h5 : f (C (E.coeff 1)) = ((E.coeff 1 : ℤ) : GaussianInt) := by simp [f]
  have key : chi iU (eval w) = ((2 + 4 * E.coeff 1 : ℤ) : GaussianInt) := by
    rw [← ft, ← chi_map, hE, hform, map_add, map_mul, map_mul, hW, hS, ← hform, h5, map_ofNat]
    push_cast; ring
  have hb := chi_i_bound (eval w)
  rw [key, Zsqrtd.re_intCast] at hb
  have ha : E.coeff 1 = -1 := by omega
  rw [ha] at hform
  rw [hE, chi_core, ← hform]

/-- At `t = -1` the Burau trace is the trace in `SL(2, ℤ)`. -/
theorem φ_trace (g : BraidGroup 2) : evNeg (chi tL g) = φ g 0 0 + φ g 1 1 := by
  have h : ∀ i j, evNeg (en tL g i j) = φ g i j := fun i j =>
    congrArg (fun U => (Units.val U) i j) (burau_specialise evNeg evNeg_tL g)
  rw [chi, map_add, h, h]

/-- Braids with the same trace over `ℤ[t, t⁻¹]` have the same trace at `t = i`. -/
theorem chi_iU_of_eq {g h : BraidGroup 2} (e : chi tL g = chi tL h) : chi iU g = chi iU h := by
  let f : LaurentPolynomial ℤ →+* GaussianInt := eval₂ (Int.castRingHom GaussianInt) iU
  have ft : Units.map f.toMonoidHom tL = iU := by
    apply Units.ext
    show f (T 1) = iU
    simp [f]
  rw [← ft, ← chi_map, ← chi_map, e]

/-- At `t = i` the trace of the core is `-2`. -/
theorem chi_i_core : chi iU (eval [a, b', a, b', a, b']) = -2 := by
  simp only [eval, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, evalLetter, chi,
    en_mul, en_one]
  decide

/-- At `t = i` the fourth powers of the letters act as `1`, so every rotation of `R⁴L⁴` has
trace `2`. -/
theorem chi_i_r4l4 : ∀ u ∈ r4l4, chi iU (eval (toWord u)) = 2 := by
  intro u hu
  simp only [r4l4, List.mem_cons, List.not_mem_nil, or_false] at hu
  rcases hu with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    (simp only [toWord, eval, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil,
      evalLetter, chi, en_mul, en_one, en_s0, if_true, Bool.false_eq_true, if_false]
     decide)

/-- **The Borromean core is the linking-free braid of least action.** The action is the degree of
`trace qL` minus `4`, the degree of `(q² + 1)²`.
1. The core `(σ₀σ₁⁻¹)³` is pure, has every pairwise linking number zero, and has action `4`.
2. A non-trivial pure three-strand braid with every pairwise linking number zero has action at least
   `4`, and has action `4` exactly when it is conjugate to the core. -/
theorem borromean_core_least_action :
    (PureZeroLinking [a, b', a, b', a, b'] = true ∧
      (trace qL (eval [a, b', a, b', a, b'])).degree = ((8 : ℤ) : WithBot ℤ)) ∧
    (∀ w : Word, InB3Letters w → PureZeroLinking w = true → eval w ≠ 1 →
      ((8 : ℤ) : WithBot ℤ) ≤ (trace qL (eval w)).degree ∧
      ((trace qL (eval w)).degree = ((8 : ℤ) : WithBot ℤ) ↔
        IsConj (eval w) (eval [a, b', a, b', a, b']))) := by
  have core8 := core_action [a, b', a, b', a, b'] (by simp [borOrbit])
  have core0 : PureZeroLinking [a, b', a, b', a, b'] = true := by decide
  refine ⟨⟨core0, core8⟩, fun w _ hp h1 => ?_⟩
  have h : run w = St.init := by simpa [PureZeroLinking] using hp
  have hw : expSum (eval w) = 0 := by rw [expSum_word, h]; rfl
  refine ⟨linkingFree_action h h1, fun h8 => ?_, fun hc => ?_⟩
  · have hχ := chi_eq_core h h1 h8
    have h0 := writhe_eq_zero_of_pureZeroLinking w hp
    have h18 : φ (eval w) 0 0 + φ (eval w) 1 1 = 18 := by
      rw [← φ_trace, hχ, φ_trace]; decide
    rcases fibre_trace18 kernelIsDeltaFour positiveRepresentatives w h0
      ((Fin.sum_univ_two _).trans h18) with hc | ⟨u, hu, hc⟩
    · exact hc
    · have hi := chi_iU_of_eq hχ
      rw [chi_i_core, chi_conj iU hc, chi_i_r4l4 u hu] at hi
      exact absurd hi (by decide)
  · have e : expSum (eval [a, b', a, b', a, b']) = 0 := by rw [expSum_word]; decide
    rw [← core8, trace_shifted hw, trace_shifted e]
    simp only [shifted, chi_conj _ hc]

end QOU.BraidsAndKnots.BorromeanCoreLeastAction
