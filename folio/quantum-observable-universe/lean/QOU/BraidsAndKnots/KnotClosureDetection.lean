import HeckeTemperleyLieb.JonesNormalForm
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

/-!
# QOU.BraidsAndKnots.KnotClosureDetection — every summand is seen by a knotted closure

Lean for `prop:knot-eigenbasis-detection`. In a Hecke algebra with quadratic `σ² = a·σ + 1`, let
`ψ` be any linear functional with `ψ 1 ≠ 0`. This covers a block character `χ_λ` (with
`χ_λ(1) = dim S_λ`) and its weighted component `y_λ χ_λ` in a Markov trace. Then some braid
`s₀^{m₀} s₁^{m₁} ⋯ s_{N-1}^{m_{N-1}}` (the narrative's `σ₁ ⋯ σ_{n-1}`, with `N = n − 1`) with every `mᵢ ∈ {3, 5}` has `ψ ≠ 0`, provided the
coefficient ring has no zero divisors and `a ≠ 0`.

**Why.** An odd power is linear in `σ`: `σ³ = (a² + 1)σ + a` and
`σ⁵ = (a⁴ + 3a² + 1)σ + (a³ + 2a)`. Peel off the first factor `x^m` of the word. Then
`ψ(x^m P) = A_m ψ(x P) + B_m ψ(P)`. If both choices `m = 3, 5` give `0`, eliminate `ψ(x P)`:
`(A₃B₅ − A₅B₃) ψ(P) = 0`. The determinant is exactly `a`, so `ψ(P) = 0` for every choice on
the remaining factors. Induction ends at `ψ 1 = 0`.

Everything is ring-first: no fractions, no evaluation, over any `CommRing` without zero
divisors (e.g. `ℤ[q, q⁻¹]`, with `a = q − q⁻¹ ≠ 0`). Which knot the closure is (a connected
sum of `(2,3)` and `(2,5)` torus knots, so knotted and of one component) is classical
topology and is cited in the block, not formalised here.

-- Ref: [jones1987] V. Jones, Hecke algebra representations of braid groups and link polynomials.
-- Ref: [rolfsen] D. Rolfsen, Knots and Links (connected sums, torus knots).
-/

namespace QOU.BraidsAndKnots.KnotClosureDetection

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The exponent chosen by a bit: `5` for `true`, `3` for `false`. -/
def pw (b : Bool) : ℕ := if b then 5 else 3

/-- Linear coefficient of `σ^m`: `σ^m = coefA a b • σ + coefB a b • 1`. -/
def coefA (a : R) (b : Bool) : R := if b then a ^ 4 + 3 * a ^ 2 + 1 else a ^ 2 + 1

/-- Constant coefficient of `σ^m`. -/
def coefB (a : R) (b : Bool) : R := if b then a ^ 3 + 2 * a else a

/-- The product `x₀^{m₀} x₁^{m₁} ⋯` of a list of elements with exponents chosen by bits. -/
def prodPow : List A → List Bool → A
  | x :: L, b :: c => x ^ pw b * prodPow L c
  | _, _ => 1

theorem pow_three {a : R} {x : A} (hx : x * x = a • x + (1 : R) • (1 : A)) :
    x ^ 3 = (a ^ 2 + 1) • x + a • (1 : A) := by
  have h3 : x ^ 3 = x * (x * x) := by rw [pow_succ, pow_two, mul_assoc]
  rw [h3, hx, mul_add, mul_smul_comm, hx, mul_smul_comm, mul_one, one_smul]
  rw [smul_add, smul_smul, add_smul, one_smul, ← pow_two, add_comm (a ^ 2 • x)]
  abel

theorem pow_five {a : R} {x : A} (hx : x * x = a • x + (1 : R) • (1 : A)) :
    x ^ 5 = (a ^ 4 + 3 * a ^ 2 + 1) • x + (a ^ 3 + 2 * a) • (1 : A) := by
  have h5 : x ^ 5 = (x * x) * x ^ 3 := by
    rw [show (5 : ℕ) = 2 + 3 from rfl, pow_add, pow_two]
  rw [h5, pow_three hx, hx]
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
  rw [hx]
  simp only [smul_add, smul_smul, one_smul]
  module

/-- `x^{pw b}` in linear form. -/
theorem pow_pw {a : R} {x : A} (hx : x * x = a • x + (1 : R) • (1 : A)) (b : Bool) :
    x ^ pw b = coefA a b • x + coefB a b • (1 : A) := by
  cases b
  · simpa [pw, coefA, coefB] using pow_three hx
  · simpa [pw, coefA, coefB] using pow_five hx

/-- The determinant of the two linear forms is `a`. -/
theorem det_eq (a : R) : coefA a false * coefB a true - coefA a true * coefB a false = a := by
  simp [coefA, coefB]; ring

/-- `ψ` is `R`-linear: additive and homogeneous. (Stated by hand so that the file stays in the
pre-fibre `[CommRing R]` stage.) -/
structure IsLinear (ψ : A → R) : Prop where
  add : ∀ x y, ψ (x + y) = ψ x + ψ y
  smul : ∀ (r : R) x, ψ (r • x) = r * ψ x

/-- **Elimination step.** If `ψ` vanishes on every product of chosen odd powers, it vanishes
at `1`. -/
theorem vanish_one [NoZeroDivisors R] {a : R} (ha : a ≠ 0) :
    ∀ (L : List A), (∀ x ∈ L, x * x = a • x + (1 : R) • (1 : A)) →
    ∀ ψ : A → R, IsLinear ψ →
      (∀ c : List Bool, c.length = L.length → ψ (prodPow L c) = 0) → ψ 1 = 0 := by
  intro L
  induction L with
  | nil =>
    intro _ ψ _ h
    simpa [prodPow] using h [] rfl
  | cons x L ih =>
    intro hL ψ hψ h
    have hx := hL x (List.mem_cons_self ..)
    have hL' : ∀ y ∈ L, y * y = a • y + (1 : R) • (1 : A) :=
      fun y hy => hL y (List.mem_cons_of_mem _ hy)
    apply ih hL' ψ hψ
    intro c hc
    have e : ∀ b : Bool, coefA a b * ψ (x * prodPow L c) + coefB a b * ψ (prodPow L c) = 0 := by
      intro b
      have := h (b :: c) (by simp [hc])
      simp only [prodPow] at this
      rw [pow_pw hx b, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, hψ.add,
        hψ.smul, hψ.smul] at this
      exact this
    have key : a * ψ (prodPow L c) = 0 := by
      have e0 := e false
      have e1 := e true
      have : (coefA a false * coefB a true - coefA a true * coefB a false) *
          ψ (prodPow L c) =
          coefA a false * (coefA a true * ψ (x * prodPow L c) + coefB a true * ψ (prodPow L c)) -
          coefA a true * (coefA a false * ψ (x * prodPow L c) +
            coefB a false * ψ (prodPow L c)) := by ring
      rw [e0, e1, mul_zero, mul_zero, sub_zero, det_eq] at this
      exact this
    exact (mul_eq_zero.mp key).resolve_left ha

/-- **Detection by a knotted closure (algebraic part).** Over a coefficient ring without zero
divisors, with `a ≠ 0` and a Hecke family `s` (`sᵢ² = a·sᵢ + 1`) on `N` generators, every linear
functional `ψ` with `ψ 1 ≠ 0` is non-zero on some word `s₀^{m₀} ⋯ s_{N-1}^{m_{N-1}}` with all
`mᵢ ∈ {3, 5}`. -/
theorem exists_odd_powers_ne_zero [NoZeroDivisors R] {N : ℕ} {a : R} {s : ℕ → A}
    (hs : QOU.IwahoriHecke.JonesNormalForm.HeckeFamily N a 1 s) (ha : a ≠ 0)
    (ψ : A → R) (hψ : IsLinear ψ) (h1 : ψ 1 ≠ 0) :
    ∃ c : List Bool, c.length = N ∧
      ψ (prodPow (List.ofFn fun i : Fin N => s i) c) ≠ 0 := by
  by_contra hne
  push_neg at hne
  apply h1
  refine vanish_one ha (List.ofFn fun i : Fin N => s i) ?_ ψ hψ ?_
  · intro x hx
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx
    exact hs.quad i i.2
  · intro c hc
    exact hne c (by simpa using hc)

end QOU.BraidsAndKnots.KnotClosureDetection
