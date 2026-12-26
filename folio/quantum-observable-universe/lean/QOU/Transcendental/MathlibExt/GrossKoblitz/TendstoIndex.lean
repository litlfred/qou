import QOU.Transcendental.MathlibExt.GrossKoblitz.NormTeleTermLe

/-!
# Gross–Koblitz formula: `tendsto_index`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 tendsto_index
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

theorem tendsto_index (a k : ℕ) : Tendsto (fun j => a + p * k + (p - 1) * j) atTop atTop :=
  tendsto_atTop_mono (fun j => (Nat.le_mul_of_pos_left j
    (Nat.sub_pos_of_lt hp.out.one_lt)).trans (Nat.le_add_left _ _)) tendsto_id

end MoritaGamma
