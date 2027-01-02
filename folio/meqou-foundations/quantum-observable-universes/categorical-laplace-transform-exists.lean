import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.CategoricalLaplaceExists — the categorical Laplace transform as a q-difference solution

Ring-first: `u = q`, `v = q⁻¹`, symmetric Jackson integers `[n]_q`, and chosen
inverses `w n = [n+1]_q⁻¹` (`w n * [n+1]_q = 1`); no fractions.

For an `R`-linear category `C`, an object `A`, a generator `X ∈ End A` and an
`R`-linear trace `tr : End A → T` (e.g. the Markov trace into `End 𝟙`), the
categorical Laplace transform of `f ∈ End A` is the formal power series in `s`

  `𝓛[f](s) = tr(exp_q(-sX) ∘ f) = Σₙ (-1)ⁿ a_n tr(Xⁿ ∘ f) sⁿ`,  `a_n = 1/[n]_q!`,

recorded here by its coefficient sequence `ℕ → T`. It is `R`-linear in `f`, has
value `tr f` at `s = 0`, satisfies the q-difference equation
`D_{q,s} 𝓛[f] = -𝓛[X ∘ f]`, and is the only assignment with these two
properties.

## References

- [leitner2026] §2-quantum-observable-universes/categorical-laplace-transform-exists
-/

namespace QOU.CategoricalLaplaceExists

open CategoryTheory

variable {R : Type*} [CommRing R]

/-- Symmetric Jackson integer `[n]_q = q^{n-1} + q^{n-3} + ⋯ + q^{1-n}`. -/
def qint (u v : R) : ℕ → R
  | 0 => 0
  | k + 1 => u ^ k + v * qint u v k

/-- Coefficients `a_n = 1/[n]_q!` of `exp_q`, given chosen inverses `w n = [n+1]_q⁻¹`. -/
def coef (w : ℕ → R) : ℕ → R
  | 0 => 1
  | n + 1 => w n * coef w n

variable {T : Type*} [AddCommGroup T] [Module R T]

/-- The Jackson derivative in `s` on coefficient sequences:
`D_q (Σ cₙ sⁿ) = Σ [n+1]_q c_{n+1} sⁿ`. -/
def Dq (u v : R) (c : ℕ → T) : ℕ → T := fun n => qint u v (n + 1) • c (n + 1)

variable {C : Type*} [Category C] [Preadditive C] [Linear R C] {A : C}

/-- The categorical Laplace transform `𝓛[f](s) = tr(exp_q(-sX) ∘ f)`, as the
coefficient sequence `n ↦ (-1)ⁿ a_n · tr(Xⁿ ∘ f)`. -/
def laplace (w : ℕ → R) (tr : End A →ₗ[R] T) (X : End A) (f : End A) : ℕ → T :=
  fun n => ((-1 : R) ^ n * coef w n) • tr (X ^ n * f)

/-- **The categorical Laplace transform: linearity, initial value, q-difference
equation, and uniqueness.**

With every `[n]_q` (`n ≥ 1`) invertible (`w n * [n+1]_q = 1`):
1. `f ↦ 𝓛[f]` is `R`-linear;
2. `𝓛[f](0) = tr f`;
3. `D_{q,s} 𝓛[f] = -𝓛[X ∘ f]`, the q-analogue of `d/ds 𝓛[f] = -𝓛[x f]`;
4. any assignment `Λ` of coefficient sequences with `Λ[g](0) = tr g` and
   `D_q Λ[g] = -Λ[X ∘ g]` for every `g` is `𝓛` (no linearity of `Λ` assumed). -/
-- Ref: [leitner2026] §2-quantum-observable-universes/categorical-laplace-transform-exists
theorem categorical_laplace_exists (u v : R) (w : ℕ → R)
    (hw : ∀ n, w n * qint u v (n + 1) = 1) (tr : End A →ₗ[R] T) (X : End A) :
    (∀ f g : End A, laplace w tr X (f + g) = laplace w tr X f + laplace w tr X g) ∧
    (∀ (c : R) (f : End A), laplace w tr X (c • f) = c • laplace w tr X f) ∧
    (∀ f : End A, laplace w tr X f 0 = tr f) ∧
    (∀ f : End A, Dq u v (laplace w tr X f) = -(laplace w tr X (X * f))) ∧
    (∀ Λ : End A → ℕ → T, (∀ g, Λ g 0 = tr g) →
      (∀ g, Dq u v (Λ g) = -(Λ (X * g))) → Λ = laplace w tr X) := by
  have hx : ∀ (n : ℕ) (g : End A), X ^ n * (X * g) = X ^ (n + 1) * g := by
    intro n g; rw [pow_succ, mul_assoc]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro f g
    funext n
    simp only [laplace, mul_add, map_add, smul_add, Pi.add_apply]
  · intro c f
    funext n
    show ((-1 : R) ^ n * coef w n) • tr (X ^ n * (c • f))
      = c • (((-1 : R) ^ n * coef w n) • tr (X ^ n * f))
    rw [Algebra.mul_smul_comm, map_smul, smul_comm]
  · intro f
    simp [laplace, coef]
  · intro f
    funext n
    show qint u v (n + 1) • (((-1 : R) ^ (n + 1) * coef w (n + 1)) • tr (X ^ (n + 1) * f))
      = -(((-1 : R) ^ n * coef w n) • tr (X ^ n * (X * f)))
    rw [hx, smul_smul, ← neg_smul]
    congr 1
    simp only [coef, pow_succ]
    linear_combination (-((-1 : R) ^ n * coef w n)) * hw n
  · intro Λ h0 hD
    funext g n
    induction n generalizing g with
    | zero => simp [h0, laplace, coef]
    | succ n ih =>
      have hc := congrFun (hD g) n
      simp only [Dq, Pi.neg_apply] at hc
      rw [ih (X * g)] at hc
      calc Λ g (n + 1) = (w n * qint u v (n + 1)) • Λ g (n + 1) := by rw [hw n, one_smul]
        _ = w n • -(laplace w tr X (X * g) n) := by rw [← smul_smul, hc]
        _ = laplace w tr X g (n + 1) := by
          show w n • -(((-1 : R) ^ n * coef w n) • tr (X ^ n * (X * g)))
            = ((-1 : R) ^ (n + 1) * coef w (n + 1)) • tr (X ^ (n + 1) * g)
          rw [hx, ← neg_smul, smul_smul]
          congr 1
          simp only [coef, pow_succ]
          ring

end QOU.CategoricalLaplaceExists
