import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.HasDerivAtT

/-!
# 1S Bethe-log series: `integral_psi`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T3 integral_psi
-/

namespace QOU.Observations.BetheLogSeries

open Real intervalIntegral

/-- `∫₀^ε psi_k = Gs(k T(ε))/k`: the comparison term integrates exactly. -/
theorem integral_psi {k ε : ℝ} (hk : 0 < k) (hε0 : 0 ≤ ε) (hε1 : ε < 1) :
    ∫ y in (0:ℝ)..ε, psi k y = Gs (k * T ε) / k := by
  have hasDerivAt_Gs : ∀ (t : ℝ), HasDerivAt Gs (16 * exp (-4 * t) * (1 - 2 * t)) t := by
      intro t
      have e : HasDerivAt (fun t => exp (-4 * t)) (exp (-4 * t) * (-4)) t := by
        have := ((hasDerivAt_id t).const_mul (-4)).exp; simpa using this
      have := ((e.const_mul 2).const_sub 2).fun_add (((hasDerivAt_id t).const_mul 8).fun_mul e)
      convert this using 1
      · funext x; simp only [Gs, id]
      · simp; ring
  have hT0 : T 0 = 0 := by simp [T]
  have hG0 : Gs 0 = 0 := by simp [Gs]
  have hderiv : ∀ y ∈ Set.uIcc 0 ε, HasDerivAt (fun y => Gs (k * T y) / k) (psi k y) y := by
    intro y hy
    rw [Set.uIcc_of_le hε0] at hy
    have h1 : -1 < y := by linarith [hy.1]
    have h2 : y < 1 := by linarith [hy.2]
    have := (((hasDerivAt_Gs (k * T y)).comp y ((hasDerivAt_T h1 h2).const_mul k))).div_const k
    convert this using 1 <;> try (funext; simp only [id, Pi.mul_apply, Pi.add_apply, Pi.sub_apply, Pi.pow_apply, Pi.div_apply, Function.comp_apply]; done)
    have : 1 - y ^ 2 ≠ 0 := by nlinarith
    (try simp only [psi]); field_simp
  have hcont : ContinuousOn (psi k) (Set.uIcc 0 ε) := by
    intro y hy
    rw [Set.uIcc_of_le hε0] at hy
    have h1 : 0 < 1 + y := by linarith [hy.1]
    have h2 : 0 < 1 - y := by linarith [hy.2]
    have h3 : 1 - y ^ 2 ≠ 0 := by nlinarith
    apply ContinuousAt.continuousWithinAt
    unfold psi T
    fun_prop (disch := first | exact h1.ne' | exact h2.ne' | exact h3)
  rw [integral_eq_sub_of_hasDerivAt hderiv (hcont.intervalIntegrable), hT0]
  simp [hG0]

end QOU.Observations.BetheLogSeries
