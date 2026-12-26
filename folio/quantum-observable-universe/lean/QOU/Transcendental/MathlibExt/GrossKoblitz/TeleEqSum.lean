import QOU.Transcendental.MathlibExt.GrossKoblitz.TeleSucc

/-!
# Gross–Koblitz formula: `tele_eq_sum`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 tele_eq_sum
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

theorem tele_eq_sum (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) {t : ℤ_[p]}
    (ht : ((p - 1 : ℕ) : ℤ_[p]) * t = a) (K : ℕ) :
    tele p (fun k x => ∑' j, teleTerm p a k x j) K t = tele p (fun k x => ∑' j, teleTerm p a k x j) 0 t
      + ∑ k ∈ range K, (p : ℚ_[p]) ^ k * rising k t * (dworkCoeff p (a + p * k) : ℚ) := by
  induction K with
  | zero => rw [sum_range_zero, add_zero]
  | succ K ih => rw [← tele_succ hp2 ha K ht, ih, sum_range_succ, add_assoc]

end MoritaGamma
