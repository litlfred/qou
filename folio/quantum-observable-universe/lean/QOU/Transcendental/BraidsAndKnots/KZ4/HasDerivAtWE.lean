import QOU.Transcendental.BraidsAndKnots.KZ4.HasDerivAtWS

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.KZ4`: `hasDerivAt_w_e` and the charts `chart2` to `chart5` that use it. Statement and proof unchanged. -/

namespace QOU.KZ.KZ4
open Set
variable {R : Type*} [NormedRing R]
open Res
variable [NormedAlgebra ℂ R] {t : Res R}
variable (t)

theorem hasDerivAt_w_e (s b : ℝ) : HasDerivAt (fun b => 1 - b * (1 - s)) (-(1 - s)) b := by
  simpa using ((hasDerivAt_id' b).mul_const (1 - s)).const_sub 1

/-- Chart at the divisor `x = y = 0` (residue `T₁₂₃`): `(x, y) = (sε/w, ε)`. -/
noncomputable def chart2 : Chart t where
  ψ q := (q.1 * q.2 / (1 - q.2 * (1 - q.1)), q.2)
  ψa q := (q.2 * (1 - q.2) / (1 - q.2 * (1 - q.1)) ^ 2, 0)
  ψb q := (q.1 / (1 - q.2 * (1 - q.1)) ^ 2, 1)
  P := t.t12
  Q := t.t23
  E := t.T123
  A := t.T234
  B := t.t12 + t.t23 + t.t24
  maps q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    refine ⟨?_, ?_, ?_⟩ <;> dsimp only <;> chart_ineq
  da q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    have := (((hasDerivAt_id' q.1).mul_const q.2).div (hasDerivAt_w_s q.2 q.1) hw).prodMk (hasDerivAt_const q.1 q.2)
    convert this using 1
    all_goals (try ext)
    all_goals (try dsimp only)
    all_goals chart_scalars
  db q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    have := (((hasDerivAt_id' q.2).const_mul q.1).div (hasDerivAt_w_e q.1 q.2) hw).prodMk ((hasDerivAt_id' q.2))
    convert this using 1
    all_goals (try ext)
    all_goals (try dsimp only)
    all_goals chart_scalars
  pa q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    refine (pull t (X₁ := (1 - q.2 * (1 - q.1)) * q.1⁻¹ * q.2⁻¹) (X₂ := -((1 - q.2 * (1 - q.1)) * q.2⁻¹ * (1 - q.2)⁻¹ * (1 - q.1)⁻¹))
      (X₃ := -((1 - q.2 * (1 - q.1)) * (1 - q.2)⁻¹)) (Y₁ := q.2⁻¹)
      (Y₂ := (1 - q.2 * (1 - q.1)) * q.2⁻¹ * (1 - q.2)⁻¹ * (1 - q.1)⁻¹) (Y₃ := -(1 - q.2)⁻¹)
      ?_ ?_ ?_ ?_ ?_ ?_).trans ?_
    rotate_left 6
    rw [Ωs_atoms]
    match_scalars <;> chart_scalars
    all_goals chart_inv
  pb q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    refine (pull t (X₁ := (1 - q.2 * (1 - q.1)) * q.1⁻¹ * q.2⁻¹) (X₂ := -((1 - q.2 * (1 - q.1)) * q.2⁻¹ * (1 - q.2)⁻¹ * (1 - q.1)⁻¹))
      (X₃ := -((1 - q.2 * (1 - q.1)) * (1 - q.2)⁻¹)) (Y₁ := q.2⁻¹)
      (Y₂ := (1 - q.2 * (1 - q.1)) * q.2⁻¹ * (1 - q.2)⁻¹ * (1 - q.1)⁻¹) (Y₃ := -(1 - q.2)⁻¹)
      ?_ ?_ ?_ ?_ ?_ ?_).trans ?_
    rotate_left 6
    rw [Ωe_atoms]; simp only [T123, T234]
    match_scalars <;> chart_scalars
    all_goals chart_inv

/-- Chart at the divisor `x = y` (residue `t₂₃`): `(x, y) = (s, s/w)`. -/
noncomputable def chart3 : Chart t where
  ψ q := (q.1, q.1 / (1 - q.2 * (1 - q.1)))
  ψa q := (1, (1 - q.2) / (1 - q.2 * (1 - q.1)) ^ 2)
  ψb q := (0, q.1 * (1 - q.1) / (1 - q.2 * (1 - q.1)) ^ 2)
  P := t.T123
  Q := t.T234
  E := t.t23
  A := t.t34
  B := t.t13 + t.t23 + t.t34
  maps q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    refine ⟨?_, ?_, ?_⟩ <;> dsimp only <;> chart_ineq
  da q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    have := ((hasDerivAt_id' q.1)).prodMk ((hasDerivAt_id' q.1).div (hasDerivAt_w_s q.2 q.1) hw)
    convert this using 1
    all_goals (try ext)
    all_goals (try dsimp only)
    all_goals chart_scalars
  db q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    have := (hasDerivAt_const q.2 q.1).prodMk ((hasDerivAt_const q.2 q.1).div (hasDerivAt_w_e q.1 q.2) hw)
    convert this using 1
    all_goals (try ext)
    all_goals (try dsimp only)
    all_goals chart_scalars
  pa q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    refine (pull t (X₁ := q.1⁻¹) (X₂ := -((1 - q.2 * (1 - q.1)) * q.2⁻¹ * q.1⁻¹ * (1 - q.1)⁻¹))
      (X₃ := -(1 - q.1)⁻¹) (Y₁ := (1 - q.2 * (1 - q.1)) * q.1⁻¹)
      (Y₂ := (1 - q.2 * (1 - q.1)) * q.2⁻¹ * q.1⁻¹ * (1 - q.1)⁻¹) (Y₃ := -((1 - q.2 * (1 - q.1)) * (1 - q.2)⁻¹ * (1 - q.1)⁻¹))
      ?_ ?_ ?_ ?_ ?_ ?_).trans ?_
    rotate_left 6
    rw [Ωs_atoms]; simp only [T123, T234]
    match_scalars <;> chart_scalars
    all_goals chart_inv
  pb q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    refine (pull t (X₁ := q.1⁻¹) (X₂ := -((1 - q.2 * (1 - q.1)) * q.2⁻¹ * q.1⁻¹ * (1 - q.1)⁻¹))
      (X₃ := -(1 - q.1)⁻¹) (Y₁ := (1 - q.2 * (1 - q.1)) * q.1⁻¹)
      (Y₂ := (1 - q.2 * (1 - q.1)) * q.2⁻¹ * q.1⁻¹ * (1 - q.1)⁻¹) (Y₃ := -((1 - q.2 * (1 - q.1)) * (1 - q.2)⁻¹ * (1 - q.1)⁻¹))
      ?_ ?_ ?_ ?_ ?_ ?_).trans ?_
    rotate_left 6
    rw [Ωe_atoms]
    match_scalars <;> chart_scalars
    all_goals chart_inv

/-- Chart at the divisor `x = y = 1` (residue `T₂₃₄`): `(x, y) = (1−ε, 1−ε(1−s))`. -/
noncomputable def chart4 : Chart t where
  ψ q := (1 - q.2, 1 - q.2 * (1 - q.1))
  ψa q := (0, q.2)
  ψb q := (-1, -(1 - q.1))
  P := t.t23
  Q := t.t34
  E := t.T234
  A := t.t12
  B := -t.t13
  maps q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    refine ⟨?_, ?_, ?_⟩ <;> dsimp only <;> chart_ineq
  da q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    have := (hasDerivAt_const q.1 (1 - q.2)).prodMk ((hasDerivAt_w_s q.2 q.1))
    convert this using 1
  db q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    have := ((hasDerivAt_id' q.2).const_sub 1).prodMk ((hasDerivAt_w_e q.1 q.2))
    convert this using 1
  pa q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    refine (pull t (X₁ := (1 - q.2)⁻¹) (X₂ := -(q.2⁻¹ * q.1⁻¹))
      (X₃ := -q.2⁻¹) (Y₁ := (1 - q.2 * (1 - q.1))⁻¹)
      (Y₂ := q.2⁻¹ * q.1⁻¹) (Y₃ := -(q.2⁻¹ * (1 - q.1)⁻¹))
      ?_ ?_ ?_ ?_ ?_ ?_).trans ?_
    rotate_left 6
    rw [Ωs_atoms]
    match_scalars <;> chart_scalars
    all_goals chart_inv
  pb q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    refine (pull t (X₁ := (1 - q.2)⁻¹) (X₂ := -(q.2⁻¹ * q.1⁻¹))
      (X₃ := -q.2⁻¹) (Y₁ := (1 - q.2 * (1 - q.1))⁻¹)
      (Y₂ := q.2⁻¹ * q.1⁻¹) (Y₃ := -(q.2⁻¹ * (1 - q.1)⁻¹))
      ?_ ?_ ?_ ?_ ?_ ?_).trans ?_
    rotate_left 6
    rw [Ωe_atoms]; simp only [T234]
    match_scalars <;> chart_scalars
    all_goals chart_inv

/-- Chart at the divisor `y = 1` (residue `t₃₄`): `(x, y) = ((1−s)(1−ε)/w, (1−ε)/w)`. -/
noncomputable def chart5 : Chart t where
  ψ q := ((1 - q.1) * (1 - q.2) / (1 - q.2 * (1 - q.1)), (1 - q.2) / (1 - q.2 * (1 - q.1)))
  ψa q := (-(1 - q.2) / (1 - q.2 * (1 - q.1)) ^ 2, -(q.2 * (1 - q.2)) / (1 - q.2 * (1 - q.1)) ^ 2)
  ψb q := (-(q.1 * (1 - q.1)) / (1 - q.2 * (1 - q.1)) ^ 2, -q.1 / (1 - q.2 * (1 - q.1)) ^ 2)
  P := t.T234
  Q := t.t12
  E := t.t34
  A := t.T123
  B := t.t12 + t.t13 + t.t23 + t.t24 + t.t34
  maps q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    refine ⟨?_, ?_, ?_⟩ <;> dsimp only <;> chart_ineq
  da q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    have := ((((hasDerivAt_id' q.1).const_sub 1).mul_const (1 - q.2)).div (hasDerivAt_w_s q.2 q.1) hw).prodMk ((hasDerivAt_const q.1 (1 - q.2)).div (hasDerivAt_w_s q.2 q.1) hw)
    convert this using 1
    all_goals (try ext)
    all_goals (try dsimp only)
    all_goals chart_scalars
  db q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    have := ((((hasDerivAt_id' q.2).const_sub 1).const_mul (1 - q.1)).div (hasDerivAt_w_e q.1 q.2) hw).prodMk (((hasDerivAt_id' q.2).const_sub 1).div (hasDerivAt_w_e q.1 q.2) hw)
    convert this using 1
    all_goals (try ext)
    all_goals (try dsimp only)
    all_goals chart_scalars
  pa q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    refine (pull t (X₁ := (1 - q.2 * (1 - q.1)) * (1 - q.1)⁻¹ * (1 - q.2)⁻¹) (X₂ := -((1 - q.2 * (1 - q.1)) * q.1⁻¹ * (1 - q.2)⁻¹))
      (X₃ := -((1 - q.2 * (1 - q.1)) * q.1⁻¹)) (Y₁ := (1 - q.2 * (1 - q.1)) * (1 - q.2)⁻¹)
      (Y₂ := (1 - q.2 * (1 - q.1)) * q.1⁻¹ * (1 - q.2)⁻¹) (Y₃ := -((1 - q.2 * (1 - q.1)) * q.2⁻¹ * q.1⁻¹))
      ?_ ?_ ?_ ?_ ?_ ?_).trans ?_
    rotate_left 6
    rw [Ωs_atoms]; simp only [T234]
    match_scalars <;> chart_scalars
    all_goals chart_inv
  pb q hq := by
    obtain ⟨⟨hs0, hs1⟩, he0, he1⟩ := hq
    have hW : 0 < 1 - q.2 * (1 - q.1) := w_pos ⟨hs0, hs1⟩ ⟨he0, he1⟩
    have hs : q.1 ≠ 0 := hs0.ne'
    have he : q.2 ≠ 0 := he0.ne'
    have ha : 1 - q.1 ≠ 0 := by linarith
    have hb : 1 - q.2 ≠ 0 := by linarith
    have hw : 1 - q.2 * (1 - q.1) ≠ 0 := hW.ne'
    refine (pull t (X₁ := (1 - q.2 * (1 - q.1)) * (1 - q.1)⁻¹ * (1 - q.2)⁻¹) (X₂ := -((1 - q.2 * (1 - q.1)) * q.1⁻¹ * (1 - q.2)⁻¹))
      (X₃ := -((1 - q.2 * (1 - q.1)) * q.1⁻¹)) (Y₁ := (1 - q.2 * (1 - q.1)) * (1 - q.2)⁻¹)
      (Y₂ := (1 - q.2 * (1 - q.1)) * q.1⁻¹ * (1 - q.2)⁻¹) (Y₃ := -((1 - q.2 * (1 - q.1)) * q.2⁻¹ * q.1⁻¹))
      ?_ ?_ ?_ ?_ ?_ ?_).trans ?_
    rotate_left 6
    rw [Ωe_atoms]; simp only [T123]
    match_scalars <;> chart_scalars
    all_goals chart_inv

end QOU.KZ.KZ4
