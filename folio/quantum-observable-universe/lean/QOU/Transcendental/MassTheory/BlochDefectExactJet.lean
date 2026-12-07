import Mathlib.NumberTheory.ZetaValues
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.Core.BlochDefectJetTaylor
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent

/-!
# A certified cut on the two-loop Bloch defect from its exact jet

Bean `qou-l4t2`. Archimedean half of `QOU.Core.BlochDefectJet`. The Form C two-loop coefficient
of `α_EM` is built from `deltaB3 q = ζ(3) − Li₃(q⁻²)` (`AlphaEmFormCConditionalContent`). Put
`q = e^ħ` and `x = 2ħ`.

* `BlochDefectJetExpansion ħ` is the **cited** expansion of the polylogarithm about `z = 1`
  (DLMF 25.12.12; Lewin 1981 §7), for `0 < ħ < π`:
  `deltaB3 (e^ħ) = ζ(2)x + (x²/2)(log x − 3/2) + e₃x³ + Σ_{k ≥ 4} e_k x^k`.
  Mathlib has no polylogarithm, so the expansion is a hypothesis, as the Faddeev expansion is
  in PR #11408. Its coefficients are the exact rationals of `QOU.Core.BlochDefectJet`.
* `hasSum_even`: by the inversion parity (`jetCoeff_odd_eq_zero`) only `k = 2m + 4` survive.
* `abs_jetCoeff_even_le`: `|e_{2m+4}| ≤ (π²/3) / ((2m+2)(2m+3)(2m+4)·(2π)^{2m+2})`, from Euler's
  `ζ(2k) = (−1)^{k+1} 2^{2k−1} π^{2k} B_{2k}/(2k)!` (Mathlib `hasSum_zeta_nat`) and
  `ζ(2k) ≤ ζ(2)`.
* `deltaB3_jet_cut`: **the cut.** For every truncation order `M`,
  `|deltaB3 (e^ħ) − main(x) − Σ_{m < M} e_{2m+4} x^{2m+4}| ≤ (π² x²/72) · r^{M+1}/(1 − r)`,
  `r = (x/2π)² = (ħ/π)²`. Each extra order gains the factor `(ħ/π)²`. The series converges
  (radius `ħ < π`); it is not Gevrey like the 4₁ jet, so no optimal truncation is needed.

At the proton pin `ħ = log q₀ ≈ 0.1044`, `r ≈ 1.1·10⁻³`: three digits per order. The numbers
are in the probe `computations/probes/alpha_em_two_loop_exact_jet/`; none enters a proof.

-- Ref: [dlmf] NIST DLMF §25.12.12.
-- Ref: [lewin1981] L. Lewin, Polylogarithms and Associated Functions, North-Holland (1981), §7.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace BlochDefectExactJet

open Real
open QOU.Core.BlochDefectJet
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)

/-- The non-polynomial and low-order part: `ζ(2)x + (x²/2)(log x − 3/2) + e₃ x³`. -/
noncomputable def mainPart (x : ℝ) : ℝ :=
  π ^ 2 / 6 * x + x ^ 2 / 2 * (Real.log x - 3 / 2) + (jetCoeff 3 : ℝ) * x ^ 3

/-- The `k`-th term of the rational jet, for `k ≥ 4` (zero below). -/
noncomputable def jetTerm (x : ℝ) (k : ℕ) : ℝ :=
  if 4 ≤ k then (jetCoeff k : ℝ) * x ^ k else 0

/-- **Cited hypothesis.** The polylogarithm expansion of `ζ(3) − Li₃(e^{−2ħ})` about `ħ = 0`
(DLMF 25.12.12), valid for `0 < ħ < π`. No instance is given in this file. -/
class BlochDefectJetExpansion (ħ : ℝ) : Prop where
  pos : 0 < ħ
  lt_pi : ħ < π
  hasSum : HasSum (jetTerm (2 * ħ)) (deltaB3 (Real.exp ħ) - mainPart (2 * ħ))

/-- The surviving even terms, `e_{2m+4} x^{2m+4}`. -/
noncomputable def evenTerm (x : ℝ) (m : ℕ) : ℝ := (jetCoeff (2 * m + 4) : ℝ) * x ^ (2 * m + 4)

/-- **Inversion parity at the real place.** Only the even terms survive. -/
theorem hasSum_even (ħ : ℝ) [h : BlochDefectJetExpansion ħ] :
    HasSum (evenTerm (2 * ħ)) (deltaB3 (Real.exp ħ) - mainPart (2 * ħ)) := by
  have hinj : Function.Injective (fun m : ℕ => 2 * m + 4) := by
    intro a b hab; simp only at hab; omega
  have hzero : ∀ k ∉ Set.range (fun m : ℕ => 2 * m + 4), jetTerm (2 * ħ) k = 0 := by
    intro k hk
    unfold jetTerm
    split_ifs with h4
    · have hodd : Odd k := by
        rcases Nat.even_or_odd k with he | ho
        · exfalso; obtain ⟨j, rfl⟩ := he
          exact hk ⟨j - 2, by simp only; omega⟩
        · exact ho
      have h5 : 5 ≤ k := by
        obtain ⟨j, rfl⟩ := hodd; omega
      rw [jetCoeff_odd_eq_zero k hodd h5]; simp
    · rfl
  have := (hinj.hasSum_iff hzero).mpr h.hasSum
  convert this using 1
  funext m
  simp [jetTerm, evenTerm, Function.comp]

/-- `ζ(2k) ≤ ζ(2)` termwise: `Σ 1/n^{2k}` is bounded by `π²/6` and nonnegative. -/
theorem zeta_even_le (k : ℕ) (hk : k ≠ 0) :
    0 ≤ ∑' n : ℕ, 1 / (n : ℝ) ^ (2 * k) ∧ ∑' n : ℕ, 1 / (n : ℝ) ^ (2 * k) ≤ π ^ 2 / 6 := by
  have hs := (hasSum_zeta_nat hk).summable
  refine ⟨tsum_nonneg fun n => by positivity, ?_⟩
  rw [← hasSum_zeta_two.tsum_eq]
  refine Summable.tsum_le_tsum (fun n => ?_) hs hasSum_zeta_two.summable
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [hk]
  · have h1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have : (n : ℝ) ^ 2 ≤ (n : ℝ) ^ (2 * k) := pow_le_pow_right₀ h1 (by omega)
    exact one_div_le_one_div_of_le (by positivity) this

/-- Euler: `|B_{2k}| = ζ(2k)·(2k)!/(2^{2k−1} π^{2k})`, bounded via `ζ(2k) ≤ π²/6`. -/
theorem abs_bernoulli_even_le (k : ℕ) (hk : k ≠ 0) :
    |(bernoulli (2 * k) : ℝ)| ≤
      π ^ 2 / 6 * (2 * k).factorial / (2 ^ (2 * k - 1) * π ^ (2 * k)) := by
  obtain ⟨hZ0, hZ⟩ := zeta_even_le k hk
  set Z := ∑' n : ℕ, 1 / (n : ℝ) ^ (2 * k) with hZdef
  have hE := (hasSum_zeta_nat hk).tsum_eq
  rw [← hZdef] at hE
  have hpi : 0 < π := pi_pos
  have hD : (0 : ℝ) < 2 ^ (2 * k - 1) * π ^ (2 * k) := by positivity
  have hF : (0 : ℝ) < (2 * k).factorial := by exact_mod_cast Nat.factorial_pos _
  have hA := congrArg abs hE
  rw [abs_of_nonneg hZ0, abs_div, abs_mul, abs_mul, abs_mul, abs_pow, abs_neg, abs_one,
    one_pow, one_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 ^ (2 * k - 1)),
    abs_of_pos (by positivity : (0 : ℝ) < π ^ (2 * k)), abs_of_pos hF] at hA
  have hEq : |(bernoulli (2 * k) : ℝ)| * (2 ^ (2 * k - 1) * π ^ (2 * k)) =
      Z * (2 * k).factorial := by
    rw [hA]; field_simp
  rw [le_div_iff₀ hD, hEq]
  have := mul_le_mul_of_nonneg_right hZ hF.le
  linarith

/-- **Coefficient bound.** `|e_{2m+4}| ≤ (π²/3)/((2m+2)(2m+3)(2m+4)·(2π)^{2m+2})`. -/
theorem abs_jetCoeff_even_le (m : ℕ) :
    |(jetCoeff (2 * m + 4) : ℝ)| ≤
      π ^ 2 / 3 / ((2 * m + 2) * (2 * m + 3) * (2 * m + 4) * (2 * π) ^ (2 * m + 2)) := by
  have hB := abs_bernoulli_even_le (m + 1) (by omega)
  rw [jetCoeff_even]
  have e : 2 * (m + 1) = 2 * m + 2 := by ring
  rw [e] at hB
  have e2 : 2 * m + 2 - 1 = 2 * m + 1 := by omega
  rw [e2] at hB
  push_cast
  have hpi : 0 < π := pi_pos
  have hf4 : ((2 * m + 4).factorial : ℝ) =
      (2 * m + 4) * (2 * m + 3) * (2 * m + 2).factorial := by
    rw [show 2 * m + 4 = (2 * m + 2) + 1 + 1 by ring, Nat.factorial_succ, Nat.factorial_succ]
    push_cast; ring
  have hF : (0 : ℝ) < (2 * m + 2).factorial := by exact_mod_cast Nat.factorial_pos _
  have hden : (0 : ℝ) < (2 * (m : ℝ) + 2) * ((2 * m + 4).factorial : ℝ) := by positivity
  rw [abs_div, abs_of_pos hden, hf4, div_le_iff₀ (by positivity)]
  calc |(bernoulli (2 * m + 2) : ℝ)|
      ≤ π ^ 2 / 6 * (2 * m + 2).factorial / (2 ^ (2 * m + 1) * π ^ (2 * m + 2)) := by
        exact_mod_cast hB
    _ = π ^ 2 / 3 / ((2 * m + 2) * (2 * m + 3) * (2 * m + 4) * (2 * π) ^ (2 * m + 2)) *
          ((2 * m + 2) * ((2 * m + 4) * (2 * m + 3) * (2 * m + 2).factorial)) := by
        rw [mul_pow]
        field_simp
        ring

/-- **Term bound.** `|e_{2m+4} x^{2m+4}| ≤ (π² x²/72)·r^{m+1}`, `r = (x/2π)²`. -/
theorem abs_evenTerm_le (x : ℝ) (m : ℕ) :
    |evenTerm x m| ≤ π ^ 2 * x ^ 2 / 72 * ((x / (2 * π)) ^ 2) ^ (m + 1) := by
  unfold evenTerm
  have hpi : 0 < π := pi_pos
  rw [abs_mul, abs_pow]
  have hc := abs_jetCoeff_even_le m
  have hden : (24 : ℝ) ≤ (2 * m + 2) * (2 * m + 3) * (2 * m + 4) := by
    have h0 : (0 : ℝ) ≤ m := m.cast_nonneg
    nlinarith [mul_nonneg h0 h0, mul_nonneg (mul_nonneg h0 h0) h0]
  have hxp : |x| ^ (2 * m + 4) = x ^ 2 * (x ^ 2) ^ (m + 1) := by
    rw [pow_abs, show 2 * m + 4 = 2 * (m + 2) by ring, pow_mul, abs_pow, abs_sq, ← pow_succ']
  rw [hxp]
  have hx0 : 0 ≤ x ^ 2 * (x ^ 2) ^ (m + 1) := by positivity
  calc |(jetCoeff (2 * m + 4) : ℝ)| * (x ^ 2 * (x ^ 2) ^ (m + 1))
      ≤ π ^ 2 / 3 / ((2 * m + 2) * (2 * m + 3) * (2 * m + 4) * (2 * π) ^ (2 * m + 2)) *
          (x ^ 2 * (x ^ 2) ^ (m + 1)) := mul_le_mul_of_nonneg_right hc hx0
    _ ≤ π ^ 2 / 3 / (24 * (2 * π) ^ (2 * m + 2)) * (x ^ 2 * (x ^ 2) ^ (m + 1)) := by
        gcongr
    _ = π ^ 2 * x ^ 2 / 72 * ((x / (2 * π)) ^ 2) ^ (m + 1) := by
        rw [div_pow, div_pow, show 2 * m + 2 = 2 * (m + 1) by ring, pow_mul]
        field_simp
        ring

/-- **The certified cut.** For `0 < ħ < π`, `x = 2ħ`, `r = (x/2π)² < 1`, and every order `M`:
`|deltaB3 (e^ħ) − main(x) − Σ_{m<M} e_{2m+4} x^{2m+4}| ≤ (π² x²/72)·r^{M+1}/(1 − r)`. -/
theorem deltaB3_jet_cut (ħ : ℝ) [h : BlochDefectJetExpansion ħ] (M : ℕ) :
    |deltaB3 (Real.exp ħ) - mainPart (2 * ħ) -
        ∑ m ∈ Finset.range M, evenTerm (2 * ħ) m| ≤
      π ^ 2 * (2 * ħ) ^ 2 / 72 * ((2 * ħ / (2 * π)) ^ 2) ^ (M + 1) /
        (1 - (2 * ħ / (2 * π)) ^ 2) := by
  set x := 2 * ħ with hx
  set r := (x / (2 * π)) ^ 2 with hr
  set C := π ^ 2 * x ^ 2 / 72 with hC
  have hpi : 0 < π := pi_pos
  have hr0 : 0 ≤ r := by positivity
  have hr1 : r < 1 := by
    have h1 : 0 < x / (2 * π) := by have := h.pos; positivity
    have h2 : x / (2 * π) < 1 := by
      rw [div_lt_one (by positivity)]; have := h.lt_pi; linarith
    rw [hr]; nlinarith
  have hs := hasSum_even ħ
  rw [← hx] at hs
  set s := deltaB3 (Real.exp ħ) - mainPart x
  -- the tail of the jet
  have htail : HasSum (fun m => evenTerm x (m + M)) (s - ∑ m ∈ Finset.range M, evenTerm x m) :=
    (hasSum_nat_add_iff' M).mpr hs
  -- the geometric majorant
  have hgeo : HasSum (fun m : ℕ => C * r ^ (m + M + 1)) (C * r ^ (M + 1) / (1 - r)) := by
    have := (hasSum_geometric_of_lt_one hr0 hr1).mul_left (C * r ^ (M + 1))
    convert this using 1
    funext m; ring
  have hb : ∀ m, |evenTerm x (m + M)| ≤ C * r ^ (m + M + 1) := fun m => abs_evenTerm_le x (m + M)
  have hup := hasSum_le (fun m => (abs_le.mp (hb m)).2) htail hgeo
  have hlo := hasSum_le (fun m => (abs_le.mp (hb m)).1) hgeo.neg htail
  rw [abs_le]
  constructor <;> linarith

end BlochDefectExactJet
end QOU.Archimedean
