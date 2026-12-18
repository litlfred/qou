import QOU.Transcendental.Nuclear.FiveTwoBranchPinned
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.FiveTwoEnvelopeWiring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The envelope, wired: `d/dφ V(x φ, y φ) = ∂V/∂x · x′` along the curve: the archimedean step

The algebraic part of this module lives in `QOU.Core.FiveTwoEnvelopeWiring` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `log_neg_ofReal` (kept with it, because their statements or proofs are analytic or use it: `deformedV`, `dVdx`, `dVdy`, `dV_collect`, `hasDerivAt_log_neg_of_slitPlane`, `hasDerivAt_log_neg_ofReal`, `hasDerivAt_deformedV_path`, `hasDerivAt_deformedV_envelope`, `hasDerivAt_re`, `hasDerivAt_re_deformedV_envelope`, `dVdy_eq_zero_iff_exp`, `curve_eq_zero_of_saddle`, …). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 log_neg_ofReal
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex QOU.MathlibExt

/-- The deformed potential. -/
noncomputable def deformedV (p : ℂ × ℂ) : ℂ :=
  cLiTwoExt p.2 + cLiTwoExt (p.1 * p.2) + cLiTwoExt (p.2 / p.1) + Complex.log (-p.2) ^ 2

/-- `∂V/∂x = [−log(1 − x·y) + log(1 − y/x)] / x`. -/
noncomputable def dVdx (x y : ℂ) : ℂ :=
  (-Complex.log (1 - x * y) + Complex.log (1 - y / x)) / x

/-- `∂V/∂y = [−log(1−y) − log(1 − x·y) − log(1 − y/x) + 2·log(−y)] / y`. -/
noncomputable def dVdy (x y : ℂ) : ℂ :=
  (-Complex.log (1 - y) - Complex.log (1 - x * y) - Complex.log (1 - y / x)
    + 2 * Complex.log (-y)) / y

/-- **The collection step, with the logarithms held opaque.**

`L₁, L₂, L₃, M` stand for `log(1−y)`, `log(1 − x·y)`, `log(1 − y/x)`, `log(−y)`.
Keeping them as variables is not stylistic: `field_simp` rewrites `1 − y/x` to
`(x−y)/x`, and inside a logarithm that changes the branch. -/
theorem dV_collect {x y x' y' L₁ L₂ L₃ M : ℂ} (hx : x ≠ 0) (hy : y ≠ 0) :
    -(L₁ / y) * y' + -(L₂ / (x * y)) * (x' * y + x * y')
        + -(L₃ / (y / x)) * ((y' * x - y * x') / x ^ 2) + 2 * M * (y' / y)
      = ((-L₂ + L₃) / x) * x' + ((-L₁ - L₂ - L₃ + 2 * M) / y) * y' := by
  field_simp
  ring

/-- `log(−r) = log r + iπ` for real `r > 0`. -/
theorem log_neg_ofReal {r : ℝ} (hr : 0 < r) :
    Complex.log (-(r : ℂ)) = ((Real.log r : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I := by
  have hneg : -(r : ℂ) = ((-r : ℝ) : ℂ) := by push_cast; ring
  rw [hneg, Complex.log, Complex.arg_ofReal_of_neg (by linarith : -r < 0)]
  simp [abs_of_pos hr]

/-- Route 1: `−y` off the cut. The generic case. -/
theorem hasDerivAt_log_neg_of_slitPlane {Y : ℝ → ℂ} {Y' : ℂ} {s : ℝ}
    (hY : HasDerivAt Y Y' s) (hy0 : Y s ≠ 0) (hslit : -Y s ∈ Complex.slitPlane) :
    HasDerivAt (fun u => Complex.log (-Y u)) (Y' / Y s) s := by
  have := (Complex.hasDerivAt_log hslit).comp s hY.neg
  have heq : (-Y s)⁻¹ * -Y' = Y' / Y s := by field_simp
  rwa [heq] at this

/-- **Route 2: `Y` real and positive — where route 1 is impossible.**

At `y = t > 0` the point `−t` is a *negative real*, so it lies on `log`'s cut and
`hslit` can never hold. Route 30 G2 already showed the consequence for
`∂V/∂y`; Route 31 G4 showed the sharper one — a statement carrying `hslit` is
**vacuous** at the positive real root, which on this arc is one of the three
roots at every single `φ`.

The derivative still exists along a *real* path, because `log(−t) = log t + iπ`
is smooth in `t`, and it has the same value `Y′/Y`, so the path theorem below
does not care which route supplied it. -/
theorem hasDerivAt_log_neg_ofReal {t : ℝ → ℝ} {t' : ℝ} {s : ℝ}
    (ht : HasDerivAt t t' s) (hpos : 0 < t s) :
    HasDerivAt (fun u => Complex.log (-((t u : ℝ) : ℂ))) (((t' : ℝ) : ℂ) / ((t s : ℝ) : ℂ)) s := by
  have hev : ∀ᶠ u in nhds s, 0 < t u :=
    ht.continuousAt.eventually (eventually_gt_nhds hpos)
  have hrw : (fun u => ((Real.log (t u) : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I)
      =ᶠ[nhds s] fun u => Complex.log (-((t u : ℝ) : ℂ)) :=
    hev.mono fun u hu => (log_neg_ofReal hu).symm
  have hlog : HasDerivAt (fun u => Real.log (t u)) (t' / t s) s := ht.log hpos.ne'
  have hc : HasDerivAt (fun u => ((Real.log (t u) : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I)
      (((t' / t s : ℝ) : ℂ)) s := by
    simpa using (Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt s hlog).add_const
      ((Real.pi : ℂ) * Complex.I)
  have hval : ((t' / t s : ℝ) : ℂ) = ((t' : ℝ) : ℂ) / ((t s : ℝ) : ℂ) := by push_cast; ring
  rw [hval] at hc
  exact hc.congr_of_eventuallyEq hrw.symm

/-- **The total derivative along any differentiable path.**

Four applications of the one-variable chain rule, collected by `dV_collect`. -/
theorem hasDerivAt_deformedV_path {X Y : ℝ → ℂ} {X' Y' : ℂ} {s : ℝ}
    (hX : HasDerivAt X X' s) (hY : HasDerivAt Y Y' s)
    (hx0 : X s ≠ 0) (hy0 : Y s ≠ 0)
    (hc₁ : Y s ∈ notCut) (hc₂ : X s * Y s ∈ notCut) (hc₃ : Y s / X s ∈ notCut)
    (hn₂ : X s * Y s ≠ 0) (hn₃ : Y s / X s ≠ 0)
    (hlogd : HasDerivAt (fun u => Complex.log (-Y u)) (Y' / Y s) s) :
    HasDerivAt (fun u => deformedV (X u, Y u))
      (dVdx (X s) (Y s) * X' + dVdy (X s) (Y s) * Y') s := by
  -- the four inner paths
  have hprod : HasDerivAt (fun u => X u * Y u) (X' * Y s + X s * Y') s := hX.mul hY
  have hquot : HasDerivAt (fun u => Y u / X u) ((Y' * X s - Y s * X') / X s ^ 2) s :=
    hY.div hX hx0
  -- the four outer derivatives
  have h1 : HasDerivAt (fun u => cLiTwoExt (Y u))
      (-(Complex.log (1 - Y s) / Y s) * Y') s :=
    (hasDerivAt_cLiTwoExt' hc₁ hy0).comp s hY
  have h2raw := (hasDerivAt_cLiTwoExt' hc₂ hn₂).comp s hprod
  have h2 : HasDerivAt (fun u => cLiTwoExt (X u * Y u))
      (-(Complex.log (1 - X s * Y s) / (X s * Y s)) * (X' * Y s + X s * Y')) s := h2raw
  have h3raw := (hasDerivAt_cLiTwoExt' hc₃ hn₃).comp s hquot
  have h3 : HasDerivAt (fun u => cLiTwoExt (Y u / X u))
      (-(Complex.log (1 - Y s / X s) / (Y s / X s)) * ((Y' * X s - Y s * X') / X s ^ 2)) s := h3raw
  have hlog := hlogd
  have h4 : HasDerivAt (fun u => Complex.log (-Y u) ^ 2)
      (2 * Complex.log (-Y s) * (Y' / Y s)) s := by
    exact (hlog.pow 2).congr_deriv (by norm_num <;> ring)
  -- add and collect
  have hsum := ((h1.add h2).add h3).add h4
  unfold deformedV dVdx dVdy
  convert hsum using 1
  exact (dV_collect (L₁ := Complex.log (1 - Y s)) (L₂ := Complex.log (1 - X s * Y s))
    (L₃ := Complex.log (1 - Y s / X s)) (M := Complex.log (-Y s)) hx0 hy0).symm

/-- **The envelope collapse.** With `∂V/∂y = 0`, the `Y′` term dies and the total
derivative is the `x`-part alone — whatever `Y′` happens to be. This is why the
argument needs only that the roots are *differentiable*. -/
theorem hasDerivAt_deformedV_envelope {X Y : ℝ → ℂ} {X' Y' : ℂ} {s : ℝ}
    (hX : HasDerivAt X X' s) (hY : HasDerivAt Y Y' s)
    (hx0 : X s ≠ 0) (hy0 : Y s ≠ 0)
    (hc₁ : Y s ∈ notCut) (hc₂ : X s * Y s ∈ notCut) (hc₃ : Y s / X s ∈ notCut)
    (hn₂ : X s * Y s ≠ 0) (hn₃ : Y s / X s ≠ 0)
    (hlogd : HasDerivAt (fun u => Complex.log (-Y u)) (Y' / Y s) s)
    (hsaddle : dVdy (X s) (Y s) = 0) :
    HasDerivAt (fun u => deformedV (X u, Y u)) (dVdx (X s) (Y s) * X') s := by
  have h := hasDerivAt_deformedV_path hX hY hx0 hy0 hc₁ hc₂ hc₃ hn₂ hn₃ hlogd
  rwa [hsaddle, zero_mul, add_zero] at h

/-- Taking real parts of a `ℝ → ℂ` derivative. -/
theorem hasDerivAt_re {f : ℝ → ℂ} {f' : ℂ} {s : ℝ} (h : HasDerivAt f f' s) :
    HasDerivAt (fun u => (f u).re) f'.re s :=
  Complex.reCLM.hasFDerivAt.comp_hasDerivAt s h

/-- **The envelope collapse for `Re V` — the one the transport uses.**

The hypothesis is not `∂V/∂y = 0` but the weaker `Re(∂V/∂y · y′) = 0`, which is
what actually holds at all three roots: at the two non-real ones `∂V/∂y` is `0`
outright, and at the positive real root `t` it is `2πi/t`, so `∂V/∂y · t′` is
purely imaginary because `t` and `t′` are real. See the module docstring — the
stronger hypothesis is false at that root, as proved algebraically by
`exists_int_dVdy_mul` (`dVdy (e^{iφ}) t * t = 2πi ≠ 0` on `t ∈ (0, 1)`). -/
theorem hasDerivAt_re_deformedV_envelope {X Y : ℝ → ℂ} {X' Y' : ℂ} {s : ℝ}
    (hX : HasDerivAt X X' s) (hY : HasDerivAt Y Y' s)
    (hx0 : X s ≠ 0) (hy0 : Y s ≠ 0)
    (hc₁ : Y s ∈ notCut) (hc₂ : X s * Y s ∈ notCut) (hc₃ : Y s / X s ∈ notCut)
    (hn₂ : X s * Y s ≠ 0) (hn₃ : Y s / X s ≠ 0)
    (hlogd : HasDerivAt (fun u => Complex.log (-Y u)) (Y' / Y s) s)
    (himag : (dVdy (X s) (Y s) * Y').re = 0) :
    HasDerivAt (fun u => (deformedV (X u, Y u)).re) ((dVdx (X s) (Y s) * X').re) s := by
  have h := hasDerivAt_re (hasDerivAt_deformedV_path hX hY hx0 hy0 hc₁ hc₂ hc₃ hn₂ hn₃ hlogd)
  rwa [Complex.add_re, himag, add_zero] at h

/-- **`∂V/∂y = 0` reduces to the deformed saddle equation.**

`dVdy = 0` says `log[(1−y)(1−x·y)(1−y/x)] = 2 log(−y)`; exponentiating and
clearing `x` gives `x·y² = (1−y)(1−x·y)(x−y)`, which
`deformed_saddle_iff_curve` identifies with the curve. Stated at the level of
the exponentiated identity, which is where the branch choice stops mattering. -/
theorem dVdy_eq_zero_iff_exp {x y : ℂ} (hy : y ≠ 0) :
    dVdy x y = 0 ↔
      Complex.log (1 - y) + Complex.log (1 - x * y) + Complex.log (1 - y / x)
        = 2 * Complex.log (-y) := by
  unfold dVdy
  rw [div_eq_zero_iff]
  constructor
  · rintro (h | h)
    · linear_combination -h
    · exact absurd h hy
  · intro h
    left
    linear_combination -h

/-- The exponentiated saddle condition **is** the curve. -/
theorem curve_eq_zero_of_saddle {x y : ℂ} (hx : x ≠ 0)
    (h : (1 - y) * (1 - x * y) * (1 - y / x) = y ^ 2) :
    curve x y = 0 := by
  rw [← deformed_saddle_iff_curve]
  field_simp at h
  linear_combination -h

theorem exists_int_dVdy_mul {x y : ℂ} (hx : x ≠ 0) (hy : y ≠ 0)
    (h1 : (1 : ℂ) - y ≠ 0) (h2 : (1 : ℂ) - x * y ≠ 0) (h3 : (1 : ℂ) - y / x ≠ 0)
    (hc : curve x y = 0) :
    ∃ k : ℤ, dVdy x y * y = -(k * (2 * Real.pi * Complex.I)) := by
  have hneg : (-y) ≠ 0 := neg_ne_zero.mpr hy
  set S : ℂ := Complex.log (1 - y) + Complex.log (1 - x * y) + Complex.log (1 - y / x)
    - 2 * Complex.log (-y) with hS
  -- the exponentiated saddle, from the curve
  have hsad : (1 - y) * (1 - x * y) * (1 - y / x) = y ^ 2 := by
    have := (deformed_saddle_iff_curve x y).mpr hc
    field_simp
    linear_combination -this
  -- so `exp S = 1`
  have hexp : Complex.exp S = 1 := by
    rw [hS]
    rw [Complex.exp_sub, Complex.exp_add, Complex.exp_add,
      Complex.exp_log h1, Complex.exp_log h2, Complex.exp_log h3]
    rw [show (2 : ℂ) * Complex.log (-y) = Complex.log (-y) + Complex.log (-y) by ring,
      Complex.exp_add, Complex.exp_log hneg]
    rw [hsad]
    field_simp
  obtain ⟨k, hk⟩ := Complex.exp_eq_one_iff.mp hexp
  refine ⟨k, ?_⟩
  have hdv : dVdy x y * y = -S := by
    unfold dVdy
    rw [hS]
    field_simp
    ring
  rw [hdv, hk]

/-- **Hence the envelope condition holds at any curve point with a REAL root and
a real derivative** — which is exactly the positive real root's situation.

`dVdy · y = 2πi·k` makes `dVdy` purely imaginary when `y` is real, and a real
`Y'` then leaves nothing in the real part. This is Route 30's leak, discharged
rather than assumed. -/
theorem re_dVdy_mul_eq_zero_of_real {x : ℂ} {t t' : ℝ} (hx : x ≠ 0) (ht : t ≠ 0)
    (h1 : (1 : ℂ) - (t : ℂ) ≠ 0) (h2 : (1 : ℂ) - x * (t : ℂ) ≠ 0)
    (h3 : (1 : ℂ) - (t : ℂ) / x ≠ 0) (hc : curve x (t : ℂ) = 0) :
    (dVdy x (t : ℂ) * (t' : ℂ)).re = 0 := by
  have htc : ((t : ℝ) : ℂ) ≠ 0 := by simpa using ht
  obtain ⟨k, hk⟩ := exists_int_dVdy_mul hx htc h1 h2 h3 hc
  -- `dVdy = −k·2πi / t`, purely imaginary since `t` is real
  have hre : (dVdy x (t : ℂ)).re = 0 := by
    have hval : dVdy x (t : ℂ) = -(k * (2 * Real.pi * Complex.I)) / ((t : ℝ) : ℂ) := by
      field_simp at hk ⊢
      linear_combination hk
    rw [hval]
    simp [Complex.div_re, Complex.ofReal_re, Complex.ofReal_im]
  exact re_mul_eq_zero_of_im_axis hre

end QOU.QBeta.FiveTwoDeformedSaddle
