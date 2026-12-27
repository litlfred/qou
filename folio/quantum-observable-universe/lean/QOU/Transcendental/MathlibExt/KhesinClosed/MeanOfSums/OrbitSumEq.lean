import QOU.Transcendental.MathlibExt.KhesinClosed.MeanErgodicMap

/-!
# A quantity that is almost a double sum over two orbits has a mean limit: `orbitSum_eq`

One step towards `exists_mean_limit`; see `MeanOfSums.lean`.

Archimedean step: T2 orbitSum_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

open AsymptoticLinking
variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]

/-- The sum of `Λ (ψʲ φⁱ x)` over `i < ⌊S⌋` and `j < ⌊T⌋`. -/
noncomputable def orbitSum (φ ψ : Ω → Ω) (Λ : Ω → ℝ) (T : ℝ × ℝ) (x : Ω) : ℝ :=
  ∑ i ∈ Finset.range ⌊T.1⌋₊, ∑ j ∈ Finset.range ⌊T.2⌋₊, Λ (ψ^[j] (φ^[i] x))

omit [MeasurableSpace Ω] in
lemma orbitSum_eq (φ ψ : Ω → Ω) (Λ : Ω → ℝ) {T : ℝ × ℝ} (h1 : 1 ≤ T.1) (h2 : 1 ≤ T.2) (x : Ω) :
    orbitSum φ ψ Λ T x = ⌊T.1⌋₊ * ⌊T.2⌋₊ * bav φ ⌊T.1⌋₊ (bav ψ ⌊T.2⌋₊ Λ) x := by
  have a1 : (⌊T.1⌋₊ : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (Nat.floor_pos.2 h1).ne'
  have a2 : (⌊T.2⌋₊ : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (Nat.floor_pos.2 h2).ne'
  simp only [orbitSum, bav, ← Finset.mul_sum]
  field_simp

end MathlibExt.KhesinClosed
