import QOU.StandardModel.ComplexSkewCayleyJarlskog

/-!
# `QOU.StandardModel.CabibboTwoSectorTexture`: the Cabibbo clause inside the CKM texture

`conj:weak-axial-cabibbo-cayley` assumes a Cabibbo rotation with parameter `h/[2]`;
`conj:common-scale-skew-cayley-ckm-texture` assumes one imaginary step `i a` in the up sector and
one real step `b` in the down sector. Restricted to two generations the second gives the first at
leading order exactly when `a² + b² = (h/[2])²`, so the two conjectures share one open input.

`splitting_lowers_mixing` says how the angle depends on the split: at fixed `X = a² + b² ≤ 4`, a
nonzero step in both sectors only lowers `|V_us|²`. The single-sector rotation is the maximum.

`equal_steps_equal_moduli` rules out one source of the steps: a coupling that gives every
nearest-neighbour hop of a sector the same size forces `|V_us| = |V_cb|`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.CabibboTwoSectorTexture

open QOU.StandardModel QOU.StandardModel.ComplexSkewCayleyJarlskog

section Ring

variable {R : Type*} [CommRing R]

/-- Two generations of the texture: `|V_us|²` times `(1 + a²)²(1 + b²)²`. -/
theorem mixing_two_generation (a b : R) :
    CkmGauss.normSq (ckmTwoSectorNumer ⟨0, a⟩ ⟨0, 0⟩ ⟨b, 0⟩ ⟨0, 0⟩).a12 =
      4 * ((a ^ 2 + b ^ 2) * (1 + a ^ 2 * b ^ 2) - 4 * (a ^ 2 * b ^ 2)) := by
  rw [(ckm_v12_and_v13_exact_entries (⟨0, a⟩ : CkmGauss R) ⟨0, 0⟩ ⟨b, 0⟩ ⟨0, 0⟩).1]
  simp only [CkmGauss.normSq, CkmGauss.sub, CkmGauss.scaleReal, CkmGauss.mul, CkmGauss.conj]
  ring

/-- **Equal steps force `|V_us| = |V_cb|`.** If each sector uses the same step between generations
1, 2 and between generations 2, 3 (any complex steps `w` up and `z` down), the four nearest-neighbour
moduli agree. -/
theorem equal_steps_equal_moduli (w z : CkmGauss R) :
    let V := ckmTwoSectorNumer w w z z
    CkmGauss.normSq V.a12 = CkmGauss.normSq V.a23 ∧
      CkmGauss.normSq V.a12 = CkmGauss.normSq V.a21 ∧
      CkmGauss.normSq V.a12 = CkmGauss.normSq V.a32 := by
  obtain ⟨w1, w2⟩ := w
  obtain ⟨z1, z2⟩ := z
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
      CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
      CkmGauss.add, CkmGauss.conj] <;>
    ring

end Ring

/-- **Splitting lowers the mixing.** With `X = a² + b²` and `p = a² b²`, the two-sector value
`4 (X (1 + p) - 4 p)/(1 + X + p)²` is at most the single-sector value `4 X/(1 + X)²`, for
`0 ≤ X ≤ 4` and `p ≥ 0` (cleared of denominators). -/
theorem splitting_lowers_mixing {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (X p : R) (hX : 0 ≤ X) (hX4 : X ≤ 4) (hp : 0 ≤ p) :
    4 * (X * (1 + p) - 4 * p) * (1 + X) ^ 2 ≤ 4 * X * (1 + X + p) ^ 2 := by
  have h4 : 0 ≤ 4 - X := sub_nonneg.2 hX4
  have key : 0 ≤ p * (2 * X * (1 + X) + X * p + (4 - X) * (1 + X) ^ 2) := by positivity
  linear_combination 4 * key

end QOU.StandardModel.CabibboTwoSectorTexture
