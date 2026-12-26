import QOU.Core.NeumannGluingEquations
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoEqIntervalIntegral
import Mathlib.Data.Complex.BigOperators

/-!
# The real part of Neumann's formula

Let `z i` be the shape parameters of the tetrahedra of a hyperbolic Dehn surgery, `lam j` the complex
lengths of the added geodesics, and `c = (c', c'')` a complex solution of `(∗)`. Then

`Σ D(zᵢ) + (π/2) Σ Re lamⱼ = α₀ + Re (−i Σ (R(zᵢ) − (iπ/2)(c'ᵢ log(1 − zᵢ) − c''ᵢ log zᵢ)))`,

where `D` is the Bloch–Wigner dilogarithm, `R` the Rogers dilogarithm, and `α₀` depends on `c` only. If
`c` is real, `α₀ = 0`.

The source has `α₀ = −(i/4) π² cᵗ J c̄ = (π²/2) Σ Im (c' c̄'')`, which is also `0` for real `c`. For other `c`
it has the opposite sign to the constant here. The two agree if the sum in (3.4) is read with the
complex conjugate of `c`; the sum with `c` itself differs from it by a constant (`sum_sub_star`). Theorem 1
uses only that `α₀` is a constant that vanishes for real `c`.

The algebra is in `QOU.Core.NeumannGluingEquations`, over a commutative ring.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, §3, Lemma 3.1, equations (3.4)–(3.6).

Archimedean step: T3 realPart
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing Complex Finset
open QOU.MathlibExt (cLiTwoExt)

variable {n : ℕ} {G : Gluing n}

/-- **The log-parameters** (2.5): `log z`, `−log(1 − z)`, `log(1 − z) − log z + πi`. -/
noncomputable def logParam (z : Fin n → ℂ) : Fin n × Fin 3 → ℂ :=
  logTriple (Real.pi * I) (fun i => log (z i)) fun i => log (1 - z i)

/-- **The Rogers dilogarithm** `½ log z log(1 − z) + Li₂(z)`. -/
noncomputable def rogers (z : ℂ) : ℂ := 1 / 2 * log z * log (1 - z) + cLiTwoExt z

/-- The sum over the tetrahedra in the formula. -/
noncomputable def simplicialSum (c' c'' z : Fin n → ℂ) : ℂ :=
  ∑ i, (rogers (z i) - I * Real.pi / 2 * (c' i * log (1 - z i) - c'' i * log (z i)))

/-- The constant of the real part. -/
noncomputable def alphaZero (c' c'' : Fin n → ℂ) : ℝ :=
  Real.pi ^ 2 / 2 * ∑ i, (star (c' i) * c'' i).im

/-- **The filling of a cusp** whose curves `m`, `l` have holonomies `u`, `v`: the cusp is complete,
`u = v = 0`, or `p u + q v = 2πi` with coprime `p`, `q`, and `lam` is the complex length of the added
geodesic. The geodesic is the class `r m + s l` with `p s − q r = 1`, so its complex length is `r u + s v`;
another choice of `r`, `s` changes it by a multiple of `2πi`. The length `Re lam` is positive. -/
def IsFilling (u v lam : ℂ) : Prop :=
  IsCoreLength (Real.pi * I) u v lam ∧ (u = 0 ∧ v = 0 ∧ lam = 0 ∨ 0 < lam.re)

/-- **The real part of Neumann's formula.** -/
theorem realPart (h : G.WellFormed) {ι : Type*} [Fintype ι] {l m : ι → (linkSides h).Curve}
    (hB : Sides.IsSymplecticBasis ℂ l m) {z : Fin n → ℂ}
    (hz : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (logParam z) φ = 2 * (Real.pi * I))
    {c' c'' : Fin n → ℂ} (hc : IsSolution h l m c' c'') {lam : ι → ℂ}
    (hlam : ∀ j, IsFilling ((m j).eval (linkCochain (logParam z)))
      ((l j).eval (linkCochain (logParam z))) (lam j)) :
    ∑ i, ((cLiTwoExt (z i)).im + Real.log ‖z i‖ * arg (1 - z i)) +
        Real.pi / 2 * ∑ j, (lam j).re =
      alphaZero c' c'' + (-I * simplicialSum c' c'' z).re := by
  have h48 : IsLeftRegular (48 : ℂ) := IsLeftCancelMulZero.mul_left_cancel_of_ne_zero (by norm_num)
  have h1 := mul_left_cancel₀ two_ne_zero
    (sum_length h48 h hB (ϖ := Real.pi * I) (by simp) hz hc fun j => (hlam j).1)
  have h2 := (mul_eq_zero.1 (sum_sub_star h48 h hB hz hc)).resolve_left two_ne_zero
  replace h1 := congrArg Complex.im h1
  replace h2 := congrArg Complex.re h2
  have e1 : ((Real.pi : ℂ) * I * ∑ j, (lam j + star (lam j))).im = 2 * Real.pi * ∑ j, (lam j).re := by
    have : ∀ j, lam j + star (lam j) = ((2 * (lam j).re : ℝ) : ℂ) := fun j => Complex.add_conj _
    rw [sum_congr rfl fun j _ => this j, ← ofReal_sum, mul_right_comm, ← ofReal_mul, im_ofReal_mul,
      I_im, mul_one, ← mul_sum]
    ring
  rw [e1, Complex.im_sum] at h1
  rw [Complex.re_sum, zero_re] at h2
  have h3 : (-I * simplicialSum c' c'' z).re = ∑ i, (rogers (z i) -
      I * Real.pi / 2 * (c' i * log (1 - z i) - c'' i * log (z i))).im := by
    rw [simplicialSum, ← Complex.im_sum]
    simp
  have h4 : ∀ i, Real.log ‖z i‖ * arg (1 - z i) = (log (z i)).re * (log (1 - z i)).im := fun i => by
    rw [log_re, log_im]
  have h5 : Real.pi / 2 * ∑ j, (lam j).re = 1 / 4 * (2 * Real.pi * ∑ j, (lam j).re) := by ring
  rw [h3, alphaZero, h5, h1, ← sub_eq_zero, ← mul_zero (Real.pi / 2), ← h2]
  simp only [h4, rogers, mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
  refine sum_congr rfl fun i _ => ?_
  generalize log (z i) = a
  generalize log (1 - z i) = b
  have hs : I * (Real.pi : ℂ) / 2 = ((Real.pi / 2 : ℝ) : ℂ) * I := by push_cast; ring
  rw [hs]
  simp
  ring

end QOU.HyperbolicVolume.Neumann
