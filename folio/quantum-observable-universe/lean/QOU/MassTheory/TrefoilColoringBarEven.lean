/-
# The trefoil (deuteron) boundary-parabolic coloring deviates from flat by an exact bar-even square

**The one-parameter, fully-pinned coloring.** The deuteron `σ₁³` closure is the trefoil
`⟨u,v | uvu = vuv⟩`. Its irreducible `SL₂` representations form a **one-parameter family** in the
meridian eigenvalue `m` (parabolic `m = 1`): with `ρ(u) = [[m,1],[0,m⁻¹]]`,
`ρ(v) = [[m,0],[c,m⁻¹]]`, the braid relation forces the off-diagonal **coloring**

  `c(m) = −(m⁴ − m² + 1)/m²`

(reducible `c = 0` ⟺ `m⁴ − m² + 1 = 0` ⟺ the Alexander-polynomial roots `m² = e^{±iπ/3}`; parabolic
`m = 1 ⟹ c = −1`, the flat/pinched rep). Because the substrate pins the single knob `m ↔ q₀`, the
coloring has **no residual freedom** — the downstream `e₂`/`g₂` is a forward number, not a scan.

This file records the exact algebraic backbone: the coloring's **deviation from the flat value `−1`
is a perfect bar-even square**,

  `c(m) + 1 = −(m − m⁻¹)²`.

`m − m⁻¹` is bar-**odd** (`m ↦ m⁻¹` flips its sign), so `(m − m⁻¹)²` is bar-**even** — the parity of
the `g₂` correction. At the quantum-meridian pin `m = q₀` this is `−(q₀ − q₀⁻¹)² = −h²` (the #4158
bar-even gap `h = q − q⁻¹`); at `m = √q₀` it is `−(v − v⁻¹)²`. This **identifies the bar-even scale**
as `h²` (an exact identity, not a fit); it does **not** derive the coefficient `g₂` — that is the
`e₂` finite part in the pinched limit. §7c: purely algebraic over `[CommRing R]` with unit meridian
`m : Rˣ`.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.MassTheory

variable {R : Type*} [CommRing R]

/-- The trefoil boundary-parabolic **coloring** `c(m) = −(m⁴ − m² + 1) · (m⁻¹)²` — the off-diagonal
entry of `ρ(v)` forced by the braid relation `uvu = vuv`, as a Laurent polynomial in the unit
meridian eigenvalue `m : Rˣ`. -/
def trefoilColoring (m : Rˣ) : R := -((m : R) ^ 4 - (m : R) ^ 2 + 1) * (↑m⁻¹ : R) ^ 2

/-- **The coloring's deviation from flat is an exact bar-even square:** `c(m) + 1 = −(m − m⁻¹)²`.
Since `m − m⁻¹` is bar-odd (`m ↦ m⁻¹` negates it), the deviation is bar-**even** — the parity of the
`g₂` correction; at `m = q₀` it equals `−(q₀ − q₀⁻¹)² = −h²`. -/
theorem trefoilColoring_add_one (m : Rˣ) :
    trefoilColoring m + 1 = -((m : R) - ↑m⁻¹) ^ 2 := by
  unfold trefoilColoring
  linear_combination (-(m : R) ^ 3 * ↑m⁻¹ - (m : R) ^ 2 + (m : R) * ↑m⁻¹ - 1) * m.mul_inv

/-- **Flat/pinched value.** At the parabolic meridian `m = 1` the coloring is `c = −1` (the flat rep,
`c + 1 = 0`). -/
@[simp] theorem trefoilColoring_one : trefoilColoring (1 : Rˣ) = -1 := by
  simp [trefoilColoring]

/-- **Reducibility locus.** `c(m) = 0` exactly when `m⁴ − m² + 1 = 0` (the Alexander-polynomial roots
`m² = e^{±iπ/3}`) — the boundary between reducible and irreducible representations. -/
theorem trefoilColoring_eq_zero_iff (m : Rˣ) :
    trefoilColoring m = 0 ↔ (m : R) ^ 4 - (m : R) ^ 2 + 1 = 0 := by
  unfold trefoilColoring
  constructor
  · intro h
    linear_combination -((m : R) ^ 2) * h -
      ((m : R) ^ 4 - (m : R) ^ 2 + 1) * ((↑m⁻¹ : R) * (m : R) + 1) * m.inv_mul
  · intro h
    simp [h]

end QOU.MassTheory
