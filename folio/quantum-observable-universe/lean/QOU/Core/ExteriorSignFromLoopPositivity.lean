/-
  The sign on `Λ²V`: the antisymmetric sign is forced by a positive loop.

  Bean `qou-x09d`, open item 1: balancing fixes the braiding `c` on the singlet channel
  `Λ²V ≅ 𝟙` only up to sign, `(θ·c)² = 1` with `θ` the twist of `V`, and the symmetric
  quotient (`θ·c = +1`, the orthogonal `O_q(2)` sign) satisfies the axioms as well as the
  antisymmetric one (`θ·c = −1`, the `SL_q(2)` sign).

  This file shows that, for a rank-two self-dual `V` whose braiding has the Temperley–Lieb
  form `σ = a·1 + b·e` (`e` = cup ∘ cap, loop `δ`), the sign is decided by the sign of the
  loop:

  1. **Yang–Baxter gives one scalar equation** (`ybe_scalar_of_braid`). With
     `e₁e₂e₁ = e₁`, `e₂e₁e₂ = e₂`, the braid relation for `σᵢ = a + b eᵢ` and a unit `b` is
     `a² + a b δ + b² = 0`, whenever `e₁ − e₂` carries no scalar torsion
     (`QOU.BraidsAndKnots.WeakDoublet.tl_braid_difference`).
  2. **The twist is the partial trace** (`twist_of_partial_trace`). The pivotal identity
     `δ θ = λ₊ (δ² − 1) + λ₋` of `QOU.Core.ExteriorPivotalTraceAndWedgeDuality`, with
     `λ₊ = a` on the adjoint channel and `λ₋ = a + bδ` on the singlet, gives `θ = aδ + b`
     when `δ` is a unit.
  3. **The balancing product is `a b`** (`twist_singlet_product`): `θ λ₋ = a b` and
     `a b δ = −(a² + b²)`.
  4. **The sign** (`antisymmetric_sign_of_loop_pos`). Over an ordered commutative ring with
     `a` a unit, balancing `(θ λ₋)² = 1` and a positive loop `δ > 0` force `θ λ₋ = −1`,
     `b = −a⁻¹` and `δ = a² + a⁻²`. The orthogonal sign `θ λ₋ = +1` forces
     `δ = −(a² + a⁻²) < 0` (`orthogonal_sign_loop_neg`).
  5. **Both signs are consistent** (`both_signs_satisfy_ybe`): `b = ∓a⁻¹` with
     `δ = ±(a² + a⁻²)` solve the Yang–Baxter scalar for every unit `a`, so neither sign is
     excluded by Yang–Baxter and balancing alone; the loop's sign is the extra premise.

  So item 1 is reduced, not closed: the antisymmetric sign follows from the positivity of
  the quantum dimension `δ` of `V`, and from nothing weaker among these premises.

  Ring-first: generic `CommRing` for 1–3 and 5; the order enters only in 4. Inverses are
  explicit witnesses `a * ai = 1`; no fractions, no `sorry`, no axioms.

  -- Ref: [kauffman1987] L. H. Kauffman, State models and the Jones polynomial,
  --   Topology 26 (1987) 395–407
  -- Ref: [turaev1994] V. G. Turaev, Quantum Invariants of Knots and 3-Manifolds (1994), §XII
  -- Ref: [leitner2026] bean qou-x09d item 1
-/
import QOU.BraidsAndKnots.WeakDoubletTLBraid
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

set_option autoImplicit false

namespace QOU.Core.ExteriorSignFromLoopPositivity

section Generic

variable {R : Type*} [CommRing R]

/-- **Yang–Baxter for a Temperley–Lieb braiding is one scalar equation.** -/
theorem ybe_scalar_of_braid {A : Type*} [Ring A] [Algebra R A]
    (a b bi δ : R) (hb : b * bi = 1) (X Y : A)
    (hX : X * X = δ • X) (hY : Y * Y = δ • Y)
    (hXYX : X * Y * X = X) (hYXY : Y * X * Y = Y)
    (hfree : ∀ r : R, r • (X - Y) = 0 → r = 0)
    (hbraid : (a • (1 : A) + b • X) * (a • (1 : A) + b • Y) * (a • (1 : A) + b • X)
      = (a • (1 : A) + b • Y) * (a • (1 : A) + b • X) * (a • (1 : A) + b • Y)) :
    a ^ 2 + a * b * δ + b ^ 2 = 0 := by
  have hd := QOU.BraidsAndKnots.WeakDoublet.tl_braid_difference a b δ 1 X Y hX hY
    (by rw [one_smul]; exact hXYX) (by rw [one_smul]; exact hYXY)
  rw [hbraid, sub_self] at hd
  have h0 := hfree _ hd.symm
  linear_combination bi * h0 - (a ^ 2 + a * b * δ + b ^ 2) * hb

/-- **The twist is the partial trace of the braiding.** With `δ` a unit, the pivotal
identity `δ θ = a (δ² − 1) + (a + bδ)` forces `θ = aδ + b`. -/
theorem twist_of_partial_trace (a b δ δi θ : R) (hδ : δ * δi = 1)
    (h : δ * θ = a * (δ ^ 2 - 1) + (a + b * δ)) : θ = a * δ + b := by
  linear_combination δi * h - (θ - a * δ - b) * hδ

/-- **The balancing product is `a b`.** -/
theorem twist_singlet_product (a b δ θ : R) (hy : a ^ 2 + a * b * δ + b ^ 2 = 0)
    (hθ : θ = a * δ + b) :
    θ * (a + b * δ) = a * b ∧ a * b * δ = -(a ^ 2 + b ^ 2) := by
  subst hθ
  exact ⟨by linear_combination δ * hy, by linear_combination hy⟩

/-- **Both signs solve Yang–Baxter.** For every unit `a`, `b = −a⁻¹, δ = a² + a⁻²`
(antisymmetric, `a b = −1`) and `b = a⁻¹, δ = −(a² + a⁻²)` (orthogonal, `a b = 1`) both
satisfy the scalar equation. -/
theorem both_signs_satisfy_ybe (a ai : R) (ha : a * ai = 1) :
    (a ^ 2 + a * (-ai) * (a ^ 2 + ai ^ 2) + (-ai) ^ 2 = 0 ∧ a * (-ai) = -1) ∧
    (a ^ 2 + a * ai * (-(a ^ 2 + ai ^ 2)) + ai ^ 2 = 0 ∧ a * ai = 1) := by
  refine ⟨⟨?_, by linear_combination -ha⟩, ⟨?_, ha⟩⟩
  · linear_combination -(a ^ 2 + ai ^ 2) * ha
  · linear_combination -(a ^ 2 + ai ^ 2) * ha

end Generic

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
private theorem ne_zero_of_unit [Nontrivial R] (a ai : R) (ha : a * ai = 1) : a ≠ 0 := by
  rintro rfl
  simp at ha

/-- **The orthogonal sign forces a negative loop.** -/
theorem orthogonal_sign_loop_neg (a ai b δ : R) (ha : a * ai = 1)
    (hy : a ^ 2 + a * b * δ + b ^ 2 = 0) (hab : a * b = 1) : δ < 0 := by
  have ha0 : a ≠ 0 := ne_zero_of_unit a ai ha
  have hpos : 0 < a ^ 2 := by positivity
  have hδ : δ = -(a ^ 2 + b ^ 2) := by linear_combination hy - δ * hab
  nlinarith [sq_nonneg b]

/-- **The antisymmetric sign from a positive loop.** Balancing `(θ λ₋)² = 1`, Yang–Baxter
and `δ > 0` force `θ λ₋ = −1`, i.e. `c = −θ⁻¹` on the singlet `Λ²V`, with `b = −a⁻¹` and
`δ = a² + a⁻²`. -/
theorem antisymmetric_sign_of_loop_pos (a ai b δ θ : R) (ha : a * ai = 1)
    (hy : a ^ 2 + a * b * δ + b ^ 2 = 0) (hθ : θ = a * δ + b)
    (hbal : (θ * (a + b * δ)) ^ 2 = 1) (hδ : 0 < δ) :
    θ * (a + b * δ) = -1 ∧ b = -ai ∧ δ = a ^ 2 + ai ^ 2 := by
  obtain ⟨h1, h2⟩ := twist_singlet_product a b δ θ hy hθ
  have hsq : (a * b - 1) * (a * b + 1) = 0 := by
    rw [h1] at hbal
    linear_combination hbal
  rcases mul_eq_zero.mp hsq with h | h
  · exact absurd hδ (not_lt.mpr (orthogonal_sign_loop_neg a ai b δ ha hy
      (by linear_combination h)).le)
  · have hab : a * b = -1 := by linear_combination h
    have hb : b = -ai := by linear_combination ai * hab - b * ha
    refine ⟨by rw [h1, hab], hb, ?_⟩
    rw [hb] at hy
    linear_combination -hy - δ * ha

end Ordered

/-- The two signs are realised over `ℚ` with `a = 2`: the antisymmetric one with loop
`4 + 1/4 > 0`, the orthogonal one with loop `−(4 + 1/4) < 0`. -/
example : (2 : ℚ) ^ 2 + 2 * (-(1 / 2)) * (2 ^ 2 + (1 / 2) ^ 2) + (-(1 / 2)) ^ 2 = 0 ∧
    (0 : ℚ) < 2 ^ 2 + (1 / 2) ^ 2 ∧
    (2 : ℚ) ^ 2 + 2 * (1 / 2) * (-(2 ^ 2 + (1 / 2) ^ 2)) + (1 / 2) ^ 2 = 0 ∧
    -((2 : ℚ) ^ 2 + (1 / 2) ^ 2) < 0 := by
  norm_num

#print axioms ybe_scalar_of_braid
#print axioms twist_of_partial_trace
#print axioms twist_singlet_product
#print axioms both_signs_satisfy_ybe
#print axioms orthogonal_sign_loop_neg
#print axioms antisymmetric_sign_of_loop_pos

end QOU.Core.ExteriorSignFromLoopPositivity
