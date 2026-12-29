/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# The Askey–Wilson recurrence is the q-Racah recurrence, and it is reflection-symmetric

Companion to `prop:verma-cube-lambda-minus-one`. In the right-coupled basis of the depth-`n`
highest-weight space of `M(λ)^{⊗3}`, the operator `A = Ω₁₂` is tridiagonal
(`MathlibExt.AskeyWilsonTridiagonal`). The two Askey–Wilson relations then give a recursion
for its diagonal entries `a_j` and for the products `x_j = A_{j-1,j} A_{j,j-1}`. This file
checks, as identities of rational functions with every denominator cleared:

* `aw_diagonal`: the q-Racah diagonal entry (Koekoek–Lesky–Swarttouw §14.2, base `b = q²`,
  `α = β = b^{-λ-1}`, `γ = b^{-n-1}`, `δ = b^{n-1-2λ}`, scaled by `κ`) solves the diagonal
  Askey–Wilson equation;
* `aw_offdiagonal`: the q-Racah products `x_j = κ² A_{j-1} C_j` solve the off-diagonal
  Askey–Wilson recursion;
* `x_at_zero`: `x_0 = 0`, so the recursion starts at the right place;
* `theta_reflect`, `diag_reflect`, `offdiag_reflect`: the reflection `j ↦ n - j`,
  `λ ↦ n - 1 - λ` fixes the eigenvalues `θ_j`, the diagonal entries and the products.

Variables: `q`, `t = q^λ`, `S = q^{2j}`, `T = q^{2n}`. Ring-first: we never divide. A rational
expression is a formal fraction `⟨num, den⟩` (`Fr`), the arithmetic is the usual fraction
arithmetic, and an identity `X = Y` is the cleared statement `X.num * Y.den = Y.num * X.den`,
over any commutative ring. The identities are polynomial and `ring` checks them.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option linter.unusedSimpArgs false

namespace MathlibExt.QRacahJacobi

variable {R : Type*}

/-- A formal fraction: numerator and denominator, with no division performed. -/
structure Fr (R : Type*) where
  num : R
  den : R

namespace Fr

variable [CommRing R]

/-- The element `r` as the fraction `r / 1`. -/
def of (r : R) : Fr R := ⟨r, 1⟩
/-- Formal reciprocal `d / n`. -/
def inv (x : Fr R) : Fr R := ⟨x.den, x.num⟩
instance : Add (Fr R) := ⟨fun x y => ⟨x.num * y.den + y.num * x.den, x.den * y.den⟩⟩
instance : Sub (Fr R) := ⟨fun x y => ⟨x.num * y.den - y.num * x.den, x.den * y.den⟩⟩
instance : Mul (Fr R) := ⟨fun x y => ⟨x.num * y.num, x.den * y.den⟩⟩
/-- Cleared equality: `x.num * y.den = y.num * x.den`. -/
def Eqv (x y : Fr R) : Prop := x.num * y.den = y.num * x.den

@[simp] lemma add_num (x y : Fr R) : (x + y).num = x.num * y.den + y.num * x.den := rfl
@[simp] lemma add_den (x y : Fr R) : (x + y).den = x.den * y.den := rfl
@[simp] lemma sub_num (x y : Fr R) : (x - y).num = x.num * y.den - y.num * x.den := rfl
@[simp] lemma sub_den (x y : Fr R) : (x - y).den = x.den * y.den := rfl
@[simp] lemma mul_num (x y : Fr R) : (x * y).num = x.num * y.num := rfl
@[simp] lemma mul_den (x y : Fr R) : (x * y).den = x.den * y.den := rfl
omit [CommRing R] in
@[simp] lemma inv_num (x : Fr R) : x.inv.num = x.den := rfl
omit [CommRing R] in
@[simp] lemma inv_den (x : Fr R) : x.inv.den = x.num := rfl
@[simp] lemma of_num (r : R) : (of r).num = r := rfl
@[simp] lemma of_den (r : R) : (of r).den = 1 := rfl

end Fr

open Fr

variable [CommRing R]

section Data

variable (q t T : R) (u : Fr R)

/-- `c₀ = (q - q⁻¹)⁻²`, the normalisation of the Casimir. -/
def c0 : Fr R := (Fr.of q - (Fr.of q).inv) * (Fr.of q - (Fr.of q).inv) |>.inv
/-- `η = q² + q⁻²`, the Askey–Wilson coefficient. -/
def eta : Fr R := Fr.of (q ^ 2) + (Fr.of (q ^ 2)).inv
/-- `ρ = ((q + q⁻¹)/(q - q⁻¹))²`. -/
def rho : Fr R :=
  ((Fr.of q + (Fr.of q).inv) * (Fr.of q - (Fr.of q).inv).inv) *
    ((Fr.of q + (Fr.of q).inv) * (Fr.of q - (Fr.of q).inv).inv)
/-- `s₁ = q + q⁻¹`. -/
def s1 : Fr R := Fr.of q + (Fr.of q).inv
/-- `s₂ = (q - q⁻¹)²`. -/
def s2 : Fr R := (Fr.of q - (Fr.of q).inv) * (Fr.of q - (Fr.of q).inv)

/-- The eigenvalue `θ(S) = c₀ (q u / S + S / (q u))` of `A` and of `B` (they have the same spectrum), at `S = q^{2j}`, `u = t²`. -/
def theta (Sx : Fr R) : Fr R :=
  c0 q * (Fr.of q * u * Sx.inv + Sx * (Fr.of q * u).inv)

/-- `w = c₀ (q t + (q t)⁻¹)`, the Casimir eigenvalue of one factor `M(λ)`. -/
def w : Fr R := c0 q * (Fr.of (q * t) + (Fr.of (q * t)).inv)
/-- `w_T = c₀ (q t³ / T + T / (q t³))`, the Casimir eigenvalue of the total weight. -/
def wT : Fr R := c0 q * (Fr.of (q * t ^ 3) * (Fr.of T).inv + Fr.of T * (Fr.of (q * t ^ 3)).inv)
/-- `W = w² + w w_T`, the central coefficient in the Askey–Wilson relations. -/
def W : Fr R := w q t * w q t + w q t * wT q t T

/-- q-Racah parameter `α = β = b^{-λ-1} = (q t)⁻²`. -/
def al : Fr R := (Fr.of (q ^ 2) * u).inv
/-- q-Racah parameter `γ = b^{-n-1} = (q² T)⁻¹`. -/
def ga : Fr R := (Fr.of (q ^ 2 * T)).inv
/-- q-Racah parameter `δ = b^{n-1-2λ} = T / (q² t⁴)`. -/
def de : Fr R := Fr.of T * (Fr.of (q ^ 2) * u * u).inv
/-- The scale `κ = c₀ q t²`. -/
def kap : Fr R := c0 q * (Fr.of q * u)

/-- The q-Racah coefficient `A_n` at `S = b^n` (KLS (14.2.3)), with `α = β`. -/
def An (Sx : Fr R) : Fr R :=
  let b := Fr.of (q ^ 2)
  let a := al q u
  (Fr.of 1 - a * b * Sx) * (Fr.of 1 - a * a * b * Sx) * (Fr.of 1 - a * de q T u * b * Sx) *
      (Fr.of 1 - ga q T * b * Sx) *
    ((Fr.of 1 - a * a * b * Sx * Sx) * (Fr.of 1 - a * a * b * b * Sx * Sx)).inv

/-- The q-Racah coefficient `C_n` at `S = b^n` (KLS (14.2.3)), with `α = β`. -/
def Cn (Sx : Fr R) : Fr R :=
  let b := Fr.of (q ^ 2)
  let a := al q u
  b * (Fr.of 1 - Sx) * (Fr.of 1 - a * Sx) * (ga q T - a * a * Sx) * (de q T u - a * Sx) *
    ((Fr.of 1 - a * a * Sx * Sx) * (Fr.of 1 - a * a * b * Sx * Sx)).inv

/-- Predicted diagonal entry `a(S) = κ (1 + γ δ b - A - C)`. -/
def aPred (Sx : Fr R) : Fr R :=
  kap q u * (Fr.of 1 + ga q T * de q T u * Fr.of (q ^ 2) - An q T u Sx - Cn q T u Sx)

/-- Predicted product `x(S) = κ² A(S / b) C(S)`. -/
def xPred (Sx : Fr R) : Fr R :=
  kap q u * kap q u * An q T u (Sx * (Fr.of (q ^ 2)).inv) * Cn q T u Sx

end Data

/-- **Diagonal Askey–Wilson equation.** The q-Racah diagonal entry `a` satisfies
`a · ((2 - η) θ² + ρ) = W (s₁ - s₂ θ)`, cleared of denominators. -/
theorem aw_diagonal (q t S T : R) :
    Eqv (aPred q T (Fr.of (t ^ 2)) (Fr.of S) *
          ((Fr.of 2 - eta q) * theta q (Fr.of (t ^ 2)) (Fr.of S) * theta q (Fr.of (t ^ 2)) (Fr.of S) + rho q))
        (W q t T * (s1 q - s2 q * theta q (Fr.of (t ^ 2)) (Fr.of S))) := by
  simp only [Eqv, aPred, An, Cn, kap, al, ga, de, theta, W, w, wT, c0, eta, rho, s1, s2,
    Fr.add_num, Fr.add_den, Fr.sub_num, Fr.sub_den, Fr.mul_num, Fr.mul_den, Fr.inv_num,
    Fr.inv_den, Fr.of_num, Fr.of_den]
  ring

/-- Closed form of the diagonal entry: `a(S) = q S (T + t²)(T + q²t⁴)(q²t² + 1) /
((q² - 1)² T t² (S + t²)(S + q²t²))`. -/
def aClosed (q t T S : R) : Fr R :=
  ⟨q * S * (T + t ^ 2) * (T + q ^ 2 * t ^ 4) * (q ^ 2 * t ^ 2 + 1),
    (q ^ 2 - 1) ^ 2 * T * t ^ 2 * (S + t ^ 2) * (S + q ^ 2 * t ^ 2)⟩

/-- Closed form of the product `x(S)`. Its numerator carries the factor `S - 1`. -/
def xClosed (q t T S : R) : Fr R :=
  ⟨q ^ 4 * (q ^ 2 * T - S) * (q ^ 4 * t ^ 4 - S) * (S - 1) * (q ^ 2 * t ^ 4 - S * T) *
      (q ^ 4 * t ^ 6 - S * T) * (S * t ^ 2 - T),
    (q ^ 2 - 1) ^ 4 * T ^ 2 * t ^ 2 * (q * t ^ 2 - S) * (q ^ 3 * t ^ 2 - S) * (S + q * t ^ 2) *
      (S + q ^ 2 * t ^ 2) ^ 2 * (S + q ^ 3 * t ^ 2)⟩

/-- The q-Racah diagonal entry equals its closed form. -/
theorem aPred_closed (q t S T : R) :
    Eqv (aPred q T (Fr.of (t ^ 2)) (Fr.of S)) (aClosed q t T S) := by
  simp only [Eqv, aPred, aClosed, An, Cn, kap, al, ga, de, c0,
    Fr.add_num, Fr.add_den, Fr.sub_num, Fr.sub_den, Fr.mul_num, Fr.mul_den, Fr.inv_num,
    Fr.inv_den, Fr.of_num, Fr.of_den]
  ring

/-- The q-Racah product equals its closed form. -/
theorem xPred_closed (q t S T : R) :
    Eqv (xPred q T (Fr.of (t ^ 2)) (Fr.of S)) (xClosed q t T S) := by
  simp only [Eqv, xPred, xClosed, An, Cn, kap, al, ga, de, c0,
    Fr.add_num, Fr.add_den, Fr.sub_num, Fr.sub_den, Fr.mul_num, Fr.mul_den, Fr.inv_num,
    Fr.inv_den, Fr.of_num, Fr.of_den]
  ring

section OffDiagonal

variable (q t S T : R)

/-- The common denominator `L` of the off-diagonal recursion. -/
def lcd : R :=
  S * T ^ 2 * t ^ 6 * (q * t ^ 2 - S) * (S + t ^ 2) ^ 2 * (S + q * t ^ 2) * (S + q ^ 2 * t ^ 2) ^ 2 *
    (q - 1) ^ 5 * (q + 1) ^ 5

/-- `L · x(bS)(2θ(S) - ηθ(bS))`. -/
def termX1 : R :=
  -(q * t ^ 2 * (q ^ 2 * t ^ 4 - S) * (S - T) * (S + q ^ 2 * t ^ 2) ^ 2 * (q ^ 2 + 1) *
    (t ^ 4 - S * T) * (q ^ 2 * t ^ 6 - S * T) * (S * q ^ 2 - 1) * (S * q ^ 2 * t ^ 2 - T))
/-- `L · s₁ W`. -/
def termW : R :=
  S * T * q * t ^ 2 * (q * t ^ 2 - S) * (S + t ^ 2) ^ 2 * (S + q * t ^ 2) * (S + q ^ 2 * t ^ 2) ^ 2 *
    (T + t ^ 2) * (T + q ^ 2 * t ^ 4) * (q - 1) * (q + 1) * (q ^ 2 + 1) * (q ^ 2 * t ^ 2 + 1)
/-- `L · s₂ W a`. -/
def termWa : R :=
  S ^ 2 * q * (q * t ^ 2 - S) * (S + t ^ 2) * (S + q * t ^ 2) * (S + q ^ 2 * t ^ 2) *
    (T + t ^ 2) ^ 2 * (T + q ^ 2 * t ^ 4) ^ 2 * (q - 1) * (q + 1) * (q ^ 2 * t ^ 2 + 1) ^ 2
/-- `L · ρ θ(S)`. -/
def termRho : R :=
  T ^ 2 * q * t ^ 4 * (q * t ^ 2 - S) * (S + t ^ 2) ^ 2 * (S + q * t ^ 2) * (S + q ^ 2 * t ^ 2) ^ 2 *
    (S ^ 2 + q ^ 2 * t ^ 4) * (q - 1) * (q + 1) * (q ^ 2 + 1) ^ 2
/-- `L · a²(2 - η)θ(S)`. -/
def termAA : R :=
  -(S ^ 2 * q * (q * t ^ 2 - S) * (S + q * t ^ 2) * (S ^ 2 + q ^ 2 * t ^ 4) * (T + t ^ 2) ^ 2 *
    (T + q ^ 2 * t ^ 4) ^ 2 * (q - 1) * (q + 1) * (q ^ 2 * t ^ 2 + 1) ^ 2)
/-- `L · x(S)(2θ(S) - ηθ(S/b))`. -/
def termX0 : R :=
  -(q * t ^ 2 * (q ^ 2 * T - S) * (q ^ 4 * t ^ 4 - S) * (S - 1) * (S + t ^ 2) ^ 2 * (q ^ 2 + 1) *
    (q ^ 2 * t ^ 4 - S * T) * (q ^ 4 * t ^ 6 - S * T) * (S * t ^ 2 - T))

end OffDiagonal

/-- **Off-diagonal Askey–Wilson recursion**, cleared by its common denominator `L`:
`L·x(bS)(2θ(S) - ηθ(bS)) = L·s₁W - L·s₂Wa - L·ρθ(S) - L·a²(2 - η)θ(S) - L·x(S)(2θ(S) - ηθ(S/b))`,
with `a = aClosed`, `x = xClosed`, `b = q²`. The six `term*` lemmas below identify each
cleared term with `L` times the corresponding rational expression. -/
theorem aw_offdiagonal (q t S T : R) :
    termX1 q t S T = termW q t S T - termWa q t S T - termRho q t S T - termAA q t S T -
      termX0 q t S T := by
  simp only [termX1, termW, termWa, termRho, termAA, termX0]
  ring

/-- `termW` is `L · s₁ W`. -/
theorem termW_eq (q t S T : R) :
    Eqv (s1 q * W q t T) ⟨termW q t S T, lcd q t S T⟩ := by
  simp only [Eqv, termW, lcd, s1, W, w, wT, c0,
    Fr.add_num, Fr.add_den, Fr.sub_num, Fr.sub_den, Fr.mul_num, Fr.mul_den, Fr.inv_num,
    Fr.inv_den, Fr.of_num, Fr.of_den]
  ring

/-- `termWa` is `L · s₂ W a`. -/
theorem termWa_eq (q t S T : R) :
    Eqv (s2 q * W q t T * aClosed q t T S) ⟨termWa q t S T, lcd q t S T⟩ := by
  simp only [Eqv, termWa, lcd, s2, W, w, wT, c0, aClosed,
    Fr.add_num, Fr.add_den, Fr.sub_num, Fr.sub_den, Fr.mul_num, Fr.mul_den, Fr.inv_num,
    Fr.inv_den, Fr.of_num, Fr.of_den]
  ring

/-- `termRho` is `L · ρ θ(S)`. -/
theorem termRho_eq (q t S T : R) :
    Eqv (rho q * theta q (Fr.of (t ^ 2)) (Fr.of S)) ⟨termRho q t S T, lcd q t S T⟩ := by
  simp only [Eqv, termRho, lcd, rho, theta, c0,
    Fr.add_num, Fr.add_den, Fr.sub_num, Fr.sub_den, Fr.mul_num, Fr.mul_den, Fr.inv_num,
    Fr.inv_den, Fr.of_num, Fr.of_den]
  ring

/-- `termAA` is `L · a²(2 - η)θ(S)`. -/
theorem termAA_eq (q t S T : R) :
    Eqv (aClosed q t T S * aClosed q t T S * (Fr.of 2 - eta q) * theta q (Fr.of (t ^ 2)) (Fr.of S))
      ⟨termAA q t S T, lcd q t S T⟩ := by
  simp only [Eqv, termAA, lcd, aClosed, eta, theta, c0,
    Fr.add_num, Fr.add_den, Fr.sub_num, Fr.sub_den, Fr.mul_num, Fr.mul_den, Fr.inv_num,
    Fr.inv_den, Fr.of_num, Fr.of_den]
  ring

/-- `termX1` is `L · x(bS)(2θ(S) - ηθ(bS))`. -/
theorem termX1_eq (q t S T : R) :
    Eqv (xClosed q t T (q ^ 2 * S) *
        (Fr.of 2 * theta q (Fr.of (t ^ 2)) (Fr.of S) - eta q * theta q (Fr.of (t ^ 2)) (Fr.of (q ^ 2 * S))))
      ⟨termX1 q t S T, lcd q t S T⟩ := by
  simp only [Eqv, termX1, lcd, xClosed, eta, theta, c0,
    Fr.add_num, Fr.add_den, Fr.sub_num, Fr.sub_den, Fr.mul_num, Fr.mul_den, Fr.inv_num,
    Fr.inv_den, Fr.of_num, Fr.of_den]
  ring

/-- `termX0` is `L · x(S)(2θ(S) - ηθ(S/b))`. -/
theorem termX0_eq (q t S T : R) :
    Eqv (xClosed q t T S *
        (Fr.of 2 * theta q (Fr.of (t ^ 2)) (Fr.of S) -
          eta q * theta q (Fr.of (t ^ 2)) (Fr.of S * (Fr.of (q ^ 2)).inv)))
      ⟨termX0 q t S T, lcd q t S T⟩ := by
  simp only [Eqv, termX0, lcd, xClosed, eta, theta, c0,
    Fr.add_num, Fr.add_den, Fr.sub_num, Fr.sub_den, Fr.mul_num, Fr.mul_den, Fr.inv_num,
    Fr.inv_den, Fr.of_num, Fr.of_den]
  ring

/-- `x_0 = 0`: at `S = 1` the numerator of the predicted product vanishes. -/
theorem x_at_zero (q T : R) (u : Fr R) : (xPred q T u (Fr.of 1)).num = 0 := by
  simp only [xPred, An, Cn, kap, al, ga, de, c0,
    Fr.add_num, Fr.add_den, Fr.sub_num, Fr.sub_den, Fr.mul_num, Fr.mul_den, Fr.inv_num,
    Fr.inv_den, Fr.of_num, Fr.of_den]
  ring

/-- The reflected variable `u' = T / (q² u)`, i.e. `t'² = q^{2(n-1-λ)}` when `t² = q^{2λ}`. -/
def uRefl (q T : R) (u : Fr R) : Fr R := Fr.of T * (Fr.of (q ^ 2) * u).inv

/-- **Reflection fixes the eigenvalues.** With `T = S S'` (so `S' = q^{2(n-j)}`),
`θ'(S') = θ(S)`. -/
theorem theta_reflect (q S S' : R) (u : Fr R) :
    Eqv (theta q (uRefl q (S * S') u) (Fr.of S')) (theta q u (Fr.of S)) := by
  simp only [Eqv, theta, uRefl, c0,
    Fr.add_num, Fr.add_den, Fr.sub_num, Fr.sub_den, Fr.mul_num, Fr.mul_den, Fr.inv_num,
    Fr.inv_den, Fr.of_num, Fr.of_den]
  ring

/-- **Reflection fixes the diagonal.** `a'(S') = a(S)` with `T = S S'`. -/
theorem diag_reflect (q S S' : R) (u : Fr R) :
    Eqv (aPred q (S * S') (uRefl q (S * S') u) (Fr.of S')) (aPred q (S * S') u (Fr.of S)) := by
  simp only [Eqv, aPred, An, Cn, kap, al, ga, de, uRefl, c0,
    Fr.add_num, Fr.add_den, Fr.sub_num, Fr.sub_den, Fr.mul_num, Fr.mul_den, Fr.inv_num,
    Fr.inv_den, Fr.of_num, Fr.of_den]
  ring

/-- **Reflection fixes the products.** `x_j` couples `j - 1` and `j`; its reflection is
`x_{n+1-j}`, at `S'' = q² S'` with `T = S S'`. Then `x'(q² S') = x(S)`. -/
theorem offdiag_reflect (q S S' : R) (u : Fr R) :
    Eqv (xPred q (S * S') (uRefl q (S * S') u) (Fr.of (q ^ 2 * S')))
      (xPred q (S * S') u (Fr.of S)) := by
  simp only [Eqv, xPred, An, Cn, kap, al, ga, de, uRefl, c0,
    Fr.add_num, Fr.add_den, Fr.sub_num, Fr.sub_den, Fr.mul_num, Fr.mul_den, Fr.inv_num,
    Fr.inv_den, Fr.of_num, Fr.of_den]
  ring

/-- **A three-term recurrence fixes its solution.** If the leading coefficients `c (j+1)`
cancel (`c (j+1) * r = 0 → r = 0`), two sequences with the same start that satisfy
`c 1 p₁ = (θ - a₀) p₀` and `c (j+2) p_{j+2} = (θ - a_{j+1}) p_{j+1} - b_{j+1} p_j` agree.
This is why the entries of an eigenvector of a tridiagonal matrix with nonzero
off-diagonal entries are fixed by the matrix and the eigenvalue: applied to the reflected
Jacobi data (`theta_reflect`, `diag_reflect`, `offdiag_reflect`), it gives the reflection
of the q-Racah coefficients up to the rescaling of the basis. The hypotheses are stated for
every `j : ℕ`; a finite eigenvector of length `n + 1` is first extended past `n` (for example
with `c = 1` and `a = b = 0` beyond `n`). -/
theorem recurrence_unique (a b c : ℕ → R) (θ : R)
    (hc : ∀ j r, c (j + 1) * r = 0 → r = 0) (p p' : ℕ → R) (h0 : p 0 = p' 0)
    (h1 : c 1 * p 1 = (θ - a 0) * p 0) (h1' : c 1 * p' 1 = (θ - a 0) * p' 0)
    (hs : ∀ j, c (j + 2) * p (j + 2) = (θ - a (j + 1)) * p (j + 1) - b (j + 1) * p j)
    (hs' : ∀ j, c (j + 2) * p' (j + 2) = (θ - a (j + 1)) * p' (j + 1) - b (j + 1) * p' j) :
    ∀ n, p n = p' n := by
  have key : ∀ n, p n = p' n ∧ p (n + 1) = p' (n + 1) := by
    intro n
    induction n with
    | zero =>
      refine ⟨h0, sub_eq_zero.mp (hc 0 _ ?_)⟩
      rw [mul_sub, h1, h1', h0, sub_self]
    | succ n ih =>
      refine ⟨ih.2, sub_eq_zero.mp (hc (n + 1) _ ?_)⟩
      rw [mul_sub, hs, hs', ih.1, ih.2, sub_self]
  exact fun n => (key n).1

end MathlibExt.QRacahJacobi
