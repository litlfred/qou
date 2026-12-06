import Mathlib.Tactic
import QOU.Nuclear.FoldLevelLadder

/-!
# QOU.Nuclear.LayerSpacingConjectures — what the layer spacing `ω` does to the asymmetry coefficient

Conjecture carriers for the family `conj:layer-spacing-law` (bean `qou-8d6i`). No measured value
appears; every statement is over a generic field. `QOU.Nuclear.FoldLevelLadder` proves the closure
law: at the closure `n` of the tetrahedral fold, `3 · A · d = 2 (n+2) ω`, where `A = foldClosure n`
and `d = levelSpacing ω n`. The Pauli ladder costs `d (N − Z)² / 8`, so the asymmetry coefficient
(the coefficient of `(N − Z)² / A`) is `a = A d / 8`, and `12 a = (n+2) ω`.

What the layer spacing law `ω(n)` is stays open. This file states four readings as classes and proves
what each one does to `a` and nothing more:

* `FermiGasSpacing ω c` (in `FoldLevelLadder`): `ω (n+2) = c`, so `12 a = c`: flat (the corpus radius law).
* `FixedSpacingLaw ω₀`: `ω n = ω₀`, so `12 a = (n+2) ω₀`, strictly increasing in `n` when `ω₀ > 0`.
* `MixedSpacingLaw`: radius-law bulk plus a fixed isospin spacing, `12 a = c + (n+2) ω_s`.
* `SurfaceDegenerateLaw`: the outer layer carries no ladder; its share of the sites is exactly `3/(n+2)`
  (`layerSize_mul`), so `12 a = c (n−1)/(n+2) · ...` rises and saturates (`surface_coeff`).

None has an instance. Which one governs is a Reading of the corpus.
-/

namespace QOU.Nuclear.LayerSpacingConjectures

open QOU.Nuclear.FoldLevelLadder

section Generic
variable {R : Type*} [Field R] [CharZero R]

/-- Asymmetry coefficient at the closure `n`: `A d / 8`, with `A = foldClosure n`,
`d = levelSpacing (ω n) n`. -/
noncomputable def asymCoeff (ω : ℕ → R) (n : ℕ) : R :=
  (foldClosure n : R) * levelSpacing (ω n) n / 8

/-- The closure law in coefficient form: `12 a = (n+2) ω`. -/
theorem twelve_asymCoeff (ω : ℕ → R) {n : ℕ} (hn : 1 ≤ n) :
    12 * asymCoeff ω n = ((n : R) + 2) * ω n := by
  have h := closure_mul_spacing (ω n) hn
  unfold asymCoeff
  linear_combination (1 / 2 : R) * h

/-- Outer-layer share of the sites: `layerSize n · (n+2) = 3 · foldClosure n`. -/
theorem layerSize_mul (n : ℕ) : layerSize n * (n + 2) = 3 * foldClosure n := by
  rw [three_mul_foldClosure]; unfold layerSize; ring

/-- Conjecture (Reading, no instance): the layer spacing is the same `ω₀` at every layer
(an oscillator ladder with a layer-independent spacing). -/
class FixedSpacingLaw (ω : ℕ → R) (ω₀ : R) : Prop where
  law : ∀ n : ℕ, 1 ≤ n → ω n = ω₀

/-- Conjecture (Reading, no instance): radius-law bulk plus a fixed isospin spacing `ω_s`:
`ω n = ωb n + ω_s` with `ωb n (n+2) = c`. -/
class MixedSpacingLaw (ω ωb : ℕ → R) (c ωs : R) : Prop where
  bulk : ∀ n : ℕ, ωb n * ((n : R) + 2) = c
  law : ∀ n : ℕ, 1 ≤ n → ω n = ωb n + ωs

/-- Conjecture (Reading, no instance): the outer layer is degenerate and carries no ladder, the
remaining sites carry the bulk coefficient `c` per site: `a · foldClosure n = c (foldClosure n − layerSize n)`. -/
class SurfaceDegenerateLaw (a : ℕ → R) (c : R) : Prop where
  law : ∀ n : ℕ, 1 ≤ n →
    a n * (foldClosure n : R) = c * ((foldClosure n : R) - (layerSize n : R))

theorem fixed_coeff {ω : ℕ → R} {ω₀ : R} [h : FixedSpacingLaw ω ω₀] {n : ℕ} (hn : 1 ≤ n) :
    12 * asymCoeff ω n = ((n : R) + 2) * ω₀ := by
  rw [twelve_asymCoeff ω hn, h.law n hn]

theorem mixed_coeff {ω ωb : ℕ → R} {c ωs : R} [h : MixedSpacingLaw ω ωb c ωs] {n : ℕ}
    (hn : 1 ≤ n) : 12 * asymCoeff ω n = c + ((n : R) + 2) * ωs := by
  rw [twelve_asymCoeff ω hn, h.law n hn]
  linear_combination h.bulk n

/-- Radius law: the coefficient is flat, `12 a = c`. -/
theorem radius_coeff {ω : ℕ → R} {c : R} [h : FermiGasSpacing ω c] {n : ℕ} (hn : 1 ≤ n) :
    12 * asymCoeff ω n = c := by
  rw [twelve_asymCoeff ω hn, mul_comm]; exact h.flat n

/-- The fixed-spacing and radius-law coefficients meet at the closure `n = 2` (`A = 16`) exactly
when `4 ω₀ = c`. -/
theorem fixed_meets_radius_at_two {ω ω' : ℕ → R} {ω₀ c : R}
    [h : FixedSpacingLaw ω ω₀] [h' : FermiGasSpacing ω' c] :
    asymCoeff ω 2 = asymCoeff ω' 2 ↔ 4 * ω₀ = c := by
  have e1 := fixed_coeff (ω := ω) (ω₀ := ω₀) (n := 2) (by norm_num)
  have e2 := radius_coeff (ω := ω') (c := c) (n := 2) (by norm_num)
  norm_num at e1 e2
  constructor
  · intro h2
    linear_combination (-1 : R) * e1 + 12 * h2 + e2
  · intro h2
    have h12 : (12 : R) * asymCoeff ω 2 = 12 * asymCoeff ω' 2 := by
      linear_combination e1 + h2 - e2
    exact mul_left_cancel₀ (by norm_num) h12

/-- The surface-degenerate law gives `a (n+2) = c (n−1)`: it rises with `n` and saturates at `c`. -/
theorem surface_coeff {a : ℕ → R} {c : R} [h : SurfaceDegenerateLaw a c] {n : ℕ} (hn : 1 ≤ n) :
    a n * ((n : R) + 2) = c * ((n : R) - 1) := by
  have hC : (foldClosure n : R) ≠ 0 := by
    have h3 : (3 : ℕ) * foldClosure n = 2 * n * (n + 1) * (n + 2) := three_mul_foldClosure n
    have : foldClosure n ≠ 0 := by
      intro h0; rw [h0] at h3
      have : 0 < 2 * n * (n + 1) * (n + 2) := by positivity
      omega
    exact_mod_cast this
  have hl : (layerSize n : R) * ((n : R) + 2) = 3 * (foldClosure n : R) := by exact_mod_cast layerSize_mul n
  have h1 := h.law n hn
  apply mul_left_cancel₀ hC
  linear_combination ((n : R) + 2) * h1 - c * hl

/-- **Conjecture (Reading, no instance): the layer spacing law, one family.** The layer spacing is a
radius-law part `c₀ / (n+2)` plus a fixed part `w`: `ω n = c₀/(n+2) + w`. The radius law is the instance
`w = 0`, the fixed spacing `c₀ = 0`, the mixed law both nonzero. Which `(c₀, w)` governs is open. -/
class LayerSpacingLaw (ω : ℕ → R) (c₀ w : R) : Prop where
  law : ∀ n : ℕ, 1 ≤ n → ω n * ((n : R) + 2) = c₀ + ((n : R) + 2) * w

/-- Family coefficient: `12 a = c₀ + (n+2) w`. -/
theorem family_coeff {ω : ℕ → R} {c₀ w : R} [h : LayerSpacingLaw ω c₀ w] {n : ℕ} (hn : 1 ≤ n) :
    12 * asymCoeff ω n = c₀ + ((n : R) + 2) * w := by
  rw [twelve_asymCoeff ω hn]
  linear_combination h.law n hn

/-- The radius law is the instance `w = 0`. -/
instance radius_instance {ω : ℕ → R} {c : R} [h : FermiGasSpacing ω c] : LayerSpacingLaw ω c 0 where
  law n _ := by rw [← h.flat n]; ring

/-- The fixed spacing is the instance `c₀ = 0`. -/
instance fixed_instance {ω : ℕ → R} {ω₀ : R} [h : FixedSpacingLaw ω ω₀] : LayerSpacingLaw ω 0 ω₀ where
  law n hn := by
    have := h.law n hn
    rw [this]; ring

end Generic

section Ordered
variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- Fixed positive spacing: the right-hand side `(n+2) ω₀` of `fixed_coeff` (that is, `12 a`) grows strictly
with the layer, unlike the flat radius law. -/
theorem fixed_coeff_strictMono {ω₀ : F} (hpos : 0 < ω₀) {n m : ℕ} (hnm : n < m) :
    ((n : F) + 2) * ω₀ < ((m : F) + 2) * ω₀ := by
  have hlt : (n : F) < m := by exact_mod_cast hnm
  nlinarith

end Ordered

end QOU.Nuclear.LayerSpacingConjectures
