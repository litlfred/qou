import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.LogBorromeanTermSuccSub

/-!
# `BorromeanSharpBand`, step 5 of 26: `hasDerivAt_borPhi`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 hasDerivAt_borPhi
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 2 — the derivative of `φ` and its bounds -/

/-- `−φ′(u) = 1/sin u + cos(u/2+h)/(cos(u/2) sin(u+h))` on `0 < u`, `u + h < π`. -/
theorem hasDerivAt_borPhi {h u : ℝ} (hh : 0 < h) (h0 : 0 < u) (h1 : u + h < π) :
    HasDerivAt (borPhi h)
      (-(1 / Real.sin u + Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h)))) u := by
  have hpi := Real.pi_pos
  have hs : 0 < Real.sin u := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have hs2 : 0 < Real.sin (u + h) := Real.sin_pos_of_pos_of_lt_pi (by linarith) h1
  have hc : 0 < Real.cos (u / 2) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have dA : HasDerivAt (fun x => 2 * Real.cos (x / 2)) (2 * (-Real.sin (u / 2) * (1 / 2))) u := by
    have := ((hasDerivAt_id' u).div_const 2).cos
    exact this.const_mul 2
  have dB : HasDerivAt (fun x => 2 * Real.sin x) (2 * Real.cos u) u :=
    (Real.hasDerivAt_sin u).const_mul 2
  have dC : HasDerivAt (fun x => 2 * Real.sin (x + h)) (2 * (Real.cos (u + h) * 1)) u :=
    (((hasDerivAt_id' u).add_const h).sin).const_mul 2
  have hA := (dA.log (by positivity)).const_mul 4
  have hB := dB.log (by positivity)
  have hC := dC.log (by positivity)
  have hD := (hA.sub hB).sub hC
  unfold borPhi
  convert hD using 1
  have hcu : Real.cos u = Real.cos (u / 2) ^ 2 - Real.sin (u / 2) ^ 2 := by
    conv_lhs => rw [show u = 2 * (u / 2) by ring]
    rw [Real.cos_two_mul, ← Real.sin_sq_add_cos_sq (u / 2)]; ring
  have j1 := tan_half_add_cot_alg (s₁ := Real.sin (u / 2)) (c₁ := Real.cos (u / 2))
    (s := Real.sin u) (c := Real.cos u)
    (by conv_lhs => rw [show u = 2 * (u / 2) by ring]
        exact Real.sin_two_mul _) hcu (Real.sin_sq_add_cos_sq (u / 2))
  have j2 := tan_half_add_cot_shift_alg (s₁ := Real.sin (u / 2)) (c₁ := Real.cos (u / 2))
    (S := Real.sin (u + h)) (C := Real.cos (u + h)) (X := Real.cos (u / 2 + h))
    (by rw [show u / 2 + h = (u + h) - u / 2 by ring, Real.cos_sub])
  have i1 : Real.sin (u / 2) / Real.cos (u / 2) + Real.cos u / Real.sin u = 1 / Real.sin u := by
    rw [div_add_div _ _ hc.ne' hs.ne', div_eq_div_iff (mul_ne_zero hc.ne' hs.ne') hs.ne']
    linear_combination Real.sin u * j1
  have i2 : Real.sin (u / 2) / Real.cos (u / 2) + Real.cos (u + h) / Real.sin (u + h)
      = Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h)) := by
    rw [div_add_div _ _ hc.ne' hs2.ne']
    congr 1
  rw [← i1, ← i2]
  field_simp
  ring

end QOU.Knot.FigureEightVolume
