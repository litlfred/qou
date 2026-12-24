import QOU.Transcendental.MathlibExt.GrossKoblitz.NormTeleTermPowLe

/-!
# Gross–Koblitz formula: `tendsto_tele`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 tendsto_tele
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

theorem tendsto_tele (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (t : ℤ_[p]) :
    Tendsto (fun e => tele p (fun k x => ∑' j, teleTerm p a k x j) (p ^ e) t) atTop (𝓝 0) := by
  have h : ∀ x : ℤ_[p], Tendsto (fun e => ∑' j, teleTerm p a (p ^ e) x j) atTop (𝓝 0) := fun x => by
    rw [Metric.tendsto_atTop]
    intro ε hε
    have hp0 : (0 : ℝ) < (p : ℝ) ^ 2 := pow_pos (Nat.cast_pos.mpr hp.out.pos) 2
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp (tendsto_coeffBound (p := p) hp2) (ε / 2 / p ^ 2)
      (by positivity)
    refine ⟨N, fun e he => ?_⟩
    rw [dist_zero_right]
    refine lt_of_le_of_lt (IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg
      (C := ε / 2) (by positivity) fun j => (norm_teleTerm_pow_le hp2 ha e x j).trans ?_) (half_lt_self hε)
    have h1 := hN (a + p * p ^ e + (p - 1) * j) (by
      have h2 : e < p ^ e := Nat.lt_pow_self hp.out.one_lt
      have h3 : p ^ e ≤ p * p ^ e := Nat.le_mul_of_pos_left _ hp.out.pos
      omega)
    rw [dist_zero_right] at h1
    have h2 := (le_abs_self _).trans h1.le
    rwa [le_div_iff₀' hp0] at h2
  simpa only [tele, mul_zero, sub_zero] using ((h (t + 1)).const_mul (p : ℚ_[p])).sub (h t)

end MoritaGamma
