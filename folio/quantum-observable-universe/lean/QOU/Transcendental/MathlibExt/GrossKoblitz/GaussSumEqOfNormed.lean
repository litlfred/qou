import QOU.Transcendental.MathlibExt.GrossKoblitz.AddCharEqTsum

/-!
# The Gross–Koblitz formula

**The Gross–Koblitz formula** (B. Gross, N. Koblitz, *Gauss sums and the p-adic Γ-function*,
Ann. of Math. 109 (1979) 569–581), over the prime field. Let `E` be a complete ultrametric
normed field over `ℚ_p`, `p` odd, `π ∈ E` with `π^{p-1} = -p`, `ψ` an additive character of `𝔽_p`
with `‖ψ(1) - (1 + π)‖ ≤ ‖π‖²`, and `ω` the Teichmüller character. For `0 ≤ a < p - 1` and
`(p - 1) t = a`,

  `g(ω^{-a}, ψ) = -π^a Γ_p(t)`  (`gaussSum_eq_of_normed`).

No primitivity of `ψ` is assumed. The earlier steps are a chain of modules under
`GrossKoblitz/`, one analytic step each; the algebra is in `MathlibExt.GrossKoblitzAlgebra` and
`MathlibExt.DworkExp`.

Archimedean step: T2 gaussSum_eq_of_normed
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E] [CompleteSpace E] [IsUltrametricDist E]

/-- **The Gross–Koblitz formula over a complete field.** -/
theorem gaussSum_eq_of_normed (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E))
    {ψ : AddChar (ZMod p) E} (hψ : ‖ψ 1 - (1 + ϖ)‖ ≤ ‖ϖ‖ ^ 2) {ω : MulChar (ZMod p) ℤ_[p]}
    (hω : IsTeichmuller ω) {a : ℕ} (ha : a < p - 1) {t : ℤ_[p]} (ht : ((p - 1 : ℕ) : ℤ_[p]) * t = a) :
    gaussSum ((ω ^ a)⁻¹.ringHomComp (intMap p E)) ψ = -(ϖ ^ a * intMap p E (gammaZp hp2 t)) := by
  have hp1 := hp.out.one_lt
  have h1 : HasSum (fun n => ∑ x, intMap p E ((ω ^ a)⁻¹ x) * (dworkSeries p ϖ n * intMap p E (ω x) ^ n))
      (gaussSum ((ω ^ a)⁻¹.ringHomComp (intMap p E)) ψ) := by
    rw [gaussSum]
    refine hasSum_sum fun x _ => ?_
    rw [addChar_eq_tsum hp2 hϖ hψ hω x, MulChar.ringHomComp_apply]
    exact (summable_dworkSeries hp2 hϖ (ω x)).hasSum.mul_left _
  have h2 : ∀ n, ∑ x, intMap p E ((ω ^ a)⁻¹ x) * (dworkSeries p ϖ n * intMap p E (ω x) ^ n)
      = if n ≡ a [MOD p - 1] then ((p : E) - 1) * dworkSeries p ϖ n else 0 := fun n => by
    have h3 := congrArg (intMap p E) (hω.sum_inv_mul_pow a n)
    rw [map_sum] at h3
    rw [sum_congr rfl fun x _ => mul_left_comm _ _ _, ← mul_sum,
      sum_congr rfl fun x _ => by rw [← map_pow, ← map_mul], h3]
    split_ifs
    · rw [map_natCast, Nat.cast_sub hp1.le, Nat.cast_one, mul_comm]
    · rw [map_zero, mul_zero]
  rw [funext h2] at h1
  obtain ⟨hs, hsum⟩ := sum_dworkCoeff_eq_gammaZp hp2 (ha.trans (by omega)) ht
  have hinj : Function.Injective fun j => a + (p - 1) * j := fun i j h =>
    Nat.eq_of_mul_eq_mul_left (by omega : 0 < p - 1) (Nat.add_left_cancel h)
  have h3 := (hinj.hasSum_iff fun n hn => if_neg fun h => hn ?_).mpr h1
  · have h4 : ((fun n => if n ≡ a [MOD p - 1] then ((p : E) - 1) * dworkSeries p ϖ n else 0)
        ∘ fun j => a + (p - 1) * j)
        = fun j => ((p : E) - 1) * (ϖ ^ a * algebraMap ℚ_[p] E
            ((-(p : ℚ_[p])) ^ j * (dworkCoeff p (a + (p - 1) * j) : ℚ))) := by
      ext j
      simp only [Function.comp_apply]
      rw [if_pos (by rw [Nat.ModEq, Nat.add_mul_mod_self_left]), dworkSeries, pow_add, pow_mul, hϖ, map_mul,
        map_pow, map_neg, map_natCast]
      ring
    rw [h4] at h3
    have h5 := ((hs.hasSum.map (algebraMap ℚ_[p] E) (continuous_algebraMap ℚ_[p] E)).mul_left
      (ϖ ^ a)).mul_left ((p : E) - 1)
    rw [h3.unique h5]
    change _ = -(ϖ ^ a * algebraMap ℚ_[p] E (gammaZp hp2 t : ℚ_[p]))
    have h6 := congrArg (algebraMap ℚ_[p] E) hsum
    rw [map_mul, map_sub, map_natCast, map_one, map_neg] at h6
    linear_combination ϖ ^ a * h6
  · have h7 : a ≤ n := by
      rw [Nat.ModEq, Nat.mod_eq_of_lt ha] at h
      exact h ▸ Nat.mod_le _ _
    obtain ⟨j, hj⟩ := (Nat.modEq_iff_dvd' h7).mp h.symm
    exact ⟨j, by simp only; omega⟩

end MoritaGamma
