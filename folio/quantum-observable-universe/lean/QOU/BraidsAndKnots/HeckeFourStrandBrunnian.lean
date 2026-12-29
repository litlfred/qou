import QOU.BraidsAndKnots.HeckeAugmentationFiltrationBorromean
import QOU.BraidsAndKnots.HeckeWordTransferBraid
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.Algebra.Polynomial.Degree.Operations

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.BraidsAndKnots.HeckeFourStrandBrunnian`

The four-strand Brunnian braid `β₄ = [[σ₁², σ₂²], σ₃²]` (group commutators) in the `h`-adic
filtration of the Hecke algebra.

## Results

* `brunnian4_sub_one` (any ring `A` with `h` central and `σᵢ² = 1 + h σᵢ`):
  `β₄ - 1 = h³ · Y` with `Y = (X σ₃ - σ₃ X) c' e'`, `X = (σ₁σ₂ - σ₂σ₁) a' b'`, where `a'`, `b'`,
  `c'`, `e'` are the inverses of `σ₁²`, `σ₂²`, `[σ₁², σ₂²]`, `σ₃²`. So `β₄ - 1 ∈ F³`, with
  degree-3 symbol `[[s₁, s₂], s₃] = s₁s₂s₃ - s₂s₁s₃ - s₃s₁s₂ + s₃s₂s₁` (four 4-cycles, signs
  `+, -, -, +`), the image of `Y` modulo `h`.
* `brunnian4_not_mem_F4`: the valuation is **exactly** 3. In the transfer-step representation of
  `H₄` on `Perm (Fin 4) → ℤ[h]` by additive operators (`HeckeWordTransferBraid`), `β₄ - 1` is not `h⁴` times any
  operator. Applied to `δ_1`, `Y` has coefficient `≡ 1 (mod h)` at the permutation `s₃s₂s₁`, which
  is where the word `s₁s₂s₃` sends `δ_1` (`quot4_symbol`), and `h` is not a zero divisor in
  `ℤ[h]`.

The trace deficit `τ(β₄) - τ(1)` has order exactly `h⁶` when `2(1 - z²) ≢ 0 (mod h)`:
`HeckeTraceCommutator.trace_brunnian4_exact`.

This is the four-strand case of "an `n`-strand Brunnian braid lies in `F^{n-1}`", checked on the
standard Brunnian word without Stanford's theorem.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HeckeFourStrandBrunnian

open QOU.BraidsAndKnots.HeckeAugmentationFiltrationBorromean

section Ring

variable {A : Type*} [Ring A]

/-- `σ² (σ - h)² = 1` and `(σ - h)² σ² = 1` when `σ² = 1 + h σ` and `h` commutes with `σ`. -/
theorem sq_mul_inv_sq (h s : A) (hc : h * s = s * h) (q : s * s = 1 + h * s) :
    s * s * ((s - h) * (s - h)) = 1 ∧ (s - h) * (s - h) * (s * s) = 1 := by
  have r : s * (s - h) = 1 := by rw [mul_sub, q, hc]; abel
  have l : (s - h) * s = 1 := by rw [sub_mul, q]; abel
  refine ⟨?_, ?_⟩
  · calc s * s * ((s - h) * (s - h)) = s * (s * (s - h)) * (s - h) := by simp only [mul_assoc]
      _ = 1 := by rw [r, mul_one, r]
  · calc (s - h) * (s - h) * (s * s) = (s - h) * ((s - h) * s) * s := by simp only [mul_assoc]
      _ = 1 := by rw [l, mul_one, l]

/-- **The four-strand Brunnian braid is `1` modulo `h³`**, with explicit quotient. -/
theorem brunnian4_sub_one (h s₁ s₂ s₃ : A)
    (hc₁ : h * s₁ = s₁ * h) (hc₂ : h * s₂ = s₂ * h) (hc₃ : h * s₃ = s₃ * h)
    (q₁ : s₁ * s₁ = 1 + h * s₁) (q₂ : s₂ * s₂ = 1 + h * s₂) (q₃ : s₃ * s₃ = 1 + h * s₃) :
    let a := s₁ * s₁; let b := s₂ * s₂; let e := s₃ * s₃
    let a' := (s₁ - h) * (s₁ - h); let b' := (s₂ - h) * (s₂ - h); let e' := (s₃ - h) * (s₃ - h)
    let c := a * b * a' * b'; let c' := b * a * b' * a'
    let X := (s₁ * s₂ - s₂ * s₁) * a' * b'
    c * e * c' * e' - 1 = h ^ 3 * ((X * s₃ - s₃ * X) * c' * e') := by
  intro a b e a' b' e' c c' X
  obtain ⟨ha, ha'⟩ := sq_mul_inv_sq h s₁ hc₁ q₁
  obtain ⟨hb, hb'⟩ := sq_mul_inv_sq h s₂ hc₂ q₂
  obtain ⟨he, -⟩ := sq_mul_inv_sq h s₃ hc₃ q₃
  -- step 1: `c = 1 + h² X`
  have hc1 : c = 1 + h ^ 2 * X := by
    have := commutator_sub_one_mem_filtration h s₁ s₂ a' b' 1 1
      hc₁ hc₂ (by rw [pow_one, ← q₁]; exact ha)
      (by rw [pow_one, ← q₂]; exact hb)
    simp only [pow_one, ← q₁, ← q₂] at this
    show a * b * a' * b' = 1 + h ^ 2 * ((s₁ * s₂ - s₂ * s₁) * a' * b')
    rw [← this]; abel
  -- step 2: `c c' = 1`
  have hcc : c * c' = 1 := by
    show a * b * a' * b' * (b * a * b' * a') = 1
    calc a * b * a' * b' * (b * a * b' * a') = a * b * a' * (b' * b) * a * b' * a' := by
          simp only [mul_assoc]
      _ = a * (b * ((a' * a) * b')) * a' := by rw [hb', mul_one]; simp only [mul_assoc]
      _ = 1 := by rw [ha', one_mul, hb, mul_one, ha]
  have c₁ : Commute h s₁ := hc₁
  have c₂ : Commute h s₂ := hc₂
  have ch : Commute h h := Commute.refl h
  have hX : Commute h X :=
    (((c₁.mul_right c₂).sub_right (c₂.mul_right c₁)).mul_right
      ((c₁.sub_right ch).mul_right (c₁.sub_right ch))).mul_right
      ((c₂.sub_right ch).mul_right (c₂.sub_right ch))
  have := commutator_sub_one_mem_filtration h X s₃ c' e' 2 1 hX hc₃
    (by rw [← hc1]; exact hcc) (by rw [pow_one, ← q₃]; exact he)
  rw [← hc1, pow_one, ← q₃] at this
  simpa using this

end Ring

/-! ## Exactness in the transfer-step representation of `H₄` -/

section Model

open QOU.BraidsAndKnots.HeckeWordTransferAllLengths QOU.BraidsAndKnots.HeckeWordTransferBraid

variable {R : Type*} [CommRing R]

/-- The transfer step for the swap `(i j)` as an additive operator on `Perm (Fin 4) → R`. -/
def Tm (h : R) (i j : Fin 4) : AddMonoid.End (Equiv.Perm (Fin 4) → R) where
  toFun := step h (descent i j)
  map_zero' := by funext g; simp [step]
  map_add' x y := by funext g; simp only [step, Pi.add_apply]; ring

theorem Tm_apply (h : R) (i j : Fin 4) (x : Equiv.Perm (Fin 4) → R) (g : Equiv.Perm (Fin 4)) :
    Tm h i j x g = x (g * Equiv.swap i j) + h * ((if g j < g i then 1 else 0) * x g) := rfl

/-- Multiplication by `h` as an operator. -/
def hOp (h : R) : AddMonoid.End (Equiv.Perm (Fin 4) → R) where
  toFun x := fun g => h * x g
  map_zero' := by funext g; simp
  map_add' x y := by funext g; simp only [Pi.add_apply]; ring

theorem hOp_apply (h : R) (x : Equiv.Perm (Fin 4) → R) (g : Equiv.Perm (Fin 4)) :
    hOp h x g = h * x g := rfl

theorem mul_ap (f k : AddMonoid.End (Equiv.Perm (Fin 4) → R)) (x : Equiv.Perm (Fin 4) → R) :
    (f * k) x = f (k x) := rfl

theorem sub_ap (f k : AddMonoid.End (Equiv.Perm (Fin 4) → R)) (x : Equiv.Perm (Fin 4) → R) :
    (f - k) x = f x - k x := rfl

theorem hOp_comm_Tm (h : R) (i j : Fin 4) : hOp h * Tm h i j = Tm h i j * hOp h := by
  apply AddMonoidHom.ext; intro x; funext g
  change h * Tm h i j x g = Tm h i j (hOp h x) g
  simp only [hOp_apply, Tm_apply]; ring

theorem Tm_quadratic (h : R) (i j : Fin 4) (hij : i ≠ j) :
    Tm h i j * Tm h i j = 1 + hOp h * Tm h i j := by
  apply AddMonoidHom.ext; intro x; funext g
  change Tm h i j (Tm h i j x) g = x g + h * Tm h i j x g
  exact perm_step_quadratic h i j hij x g

/-- The four-strand Brunnian braid `[[σ₁², σ₂²], σ₃²]` in the model. -/
def beta4 (h : R) : AddMonoid.End (Equiv.Perm (Fin 4) → R) :=
  let s₁ := Tm h 0 1; let s₂ := Tm h 1 2; let s₃ := Tm h 2 3; let hh := hOp h
  let a := s₁ * s₁; let b := s₂ * s₂; let e := s₃ * s₃
  let a' := (s₁ - hh) * (s₁ - hh); let b' := (s₂ - hh) * (s₂ - hh)
  let e' := (s₃ - hh) * (s₃ - hh)
  (a * b * a' * b') * e * (b * a * b' * a') * e'

/-- The quotient `Y` with `β₄ - 1 = h³ Y`. -/
def quot4 (h : R) : AddMonoid.End (Equiv.Perm (Fin 4) → R) :=
  let s₁ := Tm h 0 1; let s₂ := Tm h 1 2; let s₃ := Tm h 2 3; let hh := hOp h
  let a := s₁ * s₁; let b := s₂ * s₂
  let a' := (s₁ - hh) * (s₁ - hh); let b' := (s₂ - hh) * (s₂ - hh)
  let e' := (s₃ - hh) * (s₃ - hh)
  let X := (s₁ * s₂ - s₂ * s₁) * a' * b'
  (X * s₃ - s₃ * X) * (b * a * b' * a') * e'

theorem beta4_sub_one (h : R) : beta4 h - 1 = hOp h ^ 3 * quot4 h :=
  brunnian4_sub_one (hOp h) (Tm h 0 1) (Tm h 1 2) (Tm h 2 3) (hOp_comm_Tm h 0 1)
    (hOp_comm_Tm h 1 2) (hOp_comm_Tm h 2 3)
    (Tm_quadratic h 0 1 (by decide)) (Tm_quadratic h 1 2 (by decide))
    (Tm_quadratic h 2 3 (by decide))

open Polynomial

/-- Reduction modulo `h`: evaluate every coefficient at `h = 0`. -/
noncomputable def ev0 (v : Equiv.Perm (Fin 4) → ℤ[X]) : Equiv.Perm (Fin 4) → ℤ :=
  fun g => (v g).eval 0

theorem ev0_Tm (i j : Fin 4) (v : Equiv.Perm (Fin 4) → ℤ[X]) :
    ev0 (Tm (X : ℤ[X]) i j v) = Tm (0 : ℤ) i j (ev0 v) := by
  funext g; simp only [ev0, Tm_apply]; split_ifs <;> simp

theorem ev0_hOp (v : Equiv.Perm (Fin 4) → ℤ[X]) : ev0 (hOp (X : ℤ[X]) v) = 0 := by
  funext g; simp [ev0, hOp_apply]

theorem ev0_sub (u v : Equiv.Perm (Fin 4) → ℤ[X]) : ev0 (u - v) = ev0 u - ev0 v := by
  funext g; simp [ev0]

theorem ev0_basis : ev0 (basis 1) = basis 1 := by
  funext g; simp only [ev0, basis]; split_ifs <;> simp

theorem Tm_zero_apply (i j : Fin 4) (w : Equiv.Perm (Fin 4) → ℤ) (g : Equiv.Perm (Fin 4)) :
    Tm (0 : ℤ) i j w g = w (g * Equiv.swap i j) := by simp [Tm_apply]

/-- **The degree-3 symbol is non-zero.** Modulo `h`, `Y δ₁` has coefficient `1` at `s₃s₂s₁`
(the term `s₁s₂s₃` of `[[s₁, s₂], s₃]`). -/
theorem quot4_symbol :
    ev0 (quot4 (X : ℤ[X]) (basis 1)) (Equiv.swap 2 3 * Equiv.swap 1 2 * Equiv.swap 0 1) = 1 := by
  simp only [quot4, mul_ap, sub_ap, ev0_sub, ev0_Tm, ev0_hOp,
    sub_zero, ev0_basis, Pi.sub_apply, Tm_zero_apply, basis]
  decide

/-- **The valuation is exactly 3**: `β₄ - 1` is not `h⁴` times an operator. -/
theorem brunnian4_not_mem_F4 :
    ¬ ∃ W : AddMonoid.End (Equiv.Perm (Fin 4) → ℤ[X]), beta4 (X : ℤ[X]) - 1 = hOp X ^ 4 * W := by
  rintro ⟨W, hW⟩
  rw [beta4_sub_one] at hW
  set g0 := Equiv.swap (2 : Fin 4) 3 * Equiv.swap 1 2 * Equiv.swap 0 1
  have hpow : ∀ (n : ℕ) (M : AddMonoid.End (Equiv.Perm (Fin 4) → ℤ[X])) v g,
      (hOp (X : ℤ[X]) ^ n * M) v g = X ^ n * M v g := by
    intro n M v g
    induction n generalizing M with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', mul_assoc, mul_ap, hOp_apply, ih, pow_succ']; ring
  have e := congrFun (DFunLike.congr_fun hW (basis 1)) g0
  rw [hpow, hpow] at e
  have e' : quot4 (X : ℤ[X]) (basis 1) g0 = X * W (basis 1) g0 := by
    have hx : (X : ℤ[X]) ^ 3 ≠ 0 := pow_ne_zero _ X_ne_zero
    apply mul_left_cancel₀ hx
    rw [e]; ring
  have := quot4_symbol
  change eval 0 (quot4 (X : ℤ[X]) (basis 1) g0) = 1 at this
  rw [e', eval_mul, eval_X, zero_mul] at this
  exact zero_ne_one this

end Model

end QOU.BraidsAndKnots.HeckeFourStrandBrunnian
