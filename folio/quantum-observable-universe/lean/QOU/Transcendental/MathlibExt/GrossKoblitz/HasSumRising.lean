import QOU.Transcendental.MathlibExt.GrossKoblitz.NormRisingLe

/-!
# Gross–Koblitz formula: `hasSum_rising`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 hasSum_rising
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- `Σ_k p^k t(t+1)⋯(t+k-1) c_{a + p k} = Γ_p(p t - a)`. -/
theorem hasSum_rising (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (t : ℤ_[p]) :
    HasSum (fun k => (p : ℚ_[p]) ^ k * rising k t * (dworkCoeff p (a + p * k) : ℚ))
      (gammaZp hp2 (p * t - a) : ℚ_[p]) := by
  have h := (hasSum_gammaDiff hp2 a (-t)).map (PadicInt.Coe.ringHom (p := p)).toAddMonoidHom
    continuous_subtype_val
  convert h using 1
  · ext k; exact (choose_neg_mul_gammaDiff hp2 ha k t).symm
  · change _ = ((gammaZp hp2 _ : ℤ_[p]) : ℚ_[p])
    congr 2; ring

end MoritaGamma
