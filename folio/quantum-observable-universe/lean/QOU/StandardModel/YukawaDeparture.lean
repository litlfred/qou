/-
Yukawa vertex word: its departure from the classical section and the connected h-order of
products containing it (bean qou-wlkl; follows `QOU.StandardModel.ConnectedHOrder`).

Two readings, both taken from PR #14160 (`HiggsChiralConnection`), neither chosen:
* P1: `Y₁ = σ − σ⁻¹`. Its classical section is `T − T = 0`, so its departure is `Y₁` itself,
  and the skein relation makes it the scalar `h`.
* P2: `Y₂ = q − σ` (open cup–cap). With classical lift `1 − σ` its departure is `q − 1`.
Either way the departure is a central scalar, so a Yukawa factor multiplies the connected part
of the other factors by that scalar and cannot be a zero divisor when the scalar is regular.
Generic ring, no archimedean input, no measured value.
-/
import Mathlib.Algebra.Regular.Basic
import Mathlib.Tactic.NoncommRing

namespace QOU.StandardModel.YukawaDeparture

variable {A : Type*} [Ring A]

/-- P1: with `σ⁻¹ = σ − h`, the chiral difference is the scalar `h`. -/
theorem y1_departure (σ σi h : A) (hinv : σi = σ - h) : σ - σi = h := by
  rw [hinv]; abel

/-- P1: a Yukawa factor multiplies the connected part of the other factors by `h`. -/
theorem y1_connected (σ σi h C : A) (hinv : σi = σ - h) : (σ - σi) * C = h * C := by
  rw [y1_departure σ σi h hinv]

/-- P2: the cup–cap `q − σ` departs from its classical lift `1 − σ` by `q − 1`. -/
theorem y2_departure (σ q : A) : (q - σ) - (1 - σ) = q - 1 := by
  abel

/-- P2: a Yukawa factor multiplies the connected part of the other factors by `q − 1`. -/
theorem y2_connected (σ q C : A) : ((q - σ) - (1 - σ)) * C = (q - 1) * C := by
  rw [y2_departure]

/-- No zero divisor: if the scalar `s` is left-regular, a Yukawa factor with departure `s`
kills the connected product only when the remaining connected part already vanishes. -/
theorem yukawa_not_zero_divisor (s C : A) (hs : IsLeftRegular s) :
    s * C = 0 ↔ C = 0 := by
  constructor
  · intro h0
    apply hs
    simpa using h0
  · intro hC; simp [hC]

end QOU.StandardModel.YukawaDeparture
