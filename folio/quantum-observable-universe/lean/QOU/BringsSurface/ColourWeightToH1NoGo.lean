/-
# The colour weights cannot reach `H¹(Σ₄)` equivariantly

Thread "Derive generations, chirality and mixing", beans `qou-xtcl`, `qou-x4qm`.
Preregistration: `computations/probes/generations_colour_character/PREREGISTRATION.md`.

**Setting.** The generation theorem needs each lepton component to be null-homologous on
Bring's surface. On main this reduces to two items:
1. the colour `S₃` acts as the point stabiliser `H₀ = ⟨(2 3), (3 4)⟩`. This is forced by the
   Bring–Weyl clause of N34 together with the product structure: `gen_fix_weak_iff` in
   `TwistedColourFixedClasses`;
2. a lepton component's class is fixed by `H₀` with the trivial character
   (`ColourSingletNullHomology`). With the sign character, nonzero classes exist
   (`ColourSingletSignTwisted`).

**Result.** Item 2 has no source in the Bring–Weyl clause.
- The clause identifies Bring's coordinates with the weights of `5 = W ⊕ V`, so the weights span the
  sum-zero vectors of `R⁵` with `S₅` permuting coordinates. `H¹(Σ₄; R)` is two copies of the
  *sign-twisted* module (`BringH1Standard`). `no_equivariant_weight_map` shows that every
  `R`-linear map from sum-zero vectors to `R⁵` that intertwines the permutation action with the
  sign-twisted one vanishes, when `2` is a unit. Transpositions suffice.
- `singlet_weight_sign`: the colour-singlet weight `ε₂ + ε₃ + ε₄`, in sum-zero coordinates
  `(−3, −3, 2, 2, 2)`, is fixed by `H₀` under permutation and is sent to its negative by both
  generators under the sign-twisted action. So the natural carrier of "colour singlet" sits in
  the sign character, the case where null-homology fails.

The trivial character therefore stays a named premise. No measured value enters.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Fin

namespace QOU.BringsSurface.ColourWeightToH1NoGo

open Equiv

variable {R : Type*} [CommRing R]

/-- Permutation action on coordinates: `(σ · x)ᵢ = x (σ⁻¹ i)`. -/
def pa (σ : Perm (Fin 5)) (x : Fin 5 → R) : Fin 5 → R := fun i => x (σ⁻¹ i)

/-- Sum-zero vectors: the weight space of `SL₅` under the Bring–Weyl clause. -/
def SumZero (x : Fin 5 → R) : Prop := x 0 + x 1 + x 2 + x 3 + x 4 = 0

/-- The vector `eᵢ − eⱼ`. -/
def dv (i j : Fin 5) : Fin 5 → R := fun k => (if k = i then 1 else 0) - (if k = j then 1 else 0)

theorem dv_sumZero (i j : Fin 5) : SumZero (dv (R := R) i j) := by
  fin_cases i <;> fin_cases j <;> simp [SumZero, dv, Fin.ext_iff]

private theorem eq_zero_of_eq_neg {i2 : R} (h2 : (2 : R) * i2 = 1) {x : R} (h : x = -x) :
    x = 0 := by
  have : (2 : R) * x = 0 := by linear_combination h
  linear_combination i2 * this - x * h2

/-- Every equivariant map from the weights to the sign-twisted module kills `e₀ − e₁`. -/
theorem kills_e01 {i2 : R} (h2 : (2 : R) * i2 = 1) (f : (Fin 5 → R) → (Fin 5 → R))
    (heq : ∀ a b : Fin 5, a ≠ b → ∀ x, SumZero x → f (pa (swap a b) x) = - pa (swap a b) (f x)) :
    f (dv 0 1) = 0 := by
  have fix23 : pa (swap (2 : Fin 5) 3) (dv (R := R) 0 1) = dv 0 1 := by
    funext k; fin_cases k <;> simp [pa, dv, swap_apply_def]
  have fix34 : pa (swap (3 : Fin 5) 4) (dv (R := R) 0 1) = dv 0 1 := by
    funext k; fin_cases k <;> simp [pa, dv, swap_apply_def]
  have A := heq 2 3 (by decide) _ (dv_sumZero 0 1)
  have B := heq 3 4 (by decide) _ (dv_sumZero 0 1)
  rw [fix23] at A; rw [fix34] at B
  set y := f (dv 0 1)
  have a : ∀ k, y k = - y ((swap (2 : Fin 5) 3)⁻¹ k) := fun k => by
    have := congrFun A k; simpa [pa] using this
  have b : ∀ k, y k = - y ((swap (3 : Fin 5) 4)⁻¹ k) := fun k => by
    have := congrFun B k; simpa [pa] using this
  have a0 := a 0; have a1 := a 1; have a4 := a 4; have b2 := b 2; have b3 := b 3
  simp [swap_apply_def, Fin.ext_iff] at a0 a1 a4 b2 b3
  have w0 := eq_zero_of_eq_neg h2 a0
  have w1 := eq_zero_of_eq_neg h2 a1
  have w4 := eq_zero_of_eq_neg h2 a4
  have w2 := eq_zero_of_eq_neg h2 b2
  have w3 : y 3 = 0 := by linear_combination b3 - w4
  funext k; fin_cases k <;> simp [w0, w1, w2, w3, w4]

/-- **No equivariant map from the weights to `H¹`.** An `R`-linear map from sum-zero vectors
that turns the permutation action into the sign-twisted one (checked on transpositions) is zero
on every sum-zero vector, when `2` is a unit. -/
theorem no_equivariant_weight_map {i2 : R} (h2 : (2 : R) * i2 = 1)
    (f : (Fin 5 → R) → (Fin 5 → R))
    (hadd : ∀ x y, f (x + y) = f x + f y)
    (hsmul : ∀ (r : R) x, f (fun i => r * x i) = fun i => r * f x i)
    (heq : ∀ a b : Fin 5, a ≠ b → ∀ x, SumZero x → f (pa (swap a b) x) = - pa (swap a b) (f x))
    (x : Fin 5 → R) (hx : SumZero x) : f x = 0 := by
  have h01 := kills_e01 h2 f heq
  -- `eⱼ − e₀ = −(swap 1 j) · (e₀ − e₁)` for `j ≥ 2`, and `e₁ − e₀ = −(e₀ − e₁)`.
  have h0 : f 0 = 0 := by have := hadd 0 0; simpa using this
  have neg : ∀ v, f (-v) = - f v := fun v => by
    have h := hadd v (-v); rw [add_neg_cancel, h0] at h; exact (neg_eq_of_add_eq_zero_right h.symm).symm
  have kj : ∀ j : Fin 5, j ≠ 0 → j ≠ 1 → f (dv j 0) = 0 := fun j hj0 hj1 => by
    have hp : dv (R := R) j 0 = - pa (swap 1 j) (dv 0 1) := by
      fin_cases j <;> simp at hj0 hj1 ⊢ <;> funext k <;> fin_cases k <;>
        simp [dv, pa, swap_apply_def]
    have e := heq 1 j (Ne.symm hj1) _ (dv_sumZero 0 1)
    rw [hp, neg, e, h01]; funext k; simp [pa]
  have k1 : f (dv 1 0) = 0 := by
    have hp : dv (R := R) 1 0 = - dv 0 1 := by funext k; simp [dv]
    rw [hp, neg, h01, neg_zero]
  have decomp : x = (fun i => x 1 * dv 1 0 i) + (fun i => x 2 * dv 2 0 i) +
      (fun i => x 3 * dv 3 0 i) + (fun i => x 4 * dv 4 0 i) := by
    unfold SumZero at hx
    funext k; fin_cases k <;> simp [dv] <;> linear_combination hx
  rw [decomp, hadd, hadd, hadd, hsmul, hsmul, hsmul, hsmul, k1, kj 2 (by decide) (by decide),
    kj 3 (by decide) (by decide), kj 4 (by decide) (by decide)]
  funext k; simp

/-- The colour-singlet weight `ε₂ + ε₃ + ε₄` in sum-zero coordinates. -/
def singlet : Fin 5 → R := ![-3, -3, 2, 2, 2]

theorem singlet_sumZero : SumZero (singlet (R := R)) := by
  simp [SumZero, singlet]; ring

/-- `H₀` fixes the singlet weight under permutation, so under the sign-twisted action (the
action on `H¹`) both generators send it to its negative: the sign character. -/
theorem singlet_weight_sign :
    pa (swap 2 3) (singlet (R := R)) = singlet ∧ pa (swap 3 4) (singlet (R := R)) = singlet ∧
    - pa (swap 2 3) (singlet (R := R)) = - singlet ∧
    - pa (swap 3 4) (singlet (R := R)) = - singlet := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> funext k <;> fin_cases k <;> simp [pa, singlet, swap_apply_def]

/-- The singlet weight is nonzero once `3` is not zero, so it is a genuine sign-character
vector. -/
theorem singlet_ne_zero (h3 : (3 : R) ≠ 0) : singlet (R := R) ≠ 0 := by
  intro h; have := congrFun h 0; simp [singlet] at this; exact h3 this

end QOU.BringsSurface.ColourWeightToH1NoGo
