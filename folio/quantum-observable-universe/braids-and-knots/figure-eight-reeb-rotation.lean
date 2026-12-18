/-
  The figure-eight knot operator acts unitarily on V_(2,1).

  M_{4₁} = (σ₁σ₂⁻¹)² has det = 1 and real trace on V_(2,1),
  forcing eigenvalues to be complex conjugates on the unit circle.

  -- Ref: [jones1987] https://doi.org/10.2307/1971403
  -- Ref: [kashaev1997] https://doi.org/10.1007/s100529801020
-/

import Mathlib.Analysis.Complex.Norm
import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
-- `unit_modulus_of_det_one_small_trace` and `figure_eight_classical_reeb` were relocated
-- to the Lake tree (`QOU/BraidsAndKnots/…`) so the content-block resolver
-- finds them; `figure_eight_unitary_on_standard` below still uses the former.
import BraidKnotOctonion.unit_modulus_of_det_one_small_trace

namespace QOU.BraidsAndKnots

/-- The determinant of the figure-eight knot operator
  M_{4₁} = (σ₁σ₂⁻¹)² on a 2-dim representation is 1.
  det(σ₁) = −1, det(σ₂⁻¹) = −1, so det(M) = (−1)⁴ = 1. -/
theorem figure_eight_det_one : (-1 : ℝ)^4 = 1 := by norm_num

/-- **Figure-eight knot operator is unitary on `V_(2,1)`.**

  The knot operator `M_{4₁} = (σ₁σ₂⁻¹)²` has determinant `1` (product of
  four generator determinants, each `-1`), and its trace `t` on `V_(2,1)`
  is real with `t² < 4`; hence by `unit_modulus_of_det_one_small_trace`
  its eigenvalues have unit modulus `‖λ‖ = 1`.  This is the precise
  statement of the md proposition (replacing the prior placeholder
  `(-1)^4 = 1 ∧ 2 = 2`). -/
-- Ref: [jones1987] Jones, Hecke algebra representations of braid groups (1987)
-- Ref: [kashaev1997]
theorem figure_eight_unitary_on_standard
    (t : ℝ) (ht : t ^ 2 < 4) (lam : ℂ)
    (hroot : lam ^ 2 - (t : ℂ) * lam + 1 = 0) :
    ‖lam‖ = 1 :=
  unit_modulus_of_det_one_small_trace t ht lam hroot

/-! ## Closed-form trace and the classical anchor `θ(1) = 2π/3`

The `q`-Reeb rotation angle `θ(q)` is `arg λ_{4₁}` where `2 cos θ = tr M_{4₁}`.
Building the `2×2` Hoefsmit seminormal block of `σ₁, σ₂` on `V_(2,1)` explicitly
(`σ₁ = diag(q, −q⁻¹)`; `σ₂` from braid + Hecke; only the *trace* is used, which is
gauge-invariant) gives the closed Laurent form below.  Derived and numerically
validated (`θ(q₀) ≈ 117.087°`, `dθ/dq ≈ −51°` per unit `q` — smooth) in
`computations/qbeta/qbeta_c3_reeb_rotation_phase_probe.py`.  Here we formalise the
**algebraically exact** facts: the closed form's value at the classical point
`q = 1` is `−1`, and the resulting eigenvalue is a *primitive cube root of unity*
(`θ = ±2π/3`) of unit modulus. -/

/-- Closed-form trace of `M_{4₁} = (σ₁σ₂⁻¹)²` on `V_(2,1)` as a Laurent polynomial
    in `q` (from the explicit seminormal block). -/
-- Ref: [leitner2026] prop:figure-eight-reeb-rotation
noncomputable def figureEightTrace (q : ℝ) : ℝ :=
  q ^ 4 - 2 * q ^ 2 + 1 - 2 * q ^ (-2 : ℤ) + q ^ (-4 : ℤ)

/-- **Classical trace value.** `tr M_{4₁}|_{q=1} = −1`: at `q = 1` the seminormal
    block is the `S₃` representation and `(σ₁σ₂)²` is a 3-cycle. -/
-- Ref: [leitner2026] prop:figure-eight-reeb-rotation
theorem figureEightTrace_one : figureEightTrace 1 = -1 := by
  simp only [figureEightTrace, one_pow, one_zpow]; norm_num

/-! ## Reeb-rotation degeneration loci = figure-eight geometric special points

The eigenvalue leaves the unit circle exactly where `tr M_{4₁}(q) = ±2` (i.e.
`θ = 0` or `π`).  Both trace boundaries factor exactly, and the roots are the two
geometric special points of the figure-eight knot — the **golden ratio** (the
`A`-polynomial complex-volume branch point) and the **cusp shape** `ω = e^{iπ/3}`
(root of `Φ₆`).  So the operator-monodromy angle `θ` and the geometric
`A`-polynomial / cusp structure share their degeneration loci — two faces of one
object. Numerically cross-checked in
`computations/qbeta/qbeta_c3_reeb_rotation_phase_probe.py`. -/

/-- **`tr M + 2` is a perfect square.** Hence `tr M_{4₁}(q) ≥ −2` for every real
    `q ≠ 0`: the Reeb rotation never reaches `θ = π` on the real substrate axis
    (it does so only at the complex cusp shape `q² = e^{iπ/3}`, where the square's
    base `q² − 1 + q⁻²` — i.e. `q⁴ − q² + 1 = Φ₆(q²)` — vanishes). -/
-- Ref: [leitner2026] prop:figure-eight-reeb-rotation
theorem figureEightTrace_add_two {q : ℝ} (hq : q ≠ 0) :
    figureEightTrace q + 2 = (q ^ 2 - 1 + q ^ (-2 : ℤ)) ^ 2 := by
  rw [figureEightTrace]; field_simp; ring

/-- `tr M_{4₁}(q) ≥ −2` on the real axis (`θ ≤ π`, never a full flip). -/
-- Ref: [leitner2026] prop:figure-eight-reeb-rotation
theorem figureEightTrace_ge_neg_two {q : ℝ} (hq : q ≠ 0) :
    -2 ≤ figureEightTrace q := by
  have hsq := figureEightTrace_add_two hq
  nlinarith [sq_nonneg (q ^ 2 - 1 + q ^ (-2 : ℤ)), hsq]

/-- **`tr M − 2` factors; the golden root is `q² − q − 1`.** The four factors are
    `(q²−q−1)(q²+q−1)` (the golden pair, real roots `q = φ`, `1/φ` up to sign) and
    `(q²−q+1)(q²+q+1) = Φ₆(q)Φ₆(−q)` (the cusp/cyclotomic pair, no real roots). -/
-- Ref: [leitner2026] prop:figure-eight-reeb-rotation
theorem figureEightTrace_sub_two_factored {q : ℝ} (hq : q ≠ 0) :
    figureEightTrace q - 2 =
      (q ^ 2 - q - 1) * ((q ^ 2 + q - 1) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1))
        / q ^ 4 := by
  rw [figureEightTrace]; field_simp; ring

/-- **`θ = 0` at the golden ratio.** If `q² = q + 1` (the golden relation, `q = φ`)
    then `tr M_{4₁}(q) = 2`, so the Reeb eigenvalue is `+1` (`θ = 0`): the operator
    degenerates exactly at the `A`-polynomial complex-volume branch point
    `u = 2 ln φ`. -/
-- Ref: [leitner2026] prop:figure-eight-reeb-rotation
theorem figureEightTrace_golden {q : ℝ} (h : q ^ 2 = q + 1) (hq : q ≠ 0) :
    figureEightTrace q = 2 := by
  have hz : q ^ 2 - q - 1 = 0 := by rw [h]; ring
  have hfac := figureEightTrace_sub_two_factored hq
  rw [hz, zero_mul, zero_div] at hfac
  linarith

/-- **Unit-modulus window.** For real `q > 0` with `q² < q + 1` and `1 < q² + q`
    (equivalently `φ⁻¹ < q < φ`), the closed-form trace satisfies `t² < 4`, so every
    root of the characteristic polynomial `λ² − tλ + 1` of `M_{4₁}` has modulus `1`. -/
-- Ref: [leitner2026] prop:figure-eight-reeb-rotation
theorem figure_eight_unit_modulus_on_golden_window {q : ℝ} (hq : 0 < q)
    (hφ : q ^ 2 < q + 1) (hφinv : 1 < q ^ 2 + q) (lam : ℂ)
    (hroot : lam ^ 2 - ((figureEightTrace q : ℝ) : ℂ) * lam + 1 = 0) :
    ‖lam‖ = 1 := by
  have hq0 : q ≠ 0 := hq.ne'
  have hlow : -2 < figureEightTrace q := by
    have hsq := figureEightTrace_add_two hq0
    have hz : (q ^ (-2 : ℤ)) = 1 / q ^ 2 := by
      rw [zpow_neg, zpow_two]; field_simp
    have hpos : 0 < q ^ 2 - 1 + q ^ (-2 : ℤ) := by
      rw [hz]
      have hq2 : 0 < q ^ 2 := by positivity
      have : q ^ 2 - 1 + 1 / q ^ 2 = ((q ^ 2 - 1 / 2) ^ 2 + 3 / 4) / q ^ 2 := by
        field_simp; ring
      rw [this]; positivity
    nlinarith [hsq, mul_pos hpos hpos]
  have hhigh : figureEightTrace q < 2 := by
    have hfac := figureEightTrace_sub_two_factored hq0
    have hnum : (q ^ 2 - q - 1) * ((q ^ 2 + q - 1) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1)) < 0 := by
      have a : q ^ 2 - q - 1 < 0 := by linarith
      have b : 0 < q ^ 2 + q - 1 := by linarith
      have c : 0 < q ^ 2 - q + 1 := by nlinarith [sq_nonneg (q - 1 / 2)]
      have d : 0 < q ^ 2 + q + 1 := by positivity
      exact mul_neg_of_neg_of_pos a (by positivity)
    have hq4 : 0 < q ^ 4 := by positivity
    have : figureEightTrace q - 2 < 0 := by
      rw [hfac]; exact div_neg_of_neg_of_pos hnum hq4
    linarith
  have ht : (figureEightTrace q) ^ 2 < 4 := by nlinarith
  exact figure_eight_unitary_on_standard _ ht lam hroot

/-! ## The seminormal matrices: `figureEightTrace` is the trace of `M_{4₁}`

The closed form `figureEightTrace` above is tied here to the actual operator.
`seminormalσ₁`, `seminormalσ₂` are Hoefsmit's seminormal matrices for `σ₁, σ₂` on
`V_(2,1)`, with diagonal entries `−q⁻²/[2]`, `q²/[2]` (no pole at `q = 1`) and
off-diagonal `b` with `b² = [3]/[2]²`. We prove they satisfy the braid and Hecke
relations, that `σ₂⁻¹ = σ₂ − h`, and that `M_{4₁} = (σ₁σ₂⁻¹)²` has determinant `1`
and trace `figureEightTrace q`. Then every eigenvalue of `M_{4₁}` (a root of its
characteristic determinant) lies on the unit circle on the golden window. -/

/-- `σ₁` on `V_(2,1)` in the seminormal basis. -/
noncomputable def seminormalσ₁ (q : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![q, 0; 0, -q⁻¹]

/-- `σ₂` on `V_(2,1)` in the seminormal basis; `b` is the binding amplitude. -/
noncomputable def seminormalσ₂ (q b : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![-(q⁻¹ ^ 2) / (q + q⁻¹), b; b, q ^ 2 / (q + q⁻¹)]

/-- `σ₂ − h·1`, which is `σ₂⁻¹` by the Hecke relation (`seminormalσ₂_mul_inv`). -/
noncomputable def seminormalσ₂inv (q b : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  seminormalσ₂ q b - (q - q⁻¹) • (1 : Matrix (Fin 2) (Fin 2) ℝ)

/-- The figure-eight knot operator `M_{4₁} = (σ₁σ₂⁻¹)²` on `V_(2,1)`. -/
noncomputable def figureEightOp (q b : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (seminormalσ₁ q * seminormalσ₂inv q b) * (seminormalσ₁ q * seminormalσ₂inv q b)

/-- The binding-amplitude condition `b² = [3]/[2]²`. -/
def BindingSq (q b : ℝ) : Prop :=
  b ^ 2 = (q ^ 2 + 1 + q⁻¹ ^ 2) / (q + q⁻¹) ^ 2

/-- **Braid relation** for the seminormal matrices. -/
theorem seminormal_braid {q b : ℝ} (hq : 0 < q) (hb : BindingSq q b) :
    seminormalσ₁ q * seminormalσ₂ q b * seminormalσ₁ q
      = seminormalσ₂ q b * seminormalσ₁ q * seminormalσ₂ q b := by
  have hq0 : q ≠ 0 := hq.ne'
  have h2 : q + q⁻¹ ≠ 0 := by positivity
  unfold BindingSq at hb
  field_simp at hb
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [seminormalσ₁, seminormalσ₂, Matrix.mul_apply, Fin.sum_univ_two] <;>
    field_simp <;>
    (first
    | ring1
    | linear_combination (1) * hb
    | linear_combination (-1) * hb
    | linear_combination (q^2) * hb
    | linear_combination (-q^2) * hb
    | linear_combination (q^4) * hb
    | linear_combination (-q^4) * hb
    | linear_combination (b) * hb
    | linear_combination (-b) * hb
    | linear_combination (b*q^2) * hb
    | linear_combination (-b*q^2) * hb
    | linear_combination (q^2+1) * hb
    | linear_combination (-(q^2+1)) * hb
    | linear_combination (q^2*(q^2+1)) * hb
    | linear_combination (-(q^2*(q^2+1))) * hb
    | linear_combination (2) * hb
    | linear_combination (-2) * hb
    | linear_combination (b^2) * hb
    | linear_combination (-b^2) * hb)

/-- **Hecke relation** `σ₂ (σ₂ − h) = 1`: the inverse of `σ₂` is `σ₂ − h`. -/
theorem seminormalσ₂_mul_inv {q b : ℝ} (hq : 0 < q) (hb : BindingSq q b) :
    seminormalσ₂ q b * seminormalσ₂inv q b = 1 := by
  have hq0 : q ≠ 0 := hq.ne'
  have h2 : q + q⁻¹ ≠ 0 := by positivity
  unfold BindingSq at hb
  field_simp at hb
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [seminormalσ₂, seminormalσ₂inv, Matrix.mul_apply, Fin.sum_univ_two,
      Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply] <;>
    field_simp <;>
    (first
    | ring1
    | linear_combination (1) * hb
    | linear_combination (-1) * hb
    | linear_combination (q^2) * hb
    | linear_combination (-q^2) * hb
    | linear_combination (q^4) * hb
    | linear_combination (-q^4) * hb
    | linear_combination (b) * hb
    | linear_combination (-b) * hb
    | linear_combination (b*q^2) * hb
    | linear_combination (-b*q^2) * hb
    | linear_combination (q^2+1) * hb
    | linear_combination (-(q^2+1)) * hb
    | linear_combination (q^2*(q^2+1)) * hb
    | linear_combination (-(q^2*(q^2+1))) * hb
    | linear_combination (2) * hb
    | linear_combination (-2) * hb
    | linear_combination (b^2) * hb
    | linear_combination (-b^2) * hb)

/-- **Determinant** `det M_{4₁} = 1`. -/
theorem figureEightOp_det {q b : ℝ} (hq : 0 < q) (hb : BindingSq q b) :
    (figureEightOp q b).det = 1 := by
  have hq0 : q ≠ 0 := hq.ne'
  have h2 : q + q⁻¹ ≠ 0 := by positivity
  unfold BindingSq at hb
  field_simp at hb
  have hσ₁ : (seminormalσ₁ q).det = -1 := by
    simp [seminormalσ₁, Matrix.det_fin_two]; field_simp
  have hσ₂ : (seminormalσ₂inv q b).det = -1 := by
    simp [seminormalσ₂inv, seminormalσ₂, Matrix.det_fin_two, Matrix.sub_apply,
      Matrix.smul_apply, Matrix.one_apply]
    field_simp
    (first
      | ring1
      | linear_combination (1) * hb
      | linear_combination (-1) * hb
      | linear_combination (q^2) * hb
      | linear_combination (-q^2) * hb
      | linear_combination (q^4) * hb
      | linear_combination (-q^4) * hb
      | linear_combination (b) * hb
      | linear_combination (-b) * hb
      | linear_combination (b*q^2) * hb
      | linear_combination (-b*q^2) * hb
      | linear_combination (q^2+1) * hb
      | linear_combination (-(q^2+1)) * hb
      | linear_combination (q^2*(q^2+1)) * hb
      | linear_combination (-(q^2*(q^2+1))) * hb
      | linear_combination (2) * hb
      | linear_combination (-2) * hb
      | linear_combination (b^2) * hb
      | linear_combination (-b^2) * hb)
  simp only [figureEightOp, Matrix.det_mul, hσ₁, hσ₂]; norm_num

/-- **Trace** `tr M_{4₁} = figureEightTrace q`. -/
theorem figureEightOp_trace {q b : ℝ} (hq : 0 < q) (hb : BindingSq q b) :
    (figureEightOp q b).trace = figureEightTrace q := by
  have hq0 : q ≠ 0 := hq.ne'
  have h2 : q + q⁻¹ ≠ 0 := by positivity
  unfold BindingSq at hb
  field_simp at hb
  rw [Matrix.trace_fin_two]
  simp only [figureEightOp, Matrix.mul_apply, Fin.sum_univ_two]
  simp [figureEightTrace, seminormalσ₁, seminormalσ₂inv, seminormalσ₂,
    Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply]
  field_simp
  linear_combination (-2 * q ^ 4) * hb

/-- **Characteristic equation of the seminormal `M_{4₁}`.** Every eigenvalue `λ`
(a root of `det(M_{4₁} − λ) = 0`) satisfies `λ² − t λ + 1 = 0` with
`t = figureEightTrace q`, because `det M_{4₁} = 1` and `tr M_{4₁} = t`. -/
theorem figureEightOp_char_eq {q b : ℝ} (hq : 0 < q) (hb : BindingSq q b) (lam : ℂ)
    (hev : ((figureEightOp q b).map (fun x : ℝ => (x : ℂ)) - lam • 1).det = 0) :
    lam ^ 2 - ((figureEightTrace q : ℝ) : ℂ) * lam + 1 = 0 := by
  have hdet := figureEightOp_det hq hb
  have htr := figureEightOp_trace hq hb
  rw [Matrix.det_fin_two] at hev hdet
  rw [Matrix.trace_fin_two] at htr
  simp only [Matrix.sub_apply, Matrix.map_apply, Matrix.smul_apply, Matrix.one_apply,
    smul_eq_mul] at hev
  simp at hev
  rw [← htr]
  push_cast
  have hdetC : ((figureEightOp q b 0 0 * figureEightOp q b 1 1
      - figureEightOp q b 0 1 * figureEightOp q b 1 0 : ℝ) : ℂ) = 1 := by
    rw [hdet]; simp
  push_cast at hdetC
  linear_combination hev - hdetC


/-- **Unit modulus of the eigenvalues of the seminormal `M_{4₁}`.** For `φ⁻¹ < q < φ`,
every `λ : ℂ` with `det(M_{4₁} − λ) = 0` has `‖λ‖ = 1`. -/
theorem figureEightOp_eigenvalue_unit_modulus {q b : ℝ} (hq : 0 < q)
    (hb : BindingSq q b) (hφ : q ^ 2 < q + 1) (hφinv : 1 < q ^ 2 + q) (lam : ℂ)
    (hev : ((figureEightOp q b).map (fun x : ℝ => (x : ℂ)) - lam • 1).det = 0) :
    ‖lam‖ = 1 :=
  figure_eight_unit_modulus_on_golden_window hq hφ hφinv lam
    (figureEightOp_char_eq hq hb lam hev)

/-! ## The two endpoints and the outside of the window -/

/-- **Trace `2` at both endpoints.** At `q = φ` (`q² = q + 1`) and at `q = φ⁻¹`
(`q² + q = 1`) one of the golden factors of `tr M_{4₁} − 2` vanishes. -/
theorem figureEightTrace_endpoint {q : ℝ} (hq : 0 < q)
    (h : q ^ 2 = q + 1 ∨ q ^ 2 + q = 1) : figureEightTrace q = 2 := by
  have hfac := figureEightTrace_sub_two_factored hq.ne'
  have hz : (q ^ 2 - q - 1) * ((q ^ 2 + q - 1) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1)) = 0 := by
    rcases h with h | h
    · have : q ^ 2 - q - 1 = 0 := by linarith
      rw [this, zero_mul]
    · have : q ^ 2 + q - 1 = 0 := by linarith
      rw [this]; ring
  rw [hz, zero_div] at hfac
  linarith

/-- **Trace above `2` outside the window.** For `q > φ` (`q + 1 < q²`) or
`0 < q < φ⁻¹` (`q² + q < 1`) both golden factors have the same sign and the two
cyclotomic factors are positive, so `tr M_{4₁} > 2`. -/
theorem figureEightTrace_gt_two_outside {q : ℝ} (hq : 0 < q)
    (h : q + 1 < q ^ 2 ∨ q ^ 2 + q < 1) : 2 < figureEightTrace q := by
  have hfac := figureEightTrace_sub_two_factored hq.ne'
  have hC : 0 < q ^ 2 - q + 1 := by nlinarith [sq_nonneg (q - 1)]
  have hD : 0 < q ^ 2 + q + 1 := by positivity
  have hkey : 0 < (q ^ 2 - q - 1) * ((q ^ 2 + q - 1) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1)) := by
    rcases h with h | h
    · have hA : 0 < q ^ 2 - q - 1 := by linarith
      have hB : 0 < q ^ 2 + q - 1 := by linarith
      positivity
    · have hA : q ^ 2 - q - 1 < 0 := by linarith
      have hB : q ^ 2 + q - 1 < 0 := by linarith
      exact mul_pos_of_neg_of_neg hA (mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos hB hC) hD)
  have : 0 < figureEightTrace q - 2 := by rw [hfac]; positivity
  linarith

/-- **Eigenvalue `1` at the endpoints.** At `q ∈ {φ⁻¹, φ}` the characteristic
equation is `(λ − 1)² = 0`. -/
theorem figureEightOp_eigenvalue_endpoint {q b : ℝ} (hq : 0 < q) (hb : BindingSq q b)
    (h : q ^ 2 = q + 1 ∨ q ^ 2 + q = 1) (lam : ℂ)
    (hev : ((figureEightOp q b).map (fun x : ℝ => (x : ℂ)) - lam • 1).det = 0) :
    lam = 1 := by
  have hc := figureEightOp_char_eq hq hb lam hev
  rw [figureEightTrace_endpoint hq h] at hc
  have hsq : (lam - 1) ^ 2 = 0 := by push_cast at hc; linear_combination hc
  exact sub_eq_zero.mp (pow_eq_zero_iff (two_ne_zero) |>.mp hsq)

/-- **Real eigenvalues off the unit circle outside the window.** For `q > φ` or
`0 < q < φ⁻¹`, every eigenvalue `λ` of `M_{4₁}` is real and `‖λ‖ ≠ 1`. -/
theorem figureEightOp_eigenvalue_outside {q b : ℝ} (hq : 0 < q) (hb : BindingSq q b)
    (h : q + 1 < q ^ 2 ∨ q ^ 2 + q < 1) (lam : ℂ)
    (hev : ((figureEightOp q b).map (fun x : ℝ => (x : ℂ)) - lam • 1).det = 0) :
    lam.im = 0 ∧ ‖lam‖ ≠ 1 := by
  have hc := figureEightOp_char_eq hq hb lam hev
  have ht := figureEightTrace_gt_two_outside hq h
  set t := figureEightTrace q
  have hre := congrArg Complex.re hc
  have him := congrArg Complex.im hc
  simp [pow_two] at hre him
  have hy : lam.im = 0 := by
    by_contra hy
    have hx : 2 * lam.re = t := by
      have : lam.im * (2 * lam.re - t) = 0 := by linear_combination him
      rcases mul_eq_zero.mp this with h0 | h0
      · exact absurd h0 hy
      · linarith
    nlinarith [sq_nonneg lam.im, sq_pos_of_ne_zero hy]
  refine ⟨hy, fun hn => ?_⟩
  have hn2 : lam.re ^ 2 + lam.im ^ 2 = 1 := by
    have := Complex.sq_norm lam
    rw [hn, Complex.normSq_apply] at this
    linarith
  rw [hy] at hn2 hre
  -- `re² = 1` and `re² − t·re + 1 = 0` give `t·re = 2`, so `t² = (t·re)² = 4`, against `t > 2`.
  have h1 : lam.re * lam.re = 1 := by nlinarith [hn2]
  have h2 : t * lam.re = 2 := by linarith [hre, h1]
  have h3 : t * t = 4 := by
    have : (t * lam.re) * (t * lam.re) = t * t * (lam.re * lam.re) := by ring
    rw [h2, h1] at this
    linarith
  nlinarith [h3, ht]

/-- **The figure-eight Reeb rotation, all three regimes.** For real `q > 0` and the
seminormal `M_{4₁} = (σ₁σ₂⁻¹)²` on `V_(2,1)`, every eigenvalue `λ`:
(1) has `‖λ‖ = 1` for `φ⁻¹ < q < φ`; (2) equals `1` at `q ∈ {φ⁻¹, φ}`;
(3) is real with `‖λ‖ ≠ 1` for `q > φ` or `q < φ⁻¹`. -/
theorem figure_eight_reeb_rotation {q b : ℝ} (hq : 0 < q) (hb : BindingSq q b) (lam : ℂ)
    (hev : ((figureEightOp q b).map (fun x : ℝ => (x : ℂ)) - lam • 1).det = 0) :
    ((q ^ 2 < q + 1 ∧ 1 < q ^ 2 + q) → ‖lam‖ = 1) ∧
    ((q ^ 2 = q + 1 ∨ q ^ 2 + q = 1) → lam = 1) ∧
    ((q + 1 < q ^ 2 ∨ q ^ 2 + q < 1) → lam.im = 0 ∧ ‖lam‖ ≠ 1) :=
  ⟨fun h => figureEightOp_eigenvalue_unit_modulus hq hb h.1 h.2 lam hev,
   fun h => figureEightOp_eigenvalue_endpoint hq hb h lam hev,
   fun h => figureEightOp_eigenvalue_outside hq hb h lam hev⟩

end QOU.BraidsAndKnots
