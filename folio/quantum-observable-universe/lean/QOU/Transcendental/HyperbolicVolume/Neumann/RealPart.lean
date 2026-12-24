import QOU.Transcendental.HyperbolicVolume.Neumann.Lengths
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoEqIntervalIntegral

/-!
# The real part of Neumann's formula

Let `z i` be the shape parameters of the tetrahedra of a hyperbolic Dehn surgery, `lam j` the complex
lengths of the added geodesics, and `c = (c', c'')` a complex solution of `(∗)`. Then

`Σ D(zᵢ) + (π/2) Σ Re lamⱼ = α₀ + Re (−i Σ (R(zᵢ) − (iπ/2)(c'ᵢ log(1 − zᵢ) − c''ᵢ log zᵢ)))`,

where `D` is the Bloch–Wigner dilogarithm, `R` the Rogers dilogarithm, and `α₀` depends on `c` only. If
`c` is real, `α₀ = 0`.

The source has `α₀ = −(i/4) π² cᵗ J c̄ = (π²/2) Σ Im (c' c̄'')`, which is also `0` for real `c`. For other `c`
it has the opposite sign to the constant here. The two agree if the sum in (3.4) is read with the
complex conjugate of `c`; the sum with `c` itself differs from it by a constant (`sum_im_eq`). Theorem 1
uses only that `α₀` is a constant that vanishes for real `c`.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, §3, equations (3.4)–(3.6).

Archimedean step: T3 realPart
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.AngledGluing Complex Finset
open QOU.MathlibExt (cLiTwoExt)

variable {n : ℕ} {G : Gluing n}

/-- **The log-parameters** (2.5): `log z`, `−log(1 − z)`, `log(1 − z) − log z + πi`. -/
noncomputable def logParam (z : Fin n → ℂ) (x : Fin n × Fin 3) : ℂ :=
  ![log (z x.1), -log (1 - z x.1), log (1 - z x.1) - log (z x.1) + Real.pi * I] x.2

/-- **The Rogers dilogarithm** `½ log z log(1 − z) + Li₂(z)`. -/
noncomputable def rogers (z : ℂ) : ℂ := 1 / 2 * log z * log (1 - z) + cLiTwoExt z

/-- The sum over the tetrahedra in the formula. -/
noncomputable def simplicialSum (c' c'' z : Fin n → ℂ) : ℂ :=
  ∑ i, (rogers (z i) - I * Real.pi / 2 * (c' i * log (1 - z i) - c'' i * log (z i)))

/-- The constant of the real part. -/
noncomputable def alphaZero (c' c'' : Fin n → ℂ) : ℝ :=
  Real.pi ^ 2 / 2 * ∑ i, (star (c' i) * c'' i).im

theorem alphaZero_of_real {c' c'' : Fin n → ℂ} (h' : ∀ i, (c' i).im = 0) (h'' : ∀ i, (c'' i).im = 0) :
    alphaZero c' c'' = 0 := by simp [alphaZero, h', h'']

theorem isLogShape_logParam {z : Fin n → ℂ}
    (hz : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (logParam z) φ = 2 * Real.pi * I) :
    IsLogShape G (logParam z) where
  tet i := by
    rw [Fin.sum_univ_three]
    show log (z i) + -log (1 - z i) + (log (1 - z i) - log (z i) + Real.pi * I) = _
    ring
  edge := hz

/-- The imaginary part of a solution is a tangent direction without periods, so it pairs to `0`. -/
theorem sum_im_eq (h : G.WellFormed) {ι : Type*} [Fintype ι] {l m : ι → (linkSides h).Curve}
    (hB : Sides.IsSymplecticBasis ℂ l m) {L : Fin n × Fin 3 → ℂ} (hL : IsLogShape G L)
    {c' c'' : Fin n → ℂ} (hc : IsSolution h l m c' c'') :
    ∑ i, ((c' i).im * (L (i, 1)).im + (c'' i).im * (L (i, 0)).im) =
      -Real.pi * ∑ i, ((c' i).im * (c'' i).re - (c'' i).im * (c' i).re) := by
  let x : Fin n × Fin 3 → ℂ := fun k => ((eta c' c'' k).im : ℂ)
  have hx : IsTangent G x := by
    refine ⟨fun i => ?_, fun φ hφ => ?_⟩
    · have : ∑ c, eta c' c'' (i, c) = 1 := by
        rw [Fin.sum_univ_three]
        show c' i + -c'' i + (1 - c' i + c'' i) = 1
        ring
      rw [← ofReal_sum, ← Complex.im_sum, this, one_im, ofReal_zero]
    · have := congrArg Complex.im (hc.edge φ hφ)
      simp only [edgeSum, cycleSum_eq_sum_range, Complex.im_sum] at this
      simp only [x, edgeSum, cycleSum_eq_sum_range, ← ofReal_sum]
      rw [this]
      simp
  have he : ∀ C : (linkSides h).Curve, C.eval (linkCochain (eta c' c'')) = 0 →
      C.eval (linkCochain x) = 0 := fun C hC => by
    have := congrArg Complex.im hC
    simp only [Sides.Curve.eval, Sides.period, Sides.arc, linkCochain, Complex.im_sum,
      Complex.smul_im, zero_im] at this
    simp only [Sides.Curve.eval, Sides.period, Sides.arc, linkCochain, x, zsmul_eq_mul]
    rw [← ofReal_zero, ← this]
    push_cast
    simp only [zsmul_eq_mul]
  have h48 : IsLeftRegular (48 : ℂ) := IsLeftCancelMulZero.mul_left_cancel_of_ne_zero (by norm_num)
  have key := congrArg Complex.im (hx.symplectic h48 h hB (hL.isTangent hc))
  simp only [he _ (hc.l _), he _ (hc.m _), zero_mul, sub_zero, sum_const_zero, omega] at key
  have h0 : ∀ i, x (i, 0) = ((c' i).im : ℂ) := fun _ => rfl
  have h1 : ∀ i, x (i, 1) = (((-c'' i).im : ℝ) : ℂ) := fun _ => rfl
  have h2 : ∀ i, eta c' c'' (i, 0) = c' i ∧ eta c' c'' (i, 1) = -c'' i := fun i => ⟨rfl, rfl⟩
  simp only [h0, h1, (h2 _).1, (h2 _).2] at key
  rw [show (2 : ℂ) = ((2 : ℝ) : ℂ) by norm_num, Complex.im_ofReal_mul, Complex.im_sum] at key
  rw [← sub_eq_zero, mul_sum, ← sum_sub_distrib]
  rw [zero_im] at key
  rw [← mul_zero (-1 / 2 : ℝ), ← key, ← mul_assoc, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  simp
  ring

/-- **The real part of Neumann's formula.** -/
theorem realPart (h : G.WellFormed) {ι : Type*} [Fintype ι] {l m : ι → (linkSides h).Curve}
    (hB : Sides.IsSymplecticBasis ℂ l m) {z : Fin n → ℂ}
    (hz : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (logParam z) φ = 2 * Real.pi * I)
    {c' c'' : Fin n → ℂ} (hc : IsSolution h l m c' c'') {lam : ι → ℂ}
    (hlam : ∀ j, IsFilling ((m j).eval (linkCochain (logParam z)))
      ((l j).eval (linkCochain (logParam z))) (lam j)) :
    ∑ i, ((cLiTwoExt (z i)).im + Real.log ‖z i‖ * arg (1 - z i)) +
        Real.pi / 2 * ∑ j, (lam j).re =
      alphaZero c' c'' + (-I * simplicialSum c' c'' z).re := by
  have hL := isLogShape_logParam hz
  have h1 := sum_length h hB hL hc hlam
  have h2 := sum_im_eq h hB hL hc
  have e0 : ∀ i, logParam z (i, 0) = log (z i) := fun _ => rfl
  have e1 : ∀ i, logParam z (i, 1) = -log (1 - z i) := fun _ => rfl
  simp only [e0, e1] at h1 h2
  have h3 : (-I * simplicialSum c' c'' z).re = ∑ i, (rogers (z i) -
      I * Real.pi / 2 * (c' i * log (1 - z i) - c'' i * log (z i))).im := by
    rw [simplicialSum, ← Complex.im_sum]
    simp
  have h4 : ∀ i, Real.log ‖z i‖ * arg (1 - z i) = (log (z i)).re * (log (1 - z i)).im := fun i => by
    rw [log_re, log_im]
  rw [h3, alphaZero]
  simp only [h4, rogers]
  have h5 : Real.pi / 2 * ∑ j, (lam j).re = 1 / 2 * (Real.pi * ∑ j, (lam j).re) := by ring
  rw [h5, h1, ← sub_eq_zero]
  have h6 := sub_eq_zero.2 h2
  rw [mul_sum, ← sum_sub_distrib] at h6
  rw [← mul_zero Real.pi, ← h6]
  simp only [mul_sum, ← sum_neg_distrib, ← sum_add_distrib, ← sum_sub_distrib]
  refine sum_congr rfl fun i _ => ?_
  generalize log (z i) = a
  generalize log (1 - z i) = b
  have hs : I * (Real.pi : ℂ) / 2 = ((Real.pi / 2 : ℝ) : ℂ) * I := by push_cast; ring
  rw [hs]
  simp
  ring

end QOU.HyperbolicVolume.Neumann
