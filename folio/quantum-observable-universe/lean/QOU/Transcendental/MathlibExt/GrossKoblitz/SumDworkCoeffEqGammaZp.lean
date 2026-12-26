import QOU.Transcendental.MathlibExt.GrossKoblitz.TendstoTele

/-!
# Gross–Koblitz formula: `sum_dworkCoeff_eq_gammaZp`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 sum_dworkCoeff_eq_gammaZp
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- **The `p`-adic Γ-value as a series over one residue class modulo `p - 1`.**
`(p - 1) Σ_j (-p)^j c_{a + (p - 1) j} = -Γ_p(a / (p - 1))`, with `Σ c_n X^n = exp(X + X^p / p)`. -/
theorem sum_dworkCoeff_eq_gammaZp (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) {t : ℤ_[p]}
    (ht : ((p - 1 : ℕ) : ℤ_[p]) * t = a) :
    Summable (fun j => (-(p : ℚ_[p])) ^ j * (dworkCoeff p (a + (p - 1) * j) : ℚ)) ∧
    ((p : ℚ_[p]) - 1) * ∑' j, (-(p : ℚ_[p])) ^ j * (dworkCoeff p (a + (p - 1) * j) : ℚ)
      = -(gammaZp hp2 t : ℚ_[p]) := by
  have h0 : ∀ x, teleTerm p a 0 x = fun j => (-(p : ℚ_[p])) ^ j * (dworkCoeff p (a + (p - 1) * j) : ℚ) :=
    fun x => by ext j; simp [teleTerm, rising_zero]
  refine ⟨h0 t ▸ summable_teleTerm hp2 ha 0 t, ?_⟩
  have h1 : tele p (fun k x => ∑' j, teleTerm p a k x j) 0 t = ((p : ℚ_[p]) - 1) *
      ∑' j, (-(p : ℚ_[p])) ^ j * (dworkCoeff p (a + (p - 1) * j) : ℚ) := by
    dsimp only [tele]; rw [h0, h0]; ring
  have hpt : (p : ℤ_[p]) * t - a = t := by
    rw [← ht, Nat.cast_sub hp.out.one_lt.le, Nat.cast_one]; ring
  have h2 := (hasSum_rising hp2 ha t).tendsto_sum_nat.comp
    (Nat.tendsto_pow_atTop_atTop_of_one_lt hp.out.one_lt)
  rw [hpt] at h2
  have h3 := h2.const_add (tele p (fun k x => ∑' j, teleTerm p a k x j) 0 t)
  have h4 := tendsto_nhds_unique (h3.congr fun e => (tele_eq_sum hp2 ha ht (p ^ e)).symm)
    (tendsto_tele hp2 ha t)
  rw [← h1]; exact eq_neg_of_add_eq_zero_left h4

end MoritaGamma
