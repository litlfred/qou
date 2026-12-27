/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Sector Architecture: First-Principles Braiding Uniqueness of `L = Λ² V` (`[CommRing R]`)

Pure ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`)
formalisation of the first-principles closure for the braiding `c_{L,L} = θ_L` on the determinant
line `L = Λ² V ≅ Λ³ W` inside `U = V ⊕ W*` (`Λ⁵ U ≅ 1`) — zero `ℝ`, zero `ℂ`, zero `Field`,
zero `Matrix`, zero `Classical`:

1. **Root-of-unity-free elimination of weak–color double braiding (`joint_volume_mu_elim`):**
   From `μ(Λ⁵ U, V) = 1` (`μ³ · α_V⁴ · q² = 1`) and `μ(Λ⁵ U, W*) = 1` (`μ² · α_W⁶ · q² = 1`),
   deduces `μ · α_V⁴ = α_W⁶` over any `[CommRing R]` with zero `ζ₃` ambiguity.
2. **Single-scale Hecke forcing (`single_scale_forces_thetaL_pow_five`):**
   Adding `L = Λ² V ≅ Λ³ W` (`c_L = α_V⁴ q² = α_W⁹ q³`) and single-scale Levi normalization
   `α_V = α_W = α` forces `α⁵ · q = 1`, `μ = α²`, and `c_L⁵ = q⁶` via the exact ring
   factorization `(α⁴ q²)⁵ - q⁶ = q⁶ (α⁵ q - 1)(α⁵ q + 1)(α¹⁰ q² + 1)`.
3. **Odd-5 ordered uniqueness & Shimizu Müger-centre exclusion (`ordered_uniqueness_thetaL`):**
   In any strictly ordered commutative ring, `x⁵ = y⁵ → x = y` (proved unconditionally via the
   sum-of-four-squares identity `2(y⁴ + y³x + y²x² + yx³ + x⁴) = y⁴ + x⁴ + (y² + yx)² + (x² + yx)²`).
   Hence `α = q⁻¹/⁵` and `c_L = θ_L = q⁶/⁵` are strictly unique with zero `±1` or `ζ₅` ambiguity;
   moreover `1 < q` forces `1 < c_L` and `1 < c_L² = B(L, L)`, certifying a non-trivial polar form
   on `⟨L⟩` and excluding Branch 1 (`c_L = 1`, degenerate Müger centre).
4. **Exact 1-bit relative weak–color chirality dichotomy (`chirality_bit_dichotomy`):**
   Isolates the sole discrete sign choice `s ∈ {+1, -1}` (`q_W = q^s`): `s = +1` gives
   `α⁵ q = 1, c_L⁵ = q⁶` (`F8` `a = 3/4`, `sin²θ_W = 3/8`), whereas `s = -1` gives
   `α⁵ = q⁵, c_L⁵ = q³⁰` (opposite color chirality, violating `F8`).

`0` `sorry`, `0` custom axioms.
-/

set_option autoImplicit false

namespace QOU.StandardModel.LagrangianBraidingUniqueness

section CommRingLayer

variable {R : Type*} [CommRing R]

/-- Determinant-line braiding scalar `c_{L,L} = α_V⁴ · q²` on `L = Λ² V`. -/
def detLineBraiding (αV q : R) : R := αV ^ 4 * q ^ 2

/-- Pointed quadratic form `Q(L^n) = c_L^{n²}` classifying braided structures on `⟨L⟩`
(Joyal–Street / `pointed-braided-quadratic-forms`). -/
def pointedQuad (cL : R) (n : ℕ) : R := cL ^ (n * n)

/-- Associated polar bicharacter (double braiding `B(L^m, L^n) = μ(L^m, L^n) = c_L^{2mn}`). -/
def pointedPolar (cL : R) (m n : ℕ) : R := cL ^ (2 * m * n)

/-- Exact quadratic-form polarization identity `Q(m + n) = Q(m) · Q(n) · B(m, n)` over `[CommRing R]`. -/
theorem pointedQuad_add (cL : R) (m n : ℕ) :
    pointedQuad cL (m + n) = pointedQuad cL m * pointedQuad cL n * pointedPolar cL m n := by
  unfold pointedQuad pointedPolar
  have hexp : (m + n) * (m + n) = m * m + n * n + 2 * m * n := by ring
  rw [hexp, pow_add, pow_add]

/-- On Branch 1 (`c_L = 1`, `κ = 0`), the polar bicharacter is identically `1` on every pair
`(L^m, L^n)`, placing `L` in the Müger centre and violating Shimizu non-degeneracy. -/
theorem branch1_polar_degenerate (m n : ℕ) :
    pointedPolar (1 : R) m n = 1 := by
  unfold pointedPolar
  exact one_pow _

/-- **Root-of-unity-free elimination of `μ(V, W*)` (`joint_volume_mu_elim`).**
From `μ(Λ⁵ U, V) = 1` (`μ³ · α_V⁴ · q² = 1`) and `μ(Λ⁵ U, W*) = 1` (`μ² · α_W⁶ · q² = 1`),
we deduce `μ · α_V⁴ = α_W⁶` over any `[CommRing R]` with zero division and zero `ζ₃` ambiguity. -/
theorem joint_volume_mu_elim {μ αV αW q : R}
    (hV : μ ^ 3 * αV ^ 4 * q ^ 2 = 1)
    (hW : μ ^ 2 * αW ^ 6 * q ^ 2 = 1) :
    μ * αV ^ 4 = αW ^ 6 := by
  linear_combination αW ^ 6 * hV - μ * αV ^ 4 * hW

/-- Exact ring factorization linking `α⁵ · q = 1` to `c_L⁵ = q⁶` where `c_L = α⁴ · q²`. -/
theorem thetaL_pow_five_factorization (α q : R) :
    detLineBraiding α q ^ 5 - q ^ 6 =
      q ^ 6 * (α ^ 5 * q - 1) * (α ^ 5 * q + 1) * (α ^ 10 * q ^ 2 + 1) := by
  unfold detLineBraiding
  ring

/-- **Single-scale Levi forcing (`single_scale_forces_thetaL_pow_five`).**
Over any `[CommRing R]` with invertible `α` (`α * αi = 1`) and `q` (`q * qi = 1`), imposing
joint-volume consistency (`μ³ α⁴ q² = 1`, `μ² α⁶ q² = 1`) and single-scale `Λ² V ≅ Λ³ W`
matching (`α⁴ q² = α⁹ q³`, i.e. `α_V = α_W = α` with `s = +1`) forces:
1. `α⁵ · q = 1`;
2. `μ = α²` (zero `ζ₃` ambiguity);
3. `c_L⁵ = q⁶` (ring-first form of `c_{L,L} = θ_L = q^{6/5}`). -/
theorem single_scale_forces_thetaL_pow_five {α αi q qi μ : R}
    (hα : α * αi = 1) (hq : q * qi = 1)
    (hV : μ ^ 3 * α ^ 4 * q ^ 2 = 1)
    (hW : μ ^ 2 * α ^ 6 * q ^ 2 = 1)
    (hMatch : α ^ 4 * q ^ 2 = α ^ 9 * q ^ 3) :
    α ^ 5 * q = 1 ∧ μ = α ^ 2 ∧ detLineBraiding α q ^ 5 = q ^ 6 := by
  have hα4 : α ^ 4 * αi ^ 4 = 1 := by rw [← mul_pow, hα, one_pow]
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have hα5q : α ^ 5 * q = 1 := by
    have h1 : (α ^ 4 * q ^ 2) * (αi ^ 4 * qi ^ 2) = (α ^ 9 * q ^ 3) * (αi ^ 4 * qi ^ 2) :=
      congrArg (· * (αi ^ 4 * qi ^ 2)) hMatch
    calc
      α ^ 5 * q = α ^ 5 * q * (α ^ 4 * αi ^ 4) * (q ^ 2 * qi ^ 2) := by
        rw [hα4, hq2]; ring
      _ = (α ^ 9 * q ^ 3) * (αi ^ 4 * qi ^ 2) := by ring
      _ = (α ^ 4 * q ^ 2) * (αi ^ 4 * qi ^ 2) := h1.symm
      _ = (α ^ 4 * αi ^ 4) * (q ^ 2 * qi ^ 2) := by ring
      _ = 1 := by rw [hα4, hq2, mul_one]
  have hμ_elim : μ * α ^ 4 = α ^ 6 := joint_volume_mu_elim hV hW
  have hμ : μ = α ^ 2 := by
    calc
      μ = μ * (α ^ 4 * αi ^ 4) := by rw [hα4, mul_one]
      _ = (μ * α ^ 4) * αi ^ 4 := by ring
      _ = α ^ 6 * αi ^ 4 := by rw [hμ_elim]
      _ = α ^ 2 * (α ^ 4 * αi ^ 4) := by ring
      _ = α ^ 2 := by rw [hα4, mul_one]
  have hcL5 : detLineBraiding α q ^ 5 = q ^ 6 := by
    have hfac := thetaL_pow_five_factorization α q
    rw [hα5q] at hfac
    linear_combination hfac
  exact ⟨hα5q, hμ, hcL5⟩

/-- **Exact 1-bit relative weak–color chirality dichotomy (`chirality_bit_dichotomy`).**
Under single-scale normalization `α_V = α_W = α` (`α * αi = 1`, `q * qi = 1`), the relative
chirality bit `s ∈ {+1, -1}` (`q_W = q^s`) splits cleanly into two algebraic branches:
* `s = +1` (same chirality, `F8` `a = 3/4`): `α⁴ q² = α⁹ q³` forces `α⁵ q = 1` and `c_L⁵ = q⁶`;
* `s = -1` (opposite color chirality, violates `F8`): `α⁴ q² = α⁹ q⁻³` forces `α⁵ = q⁵` and
  `c_L⁵ = q³⁰` (reducing to `c_L = q⁶` on the ordered branch `α = q`). -/
theorem chirality_bit_dichotomy {α αi q qi : R}
    (hα : α * αi = 1) (hq : q * qi = 1) :
    (α ^ 4 * q ^ 2 = α ^ 9 * q ^ 3 → α ^ 5 * q = 1 ∧ detLineBraiding α q ^ 5 = q ^ 6) ∧
    (α ^ 4 * q ^ 2 = α ^ 9 * qi ^ 3 → α ^ 5 = q ^ 5 ∧ detLineBraiding α q ^ 5 = q ^ 30) := by
  have hα4 : α ^ 4 * αi ^ 4 = 1 := by rw [← mul_pow, hα, one_pow]
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have hq3 : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  constructor
  · intro hPlus
    have hα5q : α ^ 5 * q = 1 := by
      have h1 : (α ^ 4 * q ^ 2) * (αi ^ 4 * qi ^ 2) = (α ^ 9 * q ^ 3) * (αi ^ 4 * qi ^ 2) :=
        congrArg (· * (αi ^ 4 * qi ^ 2)) hPlus
      calc
        α ^ 5 * q = (α ^ 9 * q ^ 3) * (αi ^ 4 * qi ^ 2) := by
          calc
            α ^ 5 * q = α ^ 5 * q * (α ^ 4 * αi ^ 4) * (q ^ 2 * qi ^ 2) := by
              rw [hα4, hq2]; ring
            _ = (α ^ 9 * q ^ 3) * (αi ^ 4 * qi ^ 2) := by ring
        _ = (α ^ 4 * q ^ 2) * (αi ^ 4 * qi ^ 2) := h1.symm
        _ = (α ^ 4 * αi ^ 4) * (q ^ 2 * qi ^ 2) := by ring
        _ = 1 := by rw [hα4, hq2, mul_one]
    have hcL5 : detLineBraiding α q ^ 5 = q ^ 6 := by
      have hfac := thetaL_pow_five_factorization α q
      rw [hα5q] at hfac
      linear_combination hfac
    exact ⟨hα5q, hcL5⟩
  · intro hMinus
    have hα5 : α ^ 5 = q ^ 5 := by
      have h1 : (α ^ 4 * q ^ 2) * (αi ^ 4 * q ^ 3) = (α ^ 9 * qi ^ 3) * (αi ^ 4 * q ^ 3) :=
        congrArg (· * (αi ^ 4 * q ^ 3)) hMinus
      calc
        α ^ 5 = α ^ 5 * (α ^ 4 * αi ^ 4) * (q ^ 3 * qi ^ 3) := by
          rw [hα4, hq3]; ring
        _ = (α ^ 9 * qi ^ 3) * (αi ^ 4 * q ^ 3) := by ring
        _ = (α ^ 4 * q ^ 2) * (αi ^ 4 * q ^ 3) := h1.symm
        _ = (α ^ 4 * αi ^ 4) * q ^ 5 := by ring
        _ = q ^ 5 := by rw [hα4, one_mul]
    have hcL5 : detLineBraiding α q ^ 5 = q ^ 30 := by
      unfold detLineBraiding
      calc
        (α ^ 4 * q ^ 2) ^ 5 = (α ^ 5) ^ 4 * q ^ 10 := by ring
        _ = (q ^ 5) ^ 4 * q ^ 10 := by rw [hα5]
        _ = q ^ 30 := by ring
    exact ⟨hα5, hcL5⟩

/-- Non-vacuity witness: explicit Split Levi Branch 2 realization over any `[CommRing R]`
with primitive 30th root `t * ti = 1` (`q = t³⁰`, `α = t⁻⁶`, `μ = t⁻¹²`, `c_L = t³⁶`). -/
theorem split_levi_branch2_witness {t ti : R} (ht : t * ti = 1) :
    let q := t ^ 30
    let α := ti ^ 6
    let μ := ti ^ 12
    μ ^ 3 * α ^ 4 * q ^ 2 = 1 ∧
    μ ^ 2 * α ^ 6 * q ^ 2 = 1 ∧
    α ^ 4 * q ^ 2 = α ^ 9 * q ^ 3 ∧
    detLineBraiding α q = t ^ 36 := by
  have hpow : ∀ n : ℕ, t ^ n * ti ^ n = 1 := fun n => by rw [← mul_pow, ht, one_pow]
  refine ⟨?_, ?_, ?_, ?_⟩
  · calc (ti ^ 12) ^ 3 * (ti ^ 6) ^ 4 * (t ^ 30) ^ 2 = t ^ 60 * ti ^ 60 := by ring
      _ = 1 := hpow 60
  · calc (ti ^ 12) ^ 2 * (ti ^ 6) ^ 6 * (t ^ 30) ^ 2 = t ^ 60 * ti ^ 60 := by ring
      _ = 1 := hpow 60
  · calc (ti ^ 6) ^ 4 * (t ^ 30) ^ 2 = t ^ 36 * (t ^ 24 * ti ^ 24) := by ring
      _ = t ^ 36 := by rw [hpow 24, mul_one]
      _ = t ^ 36 * (t ^ 54 * ti ^ 54) := by rw [hpow 54, mul_one]
      _ = (ti ^ 6) ^ 9 * (t ^ 30) ^ 3 := by ring
  · unfold detLineBraiding
    calc (ti ^ 6) ^ 4 * (t ^ 30) ^ 2 = t ^ 36 * (t ^ 24 * ti ^ 24) := by ring
      _ = t ^ 36 := by rw [hpow 24, mul_one]

end CommRingLayer

section OrderedCommRingLayer

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Helper: strict monotonicity of `x ↦ x⁵` over any strictly ordered commutative ring
(proved unconditionally via a sum of four squares, with zero division or sign case-splits). -/
theorem pow_five_strictMono {x y : R} (hxy : x < y) : x ^ 5 < y ^ 5 := by
  have hdiff : 2 * (y ^ 5 - x ^ 5) =
      (y - x) * ((y ^ 2) ^ 2 + (x ^ 2) ^ 2 + (y ^ 2 + y * x) ^ 2 + (x ^ 2 + y * x) ^ 2) := by
    ring
  have hyx_pos : 0 < y - x := sub_pos.mpr hxy
  have hsq_pos : 0 < (y ^ 2) ^ 2 + (x ^ 2) ^ 2 + (y ^ 2 + y * x) ^ 2 + (x ^ 2 + y * x) ^ 2 := by
    have hnn3 : 0 ≤ (y ^ 2 + y * x) ^ 2 := sq_nonneg _
    have hnn4 : 0 ≤ (x ^ 2 + y * x) ^ 2 := sq_nonneg _
    by_cases hx0 : x = 0
    · subst hx0
      have hy_pos : 0 < y := hxy
      have hy4 : 0 < (y ^ 2) ^ 2 := pow_pos (pow_pos hy_pos 2) 2
      have hx4 : 0 ≤ ((0 : R) ^ 2) ^ 2 := sq_nonneg _
      linarith
    · have hx2_pos : 0 < x ^ 2 := sq_pos_of_ne_zero hx0
      have hx4_pos : 0 < (x ^ 2) ^ 2 := pow_pos hx2_pos 2
      have hy4_nn : 0 ≤ (y ^ 2) ^ 2 := sq_nonneg _
      linarith
  have h2pos : 0 < 2 * (y ^ 5 - x ^ 5) := by
    rw [hdiff]
    exact mul_pos hyx_pos hsq_pos
  linarith

/-- Injectivity of `x ↦ x⁵` over any strictly ordered commutative ring: zero `±1` or `ζ₅` ambiguity. -/
theorem pow_five_injective {x y : R} (h : x ^ 5 = y ^ 5) : x = y := by
  rcases lt_trichotomy x y with hlt | heq | hgt
  · exact absurd h (ne_of_lt (pow_five_strictMono hlt))
  · exact heq
  · exact absurd h (ne_of_gt (pow_five_strictMono hgt))

/-- **Odd-5 ordered uniqueness & non-degenerate polar form (`ordered_uniqueness_thetaL`).**
In any strictly ordered commutative ring with `q * qi = 1` and `1 < q`:
1. Any two solutions `α₁, α₂` to `α⁵ · q = 1` are strictly equal (`α₁ = α₂`);
2. Any two solutions `cL₁, cL₂` to `c_L⁵ = q⁶` are strictly equal (`cL₁ = cL₂`);
3. `1 < cL₁` and `1 < pointedPolar cL₁ 1 1` (`= cL₁²`), certifying strict non-degeneracy of
   the pointed braiding on `⟨L⟩` and strictly excluding Branch 1 (`c_L = 1`). -/
theorem ordered_uniqueness_thetaL {q qi α₁ α₂ cL₁ cL₂ : R}
    (hq : q * qi = 1) (hq1 : 1 < q)
    (hα₁ : α₁ ^ 5 * q = 1) (hα₂ : α₂ ^ 5 * q = 1)
    (hc₁ : cL₁ ^ 5 = q ^ 6) (hc₂ : cL₂ ^ 5 = q ^ 6) :
    α₁ = α₂ ∧ cL₁ = cL₂ ∧ 1 < cL₁ ∧ 1 < pointedPolar cL₁ 1 1 := by
  have hα_eq : α₁ = α₂ := by
    apply pow_five_injective
    calc
      α₁ ^ 5 = (α₁ ^ 5 * q) * qi := by linear_combination -(α₁ ^ 5) * hq
      _ = 1 * qi := by rw [hα₁]
      _ = (α₂ ^ 5 * q) * qi := by rw [hα₂]
      _ = α₂ ^ 5 := by linear_combination (α₂ ^ 5) * hq
  have hc_eq : cL₁ = cL₂ := pow_five_injective (hc₁.trans hc₂.symm)
  have hq6_gt1 : (1 : R) < q ^ 6 := one_lt_pow₀ hq1 (by norm_num)
  have hc1_gt1 : 1 < cL₁ := by
    by_contra hle
    have hle' : cL₁ ≤ 1 := le_of_not_gt hle
    rcases lt_or_eq_of_le hle' with hlt | heq
    · have h5 : cL₁ ^ 5 < (1 : R) ^ 5 := pow_five_strictMono hlt
      rw [one_pow, hc₁] at h5
      exact not_lt_of_gt hq6_gt1 h5
    · rw [heq, one_pow] at hc₁
      exact not_lt_of_ge (le_of_eq hc₁.symm) hq6_gt1
  have hpolar_gt1 : 1 < pointedPolar cL₁ 1 1 := by
    unfold pointedPolar
    have : (2 * 1 * 1 : ℕ) = 2 := rfl
    rw [this]
    exact one_lt_pow₀ hc1_gt1 (by norm_num)
  exact ⟨hα_eq, hc_eq, hc1_gt1, hpolar_gt1⟩

end OrderedCommRingLayer

end QOU.StandardModel.LagrangianBraidingUniqueness
