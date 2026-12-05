import QOU.Transcendental.MassTheory.NahmRegulator
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume

/-!
# The 4₁ class is a weight-two primitive: requirement (R1) for Vol(4₁) transcendence

In Brown's `f`-alphabet the motivic dilogarithm at `ζ₆ = e^{iπ/3}` reads
`Li₂ᵐ(ζ₆) = c·f₂ + r·(2πi)²`. The coaction's mixed term is
`Li₁ᵐ(ζ₆) ⊗ logᵐ(ζ₆) = (iπ/3) ⊗ (iπ/3)`, a divided power, because `1 − ζ₆ = ζ₆⁻¹`.
A Vol(4₁)-transcendence argument through the period conjecture needs two things:

* **(R1)** `c ≠ 0`: `Li₂ᵐ(ζ₆)` is a new weight-two primitive and not a divided
  power of logarithms. On the Bloch group side this is: `2[ζ₆]` has **zero symbol**
  (`PreArchimedeanBloch.fig8Class_mem_blochGroup`, pre-Archimedean) and
  **infinite order**. This file proves the infinite order.
* **(R2)** the period conjecture for this one mixed Tate motive: the periods of
  `(2πi)²` and of `f₂` are algebraically independent over `ℚ`. Open. It enters
  below only as a hypothesis.

The identification of the `f₂`-coefficient with the Bloch class (Suslin, Borel,
Beilinson: `B(F) ⊗ ℚ ≅ K₃^{ind}(F) ⊗ ℚ ≅ Ext¹_{MT}(ℚ(0), ℚ(2))`) is cited and not
formalised.

## Results (sorry-free)

* `fig8Class_nsmul_ne_zero`, `fig8Class_not_isOfFinAddOrder`: `n • 2[ζ₆] ≠ 0` in
  `P(ℂ)` for every `n ≥ 1`, because the Bloch–Wigner regulator is additive with
  value `2·Cl₂(π/3) > 0` on it (`NahmRegulator.regulator_fig8Class`).
* `transcendental_linear_shift`: in any `ℚ`-algebra, if `x, y` are algebraically
  independent then `c·y + r·x` is transcendental for rational `c ≠ 0`. This is the
  `f`-alphabet bookkeeping: with `x = (2πi)²`-period and `y = f₂`-period, (R1)
  supplies `c ≠ 0` and (R2) supplies the independence.
* `vol41_transcendental_of_R2`: the real-number statement, with (R2) and the
  linear relation as named hypotheses.

Honest scope: `vol41_transcendental_of_R2` takes three inputs, (R2), the expansion
`Vol = c·y + r·x`, and (implicitly, via that expansion) the cited Suslin–Borel
identification of `y` with the period of the extension motive of `2[ζ₆]`. In real terms
(R2) is essentially "π and Vol(4₁) are algebraically independent"; the lemma is
bookkeeping. What the file adds is that the hypothesis is placed on a named motive, and
(R1) shows that motive is a non-split extension, so the period conjecture predicts
transcendence degree 2 rather than 1.

Nothing here proves Vol(4₁) transcendental or irrational.

-- Ref: [brown2012] F. Brown, Mixed Tate motives over ℤ, Ann. of Math. 175 (2012).
-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group.
-/

namespace QOU.Archimedean.Fig8WeightTwoPrimitive

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmRegulator

/-- `ζ₆ = e^{iπ/3}`. -/
noncomputable def zeta6 : ℂ := exp ((Real.pi / 3 : ℝ) * I)

/-- **(R1), order half.** No positive multiple of the 4₁ class `2[ζ₆]` vanishes in `P(ℂ)`. -/
theorem fig8Class_nsmul_ne_zero {n : ℕ} (hn : n ≠ 0) : n • fig8Class zeta6 ≠ 0 := by
  intro h
  have h1 := congrArg regulator h
  rw [map_nsmul, zeta6, regulator_fig8Class, map_zero] at h1
  have hpos : 0 < ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := QOU.Knot.Cl_2_pi_div_three_pos
  have hn' : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  rw [nsmul_eq_mul] at h1
  nlinarith

/-- **(R1), order half, as a torsion statement.** `2[ζ₆]` has infinite order. -/
theorem fig8Class_not_isOfFinAddOrder : ¬ IsOfFinAddOrder (fig8Class zeta6) := by
  intro h
  exact fig8Class_nsmul_ne_zero (IsOfFinAddOrder.addOrderOf_pos h).ne' (addOrderOf_nsmul_eq_zero _)

/-- **The `f`-alphabet bookkeeping.** If `x, y` are algebraically independent over `ℚ`,
then `c·y + r·x` is transcendental over `ℚ` for every rational `c ≠ 0`.

Proof: a nonzero `p` with `p(c·y + r·x) = 0` gives `P = p(c·X₁ + r·X₀)` killed by the
injective evaluation at `(x, y)`; but `X₀ ↦ 0`, `X₁ ↦ X/c` sends `P` back to `p ≠ 0`. -/
theorem transcendental_linear_shift {K : Type*} [CommRing K] [Algebra ℚ K] {x y : K}
    (h : AlgebraicIndependent ℚ ![x, y]) {c r : ℚ} (hc : c ≠ 0) :
    Transcendental ℚ (algebraMap ℚ K c * y + algebraMap ℚ K r * x) := by
  rintro ⟨p, hp0, hp⟩
  set L : MvPolynomial (Fin 2) ℚ :=
    MvPolynomial.C c * MvPolynomial.X 1 + MvPolynomial.C r * MvPolynomial.X 0 with hL
  have hev : MvPolynomial.aeval ![x, y] L
      = algebraMap ℚ K c * y + algebraMap ℚ K r * x := by
    simp [hL]
  have hP : MvPolynomial.aeval ![x, y] (Polynomial.aeval L p) = 0 := by
    rw [← Polynomial.aeval_algHom_apply, hev, hp]
  have hP0 : Polynomial.aeval L p = 0 := by
    apply h
    rw [hP, map_zero]
  set φ : MvPolynomial (Fin 2) ℚ →ₐ[ℚ] Polynomial ℚ :=
    MvPolynomial.aeval ![0, Polynomial.C c⁻¹ * Polynomial.X] with hφ
  have hφL : φ L = Polynomial.X := by
    simp only [hφ, hL, map_add, map_mul, MvPolynomial.aeval_C, MvPolynomial.aeval_X,
      Matrix.cons_val_zero, Matrix.cons_val_one, mul_zero, add_zero,
      Polynomial.algebraMap_eq]
    rw [← mul_assoc, ← Polynomial.C_mul, mul_inv_cancel₀ hc, Polynomial.C_1, one_mul]
  have : φ (Polynomial.aeval L p) = p := by
    rw [← Polynomial.aeval_algHom_apply, hφL, Polynomial.aeval_X_left_apply]
  rw [hP0, map_zero] at this
  exact hp0 this.symm

/-- **The target, named.** `Vol(4₁) = 2·Cl₂(π/3)` is transcendental over `ℚ`. Open. -/
def FigureEightVolumeTranscendental : Prop :=
  Transcendental ℚ QOU.Knot.FigureEightVolume.VOL_4_1

/-- **Vol(4₁) transcendental, conditional on (R2).** If the `(2πi)²`-period `x` and the
`f₂`-period `y` are algebraically independent (the period conjecture for this motive) and
`Vol(4₁) = c·y + r·x` with `c ≠ 0` rational (the `f`-alphabet expansion; `c ≠ 0` is (R1)),
then `Vol(4₁)` is transcendental. -/
theorem vol41_transcendental_of_R2 {x y : ℝ} (hR2 : AlgebraicIndependent ℚ ![x, y])
    {c r : ℚ} (hc : c ≠ 0)
    (hrel : QOU.Knot.FigureEightVolume.VOL_4_1 = (c : ℝ) * y + (r : ℝ) * x) :
    FigureEightVolumeTranscendental := by
  unfold FigureEightVolumeTranscendental
  have h := transcendental_linear_shift (r := r) hR2 hc
  simp only [eq_ratCast] at h
  rwa [hrel]

end QOU.Archimedean.Fig8WeightTwoPrimitive
