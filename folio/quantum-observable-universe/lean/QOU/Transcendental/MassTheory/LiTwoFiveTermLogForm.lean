import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.ExtendedSum

/-!
# The Rogers–Abel five-term relation for `Li₂`, in log-product form

Content sibling of `prop:q-rogers-pentagon-archimedean` (its `q = 1` input).
For `u, v ∈ (0,1)`, with `α = u(1-v)/(1-uv)` and `β = v(1-u)/(1-uv)`,

    Li₂ u + Li₂ v - Li₂ (uv) - Li₂ α - Li₂ β
      = log ((1-u)/(1-uv)) · log ((1-v)/(1-uv))

for the corpus's real dilogarithm `LiTwo x = Σ_{k ≥ 1} x^k / k²`
(Lewin 1981, §1.6). It is Abel's relation for the Rogers dilogarithm
`L x = Li₂ x + ½ log x · log (1-x)` (`FiveTwoAbelFiveTerm.rogersL_fiveTerm`)
with the five half-`log·log` terms collected: writing `A, B, C` for
`log (1-u), log (1-v), log (1-uv)`, every `log` of an argument splits into
`log u, log v, A, B, C`, and the collected terms are `(A - C)(B - C)`.

Archimedean step: T1 `liTwo_fiveTerm` (the Rogers–Abel relation for the real
dilogarithm on `(0,1)²`, read off from `rogersL_fiveTerm`).

Ref: [rogers1907] [abel1826] [lewin1981] §1.6; [leitner2026] prop:q-rogers-pentagon-archimedean
-/

namespace QOU.Transcendental.MassTheory.LiTwoFiveTermLogForm

open QPochhammer FiveTwoRogersReflection FiveTwoAbelFiveTerm

/-- **Rogers–Abel five-term relation**, `Li₂` form: for `u, v ∈ (0,1)`,
`Li₂ u + Li₂ v - Li₂ (uv) - Li₂ α - Li₂ β = log ((1-u)/(1-uv)) · log ((1-v)/(1-uv))`. -/
theorem liTwo_fiveTerm {u v : ℝ} (hu0 : 0 < u) (hu1 : u < 1) (hv0 : 0 < v) (hv1 : v < 1) :
    LiTwo u + LiTwo v - LiTwo (u * v) - LiTwo (u * (1 - v) / (1 - u * v))
        - LiTwo (v * (1 - u) / (1 - u * v))
      = Real.log ((1 - u) / (1 - u * v)) * Real.log ((1 - v) / (1 - u * v)) := by
  have h := rogersL_fiveTerm hu0 hu1 hv0 hv1
  have hd : 0 < 1 - u * v := one_sub_mul_pos hu0 hu1 hv0 hv1
  have hA : 1 - u ≠ 0 := by linarith
  have hB : 1 - v ≠ 0 := by linarith
  have hC : 1 - u * v ≠ 0 := ne_of_gt hd
  have hmul : Real.log (u * v) = Real.log u + Real.log v :=
    Real.log_mul (ne_of_gt hu0) (ne_of_gt hv0)
  have hL := log_inner_left hu0 hu1 hv0 hv1
  have hL1 := log_one_sub_inner_left hu0 hu1 hv0 hv1
  have hR := log_inner_right hu0 hu1 hv0 hv1
  have hR1 := log_one_sub_inner_right hu0 hu1 hv0 hv1
  have hq1 : Real.log ((1 - u) / (1 - u * v)) = Real.log (1 - u) - Real.log (1 - u * v) :=
    Real.log_div hA hC
  have hq2 : Real.log ((1 - v) / (1 - u * v)) = Real.log (1 - v) - Real.log (1 - u * v) :=
    Real.log_div hB hC
  unfold rogersL at h
  rw [hmul, hL, hL1, hR, hR1] at h
  rw [hq1, hq2]
  linear_combination h

end QOU.Transcendental.MassTheory.LiTwoFiveTermLogForm
