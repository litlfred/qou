import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Gamma.Deligne
import Mathlib.Analysis.MellinTransform
import Mathlib.Analysis.Analytic.Order
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# Weil positivity and the Riemann hypothesis

Weil's criterion (Weil 1952; Bombieri 2000, Theorem 1; Connes–Consani 2020): the Riemann
hypothesis holds **iff** Weil's quadratic functional is positive. For a test function `g`
on the multiplicative group `(0, ∞)` with Mellin transform `ĝ(s) = ∫₀^∞ g(x) x^{s-1} dx`,
the functional is the sum over the nontrivial zeros `ρ` of `ζ`, with multiplicity,

  `W(g ⋆ g^♯) = Σ_ρ ĝ(ρ) · conj(ĝ(1 - conj ρ))`,

where `g^♯(x) = conj(g(1/x))/x` is the adjoint for the multiplicative convolution `⋆`. By the
explicit formula the same number is a sum over primes plus an archimedean term, and that is
where its content lies; this file only uses the zero side.

This file states the criterion concretely and proves its easy half:

* `riemannXi`: Riemann's `ξ(s) = ½ s(s-1) π^{-s/2} Γ(s/2) ζ(s)`, written as
  `½ (s(s-1) Λ₀(s) + 1)` with Mathlib's entire `completedRiemannZeta₀`, so entire;
  `riemannXi_eq` checks the identification with `Λ = completedRiemannZeta` off `0, 1`;
* `zeroMult ρ`: the order of vanishing of `ξ` at `ρ` (zero when `ξ(ρ) ≠ 0`);
* `WeilSum g W`: the zero side of Weil's functional at `g ⋆ g^♯` sums to `W` (`HasSum` of the
  terms over the zeros, with multiplicity);
* `WeilPositivity`: `0 ≤ W(g ⋆ g^♯)` in `ℂ` (real and nonnegative) for every smooth `g` with
  compact support in `(0, ∞)`, that is, every value `W` of the sum is nonnegative;
* `re_half_of_xi_eq_zero`: under Mathlib's `RiemannHypothesis`, every zero of `ξ` lies on
  `Re s = 1/2` (the zeros of `ξ` are exactly the nontrivial zeros of `ζ`);
* `weilPositivity_of_RH`: **RH ⇒ Weil positivity**, proved. On the line `1 - conj ρ = ρ`, so
  each term is `mult(ρ) |ĝ(ρ)|² ≥ 0`.
* `WeilCriterion` (cited class, §3b-cond): the converse, **Weil positivity ⇒ RH**. It is a
  classical theorem (Weil 1952; Bombieri 2000) not yet in Mathlib, not a QOU conjecture.
  `rh_iff_weilPositivity` gives the equivalence under it. Neither side is claimed: RH is
  open.

The functional is stated as a relation, `HasSum (weilTerm g) W`, not as a `tsum` value, so no
junk value enters and no limit is assumed to exist. For smooth compactly supported `g`, `ĝ`
decays faster than any power on vertical lines and the sum converges absolutely (then `W` is
unique); that is not used.

This sits beside `QOU.Transcendental.Zeta.MertensForm.LittlewoodMertens`: both are cited
equivalences turning RH into a positivity or growth statement. Archimedean step: T2 (the
Mellin transform and the zeros of `ξ` live at the real place).
-/

namespace QOU.Transcendental.Zeta.Weil

open Complex ComplexConjugate
open scoped ComplexOrder

/-- Riemann's `ξ(s) = ½ s (s - 1) Λ(s)`, written with the entire part `Λ₀` of Mathlib's
completed zeta function: `Λ(s) = Λ₀(s) - 1/s - 1/(1 - s)` gives `s(s-1)Λ(s) = s(s-1)Λ₀(s) + 1`. -/
noncomputable def riemannXi (s : ℂ) : ℂ := (s * (s - 1) * completedRiemannZeta₀ s + 1) / 2

theorem differentiable_riemannXi : Differentiable ℂ riemannXi := by
  unfold riemannXi
  exact (((differentiable_id.mul (differentiable_id.sub_const 1)).mul
    differentiable_completedZeta₀).add_const 1).div_const 2

/-- Off `s = 0, 1`, `ξ(s) = ½ s (s - 1) Λ(s)`. -/
theorem riemannXi_eq {s : ℂ} (hs0 : s ≠ 0) (hs1 : s ≠ 1) :
    riemannXi s = s * (s - 1) * completedRiemannZeta s / 2 := by
  have h1 : (1 : ℂ) - s ≠ 0 := sub_ne_zero.mpr (Ne.symm hs1)
  have h2 : s - 1 ≠ 0 := sub_ne_zero.mpr hs1
  rw [riemannXi, completedRiemannZeta_eq]
  field_simp
  ring

/-- `ξ(0) = ξ(1) = 1/2`. -/
theorem riemannXi_zero : riemannXi 0 = 1 / 2 := by simp [riemannXi]
theorem riemannXi_one : riemannXi 1 = 1 / 2 := by simp [riemannXi]

/-- The multiplicity of `ρ` as a zero of `ξ` (`0` when `ξ(ρ) ≠ 0`). -/
noncomputable def zeroMult (ρ : ℂ) : ℕ := analyticOrderNatAt riemannXi ρ

theorem zeroMult_eq_zero {ρ : ℂ} (h : riemannXi ρ ≠ 0) : zeroMult ρ = 0 := by
  have ha : AnalyticAt ℂ riemannXi ρ := differentiable_riemannXi.analyticAt ρ
  rw [zeroMult, analyticOrderNatAt, (ha.analyticOrderAt_eq_zero).mpr h]
  rfl

/-- The term of Weil's functional at the zero `ρ`: `mult(ρ) ĝ(ρ) conj(ĝ(1 - conj ρ))`. -/
noncomputable def weilTerm (g : ℝ → ℂ) (ρ : ℂ) : ℂ :=
  (zeroMult ρ : ℂ) * (mellin g ρ * conj (mellin g (1 - conj ρ)))

/-- The zero side of Weil's quadratic functional has value `W`:
`W(g ⋆ g^♯) = Σ_ρ ĝ(ρ) conj(ĝ(1 - conj ρ)) = W`, as an unconditional sum over the zeros. -/
def WeilSum (g : ℝ → ℂ) (W : ℂ) : Prop := HasSum (weilTerm g) W

/-- Weil's test functions: smooth, compactly supported in `(0, ∞)`. -/
def IsWeilTest (g : ℝ → ℂ) : Prop :=
  ContDiff ℝ (⊤ : ℕ∞) g ∧ HasCompactSupport g ∧ tsupport g ⊆ Set.Ioi 0

/-- **Weil positivity:** `W(g ⋆ g^♯)` is real and nonnegative for every test function. -/
def WeilPositivity : Prop := ∀ g : ℝ → ℂ, IsWeilTest g → ∀ W : ℂ, WeilSum g W → 0 ≤ W

/-- `ζ(k) ≠ 0` for an integer `k ≥ 2`: its real Dirichlet series is at least its first
term `1`. -/
theorem riemannZeta_nat_ne_zero {k : ℕ} (hk : 1 < k) : riemannZeta k ≠ 0 := by
  rw [zeta_nat_eq_tsum_of_gt_one hk]
  have hsum : Summable (fun n : ℕ => 1 / (n : ℝ) ^ k) :=
    Real.summable_one_div_nat_pow.mpr hk
  have hcast : (∑' n : ℕ, 1 / (n : ℂ) ^ k) = ((∑' n : ℕ, 1 / (n : ℝ) ^ k : ℝ) : ℂ) := by
    rw [Complex.ofReal_tsum]; push_cast; rfl
  rw [hcast, Complex.ofReal_ne_zero]
  have h1 : (1 : ℝ) ≤ ∑' n : ℕ, 1 / (n : ℝ) ^ k := by
    have := hsum.le_tsum 1 (fun j _ => by positivity)
    simpa using this
  linarith

/-- **Zeros of `ξ` are nontrivial zeros of `ζ`; under RH they lie on `Re s = 1/2`.** -/
theorem re_half_of_xi_eq_zero (hRH : RiemannHypothesis) {ρ : ℂ} (h : riemannXi ρ = 0) :
    ρ.re = 1 / 2 := by
  have h0 : ρ ≠ 0 := by rintro rfl; rw [riemannXi_zero] at h; norm_num at h
  have h1 : ρ ≠ 1 := by rintro rfl; rw [riemannXi_one] at h; norm_num at h
  have hΛ : completedRiemannZeta ρ = 0 := by
    rw [riemannXi_eq h0 h1] at h
    have h2 : ρ - 1 ≠ 0 := sub_ne_zero.mpr h1
    simpa [h0, h2] using h
  apply hRH ρ
  · rw [riemannZeta_def_of_ne_zero h0, hΛ, zero_div]
  · rintro ⟨n, rfl⟩
    -- `Λ(-2(n+1)) = Λ(2n+3) = Γℝ(2n+3) ζ(2n+3) ≠ 0`
    have hk : (1 - (-2 * ((n : ℂ) + 1))) = ((2 * n + 3 : ℕ) : ℂ) := by push_cast; ring
    have hζ := riemannZeta_nat_ne_zero (k := 2 * n + 3) (by omega)
    have hne : ((2 * n + 3 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast (show 2 * n + 3 ≠ 0 by omega)
    have hΓ : Gammaℝ ((2 * n + 3 : ℕ) : ℂ) ≠ 0 :=
      Gammaℝ_ne_zero_of_re_pos (by simp; positivity)
    rw [← completedRiemannZeta_one_sub, hk] at hΛ
    rw [riemannZeta_def_of_ne_zero hne, hΛ, zero_div] at hζ
    exact hζ rfl
  · exact h1

/-- On the critical line, `1 - conj ρ = ρ`. -/
lemma one_sub_conj_of_re_half {ρ : ℂ} (h : ρ.re = 1 / 2) : 1 - conj ρ = ρ := by
  apply Complex.ext <;> simp [h]; norm_num

/-- **RH ⇒ Weil positivity.** Every term is `mult(ρ) |ĝ(ρ)|² ≥ 0`. -/
theorem weilPositivity_of_RH (hRH : RiemannHypothesis) : WeilPositivity := by
  intro g _ W hW
  refine HasSum.nonneg (fun ρ => ?_) hW
  by_cases hρ : riemannXi ρ = 0
  · rw [weilTerm, one_sub_conj_of_re_half (re_half_of_xi_eq_zero hRH hρ), mul_conj]
    have : ((zeroMult ρ : ℂ) * ((normSq (mellin g ρ) : ℝ) : ℂ)) =
        (((zeroMult ρ : ℝ) * normSq (mellin g ρ) : ℝ) : ℂ) := by push_cast; ring
    rw [this]
    exact Complex.zero_le_real.mpr (mul_nonneg (Nat.cast_nonneg _) (normSq_nonneg _))
  · simp [weilTerm, zeroMult_eq_zero hρ]

/-- **Weil's criterion, converse half (cited, not formalised).** Positivity of Weil's
functional implies the Riemann hypothesis.
Refs: A. Weil, *Sur les « formules explicites » de la théorie des nombres premiers*, Comm.
Sém. Math. Univ. Lund (1952), tome suppl., 252–265; E. Bombieri, *Remarks on Weil's quadratic
functional in the theory of prime numbers I*, Rend. Mat. Acc. Lincei (9) 11 (2000) 183–233;
A. Connes, C. Consani, *Weil positivity and trace formula, the archimedean place*, Selecta
Math. 27 (2021), arXiv:2006.13771. -/
class WeilCriterion : Prop where
  /-- Weil positivity implies RH. -/
  rh_of_positivity : WeilPositivity → RiemannHypothesis

/-- **Weil's criterion:** under the cited converse, RH is equivalent to Weil positivity. -/
theorem rh_iff_weilPositivity [WeilCriterion] : RiemannHypothesis ↔ WeilPositivity :=
  ⟨weilPositivity_of_RH, WeilCriterion.rh_of_positivity⟩

end QOU.Transcendental.Zeta.Weil
