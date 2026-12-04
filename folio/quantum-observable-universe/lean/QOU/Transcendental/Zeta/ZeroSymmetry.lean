import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.NumberTheory.LSeries.Nonvanishing

/-!
# The shallow half of RH for `ζ`: the critical strip and the `s ↦ 1 − s` pairing

**Human-readable statement** (the semantic equivalent required by the owner
ruling of 2026-11-28; prose in `q-geometric-langlands/weil-bound-intro.md`):

> Let `s` be a non-trivial zero of the Riemann zeta function, i.e.
> `ζ(s) = 0` and `s` is not one of `−2, −4, −6, …`. Then `0 < Re s < 1`, and
> `1 − s` is again a non-trivial zero.

All objects are Mathlib's (`riemannZeta`, `Complex.Gamma`); nothing of QOU is
used. The proof is the functional equation
`ζ(1 − s) = 2 (2π)^{−s} Γ(s) cos(πs/2) ζ(s)` (`riemannZeta_one_sub`) together
with non-vanishing on `Re s ≥ 1` (`riemannZeta_ne_zero_of_one_le_re`).

**Why it is here.** It is the global counterpart of the finite-field fact in
`cor:spectral-half-line`: there the functional equation pairs `ρ ↦ 1 − ρ` and
forces the exponents to be symmetric about `Re ρ = 1/2` without putting them
on it (`Σ Re ρᵢ = g`). Here the same pairing, from the archimedean factor
`π^{−s/2} Γ(s/2)`, makes the zero set symmetric about `Re s = 1/2`. In the
finite-field case Castelnuovo–Severi then supplies the line; globally no such
input is known, and that missing step is the Riemann hypothesis. This module
proves the symmetric half only. It is analytic (`Γ`, `cos`, complex powers),
so it lives behind the transcendental boundary.
-/

set_option autoImplicit false

open Complex Real

namespace QOU.Transcendental.Zeta

/-- A non-trivial zero, in Mathlib's sense (`RiemannHypothesis` excludes the
same set). -/
def IsNontrivialZero (s : ℂ) : Prop :=
  riemannZeta s = 0 ∧ ¬ ∃ n : ℕ, s = -2 * ((n : ℂ) + 1)

/-- A zero has `Re s < 1`. -/
theorem re_lt_one_of_zero {s : ℂ} (h : riemannZeta s = 0) : s.re < 1 := by
  by_contra hc
  exact riemannZeta_ne_zero_of_one_le_re (le_of_not_gt hc) h

/-- A non-trivial zero has `Re s > 0`. -/
theorem re_pos_of_nontrivialZero {s : ℂ} (h : IsNontrivialZero s) : 0 < s.re := by
  obtain ⟨hz, hnt⟩ := h
  by_contra hc
  push_neg at hc
  -- `t = 1 − s` has `Re t ≥ 1`
  set t : ℂ := 1 - s with ht
  have hre : 1 ≤ t.re := by simp [ht]; linarith
  have hs0 : s ≠ 0 := by
    intro h0; rw [h0, riemannZeta_zero] at hz; norm_num at hz
  have ht1 : t ≠ 1 := by
    intro h1; apply hs0; have : s = 1 - t := by rw [ht]; ring
    rw [this, h1]; ring
  have htn : ∀ n : ℕ, t ≠ -n := by
    intro n hn
    have : t.re = -(n : ℝ) := by rw [hn]; simp
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith
  have hfe := riemannZeta_one_sub htn ht1
  have hst : 1 - t = s := by rw [ht]; ring
  rw [hst, hz] at hfe
  have hG : Gamma t ≠ 0 := Gamma_ne_zero htn
  have hZ : riemannZeta t ≠ 0 := riemannZeta_ne_zero_of_one_le_re hre
  have hP : (2 * (π : ℂ)) ^ (-t) ≠ 0 := by
    have ht0 : -t ≠ 0 := by
      intro h0
      have : t = 0 := by linear_combination -h0
      rw [this] at hre; norm_num at hre
    apply (cpow_ne_zero_iff_of_exponent_ne_zero ht0).mpr
    exact mul_ne_zero two_ne_zero (ofReal_ne_zero.mpr Real.pi_ne_zero)
  have hcos : cos (π * t / 2) = 0 := by
    have := hfe.symm
    simp only [mul_eq_zero, hG, hZ, hP, two_ne_zero, false_or, or_false] at this
    exact this
  obtain ⟨k, hk⟩ := cos_eq_zero_iff.mp hcos
  have hpi : (π : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
  have htk : t = 2 * k + 1 := by
    have e : (π : ℂ) * t = π * (2 * k + 1) := by linear_combination 2 * hk
    exact mul_left_cancel₀ hpi e
  -- so `s = −2k`, with `k ≥ 1` since `Re t ≥ 1` and `t ≠ 1`
  have hsk : s = -2 * (k : ℂ) := by rw [← hst, htk]; ring
  have hk1 : 1 ≤ k := by
    have hre' : t.re = 2 * k + 1 := by rw [htk]; simp
    have h0 : (0 : ℝ) ≤ k := by linarith
    have hk0 : (0 : ℤ) ≤ k := by exact_mod_cast h0
    rcases (show k = 0 ∨ 1 ≤ k by omega) with h | h
    · exfalso; apply ht1; rw [htk, h]; simp
    · exact h
  apply hnt
  refine ⟨(k - 1).toNat, ?_⟩
  have : ((k - 1).toNat : ℤ) = k - 1 := Int.toNat_of_nonneg (by omega)
  have hc : (((k - 1).toNat : ℕ) : ℂ) = (k : ℂ) - 1 := by
    have := congrArg (fun z : ℤ => (z : ℂ)) this
    push_cast at this ⊢
    exact this
  rw [hc, hsk]; ring

/-- **The critical strip.** Every non-trivial zero has `0 < Re s < 1`. -/
theorem nontrivialZero_in_strip {s : ℂ} (h : IsNontrivialZero s) :
    0 < s.re ∧ s.re < 1 :=
  ⟨re_pos_of_nontrivialZero h, re_lt_one_of_zero h.1⟩

/-- **The functional-equation pairing.** If `s` is a non-trivial zero, so is
`1 − s`. Together with the strip, the non-trivial zeros are symmetric about
`Re s = 1/2`. -/
theorem nontrivialZero_one_sub {s : ℂ} (h : IsNontrivialZero s) :
    IsNontrivialZero (1 - s) := by
  obtain ⟨h0, h1⟩ := nontrivialZero_in_strip h
  have hsn : ∀ n : ℕ, s ≠ -n := by
    intro n hn
    have : s.re = -(n : ℝ) := by rw [hn]; simp
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith
  have hs1 : s ≠ 1 := by intro e; rw [e] at h1; simp at h1
  refine ⟨?_, ?_⟩
  · rw [riemannZeta_one_sub hsn hs1, h.1, mul_zero]
  · rintro ⟨n, hn⟩
    have e : 1 - s.re = -2 * ((n : ℝ) + 1) := by
      have := congrArg Complex.re hn; simpa using this
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith

/-- Mathlib's `RiemannHypothesis` restricted to what this module proves: the
two statements differ exactly by `Re s ≤ 1/2` versus `Re s = 1/2`. Given the
pairing, RH is equivalent to `Re s ≤ 1/2` for every non-trivial zero. -/
theorem riemannHypothesis_iff_re_le_half :
    RiemannHypothesis ↔ ∀ s : ℂ, IsNontrivialZero s → s.re ≤ 1 / 2 := by
  constructor
  · intro hRH s hs
    have hs1 : s ≠ 1 := by
      intro e; have := re_lt_one_of_zero hs.1; rw [e] at this; simp at this
    exact le_of_eq (hRH s hs.1 hs.2 hs1)
  · intro hle s hz hnt _
    have hs : IsNontrivialZero s := ⟨hz, hnt⟩
    have a := hle s hs
    have b := hle (1 - s) (nontrivialZero_one_sub hs)
    simp at b
    linarith

end QOU.Transcendental.Zeta
