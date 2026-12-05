import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import Mathlib.NumberTheory.ZetaValues
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Topology.Algebra.Order.Floor
import QOU.Transcendental.Zeta.CarlsonTheorem

/-!
# The Carlson reduction: `ζ` on the left half-plane from its rational values

Carlson's theorem says a function holomorphic on `Re z > 0`, continuous on `Re z ≥ 0`, of
exponential type `< π` there, and zero at every natural number, is zero (Carlson 1914; Boas,
*Entire functions*, §9.2). It is not in Mathlib; it is proved in
`QOU.Transcendental.Zeta.CarlsonTheorem` from Mathlib's Phragmén–Lindelöf principle, and
recorded here as `carlsonTheorem : CarlsonTheorem`.

* `eq_of_eq_on_nat`: two such functions with the same values at `ℕ` agree on `Re z ≥ 0`.
* `zetaCarlson s = ζ(−s)/Γ(1+s)` is holomorphic on `Re s > −1` (`differentiableAt_zetaCarlson`),
  and its values at `n ∈ ℕ` are the rational numbers `(−1)ⁿ B_{n+1}/((n+1)·n!)`
  (`zetaCarlson_nat`), with no analysis.
* `zeta_neg_eq_of_interpolation`: given the growth bound `ZetaCarlsonType`
  (`ζ(−s)/Γ(1+s)` has type `< π` on `Re s ≥ 0`; proved in `ZetaGrowth.lean`), `ζ` on
  `Re s ≤ 0` is `Γ(1+s)` times the unique type-`< π` interpolation of those rational values.
* `not_exp_type_zeta_neg`: the normalisation by `Γ(1+s)` is needed. `ζ(−n)` grows like a
  factorial, `‖ζ(−(2j+1))‖ ≥ (2j+1)!/(π (2π)^{2j+1})` (`norm_zeta_neg_odd_ge`), so no bound
  `‖ζ(−n)‖ ≤ C e^{τ n}` holds and Carlson cannot be applied to `ζ(−s)` itself.

`ZetaCarlsonType` is stated here as a named hypothesis and **proved** in
`QOU.Transcendental.Zeta.ZetaGrowth` (`zetaCarlsonType`, with type `π/2 + 1`), from the functional
equation `ζ(−s)/Γ(1+s) = 2 (2π)^{−(1+s)} cos(π(1+s)/2) ζ(1+s)` and the Abel-summation bound
`‖ζ(w) − w/(w−1)‖ ≤ ‖w‖/Re w` on `Re w ≥ 1`, `w ≠ 1`. The unconditional form of
`zeta_neg_eq_of_interpolation` is `ZetaGrowth.zeta_neg_eq_of_interpolation'`. (The growth proof
lives in its own file because it needs Mathlib's Abel summation for `L`-series.)

The analytic inputs are therefore one theorem of complex analysis (Carlson, proved in
`CarlsonTheorem.lean` from Phragmén–Lindelöf) and one growth bound (proved in `ZetaGrowth.lean`).
The data being interpolated are rational.

Archimedean step: T1 QOU.Transcendental.Zeta.ZetaGrowth.zetaCarlson_hasType (proved; growth input to Carlson index continuation)
(proved; `ZetaCarlsonType` is no longer an open hypothesis of the route).

Sorry-free, no axioms. In this file `ZetaCarlsonType` appears as a hypothesis of
`zeta_neg_eq_of_interpolation`; it is discharged in `ZetaGrowth.lean`.
-/

namespace QOU.Transcendental.Zeta.CarlsonReduction

open Complex Filter Topology

/-- `F` has exponential type at most `τ` on the closed right half-plane `Re z ≥ 0`. -/
def HasTypeOnRight (F : ℂ → ℂ) (τ : ℝ) : Prop :=
  ∃ C : ℝ, ∀ z : ℂ, 0 ≤ z.re → ‖F z‖ ≤ C * Real.exp (τ * ‖z‖)

/-- **Carlson's theorem** (Carlson 1914; Boas, *Entire functions*, Thm 9.2.1; Titchmarsh,
*Theory of functions*, §5.81), in the special case of a type bound on the whole half-plane. -/
def CarlsonTheorem : Prop :=
  ∀ (F : ℂ → ℂ) (τ : ℝ), τ < Real.pi →
    DifferentiableOn ℂ F {z | 0 < z.re} → ContinuousOn F {z | 0 ≤ z.re} →
    HasTypeOnRight F τ → (∀ n : ℕ, F n = 0) → ∀ z : ℂ, 0 ≤ z.re → F z = 0

/-- **Carlson's theorem holds**, proved from Phragmén–Lindelöf in
`QOU.Transcendental.Zeta.CarlsonTheorem.carlson`. -/
theorem carlsonTheorem : CarlsonTheorem := fun F τ hτ hd hc ht h0 =>
  QOU.Transcendental.Zeta.CarlsonTheorem.carlson F τ hτ hd hc ht h0

theorem hasTypeOnRight_sub {F G : ℂ → ℂ} {τ σ : ℝ} (hF : HasTypeOnRight F τ)
    (hG : HasTypeOnRight G σ) : HasTypeOnRight (F - G) (max τ σ) := by
  obtain ⟨C, hC⟩ := hF
  obtain ⟨D, hD⟩ := hG
  refine ⟨|C| + |D|, fun z hz => ?_⟩
  have e1 : Real.exp (τ * ‖z‖) ≤ Real.exp (max τ σ * ‖z‖) :=
    Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (le_max_left _ _) (norm_nonneg _))
  have e2 : Real.exp (σ * ‖z‖) ≤ Real.exp (max τ σ * ‖z‖) :=
    Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (le_max_right _ _) (norm_nonneg _))
  have h1 : ‖F z‖ ≤ |C| * Real.exp (max τ σ * ‖z‖) :=
    (hC z hz).trans (mul_le_mul (le_abs_self _) e1 (Real.exp_pos _).le (abs_nonneg _))
  have h2 : ‖G z‖ ≤ |D| * Real.exp (max τ σ * ‖z‖) :=
    (hD z hz).trans (mul_le_mul (le_abs_self _) e2 (Real.exp_pos _).le (abs_nonneg _))
  calc ‖(F - G) z‖ = ‖F z - G z‖ := rfl
    _ ≤ ‖F z‖ + ‖G z‖ := norm_sub_le _ _
    _ ≤ _ := by linarith

/-- **Uniqueness of type-`< π` interpolation.** Two functions holomorphic on `Re z > 0`,
continuous on `Re z ≥ 0`, of exponential type `< π` there, that agree at every natural
number agree on the whole closed half-plane. -/
theorem eq_of_eq_on_nat {F G : ℂ → ℂ} {τ σ : ℝ} (hτ : τ < Real.pi)
    (hσ : σ < Real.pi) (hFd : DifferentiableOn ℂ F {z | 0 < z.re})
    (hGd : DifferentiableOn ℂ G {z | 0 < z.re}) (hFc : ContinuousOn F {z | 0 ≤ z.re})
    (hGc : ContinuousOn G {z | 0 ≤ z.re}) (hF : HasTypeOnRight F τ) (hG : HasTypeOnRight G σ)
    (h : ∀ n : ℕ, F n = G n) : ∀ z : ℂ, 0 ≤ z.re → F z = G z := by
  intro z hz
  have := carlsonTheorem (F - G) (max τ σ) (max_lt hτ hσ) (hFd.sub hGd)
    (hFc.sub hGc) (hasTypeOnRight_sub hF hG) (fun n => by simp [h n]) z hz
  exact sub_eq_zero.mp this

/-- The normalised function `ζ(−s)/Γ(1+s)`. -/
noncomputable def zetaCarlson (s : ℂ) : ℂ := riemannZeta (-s) * (Gamma (1 + s))⁻¹

theorem differentiableAt_zetaCarlson {s : ℂ} (hs : s ≠ -1) :
    DifferentiableAt ℂ zetaCarlson s := by
  have h1 : -s ≠ 1 := fun h => hs (by rw [← neg_neg s, h])
  have hz : DifferentiableAt ℂ (fun s : ℂ => riemannZeta (-s)) s :=
    (differentiableAt_riemannZeta h1).comp s differentiableAt_id.neg
  have hg : DifferentiableAt ℂ (fun s : ℂ => (Gamma (1 + s))⁻¹) s :=
    (differentiable_one_div_Gamma (1 + s)).comp s ((differentiableAt_const _).add differentiableAt_id)
  exact hz.mul hg

theorem differentiableOn_zetaCarlson : DifferentiableOn ℂ zetaCarlson {z | 0 < z.re} :=
  fun z hz => (differentiableAt_zetaCarlson (fun h => by
    have : (0 : ℝ) < z.re := hz
    rw [h] at this; norm_num at this)).differentiableWithinAt

theorem continuousOn_zetaCarlson : ContinuousOn zetaCarlson {z | 0 ≤ z.re} :=
  fun z hz => (differentiableAt_zetaCarlson (fun h => by
    have : (0 : ℝ) ≤ z.re := hz
    rw [h] at this; norm_num at this)).continuousAt.continuousWithinAt

/-- **The values at the natural numbers are rational:** `ζ(−n)/n! = (−1)ⁿ B_{n+1}/((n+1)·n!)`. -/
theorem zetaCarlson_nat (n : ℕ) :
    zetaCarlson n = ((-1 : ℚ) ^ n * bernoulli (n + 1) / ((n + 1) * n.factorial) : ℚ) := by
  rw [zetaCarlson, riemannZeta_neg_nat_eq_bernoulli, show (1 + (n : ℂ)) = n + 1 by ring,
    Gamma_nat_eq_factorial]
  push_cast
  field_simp

/-- The single analytic input: `ζ(−s)/Γ(1+s)` has exponential type `< π` on `Re s ≥ 0`.
Proved in `QOU.Transcendental.Zeta.ZetaGrowth.zetaCarlsonType` (type `π/2 + 1`) from the
functional equation `ζ(−s)/Γ(1+s) = 2(2π)^{−(1+s)} cos(π(1+s)/2) ζ(1+s)` and the bound
`‖ζ(1+s)‖ ≤ 2(1+‖s‖)` on `Re s ≥ 0`, `‖s‖ ≥ 1` (Titchmarsh, *The theory of the Riemann
zeta-function*, §3.5, for the sharper logarithmic bound). -/
def ZetaCarlsonType : Prop := ∃ τ : ℝ, τ < Real.pi ∧ HasTypeOnRight zetaCarlson τ

/-- **The continuation of `ζ` to the left half-plane is determined by its rational values at
the negative integers, given the growth bound.** By Carlson's theorem and the type bound,
any `G` holomorphic on `Re s > 0`, continuous on `Re s ≥ 0`, of type `< π`, with
`G(n) = (−1)ⁿ B_{n+1}/((n+1)·n!)`, gives `ζ(−s) = Γ(1+s)·G(s)` for every `Re s ≥ 0`.
The growth bound is proved; the unconditional form is
`ZetaGrowth.zeta_neg_eq_of_interpolation'`. -/
theorem zeta_neg_eq_of_interpolation (hζ : ZetaCarlsonType) {G : ℂ → ℂ}
    {σ : ℝ} (hσ : σ < Real.pi) (hGd : DifferentiableOn ℂ G {z | 0 < z.re})
    (hGc : ContinuousOn G {z | 0 ≤ z.re}) (hG : HasTypeOnRight G σ)
    (hval : ∀ n : ℕ, G n = ((-1 : ℚ) ^ n * bernoulli (n + 1) / ((n + 1) * n.factorial) : ℚ)) :
    ∀ s : ℂ, 0 ≤ s.re → riemannZeta (-s) = Gamma (1 + s) * G s := by
  obtain ⟨τ, hτ, hF⟩ := hζ
  intro s hs
  have e := eq_of_eq_on_nat hτ hσ differentiableOn_zetaCarlson hGd continuousOn_zetaCarlson hGc
    hF hG (fun n => by rw [zetaCarlson_nat, hval]) s hs
  have hΓ : Gamma (1 + s) ≠ 0 := Gamma_ne_zero (fun m h => by
    have := congrArg re h
    simp at this; linarith [(m.cast_nonneg : (0 : ℝ) ≤ m)])
  rw [← e, zetaCarlson, mul_comm, inv_mul_cancel_right₀ hΓ]

/-! ## The naive form fails: `ζ(−s)` itself is not of exponential type -/

theorem bernoulli_lower {k : ℕ} (hk : k ≠ 0) :
    ((2 * k).factorial : ℝ) ≤ 2 ^ (2 * k - 1) * Real.pi ^ (2 * k) * |(bernoulli (2 * k) : ℝ)| := by
  have hs := hasSum_zeta_nat hk
  have h1 : (1 : ℝ) ≤ (-1 : ℝ) ^ (k + 1) * (2 : ℝ) ^ (2 * k - 1) * Real.pi ^ (2 * k) *
      bernoulli (2 * k) / (2 * k).factorial := by
    have := le_hasSum hs 1 (fun j _ => by positivity)
    simpa using this
  have hf : (0 : ℝ) < (2 * k).factorial := by positivity
  rw [le_div_iff₀ hf, one_mul] at h1
  refine h1.trans ?_
  calc (-1 : ℝ) ^ (k + 1) * 2 ^ (2 * k - 1) * Real.pi ^ (2 * k) * bernoulli (2 * k)
      ≤ |(-1 : ℝ) ^ (k + 1) * 2 ^ (2 * k - 1) * Real.pi ^ (2 * k) * bernoulli (2 * k)| :=
        le_abs_self _
    _ = _ := by
        rw [abs_mul, abs_mul, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
          abs_of_pos (by positivity : (0 : ℝ) < 2 ^ (2 * k - 1)),
          abs_of_pos (by positivity : (0 : ℝ) < Real.pi ^ (2 * k))]

/-- `‖ζ(−(2j+1))‖ ≥ (2j+1)! / (π·(2π)^{2j+1})`. -/
theorem norm_zeta_neg_odd_ge (j : ℕ) :
    ((2 * j + 1).factorial : ℝ) / (Real.pi * (2 * Real.pi) ^ (2 * j + 1)) ≤
      ‖riemannZeta (-((2 * j + 1 : ℕ) : ℂ))‖ := by
  have hk : j + 1 ≠ 0 := by omega
  have hb := bernoulli_lower hk
  rw [riemannZeta_neg_nat_eq_bernoulli]
  have e2 : 2 * j + 1 + 1 = 2 * (j + 1) := by ring
  rw [e2, norm_div, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul]
  have hn : ‖(((2 * j + 1 : ℕ) : ℂ) + 1)‖ = 2 * (j + 1) := by
    rw [show (((2 * j + 1 : ℕ) : ℂ) + 1) = ((2 * (j + 1) : ℕ) : ℝ) by push_cast; ring]
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    push_cast; ring
  rw [hn, show ‖((bernoulli (2 * (j + 1)) : ℚ) : ℂ)‖ = |(bernoulli (2 * (j + 1)) : ℝ)| by
    rw [← Complex.ofReal_ratCast, Complex.norm_real, Real.norm_eq_abs]]
  have hf : ((2 * (j + 1)).factorial : ℝ) = (2 * (j + 1)) * (2 * j + 1).factorial := by
    rw [show 2 * (j + 1) = (2 * j + 1) + 1 by ring, Nat.factorial_succ]; push_cast; ring
  rw [hf] at hb
  have hp : (0 : ℝ) < Real.pi * (2 * Real.pi) ^ (2 * j + 1) := by positivity
  have hpow : (2 : ℝ) ^ (2 * (j + 1) - 1) * Real.pi ^ (2 * (j + 1)) =
      Real.pi * (2 * Real.pi) ^ (2 * j + 1) := by
    rw [show 2 * (j + 1) - 1 = 2 * j + 1 by omega, show 2 * (j + 1) = (2 * j + 1) + 1 by ring,
      mul_pow, pow_succ]; ring
  rw [hpow] at hb
  rw [div_le_div_iff₀ hp (by positivity)]
  nlinarith [hb]

/-- **`ζ(−s)` is not of exponential type**: no bound `‖ζ(−n)‖ ≤ C e^{τ n}` holds on the natural
numbers. So Carlson's theorem cannot be applied to `ζ(−s)` directly; it needs the
normalisation by `Γ(1+s)`. -/
theorem not_exp_type_zeta_neg :
    ¬ ∃ C τ : ℝ, ∀ n : ℕ, ‖riemannZeta (-(n : ℂ))‖ ≤ C * Real.exp (τ * n) := by
  rintro ⟨C, τ, h⟩
  set a : ℝ := 2 * Real.pi * Real.exp τ with ha
  have hpi := Real.pi_pos
  -- for every j, (2j+1)! ≤ C π a^{2j+1}
  have key : ∀ j : ℕ, ((2 * j + 1).factorial : ℝ) ≤ C * Real.pi * a ^ (2 * j + 1) := by
    intro j
    have h1 := (norm_zeta_neg_odd_ge j).trans (h (2 * j + 1))
    have hp : (0 : ℝ) < Real.pi * (2 * Real.pi) ^ (2 * j + 1) := by positivity
    rw [div_le_iff₀ hp] at h1
    have : Real.exp (τ * ((2 * j + 1 : ℕ) : ℝ)) = Real.exp τ ^ (2 * j + 1) := by
      rw [mul_comm, ← Real.exp_nat_mul]
    rw [this] at h1
    calc ((2 * j + 1).factorial : ℝ) ≤ C * Real.exp τ ^ (2 * j + 1) *
          (Real.pi * (2 * Real.pi) ^ (2 * j + 1)) := h1
      _ = C * Real.pi * a ^ (2 * j + 1) := by rw [ha, mul_pow]; ring
  have hC : 0 < C * Real.pi := by
    have := key 0
    have ha0 : 0 < a ^ (2 * 0 + 1) := by positivity
    by_contra hneg
    push_neg at hneg
    have : C * Real.pi * a ^ (2 * 0 + 1) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hneg ha0.le
    have hf : (0 : ℝ) < ((2 * 0 + 1).factorial : ℝ) := by positivity
    linarith
  have ht := FloorSemiring.tendsto_pow_div_factorial_atTop a
  obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.mp ht) (1 / (C * Real.pi)) (by positivity)
  have hm := hN (2 * N + 1) (by omega)
  rw [Real.dist_eq, sub_zero] at hm
  have hf : (0 : ℝ) < ((2 * N + 1).factorial : ℝ) := by positivity
  have hk := key N
  rw [abs_of_nonneg (by positivity), div_lt_div_iff₀ hf hC, one_mul] at hm
  nlinarith [hk, hm]

end QOU.Transcendental.Zeta.CarlsonReduction
