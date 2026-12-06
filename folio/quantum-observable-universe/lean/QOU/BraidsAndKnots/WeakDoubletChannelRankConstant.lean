import Mathlib.Data.Real.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Projection
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Instances.Matrix

open LinearMap

namespace QOU.BraidsAndKnots.WeakDoublet

/-- The trace of an idempotent real matrix is a natural number (it is the rank). -/
theorem trace_idempotent_nat {m : ℕ} (P : Matrix (Fin m) (Fin m) ℝ) (h : P * P = P) :
    ∃ k : ℕ, Matrix.trace P = k := by
  have hf : IsIdempotentElem (Matrix.toLin' P) := by
    show Matrix.toLin' P * Matrix.toLin' P = Matrix.toLin' P
    rw [Module.End.mul_eq_comp, ← Matrix.toLin'_mul, h]
  have ht := hf.isProj_range.trace
  refine ⟨Module.finrank ℝ (range (Matrix.toLin' P)), ?_⟩
  rw [← ht, LinearMap.trace_eq_matrix_trace ℝ (Pi.basisFun ℝ (Fin m)),
    LinearMap.toMatrix_eq_toMatrix', LinearMap.toMatrix'_toLin']

/-- A continuous natural-number-valued real function on a preconnected space is constant. -/
theorem constant_of_continuous_nat {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    (f : X → ℝ) (hf : Continuous f) (hn : ∀ x, ∃ k : ℕ, f x = k) (a b : X) : f a = f b := by
  have key : ∀ a b : X, ¬ f a < f b := by
    intro a b hab
    obtain ⟨m, hm⟩ := hn a
    obtain ⟨k, hk⟩ := hn b
    have hmem : f a + 1 / 2 ∈ Set.Icc (f a) (f b) := by
      have : (m : ℝ) < k := hm ▸ hk ▸ hab
      have : m + 1 ≤ k := by exact_mod_cast (by exact_mod_cast this : m < k)
      have h1 : (m : ℝ) + 1 ≤ k := by exact_mod_cast this
      constructor <;> linarith
    obtain ⟨x, -, hx⟩ := (isPreconnected_univ (α := X)).intermediate_value
      (Set.mem_univ a) (Set.mem_univ b) hf.continuousOn hmem
    obtain ⟨j, hj⟩ := hn x
    have e : (j : ℝ) = m + 1 / 2 := by rw [← hj, hx, hm]
    rcases Nat.lt_or_ge m j with h | h
    · have : (m : ℝ) + 1 ≤ j := by exact_mod_cast h
      linarith
    · have : (j : ℝ) ≤ m := by exact_mod_cast h
      linarith
  rcases lt_trichotomy (f a) (f b) with h | h | h
  · exact absurd h (key a b)
  · exact h
  · exact absurd h (key b a)

/-- Process explanation of rank-naturality: a continuous family of idempotent channel
projectors on a preconnected parameter space has constant rank. -/
theorem channel_rank_constant {X : Type*} [TopologicalSpace X] [PreconnectedSpace X] {m : ℕ}
    (P : X → Matrix (Fin m) (Fin m) ℝ) (hc : Continuous P) (hP : ∀ x, P x * P x = P x)
    (a b : X) : Matrix.trace (P a) = Matrix.trace (P b) :=
  constant_of_continuous_nat (fun x => Matrix.trace (P x)) (hc.matrix_trace)
    (fun x => trace_idempotent_nat (P x) (hP x)) a b



/-- Rank-naturality along a continuous family: if the symmetric and antisymmetric channel
projectors `Pp x`, `Pm x` of the fibre braiding depend continuously on `x` in a preconnected
parameter space, and at one point `x₀` (the classical limit) their traces are `s` and `r`
with `s + r = n²`, `s - r = n`, then the same holds at every `x`. -/
theorem rank_naturality_along_family {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    {n s r : ℕ} (Pp Pm : X → Matrix (Fin (n ^ 2)) (Fin (n ^ 2)) ℝ)
    (hp : Continuous Pp) (hm : Continuous Pm)
    (hpp : ∀ x, Pp x * Pp x = Pp x) (hmm : ∀ x, Pm x * Pm x = Pm x)
    (x₀ : X) (hs : Matrix.trace (Pp x₀) = s) (hr : Matrix.trace (Pm x₀) = r)
    (hspan : s + r = n ^ 2) (hsigned : (s : ℤ) - r = n) (x : X) :
    Matrix.trace (Pp x) = s ∧ Matrix.trace (Pm x) = r ∧ s + r = n ^ 2 ∧ (s : ℤ) - r = n :=
  ⟨(channel_rank_constant Pp hp hpp x x₀).trans hs,
   (channel_rank_constant Pm hm hmm x x₀).trans hr, hspan, hsigned⟩

end QOU.BraidsAndKnots.WeakDoublet
