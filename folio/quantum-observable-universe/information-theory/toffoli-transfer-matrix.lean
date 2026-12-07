import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
# Co-located sibling — `prop:toffoli-transfer-matrix`

The two-generator traced volumes of the three-strand Toffoli braid and the 1-jet target-flipAmp
amplitude, over any field of characteristic zero (`z` the Markov parameter, `h = q − q⁻¹` the crossing parameter).
Strands 1, 2 are the controls and strand 3 the target; `σ₀` carries the crossings `(1,2)`,
`(1,3)` and `σ₁` the crossing `(2,3)`. Each crossing has `c = 1` and `d ∈ {0, −h/2, −h}`.
The rational forms in `q` of the statement follow by substituting `z = q³/(q²+1)`.

-- Ref: [leitner2026] prop:toffoli-transfer-matrix
-/

namespace QOU.InformationTheory.ToffoliTransfer

variable {K : Type*} [Field K]

/-- Traced volume at `σ₀`: the reduced chain `(σ₀ + d₁₂)(σ₀ + d₁₃) = a₀σ₀ + b₀`, traced. -/
def V0 (z h d12 d13 : K) : K := z * (h + d12 + d13) + (1 + d12 * d13)

/-- Traced volume at `σ₁`: `z·c + d` with `c = 1`. -/
def V1 (z d23 : K) : K := z + d23

/-- 1-jet target-flipAmp amplitude from parent `(d₁₂, d₁₃, d₂₃)` to daughter `(e₁₂, e₁₃, e₂₃)`. -/
def flipAmp (z h d12 d13 d23 e12 e13 e23 : K) : K :=
  V1 z d23 * (V0 z h d12 d13 - V0 z h e12 e13) + V0 z h d12 d13 * (V1 z d23 - V1 z e23)

end QOU.InformationTheory.ToffoliTransfer

namespace QOU.InformationTheory

open ToffoliTransfer

/-- **`prop:toffoli-transfer-matrix`, items 3–6 in `(z, h)`.**
(3) `P₇,₆ = −(h/2)(z² + 1)` (parent 6: target neutron); (4) `P₆,₇ = (h/2)(z² + hz + 1)` and
`P₆,₇ + P₇,₆ = h²z/2`; (6) `P₇,₇ = z + h z²`, `P₆,₆ = (hz/2 + 1)(z − h/2)`; and the three control
pairs give `−(h/2)(z²+1)`, `−(h/8)(3h² − 6hz + 4z² + 4)`, `−(h/2)(2h² − 3hz + z² + 1)`
(item 2), each a multiple of `h` (item 5). -/
theorem toffoli_transfer_matrix {K : Type*} [Field K] [CharZero K] (z h : K) :
    flipAmp z h 0 (-h/2) (-h/2) 0 0 0 = -(h/2) * (z ^ 2 + 1) ∧
    flipAmp z h 0 0 0 0 (-h/2) (-h/2) = h/2 * (z ^ 2 + h * z + 1) ∧
    flipAmp z h 0 0 0 0 (-h/2) (-h/2) + flipAmp z h 0 (-h/2) (-h/2) 0 0 0 = h ^ 2 * z / 2 ∧
    V0 z h 0 0 * V1 z 0 = z + h * z ^ 2 ∧
    V0 z h 0 (-h/2) * V1 z (-h/2) = (h * z / 2 + 1) * (z - h / 2) ∧
    flipAmp z h (-h/2) (-h/2) (-h) (-h/2) 0 (-h/2) =
      -(h/8) * (3 * h ^ 2 - 6 * h * z + 4 * z ^ 2 + 4) ∧
    flipAmp z h (-h/2) (-h) (-h/2) (-h/2) (-h/2) 0 =
      -(h/8) * (3 * h ^ 2 - 6 * h * z + 4 * z ^ 2 + 4) ∧
    flipAmp z h (-h) (-h) (-h) (-h) (-h/2) (-h/2) =
      -(h/2) * (2 * h ^ 2 - 3 * h * z + z ^ 2 + 1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only [flipAmp, V0, V1] <;> field_simp <;> ring

end QOU.InformationTheory
