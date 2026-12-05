import BraidKnotOctonion.ColourCubicMorseBranch
import MathlibExt.PowerSeriesHensel

/-!
# The square-root local model at a colour-cubic branch point

`ColourCubicMorseBranch` proves that wherever two sheets of the colour cubic
`P(X, z) = X³ + (z+1)X² + (z²+z+1)X + (z³+z²+z+1)` meet (`P = ∂_X P = 0` at `(x₀, z₀)`),
the meeting is Morse: `∂²_X P = 2a ≠ 0` and `∂_z P = b ≠ 0`, where `a = 3x₀ + z₀ + 1` and
`b = ∂_z P(x₀, z₀)`. This file proves the square-root local model there, algebraically.

Put `z = z₀ − a b s²`. Over the power-series ring `R⟦s⟧`:

* `sheetPlus_root` — **Puiseux branch.** There is `w ∈ R⟦s⟧` with `w(0) = 1` such that
  `x₊(s) = x₀ + b s w(s)` solves `P(x₊, z) = 0`. It is built by Hensel's lemma
  (`MathlibExt.PowerSeriesHensel`, Newton's method), from `P(x₀ + b s w, z₀ − a b s²) =
  b² s² f(w)` with `f ≡ a (w² − 1) mod s`.
* `sheetMinus_root` — the deck involution `σ : s ↦ −s` of the double cover `s ↦ s²` fixes `z`,
  so `x₋ = σ x₊` is a second root. Both pass through `x₀`.
* `coeff_one_sheet_sub` — `x₊ − x₋ = 2 b s + O(s²)`: the two sheets are distinct.
* `cubic_factor`, `thirdSheet_root` — with `x₃ = −(z + 1) − x₊ − x₋`, `P(Y, z) = (Y − x₊)(Y − x₋)(Y − x₃)`
  for every `Y`; `x₃(0) = x₀ − a ≠ x₀`.
* `σ_sheetPlus`, `σ_sheetMinus`, `σ_thirdSheet` — **σ swaps `x₊ ↔ x₋` and fixes `x₃`**: on the
  three sheets over the punctured disc, the deck transformation acts as the transposition of the
  two sheets that meet at `(x₀, z₀)`.
* `transposition` — the package: factorisation, distinct sheets, and the action of `σ`. Over a
  field of characteristic zero its unit hypotheses are `morse_branch_point`, so it holds at all
  six branch points.

**What is not formalised.** Identifying `σ` with the monodromy of the analytic continuation of
the roots once around `z₀` is the one archimedean step: the series converge (they are algebraic),
and continuing `s = √((z₀ − z)/(ab))` once around `z₀` sends `s ↦ −s`. That step is classical
(Puiseux) and stays cited. Everything algebraic is proved here, over a commutative ring, with
`2a` and `2b` units as the only hypotheses beyond `P = ∂_X P = 0`.

-- Ref: [arnold1985] V. I. Arnold, S. M. Gusein-Zade, A. N. Varchenko, Singularities of
--      Differentiable Maps, Vol. II (Birkhäuser 1988), Ch. 1 (Picard–Lefschetz formula).
-- Ref: [eisenbud1995] D. Eisenbud, Commutative Algebra, GTM 150, Thm. 7.3 (Hensel's lemma).
-/

namespace QOU.Brings.ColourCubicMorse.SquareRoot

open PowerSeries PowerSeries.Hensel

variable {R : Type*} [CommRing R]

/-- `P` commutes with ring maps. -/
theorem P_map {S T : Type*} [CommRing S] [CommRing T] (φ : S →+* T) (x z : S) :
    φ (P x z) = P (φ x) (φ z) := by
  simp only [P, map_add, map_mul, map_pow, map_one]

section

variable (x0 z0 : R)

/-- Half the Hessian, `∂²_X P / 2 = 3x₀ + z₀ + 1`. -/
def a : R := 3 * x0 + z0 + 1
/-- `∂_z P(x₀, z₀)`. -/
def b : R := Pz x0 z0
/-- Coefficient of `u t` in `P(x₀ + u, z₀ + t)`. -/
def c : R := 2 * x0 + 2 * z0 + 1
/-- Coefficient of `t²` in `P(x₀ + u, z₀ + t)`. -/
def d : R := x0 + 3 * z0 + 1

local notation "Y" => (Polynomial.X : Polynomial R⟦X⟧)
local notation "K" => fun r : R => (Polynomial.C (PowerSeries.C r) : Polynomial R⟦X⟧)
local notation "S" => (Polynomial.C (PowerSeries.X : R⟦X⟧))

/-- The rescaled equation: `P(x₀ + b s w, z₀ − a b s²) = b² s² f(w)` at a critical point. -/
noncomputable def f : Polynomial R⟦X⟧ :=
  K (a x0 z0) * (Y ^ 2 - 1) +
    S * (K (b x0 z0) * Y ^ 3 - K (c x0 z0 * a x0 z0) * Y) +
    S ^ 2 * (K (d x0 z0 * a x0 z0 ^ 2) - K (a x0 z0 * b x0 z0) * Y ^ 2) +
    S ^ 3 * K (a x0 z0 ^ 2 * b x0 z0) * Y - S ^ 4 * K (a x0 z0 ^ 3 * b x0 z0)

theorem f_map : (f x0 z0).map constantCoeff =
    Polynomial.C (a x0 z0) * (Polynomial.X ^ 2 - 1) := by
  simp [f]

/-- The Hensel solution `w`, `w(0) = 1`. -/
noncomputable def w : R⟦X⟧ := root (f x0 z0) 1

/-- The base variable `z = z₀ − a b s²`. -/
noncomputable def zser : R⟦X⟧ := C z0 - C (a x0 z0 * b x0 z0) * X ^ 2

/-- The first sheet `x₊ = x₀ + b s w(s)`. -/
noncomputable def sheetPlus : R⟦X⟧ := C x0 + C (b x0 z0) * X * w x0 z0

/-- The deck involution `s ↦ −s` of the double cover `s ↦ s²`. -/
noncomputable def σ : R⟦X⟧ →+* R⟦X⟧ := rescale (-1 : R)

theorem σ_apply (φ : R⟦X⟧) : σ φ = rescale (-1 : R) φ := rfl

theorem σ_σ (φ : R⟦X⟧) : σ (σ φ) = φ := by
  rw [σ_apply, σ_apply, rescale_rescale]; norm_num

theorem σ_C (r : R) : σ (C r) = C r := by
  ext n; rw [σ_apply, coeff_rescale, coeff_C]; split_ifs with h <;> simp [h]

theorem σ_X : σ (X : R⟦X⟧) = -X := by
  rw [σ_apply, rescale_X]; simp

/-- The second sheet `x₋ = σ x₊`. -/
noncomputable def sheetMinus : R⟦X⟧ := σ (sheetPlus x0 z0)

/-- The third sheet, by the sum of the roots. -/
noncomputable def thirdSheet : R⟦X⟧ := -(zser x0 z0 + 1) - sheetPlus x0 z0 - sheetMinus x0 z0

theorem σ_zser : σ (zser x0 z0) = zser x0 z0 := by
  simp only [zser, map_sub, map_mul, map_pow, σ_C, σ_X]; ring

theorem σ_sheetPlus : σ (sheetPlus x0 z0) = sheetMinus x0 z0 := rfl

theorem σ_sheetMinus : σ (sheetMinus x0 z0) = sheetPlus x0 z0 := σ_σ _

theorem σ_thirdSheet : σ (thirdSheet x0 z0) = thirdSheet x0 z0 := by
  simp only [thirdSheet, map_sub, map_neg, map_add, map_one, σ_zser, σ_sheetPlus, σ_sheetMinus]
  ring

variable {x0 z0} (h0 : P x0 z0 = 0) (h1 : PX x0 z0 = 0) (ha : IsUnit (2 * a x0 z0))

include ha in
theorem w_spec : constantCoeff (w x0 z0) = 1 ∧ (f x0 z0).eval (w x0 z0) = 0 := by
  refine root_spec _ _ ?_ ?_
  · simp [f_map]
  · rw [f_map]
    have : (Polynomial.derivative (Polynomial.C (a x0 z0) * (Polynomial.X ^ 2 - 1))).eval 1 =
        2 * a x0 z0 := by
      rw [Polynomial.derivative_C_mul, Polynomial.eval_mul, Polynomial.eval_C,
        Polynomial.derivative_sub, Polynomial.derivative_X_pow, Polynomial.derivative_one]
      simp; ring
    rw [this]; exact ha

include h0 h1 ha in
/-- **The first sheet solves the cubic.** -/
theorem sheetPlus_root : P (sheetPlus x0 z0) (zser x0 z0) = 0 := by
  have hw := (w_spec ha).2
  simp only [f, Polynomial.eval_add, Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_C,
    Polynomial.eval_X, Polynomial.eval_pow, Polynomial.eval_one] at hw
  have h0' : C (P x0 z0) = (0 : R⟦X⟧) := by rw [h0, map_zero]
  have h1' : C (PX x0 z0) = (0 : R⟦X⟧) := by rw [h1, map_zero]
  simp only [P, PX, map_add, map_mul, map_pow, map_one, map_ofNat] at h0' h1'
  simp only [P, sheetPlus, zser, a, b, c, d, Pz, map_add, map_mul, map_pow, map_one,
    map_ofNat] at hw ⊢
  set B := C x0 ^ 2 + (2 * C z0 + 1) * C x0 + (3 * C z0 ^ 2 + 2 * C z0 + 1)
  linear_combination h0' + B * X * w x0 z0 * h1' + B ^ 2 * X ^ 2 * hw

include h0 h1 ha in
/-- **The second sheet solves the cubic**: `σ` fixes `z`. -/
theorem sheetMinus_root : P (sheetMinus x0 z0) (zser x0 z0) = 0 := by
  rw [sheetMinus, ← σ_zser, ← P_map, sheetPlus_root h0 h1 ha, map_zero]

theorem constantCoeff_sheetPlus : constantCoeff (sheetPlus x0 z0) = x0 := by
  simp [sheetPlus]

theorem constantCoeff_sheetMinus : constantCoeff (sheetMinus x0 z0) = x0 := by
  rw [sheetMinus, σ_apply, ← coeff_zero_eq_constantCoeff_apply, coeff_rescale, pow_zero, one_mul,
    coeff_zero_eq_constantCoeff_apply, constantCoeff_sheetPlus]

include ha in
/-- **The two sheets separate linearly**: `x₊ − x₋ = 2 b s + O(s²)`. -/
theorem coeff_one_sheet_sub :
    coeff 1 (sheetPlus x0 z0 - sheetMinus x0 z0) = 2 * b x0 z0 := by
  have hw : coeff 0 (w x0 z0) = 1 := by
    rw [coeff_zero_eq_constantCoeff_apply]; exact (w_spec ha).1
  have hp : coeff 1 (sheetPlus x0 z0) = b x0 z0 := by
    rw [sheetPlus, map_add, coeff_C, mul_assoc, coeff_C_mul, coeff_succ_X_mul, hw]; simp
  rw [map_sub, sheetMinus, σ_apply, coeff_rescale, hp]; ring

theorem constantCoeff_thirdSheet : constantCoeff (thirdSheet x0 z0) = x0 - a x0 z0 := by
  simp only [thirdSheet, zser, map_sub, map_neg, map_add, map_one, map_mul, map_pow,
    constantCoeff_C, constantCoeff_X, constantCoeff_sheetMinus, constantCoeff_sheetPlus, a]
  ring

variable (hb : IsUnit (2 * b x0 z0))

include ha hb in
/-- `x₊ − x₋ = s · D` with `D` a unit. -/
theorem sheet_sub_eq : ∃ D : R⟦X⟧, IsUnit D ∧ sheetPlus x0 z0 - sheetMinus x0 z0 = X * D := by
  have h0c : constantCoeff (sheetPlus x0 z0 - sheetMinus x0 z0) = 0 := by
    rw [map_sub, constantCoeff_sheetPlus, constantCoeff_sheetMinus, sub_self]
  obtain ⟨D, hD⟩ := X_dvd_iff.mpr h0c
  refine ⟨D, ?_, hD⟩
  rw [isUnit_iff_constantCoeff, ← coeff_zero_eq_constantCoeff_apply, ← coeff_succ_X_mul, ← hD,
    coeff_one_sheet_sub ha]
  exact hb

include h0 h1 ha hb in
/-- **The cubic factors over `R⟦s⟧`** as `(Y − x₊)(Y − x₋)(Y − x₃)`. -/
theorem cubic_factor (Yv : R⟦X⟧) :
    P Yv (zser x0 z0) =
      (Yv - sheetPlus x0 z0) * (Yv - sheetMinus x0 z0) * (Yv - thirdSheet x0 z0) := by
  set xp := sheetPlus x0 z0
  set xm := sheetMinus x0 z0
  set Z := zser x0 z0
  have hp : P xp Z = 0 := sheetPlus_root h0 h1 ha
  have hm : P xm Z = 0 := sheetMinus_root h0 h1 ha
  have h3 : thirdSheet x0 z0 = -(Z + 1) - xp - xm := rfl
  -- `P − (Y − x₊)(Y − x₋)(Y − x₃) = α Y + β`
  set α := Z ^ 2 + Z + 1 - (xp * xm + (xp + xm) * (-(Z + 1) - xp - xm))
  set β := Z ^ 3 + Z ^ 2 + Z + 1 + xp * xm * (-(Z + 1) - xp - xm)
  have hlin : ∀ y, P y Z - (y - xp) * (y - xm) * (y - (-(Z + 1) - xp - xm)) = α * y + β := by
    intro y; simp only [P, α, β]; ring
  have hαp : α * xp + β = 0 := by rw [← hlin, hp]; ring
  have hαm : α * xm + β = 0 := by rw [← hlin, hm]; ring
  obtain ⟨D, hD, hsub⟩ := sheet_sub_eq ha hb
  have hα : α = 0 := by
    have : X * (D * α) = X * 0 := by
      rw [← mul_assoc, ← hsub]; linear_combination hαp - hαm
    have := X_mul_cancel this
    exact (hD.mul_right_eq_zero).mp this
  have hβ : β = 0 := by rw [hα, zero_mul, zero_add] at hαp; exact hαp
  have := hlin Yv
  rw [hα, hβ, zero_mul, zero_add, sub_eq_zero] at this
  rw [this, h3]

include h0 h1 ha hb in
/-- **The third sheet solves the cubic.** -/
theorem thirdSheet_root : P (thirdSheet x0 z0) (zser x0 z0) = 0 := by
  rw [cubic_factor h0 h1 ha hb]; ring

end

/-- **Transposition at a Morse branch point.** Over a nontrivial commutative ring, at a critical point
`P = ∂_X P = 0` where `∂²_X P` and `2 ∂_z P` are units, the cubic over `R⟦s⟧` (with
`z = z₀ − a b s²`) has the three roots `x₊, x₋, x₃`; `x₊, x₋` pass through `x₀` and are distinct,
`x₃` does not; the deck involution `s ↦ −s` fixes `z`, swaps `x₊ ↔ x₋` and fixes `x₃`.

Over a field of characteristic zero the unit hypotheses are `morse_branch_point` (`∂²_X P ≠ 0`,
`∂_z P ≠ 0`, `2 ≠ 0`), so this holds at all six branch points. -/
theorem transposition [Nontrivial R] (x0 z0 : R) (h0 : P x0 z0 = 0) (h1 : PX x0 z0 = 0)
    (hxx : IsUnit (PXX x0 z0)) (hz : IsUnit (2 * Pz x0 z0)) :
    (∀ Yv : R⟦X⟧, P Yv (zser x0 z0) =
      (Yv - sheetPlus x0 z0) * (Yv - sheetMinus x0 z0) * (Yv - thirdSheet x0 z0)) ∧
    constantCoeff (sheetPlus x0 z0) = x0 ∧ constantCoeff (sheetMinus x0 z0) = x0 ∧
    sheetPlus x0 z0 ≠ sheetMinus x0 z0 ∧ constantCoeff (thirdSheet x0 z0) ≠ x0 ∧
    σ (zser x0 z0) = zser x0 z0 ∧ σ (sheetPlus x0 z0) = sheetMinus x0 z0 ∧
    σ (sheetMinus x0 z0) = sheetPlus x0 z0 ∧ σ (thirdSheet x0 z0) = thirdSheet x0 z0 := by
  have ha : IsUnit (2 * a x0 z0) := by
    convert hxx using 1; simp only [PXX, a]; ring
  have hb : IsUnit (2 * b x0 z0) := hz
  refine ⟨cubic_factor h0 h1 ha hb, constantCoeff_sheetPlus, constantCoeff_sheetMinus, ?_, ?_,
    σ_zser x0 z0, rfl, σ_sheetMinus x0 z0, σ_thirdSheet x0 z0⟩
  · intro h
    have := coeff_one_sheet_sub ha
    rw [h, sub_self, map_zero] at this
    exact hb.ne_zero this.symm
  · rw [constantCoeff_thirdSheet]; intro h
    have h' : a x0 z0 = 0 := by linear_combination -h
    exact ha.ne_zero (by rw [h', mul_zero])

end QOU.Brings.ColourCubicMorse.SquareRoot
