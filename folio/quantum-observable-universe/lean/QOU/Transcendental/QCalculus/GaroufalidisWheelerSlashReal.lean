import QCalculus.GaroufalidisWheelerSlash
import Mathlib.Analysis.Meromorphic.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.Calculus.FDeriv.Analytic

/-!
# Complex-Analytic Evaluation & Modularity Layer of `GaroufalidisWheelerSlash` (§7c / `qou-dk7p`)

-- Source: Garoufalidis–Wheeler, *Modular q-holonomic modules*, §1.3, eqs. (3)–(7) and Definition 1.1 (pp. 3–4).

Complex-analytic boundary half of `QCalculus/GaroufalidisWheelerSlash.lean`: defines
`e(x) = exp(2πix)`, `cutPlane`, `latticeTranslates`, and `IsModular` (Definition 1.1).
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerSlash

noncomputable section

open Matrix Complex

/-- `e(x) = exp(2πix)`. -/
def e (x : ℂ) : ℂ := Complex.exp (2 * Real.pi * Complex.I * x)

theorem e_add (x y : ℂ) : e (x + y) = e x * e y := by
  rw [e, e, e, ← Complex.exp_add]; ring_nf

theorem e_one : e 1 = 1 := by
  rw [e, mul_one]; exact Complex.exp_two_pi_mul_I

theorem e_half : e (1 / 2) = -1 := by
  rw [e, show 2 * (Real.pi : ℂ) * I * (1 / 2) = Real.pi * I by ring]; exact Complex.exp_pi_mul_I

theorem e_int (n : ℤ) : e n = 1 := by
  rw [e, show 2 * (Real.pi : ℂ) * I * n = n * (2 * Real.pi * I) by ring]
  exact Complex.exp_int_mul_two_pi_mul_I n

theorem e_ne_zero (x : ℂ) : e x ≠ 0 := Complex.exp_ne_zero _

/-- The cut plane `C_γ`: `ℂ ∖ (−∞, −d/c]` if `c > 0`, `ℂ ∖ [−d/c, ∞)` if `c < 0`, `ℂ ∖ ℝ` if
`c = 0`. -/
def cutPlane (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) : Set ℂ :=
  let c : ℤ := (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 0
  let d : ℤ := (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1
  if 0 < c then {τ | ¬ (τ.im = 0 ∧ τ.re ≤ -(d : ℝ) / c)}
  else if c < 0 then {τ | ¬ (τ.im = 0 ∧ -(d : ℝ) / c ≤ τ.re)}
  else {τ | τ.im ≠ 0}

/-- The potential pole set `S + ℤ + τℤ`. -/
def latticeTranslates (S : Finset ℂ) (τ : ℂ) : Set ℂ :=
  {z | ∃ s ∈ S, ∃ m n : ℤ, z = s + m + n * τ}

/-- **Definition 1.1** (modularity of a cocycle). -/
def IsModular {P : Type*} [AddCommGroup P] [Module ℂ P] {r : ℕ}
    (Ω : Matrix.SpecialLinearGroup (Fin 2) ℤ → ℂ → P → ℂ → Matrix (Fin r) (Fin r) ℂ)
    (valid : Matrix.SpecialLinearGroup (Fin 2) ℤ → ℂ → P → ℂ → Prop) : Prop :=
  ∀ γ (u : P), ∃ S : Finset ℂ, ∃ F : ℂ → ℂ → Matrix (Fin r) (Fin r) ℂ,
    (∀ z τ, valid γ z u τ → z ∉ latticeTranslates S τ → F z τ = Ω γ z u τ) ∧
    (∀ τ ∈ cutPlane γ, ∀ z, z ∉ latticeTranslates S τ → ∀ i j,
      AnalyticAt ℂ (fun p : ℂ × ℂ => F p.1 p.2 i j) (z, τ)) ∧
    (∀ τ ∈ cutPlane γ, ∀ i j, MeromorphicOn (fun z => F z τ i j) Set.univ)

end

end QOU.QCalculus.GaroufalidisWheelerSlash
