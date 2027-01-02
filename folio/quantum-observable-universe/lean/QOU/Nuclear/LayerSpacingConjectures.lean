import Mathlib.Tactic
import QOU.Nuclear.FoldLevelLadder

/-!
# QOU.Nuclear.LayerSpacingConjectures — what the layer spacing `ω` does to the asymmetry coefficient

Conjecture carriers for the family `conj:layer-spacing-law` (bean `qou-8d6i`). No measured value
appears; every statement is over a generic commutative domain of characteristic zero (no division). `QOU.Nuclear.FoldLevelLadder` proves the closure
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
variable {R : Type*} [CommRing R] [IsDomain R] [CharZero R]

/-- `a` is the asymmetry coefficient of the ladder of layer spacing `ω` at the closure `n`, with
`d` the level spacing: `d · n(n+1) = ω` (`levelSpacing` of `FoldLevelLadder`, stated without division)
and `8 a = A d` (the ladder costs `d (N − Z)² / 8`, `A = foldClosure n`). -/
def IsAsymCoeff (ω d a : ℕ → R) (n : ℕ) : Prop :=
  d n * ((n : R) * ((n : R) + 1)) = ω n ∧ 8 * a n = (foldClosure n : R) * d n

/-- The closure law in coefficient form: `12 a = (n+2) ω`. -/
theorem twelve_asymCoeff {ω d a : ℕ → R} {n : ℕ} (h : IsAsymCoeff ω d a n) :
    12 * a n = ((n : R) + 2) * ω n := by
  obtain ⟨h1, h2⟩ := h
  have h3 : (3 : R) * (foldClosure n : R) = 2 * n * (n + 1) * (n + 2) := by
    exact_mod_cast three_mul_foldClosure n
  have : (2 : R) * (12 * a n) = 2 * (((n : R) + 2) * ω n) := by
    linear_combination 3 * h2 + (d n) * h3 + 2 * ((n : R) + 2) * h1
  exact mul_left_cancel₀ (by norm_num) this

/-- Outer-layer share of the sites: `layerSize n · (n+2) = 3 · foldClosure n`. -/
theorem layerSize_mul (n : ℕ) : layerSize n * (n + 2) = 3 * foldClosure n := by
  rw [three_mul_foldClosure]; unfold layerSize; ring

/-- Conjecture (Reading, no instance): the radius law, `ω (n+2)` constant (the saturating Fermi gas). -/
class RadiusSpacingLaw (ω : ℕ → R) (c : R) : Prop where
  flat : ∀ n : ℕ, ω n * ((n : R) + 2) = c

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

variable {ω d a : ℕ → R} {n : ℕ}

theorem fixed_coeff {ω₀ : R} [h : FixedSpacingLaw ω ω₀] (hA : IsAsymCoeff ω d a n) (hn : 1 ≤ n) :
    12 * a n = ((n : R) + 2) * ω₀ := by
  rw [twelve_asymCoeff hA, h.law n hn]

theorem mixed_coeff {ωb : ℕ → R} {c ωs : R} [h : MixedSpacingLaw ω ωb c ωs]
    (hA : IsAsymCoeff ω d a n) (hn : 1 ≤ n) : 12 * a n = c + ((n : R) + 2) * ωs := by
  rw [twelve_asymCoeff hA, h.law n hn]
  linear_combination h.bulk n

/-- Radius law: the coefficient is flat, `12 a = c`. -/
theorem radius_coeff {c : R} [h : RadiusSpacingLaw ω c] (hA : IsAsymCoeff ω d a n) :
    12 * a n = c := by
  rw [twelve_asymCoeff hA, mul_comm]; exact h.flat n

/-- The fixed-spacing and radius-law coefficients meet at the closure `n = 2` (`A = 16`) exactly
when `4 ω₀ = c`. -/
theorem fixed_meets_radius_at_two {ω' d' a' : ℕ → R} {ω₀ c : R}
    [h : FixedSpacingLaw ω ω₀] [h' : RadiusSpacingLaw ω' c]
    (hA : IsAsymCoeff ω d a 2) (hA' : IsAsymCoeff ω' d' a' 2) :
    a 2 = a' 2 ↔ 4 * ω₀ = c := by
  have e1 := fixed_coeff (ω₀ := ω₀) hA (by norm_num)
  have e2 := radius_coeff (c := c) hA'
  norm_num at e1 e2
  constructor
  · intro h2
    linear_combination (-1 : R) * e1 + 12 * h2 + e2
  · intro h2
    have h12 : (12 : R) * a 2 = 12 * a' 2 := by
      linear_combination e1 + h2 - e2
    exact mul_left_cancel₀ (by norm_num) h12

/-- The surface-degenerate law gives `a (n+2) = c (n−1)`: it rises with `n` and saturates at `c`. -/
theorem surface_coeff {c : R} [h : SurfaceDegenerateLaw a c] (hn : 1 ≤ n) :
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
theorem family_coeff {c₀ w : R} [h : LayerSpacingLaw ω c₀ w] (hA : IsAsymCoeff ω d a n) (hn : 1 ≤ n) :
    12 * a n = c₀ + ((n : R) + 2) * w := by
  rw [twelve_asymCoeff hA]
  linear_combination h.law n hn

omit [IsDomain R] [CharZero R] in
/-- **What the family says.** Some constants `c₀, w` satisfy the law exactly when `(n + 2) ω n` grows
by the same amount from each layer to the next. -/
theorem exists_layerSpacingLaw_iff (ω : ℕ → R) :
    (∃ c₀ w : R, LayerSpacingLaw ω c₀ w) ↔
      ∀ n : ℕ, 1 ≤ n → ω (n + 2) * ((n : R) + 4) - ω (n + 1) * ((n : R) + 3)
        = ω (n + 1) * ((n : R) + 3) - ω n * ((n : R) + 2) := by
  constructor
  · rintro ⟨c₀, w, h⟩ n hn
    have h0 := h.law n hn
    have h1 := h.law (n + 1) (by omega)
    have h2 := h.law (n + 2) (by omega)
    push_cast at h1 h2
    linear_combination h2 - 2 * h1 + h0
  · intro h
    set w := ω 2 * 4 - ω 1 * 3 with hw
    have step : ∀ n : ℕ, ω (n + 2) * ((n : R) + 4) - ω (n + 1) * ((n : R) + 3) = w := by
      intro n
      induction n with
      | zero => rw [hw]; norm_num
      | succ n ih =>
        have := h (n + 1) (by omega)
        push_cast at this ⊢
        linear_combination this + ih
    refine ⟨ω 1 * 3 - 3 * w, w, ⟨fun n hn => ?_⟩⟩
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    clear hn
    induction k with
    | zero => push_cast; ring
    | succ k ih =>
      have := step k
      push_cast at ih ⊢
      linear_combination this + ih

omit [IsDomain R] [CharZero R] in
/-- **The two constants are free.** If every `n + 2` has an inverse, each pair `c₀, w` has a ladder
that obeys the law. -/
theorem layerSpacing_exists (c₀ w : R) (r : ℕ → R) (hr : ∀ n : ℕ, r n * ((n : R) + 2) = 1) :
    LayerSpacingLaw (fun n => c₀ * r n + w) c₀ w :=
  ⟨fun n _ => by linear_combination c₀ * hr n⟩

/-- The radius law is the instance `w = 0`. -/
instance radius_instance {c : R} [h : RadiusSpacingLaw ω c] : LayerSpacingLaw ω c 0 where
  law n _ := by rw [← h.flat n]; ring

/-- The fixed spacing is the instance `c₀ = 0`. -/
instance fixed_instance {ω₀ : R} [h : FixedSpacingLaw ω ω₀] : LayerSpacingLaw ω 0 ω₀ where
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
