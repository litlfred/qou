/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The binding contribution of a level decays geometrically

The mass of a level is `𝔪(V) = ∑ᵢ ℓ(|Vᵢ|) + z² ∑_{i<j} ℓ(Vᵢ Vⱼ)` for the values `Vᵢ` of the
generators and one function `ℓ`. The values at level `n + 1` are `zⁿ Vᵢ`, where `z` is the Markov
parameter and `0 ≤ z ≤ 1`. If `|ℓ x| ≤ C |x|` on the arguments that occur, then the binding
contribution `Δ⁽ⁿ⁺¹⁾`, the mass of the free system minus the mass of the atom, satisfies
`|Δ⁽ⁿ⁺¹⁾| ≤ C W zⁿ` with one constant `W` for all levels.

**Why.** Each argument at level `n + 1` is `zⁿ` or `z²ⁿ` times the argument at level one, so its
absolute value is at most `zⁿ` times the first one. The function `ℓ` is linearly bounded, so each
of the finitely many terms of the mass shrinks at least as fast as `zⁿ`.

Everything here holds over an ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.MassTheory.LevelBindingDecay

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The mass of a level with generator values `V`: one term for each generator and one for each pair
of generators. -/
def levelMass (ℓ : R → R) (z : R) {k : ℕ} (V : Fin k → R) : R :=
  ∑ i, ℓ |V i| + z ^ 2 * ∑ p : Fin k × Fin k with p.1 < p.2, ℓ (V p.1 * V p.2)

/-- The sum of the absolute values of the arguments, with the weights of the mass. -/
def weight (z : R) {k : ℕ} (V : Fin k → R) : R :=
  ∑ i, |V i| + z ^ 2 * ∑ p : Fin k × Fin k with p.1 < p.2, |V p.1 * V p.2|

theorem weight_nonneg (z : R) {k : ℕ} (V : Fin k → R) : 0 ≤ weight z V :=
  add_nonneg (sum_nonneg fun _ _ => abs_nonneg _)
    (mul_nonneg (sq_nonneg z) (sum_nonneg fun _ _ => abs_nonneg _))

/-- Scaling the generator values by `t` with `0 ≤ t ≤ 1` scales the bound on the mass by `t`. -/
theorem abs_levelMass_le {ℓ : R → R} {C r z t : R} (hC : 0 ≤ C)
    (hℓ : ∀ x, |x| ≤ r → |ℓ x| ≤ C * |x|) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) {k : ℕ} {V : Fin k → R}
    (h1 : ∀ i, |V i| ≤ r) (h2 : ∀ i j, i < j → |V i * V j| ≤ r) :
    |levelMass ℓ z (fun i => t * V i)| ≤ C * weight z V * t := by
  have shrink : ∀ x, |x| ≤ r → ∀ s, 0 ≤ s → s ≤ t → |ℓ (s * x)| ≤ C * |x| * t := by
    intro x hx s hs hst
    have hx0 := abs_nonneg x
    have e : |s * x| = s * |x| := by rw [abs_mul, abs_of_nonneg hs]
    have h3 : s * |x| ≤ t * |x| := mul_le_mul_of_nonneg_right hst hx0
    have h4 : t * |x| ≤ |x| := mul_le_of_le_one_left hx0 ht1
    calc |ℓ (s * x)| ≤ C * |s * x| := hℓ _ (by rw [e]; exact h3.trans (h4.trans hx))
      _ ≤ C * (t * |x|) := by rw [e]; exact mul_le_mul_of_nonneg_left h3 hC
      _ = C * |x| * t := by ring
  have s1 : |∑ i, ℓ (|t * V i|)| ≤ C * (∑ i, |V i|) * t := by
    rw [mul_sum, sum_mul]
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun i _ => ?_)
    rw [abs_mul, abs_of_nonneg ht0]
    simpa only [abs_abs] using shrink |V i| (by rw [abs_abs]; exact h1 i) t ht0 le_rfl
  have s2 : |∑ p : Fin k × Fin k with p.1 < p.2, ℓ (t * V p.1 * (t * V p.2))| ≤
      C * (∑ p : Fin k × Fin k with p.1 < p.2, |V p.1 * V p.2|) * t := by
    rw [mul_sum, sum_mul]
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun p hp => ?_)
    rw [show t * V p.1 * (t * V p.2) = t * t * (V p.1 * V p.2) by ring]
    exact shrink _ (h2 _ _ (mem_filter.1 hp).2) _ (mul_nonneg ht0 ht0)
      (mul_le_of_le_one_left ht0 ht1)
  calc |levelMass ℓ z (fun i => t * V i)|
      ≤ |∑ i, ℓ (|t * V i|)| +
        z ^ 2 * |∑ p : Fin k × Fin k with p.1 < p.2, ℓ (t * V p.1 * (t * V p.2))| := by
        refine (abs_add_le _ _).trans_eq ?_
        rw [abs_mul, abs_of_nonneg (sq_nonneg z)]
    _ ≤ C * (∑ i, |V i|) * t +
        z ^ 2 * (C * (∑ p : Fin k × Fin k with p.1 < p.2, |V p.1 * V p.2|) * t) :=
        add_le_add s1 (mul_le_mul_of_nonneg_left s2 (sq_nonneg z))
    _ = C * weight z V * t := by rw [weight]; ring

/-- The binding contribution of level `n + 1`: the mass of the free system minus the mass of the
atom, where the generator values at level `n + 1` are `zⁿ` times those at level one. -/
def levelBinding (ℓ : R → R) (z : R) {k l : ℕ} (free : Fin k → R) (atom : Fin l → R) (n : ℕ) : R :=
  levelMass ℓ z (fun i => z ^ n * free i) - levelMass ℓ z (fun i => z ^ n * atom i)

/-- **The binding contribution decays geometrically.** Let `0 ≤ z ≤ 1`, and let `ℓ` be bounded by
`C |x|` for `|x| ≤ r`, where `r` bounds the level-one generator values and their products in pairs.
Then the binding contribution of level `n + 1` is at most `C W zⁿ`, where `W` is the sum of the
weights of the free system and the atom. In particular `C W` bounds every level. -/
theorem abs_levelBinding_le {ℓ : R → R} {C r z : R} (hC : 0 ≤ C)
    (hℓ : ∀ x, |x| ≤ r → |ℓ x| ≤ C * |x|) (hz0 : 0 ≤ z) (hz1 : z ≤ 1) {k l : ℕ}
    {free : Fin k → R} {atom : Fin l → R}
    (f1 : ∀ i, |free i| ≤ r) (f2 : ∀ i j, i < j → |free i * free j| ≤ r)
    (a1 : ∀ i, |atom i| ≤ r) (a2 : ∀ i j, i < j → |atom i * atom j| ≤ r) (n : ℕ) :
    |levelBinding ℓ z free atom n| ≤ C * (weight z free + weight z atom) * z ^ n ∧
      |levelBinding ℓ z free atom n| ≤ C * (weight z free + weight z atom) := by
  have hn0 := pow_nonneg hz0 n
  have hn1 := pow_le_one₀ (n := n) hz0 hz1
  have h : |levelBinding ℓ z free atom n| ≤ C * (weight z free + weight z atom) * z ^ n :=
    calc _ ≤ |levelMass ℓ z (fun i => z ^ n * free i)| +
          |levelMass ℓ z (fun i => z ^ n * atom i)| := abs_sub _ _
      _ ≤ C * weight z free * z ^ n + C * weight z atom * z ^ n :=
          add_le_add (abs_levelMass_le hC hℓ hn0 hn1 f1 f2) (abs_levelMass_le hC hℓ hn0 hn1 a1 a2)
      _ = _ := by ring
  exact ⟨h, h.trans (mul_le_of_le_one_right
    (mul_nonneg hC (add_nonneg (weight_nonneg z free) (weight_nonneg z atom))) hn1)⟩

end QOU.MassTheory.LevelBindingDecay
