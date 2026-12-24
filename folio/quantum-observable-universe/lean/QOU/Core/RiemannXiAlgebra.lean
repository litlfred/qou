import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Gamma.Deligne

/-!
# Riemann's `ξ`: the definition and its algebraic identities

Moved out of `QOU.Transcendental.Zeta.WeilPositivity` by the per-theorem strangler (names and
namespace unchanged): the definition of `ξ` from Mathlib's completed zeta function, its value
at `0` and `1`, its relation to `Λ` off `s = 0, 1`, and the critical-line reflection
`1 - conj ρ = ρ`. None uses a limit, a derivative or an integral.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

open Complex ComplexConjugate

/-- Riemann's `ξ(s) = ½ s (s - 1) Λ(s)`, written with the entire part `Λ₀` of Mathlib's
completed zeta function: `Λ(s) = Λ₀(s) - 1/s - 1/(1 - s)` gives `s(s-1)Λ(s) = s(s-1)Λ₀(s) + 1`. -/
noncomputable def riemannXi (s : ℂ) : ℂ := (s * (s - 1) * completedRiemannZeta₀ s + 1) / 2

/-- Off `s = 0, 1`, `ξ(s) = ½ s (s - 1) Λ(s)`. -/
theorem riemannXi_eq {s : ℂ} (hs0 : s ≠ 0) (hs1 : s ≠ 1) :
    riemannXi s = s * (s - 1) * completedRiemannZeta s / 2 := by
  have h1 : (1 : ℂ) - s ≠ 0 := sub_ne_zero.mpr (Ne.symm hs1)
  rw [riemannXi, completedRiemannZeta_eq]
  congr 1
  rw [one_div, one_div]
  have e1 := mul_inv_cancel₀ hs0
  have e2 := mul_inv_cancel₀ h1
  linear_combination (s - 1) * e1 - s * e2

/-- `ξ(0) = ξ(1) = 1/2`. -/
theorem riemannXi_zero : riemannXi 0 = 1 / 2 := by simp [riemannXi]
theorem riemannXi_one : riemannXi 1 = 1 / 2 := by simp [riemannXi]

/-- The functional equation `ξ(1 - s) = ξ(s)`. -/
theorem riemannXi_one_sub (s : ℂ) : riemannXi (1 - s) = riemannXi s := by
  rw [riemannXi, riemannXi, completedRiemannZeta₀_one_sub]; ring

/-- A nontrivial zero of `ζ` is a zero of `ξ`. -/
theorem riemannXi_eq_zero_of_zeta {s : ℂ} (hz : riemannZeta s = 0)
    (ht : ¬∃ n : ℕ, s = -2 * (n + 1)) (h1 : s ≠ 1) : riemannXi s = 0 := by
  have h0 : s ≠ 0 := by rintro rfl; rw [riemannZeta_zero] at hz; norm_num at hz
  have hG : Gammaℝ s ≠ 0 := by
    rw [Ne, Gammaℝ_eq_zero_iff]
    rintro ⟨n, hn⟩
    rcases n with _ | n
    · exact h0 (by simpa using hn)
    · exact ht ⟨n, by rw [hn]; push_cast; ring⟩
  rw [riemannZeta_def_of_ne_zero h0, div_eq_zero_iff, or_iff_left hG] at hz
  rw [riemannXi_eq h0 h1, hz, mul_zero, zero_div]

/-- On the critical line, `1 - conj ρ = ρ`. -/
lemma one_sub_conj_of_re_half {ρ : ℂ} (h : ρ.re = 1 / 2) : 1 - conj ρ = ρ := by
  apply Complex.ext <;> simp [h]; norm_num

/-- **Zeros of `ξ` are nontrivial zeros of `ζ`; under RH they lie on `Re s = 1/2`.**
Purely algebraic given nonvanishing of `ζ` at integers `k ≥ 2`. -/
theorem re_half_of_xi_eq_zero_of_nat_ne_zero
    (hnat : ∀ k : ℕ, 1 < k → riemannZeta k ≠ 0)
    (hRH : RiemannHypothesis) {ρ : ℂ} (h : riemannXi ρ = 0) :
    ρ.re = 1 / 2 := by
  have h0 : ρ ≠ 0 := by rintro rfl; rw [riemannXi_zero] at h; norm_num at h
  have h1 : ρ ≠ 1 := by rintro rfl; rw [riemannXi_one] at h; norm_num at h
  have hΛ : completedRiemannZeta ρ = 0 := by
    rw [riemannXi_eq h0 h1] at h
    have h2 : ρ - 1 ≠ 0 := sub_ne_zero.mpr h1
    simpa [h0, h2] using h
  apply hRH ρ
  · rw [riemannZeta_def_of_ne_zero h0, hΛ, zero_div]
  · rintro ⟨n, rfl⟩
    have hk : (1 - (-2 * ((n : ℂ) + 1))) = ((2 * n + 3 : ℕ) : ℂ) := by push_cast; ring
    have hζ : riemannZeta ((2 * n + 3 : ℕ) : ℂ) ≠ 0 := hnat (2 * n + 3) (by omega)
    have hne : ((2 * n + 3 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast (show 2 * n + 3 ≠ 0 by omega)
    have hΓ : Complex.Gammaℝ ((2 * n + 3 : ℕ) : ℂ) ≠ 0 :=
      Complex.Gammaℝ_ne_zero_of_re_pos (by simp; positivity)
    rw [← completedRiemannZeta_one_sub, hk] at hΛ
    rw [riemannZeta_def_of_ne_zero hne, hΛ, zero_div] at hζ
    exact hζ rfl
  · exact h1

end QOU.Transcendental.Zeta.Weil
