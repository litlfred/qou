/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Ring-Generic `N = 4` Cyclic Faddeev Denominator & `ℤ₄`-Faithful Fibre Coupling (`qou-ztod`)

Provides the pure-algebraic `[CommRing R]` substrate core of bean `qou-ztod` (*"bridge
`CyclicFaddeevPhi` at `N = 4` to the `ζ₄` analytic model"*), with **zero `sorry`**, **zero custom
axioms**, **zero `[Field]` / `field_simp`**, and **zero transcendental tokens**:

1. **Ring-Generic Cyclic `q`-Pochhammer & `N = 4` Collapse (`[CommRing R]`):**
   - Defines `cyclicDenomRing ζ x N = ∏_{k < N} (1 - x · ζ^k)` and the ring-generic multiplicative
     shift class `CyclicFaddeevPhiRing ζ N D` (`0 < N`, `ζ^N = 1`, boundary-trade
     `(1 - x) D(ζ x) = (1 - x ζ^N) D(x)`, exact periodicity `D(ζ x) = D(x)`).
   - Proves (`zeta4_cyclicDenomRing_collapse`, `cyclicFaddeevPhiRing_zeta4`) that for any element
     `ζ : R` satisfying `ζ^2 = -1` in any `[CommRing R]`, `cyclicDenomRing ζ x 4 = 1 - x^4` and
     `CyclicFaddeevPhiRing ζ 4 (fun x => cyclicDenomRing ζ x 4)` holds unconditionally.

2. **`ℤ₄`-Faithfulness Falsifier on Bare Periodic Cyclic Carriers:**
   - Defines `IsZeta4FaithfulMap rot A` on `A : X → R` (`orbitSum = 0` and `signIsotype = 0`).
   - Proves (`IsZeta4FaithfulMap.two_mul_rot_sq_add_eq_zero`) that faithfulness forces
     `2 · (A(rot²(x)) + A(x)) = 0`.
   - Proves (`cyclicFaddeevPhiFour_orbit_and_falsifier`) that for any `CyclicFaddeevPhiRing ζ 4 D`
     and equivariant map `μ : X → R` (`μ(rot x) = ζ · μ(x)`), `D ∘ μ` has vanishing sign isotype
     but 4-step orbit sum `4 · D(μ x)`; hence under `IsLeftRegular (4 : R)`, `D ∘ μ` is
     `IsZeta4FaithfulMap` **if and only if** `∀ x, D(μ x) = 0`.

3. **Coupled Fibre-A Multiplicative Bridge (`V(x) · D(μ(x))`):**
   - Proves (`zeta4Faithful_mul_cyclicFaddeevPhiFour`) that multiplying any `ℤ₄`-faithful carrier
     `V : X → R` by any `CyclicFaddeevPhiRing ζ 4 D` along an equivariant `μ` (`μ(rot x) = ζ · μ x`)
     yields a `ℤ₄`-faithful coupled fibre object `x ↦ V x * D (μ x)`.

-- Ref: [faddeev1995] Faddeev, Discrete Heisenberg-Weyl group and modular group, Lett. Math. Phys. 34 (1995) 249
-/

set_option autoImplicit false

namespace QOU.QBeta.CyclicFaddeevZeta4RingBridge

open Finset

/-! ## Section 1: Ring-Generic Cyclic Pochhammer & `ζ² = -1` (`N = 4`) Collapse -/

section RingCyclicFaddeev

variable {R : Type*} [CommRing R]

/-- Ring-generic finite `q`-Pochhammer denominator `(x; ζ)_N = ∏_{k < N} (1 - x · ζ^k)`. -/
def cyclicDenomRing (ζ x : R) (N : ℕ) : R :=
  ∏ k ∈ range N, (1 - x * ζ ^ k)

/-- Ring-generic multiplicative shift class on the root-of-unity fibre branch. -/
class CyclicFaddeevPhiRing (ζ : R) (N : ℕ) (D : R → R) : Prop where
  hN : 0 < N
  pow_eq_one : ζ ^ N = 1
  shift_factor : ∀ x : R, (1 - x) * D (ζ * x) = (1 - x * ζ ^ N) * D x
  periodic : ∀ x : R, D (ζ * x) = D x

/-- Iterated periodicity `D(ζ^j · x) = D(x)` over `[CommRing R]`. -/
theorem cyclicFaddeevPhiRing_periodic_pow {ζ : R} {N : ℕ} {D : R → R}
    [h : CyclicFaddeevPhiRing ζ N D] (x : R) (j : ℕ) :
    D (ζ ^ j * x) = D x := by
  induction j with
  | zero => simp
  | succ k ih =>
    have he : ζ ^ (k + 1) * x = ζ * (ζ ^ k * x) := by ring
    rw [he, h.periodic, ih]

/-- Finite boundary-trade law `(1 - x) · (ζx; ζ)_m = (1 - x ζ^m) · (x; ζ)_m` over `[CommRing R]`. -/
theorem cyclicDenomRing_shift_factor (ζ x : R) (m : ℕ) :
    (1 - x) * cyclicDenomRing ζ (ζ * x) m = (1 - x * ζ ^ m) * cyclicDenomRing ζ x m := by
  let h : ℕ → R := fun k => 1 - x * ζ ^ k
  have hshift : cyclicDenomRing ζ (ζ * x) m = ∏ k ∈ range m, h (k + 1) := by
    unfold cyclicDenomRing
    exact Finset.prod_congr rfl fun k _ => by dsimp only [h]; ring
  have hleft : (1 - x) * cyclicDenomRing ζ (ζ * x) m = ∏ k ∈ range (m + 1), h k := by
    rw [hshift, Finset.prod_range_succ']
    dsimp only [h]
    ring
  have hright : (1 - x * ζ ^ m) * cyclicDenomRing ζ x m = ∏ k ∈ range (m + 1), h k := by
    unfold cyclicDenomRing
    rw [Finset.prod_range_succ]
    dsimp only [h]
    ring
  rw [hleft, hright]

/-- **`N = 4` Cyclotomic Collapse over `[CommRing R]` (`ζ² = -1 ⟹ (x; ζ)₄ = 1 - x⁴`):**
Whenever `ζ^2 = -1`, `(1 - x)(1 - xζ)(1 - xζ²)(1 - xζ³) = 1 - x^4` and `ζ^4 = 1`. -/
theorem zeta4_cyclicDenomRing_collapse {ζ : R} (hζ : ζ ^ 2 = -1) (x : R) :
    ζ ^ 4 = 1 ∧ cyclicDenomRing ζ x 4 = 1 - x ^ 4 := by
  have hζ4 : ζ ^ 4 = 1 := by linear_combination (ζ ^ 2 - 1) * hζ
  have hζ3 : ζ ^ 3 = -ζ := by linear_combination ζ * hζ
  refine ⟨hζ4, ?_⟩
  unfold cyclicDenomRing
  rw [Finset.prod_range_succ, Finset.prod_range_succ, Finset.prod_range_succ,
    Finset.prod_range_succ, Finset.prod_range_zero]
  simp only [pow_zero, pow_one, mul_one, one_mul]
  rw [hζ, hζ3]
  linear_combination (x ^ 4 - x ^ 2) * hζ

/-- **Unconditional `N = 4` `CyclicFaddeevPhiRing` Instance over `[CommRing R]` (`ζ² = -1`):** -/
theorem cyclicFaddeevPhiRing_zeta4 {ζ : R} (hζ : ζ ^ 2 = -1) :
    CyclicFaddeevPhiRing ζ 4 (fun x => cyclicDenomRing ζ x 4) where
  hN := by decide
  pow_eq_one := (zeta4_cyclicDenomRing_collapse hζ 0).1
  shift_factor x := cyclicDenomRing_shift_factor ζ x 4
  periodic x := by
    obtain ⟨hζ4, hcol1⟩ := zeta4_cyclicDenomRing_collapse hζ (ζ * x)
    obtain ⟨_, hcol2⟩ := zeta4_cyclicDenomRing_collapse hζ x
    rw [hcol1, hcol2, mul_pow, hζ4, one_mul]

end RingCyclicFaddeev

/-! ## Section 2: `ℤ₄`-Faithfulness Falsifier & Coupled Fibre-A Product Bridge -/

section Zeta4FaithfulCoupling

variable {X R : Type*} [CommRing R]

/-- Ring-generic `ℤ₄`-faithfulness predicate along a step map `rot : X → X`: both the trivial
isotype (4-step orbit sum) and the sign isotype (alternating 4-step sum) vanish. -/
def IsZeta4FaithfulMap (rot : X → X) (A : X → R) : Prop :=
  (∀ x : X, A x + A (rot x) + A (rot (rot x)) + A (rot (rot (rot x))) = 0) ∧
  (∀ x : X, A x - A (rot x) + A (rot (rot x)) - A (rot (rot (rot x))) = 0)

/-- Adding the orbit-sum and sign-isotype equations forces `2 * (A (rot² x) + A x) = 0`. -/
theorem IsZeta4FaithfulMap.two_mul_rot_sq_add_eq_zero {rot : X → X} {A : X → R}
    (h : IsZeta4FaithfulMap rot A) (x : X) :
    (2 : R) * (A (rot (rot x)) + A x) = 0 := by
  have h1 := h.1 x
  have h2 := h.2 x
  linear_combination h1 + h2

/-- **Orbit Evaluation & Falsifier on Bare Periodic Cyclic Carriers (`qou-ztod`):**
Let `D : R → R` satisfy `CyclicFaddeevPhiRing ζ 4 D` and let `μ : X → R` satisfy
`μ (rot x) = ζ * μ x`. Then:
1. Every `rot`-iterate leaves `D ∘ μ` invariant (`D(μ(rot x)) = D(μ x)`), so the alternating sign
   isotype vanishes identically while the 4-step orbit sum equals `4 * D (μ x)`;
2. Whenever `IsLeftRegular (4 : R)`, `D ∘ μ` satisfies `IsZeta4FaithfulMap rot` **iff**
   `∀ x, D (μ x) = 0`. -/
theorem cyclicFaddeevPhiFour_orbit_and_falsifier
    {ζ : R} {D : R → R} [hD : CyclicFaddeevPhiRing ζ 4 D]
    {rot : X → X} {μ : X → R} (hμ : ∀ x : X, μ (rot x) = ζ * μ x) :
    (∀ x : X, D (μ (rot x)) = D (μ x)) ∧
    (∀ x : X,
      D (μ x) + D (μ (rot x)) + D (μ (rot (rot x))) + D (μ (rot (rot (rot x)))) =
        4 * D (μ x)) ∧
    (∀ x : X,
      D (μ x) - D (μ (rot x)) + D (μ (rot (rot x))) - D (μ (rot (rot (rot x)))) = 0) ∧
    (IsLeftRegular (4 : R) →
      (IsZeta4FaithfulMap rot (fun x => D (μ x)) ↔ ∀ x : X, D (μ x) = 0)) := by
  have hinv : ∀ x : X, D (μ (rot x)) = D (μ x) := fun x => by
    rw [hμ x, hD.periodic]
  have hinv2 : ∀ x : X, D (μ (rot (rot x))) = D (μ x) := fun x => by
    rw [hinv (rot x), hinv x]
  have hinv3 : ∀ x : X, D (μ (rot (rot (rot x)))) = D (μ x) := fun x => by
    rw [hinv (rot (rot x)), hinv2 x]
  have horb : ∀ x : X,
      D (μ x) + D (μ (rot x)) + D (μ (rot (rot x))) + D (μ (rot (rot (rot x)))) =
        4 * D (μ x) := fun x => by
    rw [hinv x, hinv2 x, hinv3 x]; ring
  have hsign : ∀ x : X,
      D (μ x) - D (μ (rot x)) + D (μ (rot (rot x))) - D (μ (rot (rot (rot x)))) = 0 := fun x => by
    rw [hinv x, hinv2 x, hinv3 x]; ring
  refine ⟨hinv, horb, hsign, fun hreg => ?_⟩
  constructor
  · intro hf x
    have h0 := hf.1 x
    rw [horb x] at h0
    have hmul : (4 : R) * D (μ x) = (4 : R) * 0 := by rw [mul_zero]; exact h0
    exact hreg hmul
  · intro hz
    refine ⟨fun x => by simp [hz], fun x => by simp [hz]⟩

/-- **Coupled Fibre-A Multiplicative Bridge over `[CommRing R]` (`qou-ztod`):**
Whenever `V : X → R` satisfies `IsZeta4FaithfulMap rot V`, `D : R → R` satisfies
`CyclicFaddeevPhiRing ζ 4 D`, and `μ : X → R` is `(rot, ζ)`-equivariant (`μ (rot x) = ζ * μ x`),
the coupled fibre product `x ↦ V x * D (μ x)` satisfies `IsZeta4FaithfulMap rot`. -/
theorem zeta4Faithful_mul_cyclicFaddeevPhiFour
    {ζ : R} {D : R → R} [hD : CyclicFaddeevPhiRing ζ 4 D]
    {rot : X → X} {μ V : X → R}
    (hμ : ∀ x : X, μ (rot x) = ζ * μ x)
    (hV : IsZeta4FaithfulMap rot V) :
    IsZeta4FaithfulMap rot (fun x => V x * D (μ x)) := by
  have hinv : ∀ x : X, D (μ (rot x)) = D (μ x) := fun x => by rw [hμ x, hD.periodic]
  have hinv2 : ∀ x : X, D (μ (rot (rot x))) = D (μ x) := fun x => by rw [hinv, hinv]
  have hinv3 : ∀ x : X, D (μ (rot (rot (rot x)))) = D (μ x) := fun x => by rw [hinv, hinv2]
  refine ⟨fun x => ?_, fun x => ?_⟩
  · dsimp only
    rw [hinv x, hinv2 x, hinv3 x]
    linear_combination D (μ x) * hV.1 x
  · dsimp only
    rw [hinv x, hinv2 x, hinv3 x]
    linear_combination D (μ x) * hV.2 x

end Zeta4FaithfulCoupling

end QOU.QBeta.CyclicFaddeevZeta4RingBridge
