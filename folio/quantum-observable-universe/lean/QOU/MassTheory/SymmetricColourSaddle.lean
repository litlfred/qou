import QOU.MassTheory.PreArchimedeanBloch

/-!
# The figure-eight saddle does not see the degree of the strand

For the symmetric colour `Sʳ` of a strand of degree `d`, the figure-eight sum has a term whose step from
`i` to `i + 1` is `{r - i} {r + d + i} {i + d - 1} / {i + 1}`, with `{k} = vᵏ - v⁻ᵏ`. That sum is
taken from the literature and is not proved here; this file studies its step.

* `stepNum_eq`: the numerator, written in `x = vⁱ` and the colour variable `y = v²ʳ⁺ᵈ`.
* `symSaddle_iff`: at `v = 1`, `y = 1` the step is `1` exactly when `X = x²` satisfies `X² - X + 1 = 0`,
  whatever `d` is.
* `symSaddle_class`: so a strand of degree two and a strand of degree three give the figure-eight the
  same class `2[X]` in the Bloch group.

*Why.* At `v = 1` the degree enters the step only through powers of `v`, so it disappears; the factors
`{i + d - 1}` and `{i + 1}` become equal and cancel, and `2 - X - X⁻¹ = 1` is left.
-/

namespace QOU.SymmetricColourSaddle

open QOU.Archimedean.PreArchimedeanBloch

variable {F : Type*} [CommRing F]

/-- `{k} = vᵏ - v⁻ᵏ`. -/
def brk (v : Fˣ) (k : ℤ) : F := (v ^ k : Fˣ) - (v ^ (-k) : Fˣ)

/-- The numerator of the step, in the free variables `x` (for `vⁱ`) and `y` (for `v²ʳ⁺ᵈ`). -/
def stepNum (v y x : Fˣ) (d : ℤ) : F :=
  ((y : F) + (y⁻¹ : Fˣ) - (v ^ d * x ^ 2 : Fˣ) - ((v ^ d * x ^ 2)⁻¹ : Fˣ)) *
    ((v ^ (d - 1) * x : Fˣ) - ((v ^ (d - 1) * x)⁻¹ : Fˣ))

/-- The denominator of the step. -/
def stepDen (v x : Fˣ) : F := (v * x : Fˣ) - ((v * x)⁻¹ : Fˣ)

/-- `{r - i} {r + d + i} {i + d - 1}` is `stepNum` at `x = vⁱ`, `y = v²ʳ⁺ᵈ`. -/
theorem stepNum_eq (v : Fˣ) (r i d : ℤ) :
    brk v (r - i) * brk v (r + d + i) * brk v (i + d - 1) = stepNum v (v ^ (2 * r + d)) (v ^ i) d := by
  have e : ∀ a b : ℤ, ((v ^ a : Fˣ) : F) * (v ^ b : Fˣ) = (v ^ (a + b) : Fˣ) := fun a b => by
    rw [zpow_add, Units.val_mul]
  have h1 : brk v (r - i) * brk v (r + d + i) =
      ((v ^ (2 * r + d) : Fˣ) : F) + (v ^ (-(2 * r + d)) : Fˣ) - (v ^ (d + 2 * i) : Fˣ)
        - (v ^ (-(d + 2 * i)) : Fˣ) := by
    simp only [brk, sub_mul, mul_sub, e]
    rw [show r - i + (r + d + i) = 2 * r + d by ring, show r - i + -(r + d + i) = -(d + 2 * i) by ring,
      show -(r - i) + (r + d + i) = d + 2 * i by ring, show -(r - i) + -(r + d + i) = -(2 * r + d) by ring]
    ring
  have h2 : v ^ d * (v ^ i) ^ 2 = v ^ (d + 2 * i) := by
    rw [← zpow_natCast, ← zpow_mul, ← zpow_add, show i * ((2 : ℕ) : ℤ) = 2 * i by push_cast; ring]
  have h3 : v ^ (d - 1) * v ^ i = v ^ (i + d - 1) := by rw [← zpow_add]; congr 1; ring
  rw [h1, stepNum, h2, h3, brk, zpow_neg, zpow_neg, zpow_neg]

/-- `{i + 1}` is `stepDen` at `x = vⁱ`. -/
theorem stepDen_eq (v : Fˣ) (i : ℤ) : brk v (i + 1) = stepDen v (v ^ i) := by
  rw [brk, stepDen, zpow_neg, zpow_add, zpow_one, mul_comm]

/-- **The saddle equation does not see the degree of the strand.** -/
theorem symSaddle_iff (x : Fˣ) (d : ℤ) (hx : IsUnit ((x : F) - (x⁻¹ : Fˣ))) :
    stepNum 1 1 x d = stepDen 1 x ↔ ((x : F) ^ 2) ^ 2 - (x : F) ^ 2 + 1 = 0 := by
  have e : (x : F) * (x⁻¹ : Fˣ) = 1 := x.mul_inv
  have key : stepNum 1 1 x d = stepDen 1 x ↔
      (2 : F) - (x : F) ^ 2 - ((x⁻¹ : Fˣ) : F) ^ 2 = 1 := by
    simp only [stepNum, stepDen, one_zpow, one_mul, inv_one, Units.val_one, Units.val_pow_eq_pow_val,
      ← inv_pow]
    constructor
    · intro h
      refine hx.mul_right_cancel ?_
      linear_combination h
    · intro h
      linear_combination ((x : F) - (x⁻¹ : Fˣ)) * h
  rw [key]
  constructor
  · intro h
    linear_combination (-(x : F) ^ 2) * h - ((x : F) * (x⁻¹ : Fˣ) + 1) * e
  · intro h
    linear_combination (-((x⁻¹ : Fˣ) : F) ^ 2) * h +
      (((x : F) * (x⁻¹ : Fˣ) + 1) * ((x : F) ^ 2 - 1)) * e

/-- **Strands of every degree give the figure-eight the same Bloch class**: a saddle gives `2[X]`, an
element of the Bloch group, and the degree does not enter. -/
theorem symSaddle_class [Nontrivial F] [DecidableEq F] (x : Fˣ) (d : ℤ)
    (hx : IsUnit ((x : F) - (x⁻¹ : Fˣ))) (h : stepNum 1 1 x d = stepDen 1 x) :
    fig8Class ((x : F) ^ 2) ∈ BlochGroup F :=
  fig8Class_mem_blochGroup ((symSaddle_iff x d hx).1 h)

end QOU.SymmetricColourSaddle
