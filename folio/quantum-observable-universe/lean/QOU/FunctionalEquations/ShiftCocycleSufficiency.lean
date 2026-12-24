import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Tactic.Group

/-!
# Sufficiency of the cocycle condition on a free `ℤ²`-orbit (layer L5)

`ShiftCocycle.lean` proves the **necessary** direction: if `f(σx) = A x · f x` and
`f(τx) = B x · f x` with `στ = τσ`, then `A(τx) B(x) = B(σx) A(x)`. This file proves the converse
on the model free orbit `ℤ × ℤ` with `σ(m,n) = (m+1,n)`, `τ(m,n) = (m,n+1)`:

**`exists_solution`**: for an abelian group `G` and multipliers `A B : ℤ × ℤ → G` with
`A(m,n+1) B(m,n) = B(m+1,n) A(m,n)`, there is `f : ℤ × ℤ → G` with `f(m+1,n) = A(m,n) f(m,n)` and
`f(m,n+1) = B(m,n) f(m,n)`.

Any free orbit of a commuting pair `(σ, τ)` is isomorphic to this model, so this is the
sufficiency statement on a free `ℤ²`-orbit; it is the discrete Poincaré lemma for `ℤ²`.

What it means for the constant-multiplier line bundle on `𝔾_m/q^ℤ` (the Tate curve): for constant
multipliers `A, B` the cocycle condition is automatic in an abelian group, so a simultaneous
solution on the orbit always exists; the content is on non-free orbits and in analytic
regularity, neither of which is addressed here. No claim about `E_q` is made.

Sorry-free, generic over an abelian group, no empirical input.
-/

namespace QOU.ShiftCocycle

variable {G : Type*} [CommGroup G]

/-- `up a k = a (k-1) ⋯ a 0`. -/
def up (a : ℤ → G) : ℕ → G
  | 0 => 1
  | k + 1 => a k * up a k

/-- `down a k = a(-1)⁻¹ ⋯ a(-k)⁻¹`. -/
def down (a : ℤ → G) : ℕ → G
  | 0 => 1
  | k + 1 => (a (-((k + 1 : ℕ) : ℤ)))⁻¹ * down a k

/-- Signed prefix product: `pp a 0 = 1` and `pp a (n+1) = a n * pp a n` for all `n : ℤ`. -/
def pp (a : ℤ → G) : ℤ → G
  | Int.ofNat k => up a k
  | Int.negSucc k => down a (k + 1)

theorem pp_succ (a : ℤ → G) (n : ℤ) : pp a (n + 1) = a n * pp a n := by
  rcases n with k | k
  · rfl
  · cases k with
    | zero =>
      show pp a 0 = a (-1) * down a 1
      simp [pp, up, down]
    | succ k =>
      have h : Int.negSucc (k + 1) + 1 = Int.negSucc k := rfl
      rw [h]
      show down a (k + 1) = a (Int.negSucc (k + 1)) * down a (k + 2)
      have : (Int.negSucc (k + 1) : ℤ) = -((k + 2 : ℕ) : ℤ) := by
        simp [Int.negSucc_eq]; ring
      rw [this]
      show _ = _ * ((a (-((k + 2 : ℕ) : ℤ)))⁻¹ * down a (k + 1))
      rw [← mul_assoc, mul_inv_cancel, one_mul]

theorem pp_zero (a : ℤ → G) : pp a 0 = 1 := rfl

/-- The telescoping identity: the second shift of the `B`-column products is controlled by `A`. -/
theorem tele (A B : ℤ × ℤ → G) (hc : ∀ m n : ℤ, A (m, n + 1) * B (m, n) = B (m + 1, n) * A (m, n))
    (m n : ℤ) :
    pp (fun k => B (m + 1, k)) n * A (m, 0) = pp (fun k => B (m, k)) n * A (m, n) := by
  have step : ∀ n : ℤ,
      (pp (fun k => B (m + 1, k)) (n + 1) * A (m, 0) =
        pp (fun k => B (m, k)) (n + 1) * A (m, n + 1)) ↔
      (pp (fun k => B (m + 1, k)) n * A (m, 0) = pp (fun k => B (m, k)) n * A (m, n)) := by
    intro n
    rw [pp_succ, pp_succ]
    have h := hc m n
    constructor
    · intro h1
      have h2 : B (m + 1, n) * (pp (fun k => B (m + 1, k)) n * A (m, 0)) =
          B (m + 1, n) * (pp (fun k => B (m, k)) n * A (m, n)) := by
        calc _ = B (m + 1, n) * pp (fun k => B (m + 1, k)) n * A (m, 0) := by ac_rfl
          _ = B (m, n) * pp (fun k => B (m, k)) n * A (m, n + 1) := h1
          _ = (A (m, n + 1) * B (m, n)) * pp (fun k => B (m, k)) n := by ac_rfl
          _ = (B (m + 1, n) * A (m, n)) * pp (fun k => B (m, k)) n := by rw [h]
          _ = _ := by ac_rfl
      exact mul_left_cancel h2
    · intro h1
      calc B (m + 1, n) * pp (fun k => B (m + 1, k)) n * A (m, 0)
          = B (m + 1, n) * (pp (fun k => B (m + 1, k)) n * A (m, 0)) := by ac_rfl
        _ = B (m + 1, n) * (pp (fun k => B (m, k)) n * A (m, n)) := by rw [h1]
        _ = (B (m + 1, n) * A (m, n)) * pp (fun k => B (m, k)) n := by ac_rfl
        _ = (A (m, n + 1) * B (m, n)) * pp (fun k => B (m, k)) n := by rw [h]
        _ = _ := by ac_rfl
  induction n using Int.induction_on with
  | zero => simp [pp_zero]
  | succ i ih => exact (step i).2 ih
  | pred i ih =>
    have := (step (-(i : ℤ) - 1)).1
    rw [show -(i : ℤ) - 1 + 1 = -(i : ℤ) by ring] at this
    exact this ih

/-- **Sufficiency on a free `ℤ²`-orbit.** -/
theorem exists_solution (A B : ℤ × ℤ → G)
    (hc : ∀ m n : ℤ, A (m, n + 1) * B (m, n) = B (m + 1, n) * A (m, n)) :
    ∃ f : ℤ × ℤ → G, (∀ m n : ℤ, f (m + 1, n) = A (m, n) * f (m, n)) ∧
      (∀ m n : ℤ, f (m, n + 1) = B (m, n) * f (m, n)) := by
  refine ⟨fun x => pp (fun k => A (k, 0)) x.1 * pp (fun k => B (x.1, k)) x.2, ?_, ?_⟩
  · intro m n
    show pp (fun k => A (k, 0)) (m + 1) * pp (fun k => B (m + 1, k)) n =
      A (m, n) * (pp (fun k => A (k, 0)) m * pp (fun k => B (m, k)) n)
    rw [pp_succ]
    have := tele A B hc m n
    calc A (m, 0) * pp (fun k => A (k, 0)) m * pp (fun k => B (m + 1, k)) n
        = pp (fun k => A (k, 0)) m * (pp (fun k => B (m + 1, k)) n * A (m, 0)) := by ac_rfl
      _ = pp (fun k => A (k, 0)) m * (pp (fun k => B (m, k)) n * A (m, n)) := by rw [this]
      _ = _ := by ac_rfl
  · intro m n
    show pp (fun k => A (k, 0)) m * pp (fun k => B (m, k)) (n + 1) =
      B (m, n) * (pp (fun k => A (k, 0)) m * pp (fun k => B (m, k)) n)
    rw [pp_succ]; ac_rfl

end QOU.ShiftCocycle
