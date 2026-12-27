import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.WindingNoLeAbsGauss

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `kap_of_mem`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 kap_of_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

/-- The kernel `1/(4πr²)` in the chart, on the closed ball of radius `R`. -/
def kap (k : OpenPartialHomeomorph M R3) (R : ℝ) (x y : M) : ℝ≥0∞ :=
  (k.source ∩ k ⁻¹' {z | nrm z ≤ R}).indicator (fun _ => (1 : ℝ≥0∞)) x *
    (k.source ∩ k ⁻¹' {z | nrm z ≤ R}).indicator (fun _ => (1 : ℝ≥0∞)) y *
      ENNReal.ofReal (ker (k x - k y))

lemma kap_of_mem {R : ℝ} {x y : M} (hx : x ∈ k.source ∧ nrm (k x) ≤ R)
    (hy : y ∈ k.source ∧ nrm (k y) ≤ R) : kap k R x y = ENNReal.ofReal (ker (k x - k y)) := by
  have hx' : x ∈ k.source ∩ k ⁻¹' {z | nrm z ≤ R} := hx
  have hy' : y ∈ k.source ∩ k ⁻¹' {z | nrm z ≤ R} := hy
  rw [kap, indicator_of_mem hx', indicator_of_mem hy', one_mul, one_mul]

end

end MathlibExt.KhesinClosed
