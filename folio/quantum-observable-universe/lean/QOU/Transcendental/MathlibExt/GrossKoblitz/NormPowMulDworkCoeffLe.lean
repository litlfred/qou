import QOU.Transcendental.MathlibExt.GrossKoblitz.TendstoCoeffBound

/-!
# Gross–Koblitz formula: `norm_pow_mul_dworkCoeff_le`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 norm_pow_mul_dworkCoeff_le
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

theorem norm_pow_mul_dworkCoeff_le (hp2 : p ≠ 2) {n i : ℕ} (h : n ≤ (p - 1) * i) :
    ‖(p : ℚ_[p]) ^ i * (dworkCoeff p n : ℚ)‖ ≤ coeffBound (p := p) hp2 n := by
  set k := n / p with hk
  have hn : n % p + p * k = n := Nat.mod_add_div n p
  have h1 := gammaDiff_eq hp2 (Nat.mod_lt n hp.out.pos) k
  rw [hn] at h1
  have hp1 : ‖(p : ℚ_[p])‖ ≤ 1 := by exact_mod_cast Padic.norm_int_le_one (p := p) p
  have hv : k + padicValNat p k.factorial ≤ i := by
    have h2 := sub_one_mul_padicValNat_factorial (p := p) k
    have h3 : (p - 1) * (k + padicValNat p k.factorial) ≤ (p - 1) * i := by
      have h4 : (p - 1) * k + k = p * k := by
        rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel hp.out.one_lt.le]
      have h5 := Nat.digit_sum_le p k
      rw [mul_add]; omega
    exact Nat.le_of_mul_le_mul_left h3 (by have := hp.out.one_lt; omega)
  obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le hv
  rw [coeffBound, ← padic_norm_e_of_padicInt, h1, norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, norm_neg,
    norm_factorial, pow_add, pow_add]
  refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
  exact mul_le_of_le_one_right (by positivity) (pow_le_one₀ (norm_nonneg _) hp1)

end MoritaGamma
