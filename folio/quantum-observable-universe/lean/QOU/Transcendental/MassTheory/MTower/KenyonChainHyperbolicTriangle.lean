import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.MassTheory.MTower.KenyonChainGeometryCore
import QOU.MassTheory.MTower.MassiveKenyonChain
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# The colour-ladder angle `c_k` is a hyperbolic right-triangle angle — evaluation layer (`ℝ`)

Lean for `prop:colour-ladder-hyperbolic-right-triangle` (bean qou-u7rv).
The algebra (the Minkowski form, the tangent directions, Pythagoras and the tangent products at
the vertices) is `right_triangle_minkowski` in `QOU.MassTheory.MTower.KenyonChainGeometryCore`,
over any commutative ring. This file evaluates it at `cb = cosh λ`, `sb = sinh λ` and reads the
number `c_k = cosBeta (q²) k` of `prop:colour-ladder-massive-kenyon-chain` at `q = e^λ` as the
cosine of the angle at the leg of length `λ` in the hyperbolic right triangle with that leg and
hypotenuse `(k + 1) λ`.

Archimedean step: T3 colour_ladder_hyperbolic_right_triangle
-/

namespace QOU.MassTheory.MTower.KenyonChainGreen

open QOU.MassTheory.MTower.MassiveKenyonChain

/-- **The hyperbolic right-triangle reading of `c_k`.** Let `λ > 0`, `q = e^λ` and `k ≥ 1`. Then
`c_k = cosBeta (q²) k = tanh λ / tanh((k + 1) λ)`, `0 < c_k < 1`, and `β_k = arccos c_k` lies in
`(0, π/2)`. In the hyperboloid model, with `C = (1, 0, 0)` and `B = (cosh λ, sinh λ, 0)` (so
`d(C, B) = λ`), there is a point `A` on the upper sheet with a right angle at `C`,
`cosh d(A, B) = cosh((k + 1) λ)`, and angle `β_k` at `B`: `cos β_k` times the product of the
lengths of the tangents at `B` towards `C` and `A` is minus their Minkowski product. -/
theorem colour_ladder_hyperbolic_right_triangle (l : ℝ) (hl : 0 < l) (k : ℕ) (hk : 1 ≤ k) :
    cosBeta (Real.exp l ^ 2) k = Real.tanh l / Real.tanh ((k + 1) * l) ∧
    0 < cosBeta (Real.exp l ^ 2) k ∧ cosBeta (Real.exp l ^ 2) k < 1 ∧
    0 < Real.arccos (cosBeta (Real.exp l ^ 2) k) ∧
    Real.arccos (cosBeta (Real.exp l ^ 2) k) < Real.pi / 2 ∧
    ∃ A : ℝ × ℝ × ℝ, mink A A = 1 ∧ 0 < A.1 ∧
      mink ((1, 0, 0) : ℝ × ℝ × ℝ) (Real.cosh l, Real.sinh l, 0) = Real.cosh l ∧
      mink A (Real.cosh l, Real.sinh l, 0) = Real.cosh ((k + 1) * l) ∧
      mink (tangentAt (1, 0, 0) (Real.cosh l, Real.sinh l, 0)) (tangentAt (1, 0, 0) A) = 0 ∧
      -mink (tangentAt (Real.cosh l, Real.sinh l, 0) (1, 0, 0))
          (tangentAt (Real.cosh l, Real.sinh l, 0) A) =
        Real.cos (Real.arccos (cosBeta (Real.exp l ^ 2) k)) *
          Real.sqrt (mink (tangentAt (Real.cosh l, Real.sinh l, 0) (1, 0, 0))
              (tangentAt (Real.cosh l, Real.sinh l, 0) (1, 0, 0)) *
            mink (tangentAt (Real.cosh l, Real.sinh l, 0) A)
              (tangentAt (Real.cosh l, Real.sinh l, 0) A)) := by
  set K : ℝ := (k + 1) * l with hK
  set u := Real.exp l with hu
  have hu1 : 1 < u := Real.one_lt_exp_iff.2 hl
  have hu0 : 0 < u := Real.exp_pos l
  have hKl : l < K := by
    have : (1 : ℝ) ≤ k := by exact_mod_cast hk
    rw [hK]; nlinarith
  have hK0 : 0 < K := by linarith
  -- `e^{(k+1)λ} = u^{k+1}`
  have hv : Real.exp K = u ^ (k + 1) := by
    rw [hu, ← Real.exp_nat_mul, hK]; push_cast; ring_nf
  set Q := u ^ 2 with hQ
  have hQ1 : 1 < Q := by rw [hQ]; nlinarith
  have hQk : Q < Q ^ (k + 1) := by
    calc Q = Q ^ 1 := (pow_one Q).symm
      _ < Q ^ (k + 1) := pow_lt_pow_right₀ hQ1 (by omega)
  have hQk1 : 1 < Q ^ (k + 1) := lt_trans hQ1 hQk
  -- tanh in `u`
  have htanh : ∀ y : ℝ, Real.tanh y = (Real.exp y ^ 2 - 1) / (Real.exp y ^ 2 + 1) := fun y => by
    have he : Real.exp (-y) = (Real.exp y)⁻¹ := Real.exp_neg y
    have hp : 0 < Real.exp y := Real.exp_pos y
    rw [Real.tanh_eq_sinh_div_cosh, Real.sinh_eq, Real.cosh_eq, he]
    field_simp
  have hcosBeta : cosBeta Q k = (Q - 1) * (Q ^ (k + 1) + 1) / ((Q + 1) * (Q ^ (k + 1) - 1)) := by
    simp only [cosBeta, Ring.inverse_eq_inv', div_eq_mul_inv]
  have hc : cosBeta Q k = Real.tanh l / Real.tanh K := by
    rw [htanh, htanh, hv, ← hu, hcosBeta]
    have h1 : (u ^ (k + 1)) ^ 2 = Q ^ (k + 1) := by rw [hQ, ← pow_mul, ← pow_mul, mul_comm]
    rw [h1]
    have : Q ^ (k + 1) - 1 ≠ 0 := by linarith
    have : Q - 1 ≠ 0 := by linarith
    field_simp
    rw [hQ]; ring
  -- `0 < c < 1`
  have hden : 0 < (Q + 1) * (Q ^ (k + 1) - 1) := by
    apply mul_pos <;> linarith
  have hc0 : 0 < cosBeta Q k := by
    rw [hcosBeta]; apply div_pos _ hden; apply mul_pos <;> linarith
  have hc1 : cosBeta Q k < 1 := by
    rw [hcosBeta]; rw [div_lt_one hden]; nlinarith
  have hc' : cosBeta Q k = Real.sinh l * Real.cosh K / (Real.cosh l * Real.sinh K) := by
    rw [hc, Real.tanh_eq_sinh_div_cosh, Real.tanh_eq_sinh_div_cosh]
    have : Real.cosh K ≠ 0 := (Real.cosh_pos K).ne'
    have : Real.cosh l ≠ 0 := (Real.cosh_pos l).ne'
    field_simp
  -- the triangle
  set cb := Real.cosh l
  set sb := Real.sinh l
  set X := Real.cosh K
  set S := Real.sinh K
  have hcb : 0 < cb := Real.cosh_pos l
  have hsb : 0 < sb := Real.sinh_pos_iff.2 hl
  have hS : 0 < S := Real.sinh_pos_iff.2 hK0
  have hXcb : cb ≤ X := Real.cosh_le_cosh.2 (by rw [abs_of_pos hl, abs_of_pos hK0]; linarith)
  set ca := X / cb with hca
  have hca1 : 1 ≤ ca := by rw [hca, le_div_iff₀ hcb]; linarith
  set sa := Real.sqrt (ca ^ 2 - 1) with hsa
  have hb : cb ^ 2 - sb ^ 2 = 1 := Real.cosh_sq_sub_sinh_sq l
  have hX : X ^ 2 - S ^ 2 = 1 := Real.cosh_sq_sub_sinh_sq K
  have ha : ca ^ 2 - sa ^ 2 = 1 := by
    rw [hsa, Real.sq_sqrt (by nlinarith)]; ring
  obtain ⟨_, _, hAA, hCB, _, hAB, hrightC, hBCA, hBCC, hBAA⟩ :=
    right_triangle_minkowski cb sb ca sa hb ha
  have hcaX : ca * cb = X := by rw [hca]; field_simp
  refine ⟨hc, hc0, hc1, Real.arccos_pos.2 hc1, Real.arccos_lt_pi_div_two.2 hc0,
    (ca, 0, sa), hAA, by simp; linarith, hCB, by rw [hAB, hcaX], hrightC, ?_⟩
  rw [Real.cos_arccos (by linarith) hc1.le, hBCA, hBCC, hBAA, hcaX]
  have hsq : -sb ^ 2 * (1 - X ^ 2) = (sb * S) ^ 2 := by linear_combination sb ^ 2 * hX
  rw [hsq, Real.sqrt_sq (by positivity), hc', ← hcaX]
  field_simp
