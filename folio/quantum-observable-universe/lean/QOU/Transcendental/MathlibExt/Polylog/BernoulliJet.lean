import QOU.Transcendental.Core.PolylogBernoulliCoeff
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Transcendental.MassTheory.BlochDefectJetAssembly
import QOU.Transcendental.MassTheory.BlochDefectCalculus
import QOU.Transcendental.MassTheory.BlochDefectExactJet
import QOU.Transcendental.MassTheory.BernoulliInvExpSeries
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import Mathlib.NumberTheory.Harmonic.Defs
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# The exact expansion of `Li_s(e^{−x})` near `x = 0`, every weight `s ≥ 1`

For every integer `s ≥ 1` and every `0 < x < 2π` (Wood, *The computation of polylogarithms*,
eq. (9.3); Lewin):

    Li_s(e^{−x}) = (−x)^{s−1}/(s−1)! · (H_{s−1} − log x)
                 + Σ_{k=0}^{s−2} ζ(s−k) (−x)^k / k!
                 + Σ_{m ≥ 0} ζ(−m) (−x)^{m+s} / (m+s)!,

where `H_n` is the harmonic number, `ζ(j)` for `j ≥ 2` is the real value `Σ_{n≥1} n^{−j}`, and
`ζ(−m) = (−1)^m B_{m+1}/(m+1)` with Mathlib's `bernoulli` (`B₁ = −1/2`); the odd Bernoulli
numbers beyond `B₁` vanish, so all but the `m = 0` and odd-`m` coefficients of the tail are zero.
The value `ζ(1)` never appears (the `k = s − 1` slot is the logarithmic term).

The statement is an exact `HasSum` of the infinite tail (`hasSum_realPolylog_exp_neg`), not an
estimate.

## Route

* The tail `T_s(x) = Σ_m ζ(−m)(−x)^{m+s}/(m+s)!` converges on `|x| < 2π`
  (`abs_tailTerm_le`, Euler's bound on `B_{2k}`), with `T_{s+1}' = −T_s` termwise
  (`hasDerivAt_tail`), and `T_0(x) = 1/(eˣ − 1) − 1/x` on `(0, 2π)` (`hasSum_tailTerm_zero`,
  from `BernoulliInvExpSeries.hasSum_bernoulli_inv_exp_sub_one`).
* The tail is a located cut on `|x| < 2π`, by the geometric rate `|x|/2π` of the same bound
  (`tail_convergesTo`; coev routing, route (a), owner ruling 2026-11-30).
* The full jet `J_s = logPart + zetaPart + tail` satisfies `J_{s+1}' = −J_s` for `s ≥ 1`
  (`hasDerivAt_jet_succ_succ`) and `J_1' = −1/(eˣ − 1)` (`hasDerivAt_jet_one`).
* `d/dx Li_{s+1}(e^{−x}) = −Li_s(e^{−x})` (`hasDerivAt_polylog_exp_neg`), and
  `Li₀(e^{−x}) = 1/(eˣ − 1)`.
* Boundary values at `0⁺`: `Li_1(e^{−x}) − J_1(x) → 0` (from
  `BlochDefectCalculus.tendsto_F2_sub_log`), and for `s ≥ 2` both `Li_s(e^{−x})` and `J_s(x)`
  tend to `ζ(s)`.
* Induction on `s` with `BlochDefectJetAssembly.eq_zero_of_deriv_zero`.

No real constant enters except `π`, `exp`, `log`, `ζ` and Bernoulli numbers; no measured value.
-/

set_option autoImplicit false

namespace Polylog
namespace BernoulliJet

open Real Filter Topology Set

/-! ## The coefficients -/


/-- **`zetaNeg m` is `ζ(−m)`.** The rational `(−1)^m B_{m+1}/(m+1)` is the value of the
Riemann zeta function at the non-positive integer `−m`. -/
theorem zetaNeg_eq_riemannZeta (m : ℕ) : ((zetaNeg m : ℚ) : ℂ) = riemannZeta (-(m : ℂ)) := by
  rw [riemannZeta_neg_nat_eq_bernoulli, zetaNeg]; push_cast; ring

/-- The real number `ζ(j)` for a natural `j` (the real part of `riemannZeta j`). -/
noncomputable def zetaR (j : ℕ) : ℝ := (riemannZeta (j : ℂ)).re

/-- **`ζ(j)` is its Dirichlet series.** For `j ≥ 2`, `zetaR j = Σ_{n ≥ 1} 1/n^j`. -/
theorem zetaR_eq_tsum {j : ℕ} (hj : 2 ≤ j) :
    zetaR j = ∑' n : ℕ, 1 / ((n + 1 : ℕ) : ℝ) ^ j := by
  rw [zetaR, ← realPolylog_one_right_eq_re hj, realPolylog]
  simp

/-! ## The four pieces of the jet -/


/-- The Bernoulli tail `T_s(x) = Σ_{m ≥ 0} ζ(−m) (−x)^{m+s}/(m+s)!`. -/
noncomputable def tail (s : ℕ) (x : ℝ) : ℝ := ∑' m : ℕ, tailTerm s x m

/-- The logarithmic term `(−x)^{s−1}/(s−1)! · (H_{s−1} − log x)`. -/
noncomputable def logPart (s : ℕ) (x : ℝ) : ℝ :=
  (-x) ^ (s - 1) / ((s - 1).factorial : ℝ) * ((harmonic (s - 1) : ℝ) - Real.log x)

/-- The finite zeta part `Σ_{k=0}^{s−2} ζ(s−k) (−x)^k/k!`. -/
noncomputable def zetaPart (s : ℕ) (x : ℝ) : ℝ :=
  ∑ k ∈ Finset.range (s - 1), zetaR (s - k) * (-x) ^ k / (k.factorial : ℝ)

/-- The full jet `J_s = logPart + zetaPart + tail`. -/
noncomputable def jet (s : ℕ) (x : ℝ) : ℝ := logPart s x + zetaPart s x + tail s x

/-! ## Bernoulli bound and summability -/

/-- **Bernoulli bound.** For `n ≥ 1`, `|B_n|/n! ≤ 4·(2π)^{−n}`. -/
theorem abs_bernoulli_div_factorial_le (n : ℕ) (hn : 1 ≤ n) :
    |(bernoulli n : ℝ)| / (n.factorial : ℝ) ≤ 6 * (1 / (2 * π)) ^ n := by
  have hpi : 0 < π := pi_pos
  have hpi4 : π ≤ 4 := pi_le_four
  rcases Nat.even_or_odd n with ⟨k, rfl⟩ | ⟨k, rfl⟩
  · have hk : k ≠ 0 := by omega
    have hB := QOU.Archimedean.BlochDefectExactJet.abs_bernoulli_even_le k hk
    rw [show k + k = 2 * k by ring]
    have hF : (0 : ℝ) < ((2 * k).factorial : ℝ) := by exact_mod_cast Nat.factorial_pos _
    rw [div_le_iff₀ hF]
    have h2 : (2 : ℝ) ^ (2 * k) = 2 * 2 ^ (2 * k - 1) := by
      rw [← pow_succ']; congr 1; omega
    calc |(bernoulli (2 * k) : ℝ)|
        ≤ π ^ 2 / 6 * ((2 * k).factorial : ℝ) / (2 ^ (2 * k - 1) * π ^ (2 * k)) := hB
      _ = π ^ 2 / 3 * (1 / (2 * π)) ^ (2 * k) * ((2 * k).factorial : ℝ) := by
          rw [div_pow, one_pow, mul_pow, h2]; field_simp; ring
      _ ≤ 6 * (1 / (2 * π)) ^ (2 * k) * ((2 * k).factorial : ℝ) := by
          gcongr; nlinarith
  · rcases Nat.eq_zero_or_pos k with rfl | hk
    · simp only [mul_zero, zero_add, bernoulli_one, Nat.factorial_one, Nat.cast_one, div_one,
        pow_one]
      rw [show (((-1 / 2 : ℚ)) : ℝ) = -1 / 2 by push_cast; ring, abs_of_neg (by norm_num)]
      rw [mul_one_div, le_div_iff₀ (by positivity)]
      nlinarith
    · rw [bernoulli_eq_bernoulli'_of_ne_one (by omega),
        bernoulli'_eq_zero_of_odd ⟨k, rfl⟩ (by omega)]
      simp only [Rat.cast_zero, abs_zero, zero_div]
      positivity


/-- **Tail term bound.** For `|y| ≤ R`, `|ζ(−m) y^{m+s}/(m+s)!| ≤ 4 (2π)^{−(m+1)} R^{m+s}`. -/
theorem abs_tailTerm_le (s m : ℕ) {y R : ℝ} (hy : |y| ≤ R) :
    |tailTerm s y m| ≤ 6 * (1 / (2 * π)) ^ (m + 1) * R ^ (m + s) := by
  have hB := abs_bernoulli_div_factorial_le (m + 1) (by omega)
  have hf : (((m + 1).factorial : ℕ) : ℝ) ≤ ((m : ℝ) + 1) * ((m + s).factorial : ℝ) := by
    rw [Nat.factorial_succ]; push_cast
    gcongr; omega
  have hF : (0 : ℝ) < (((m + 1).factorial : ℕ) : ℝ) := by exact_mod_cast Nat.factorial_pos _
  have e : |tailTerm s y m| =
      |(bernoulli (m + 1) : ℝ)| / (((m : ℝ) + 1) * ((m + s).factorial : ℝ)) * |y| ^ (m + s) := by
    unfold tailTerm
    rw [abs_div, abs_mul, abs_zetaNeg, abs_pow, abs_neg, Nat.abs_cast]
    field_simp
  rw [e]
  calc |(bernoulli (m + 1) : ℝ)| / (((m : ℝ) + 1) * ((m + s).factorial : ℝ)) * |y| ^ (m + s)
      ≤ |(bernoulli (m + 1) : ℝ)| / (((m + 1).factorial : ℕ) : ℝ) * R ^ (m + s) := by
        gcongr
    _ ≤ 6 * (1 / (2 * π)) ^ (m + 1) * R ^ (m + s) := by
        gcongr; exact pow_nonneg ((abs_nonneg y).trans hy) _

/-- The majorant `4 (2π)^{−(m+1)} R^{m+s}` is summable for `0 ≤ R < 2π`. -/
theorem summable_majorant (s : ℕ) {R : ℝ} (hR0 : 0 ≤ R) (hR : R < 2 * π) :
    Summable fun m : ℕ => 6 * (1 / (2 * π)) ^ (m + 1) * R ^ (m + s) := by
  have hpi : 0 < π := pi_pos
  have hq0 : 0 ≤ 1 / (2 * π) * R := by positivity
  have hq1 : 1 / (2 * π) * R < 1 := by
    rw [one_div_mul_eq_div, div_lt_one (by positivity)]; exact hR
  have hg := (summable_geometric_of_lt_one hq0 hq1).mul_left (6 * (1 / (2 * π)) * R ^ s)
  convert hg using 2 with m
  rw [pow_add, pow_succ, mul_pow]; ring

/-- **The tail `T_s(x)` is a located cut on `|x| < 2π`, by the geometric rate `|x|/2π`**
(coev routing, route (a)): `|tailTerm s x m| ≤ (6/2π)|x|^s · (|x|/2π)^m`
(`abs_tailTerm_le` with `R = |x|`). -/
theorem tail_convergesTo (s : ℕ) {x : ℝ} (hx : |x| < 2 * π) :
    QOU.Core.CutLimit.ConvergesTo (fun n => ∑ m ∈ Finset.range n, tailTerm s x m) (tail s x) := by
  have hpi : 0 < π := pi_pos
  have hr0 : 0 ≤ |x| / (2 * π) := by positivity
  have hr1 : |x| / (2 * π) < 1 := by rw [div_lt_one (by positivity)]; exact hx
  refine QOU.Transcendental.GeometricSeriesLocatedCut.convergesTo_tsum_of_abs_le_geometric
    (C := 6 * (1 / (2 * π)) * |x| ^ s) hr0 hr1 fun m => ?_
  refine (abs_tailTerm_le s m (le_refl |x|)).trans (le_of_eq ?_)
  rw [pow_succ, pow_add, div_eq_mul_one_div |x|, mul_pow]
  ring

/-! ## Derivatives of the pieces -/

/-- `d/dy [c (−y)^{k+1}/(k+1)!] = −c (−y)^k/k!`. -/
theorem hasDerivAt_negPow (c : ℝ) (k : ℕ) (y : ℝ) :
    HasDerivAt (fun z => c * (-z) ^ (k + 1) / ((k + 1).factorial : ℝ))
      (-(c * (-y) ^ k / (k.factorial : ℝ))) y := by
  have h := (((hasDerivAt_neg' y).pow (k + 1)).const_mul c).div_const ((k + 1).factorial : ℝ)
  convert h using 1
  (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
  rw [Nat.factorial_succ, Nat.add_sub_cancel]
  have : (k.factorial : ℝ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero k
  push_cast
  field_simp

/-- Termwise derivative of the tail: `d/dy tailTerm (s+1) y m = −tailTerm s y m`. -/
theorem hasDerivAt_tailTerm (s m : ℕ) (y : ℝ) :
    HasDerivAt (fun z => tailTerm (s + 1) z m) (-tailTerm s y m) y :=
  hasDerivAt_negPow (zetaNeg m : ℝ) (m + s) y


/-- **Termwise derivative of the Bernoulli tail.** For `|x| < 2π`, `T_{s+1}'(x) = −T_s(x)`. -/
theorem hasDerivAt_tail (s : ℕ) (x : ℝ) (hx : |x| < 2 * π) :
    HasDerivAt (tail (s + 1)) (-tail s x) x := by
  have hpi : 0 < π := pi_pos
  set R := (|x| + 2 * π) / 2
  have hR0 : 0 ≤ R := by positivity
  have hxR : |x| < R := by simp only [R]; linarith
  have hR : R < 2 * π := by simp only [R]; linarith
  have h := hasDerivAt_tsum_of_isPreconnected (t := Ioo (-R) R) (y₀ := 0)
    (u := fun m : ℕ => 6 * (1 / (2 * π)) ^ (m + 1) * R ^ (m + s))
    (g := fun m y => tailTerm (s + 1) y m) (g' := fun m y => -tailTerm s y m)
    (summable_majorant s hR0 hR) isOpen_Ioo isPreconnected_Ioo
    (fun m y _ => hasDerivAt_tailTerm s m y)
    (fun m y hy => by
      rw [norm_neg, Real.norm_eq_abs]
      exact abs_tailTerm_le s m (abs_le.mpr ⟨hy.1.le, hy.2.le⟩))
    ⟨by linarith [abs_nonneg x], by linarith [abs_nonneg x]⟩
    (by simp only [tailTerm_succ_zero]; exact summable_zero)
    ⟨by linarith [neg_abs_le x], lt_of_le_of_lt (le_abs_self x) hxR⟩
  rw [tsum_neg] at h
  exact h

/-- The tail `T_{s+1}` is continuous at `0`, with value `0`. -/
theorem tendsto_tail (s : ℕ) : Tendsto (tail (s + 1)) (𝓝[>] 0) (𝓝 0) := by
  have hc := (hasDerivAt_tail s 0 (by rw [abs_zero]; positivity)).continuousAt
  have h0 : tail (s + 1) 0 = 0 := by simp [tail, tailTerm_succ_zero]
  have h := hc.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 0)); rwa [h0] at h


/-- **`T₀` is the Bernoulli generating function.** For `0 < x < 2π`,
`Σ_{m ≥ 0} ζ(−m) (−x)^m/m! = 1/(eˣ − 1) − 1/x`. -/
theorem hasSum_tailTerm_zero (x : ℝ) (hx : 0 < x) (hx2 : x < 2 * π) :
    HasSum (tailTerm 0 x) (1 / (Real.exp x - 1) - 1 / x) := by
  have hB := QOU.Archimedean.BernoulliInvExpSeries.hasSum_bernoulli_inv_exp_sub_one x hx hx2
  have hinj : Function.Injective (fun i : ℕ => 2 * i) := by
    intro a b hab; simp only at hab; omega
  have hzero : ∀ n ∉ Set.range (fun i : ℕ => 2 * i), tailTerm 0 x (n + 1) = 0 := by
    intro n hn
    obtain ⟨j, rfl⟩ : Odd n := by
      rcases Nat.even_or_odd n with ⟨j, rfl⟩ | h
      · exact absurd ⟨j, by simp only; ring⟩ hn
      · exact h
    unfold tailTerm zetaNeg
    rw [bernoulli_eq_bernoulli'_of_ne_one (by omega),
      bernoulli'_eq_zero_of_odd ⟨j + 1, by ring⟩ (by omega)]
    simp
  have h1 : HasSum (fun n => tailTerm 0 x (n + 1)) (1 / (Real.exp x - 1) - 1 / x + 1 / 2) := by
    refine (hinj.hasSum_iff hzero).mp ?_
    convert hB using 1
    (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
    funext i
    exact tailTerm_zero_odd x i
  refine (hasSum_nat_add_iff' 1).mp ?_
  convert h1 using 1
  (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
  simp [tailTerm, zetaNeg, bernoulli_one]
  ring

/-- `T₀(x) = 1/(eˣ − 1) − 1/x` on `(0, 2π)`. -/
theorem tail_zero_eq (x : ℝ) (hx : 0 < x) (hx2 : x < 2 * π) :
    tail 0 x = 1 / (Real.exp x - 1) - 1 / x :=
  (hasSum_tailTerm_zero x hx hx2).tsum_eq

/-- The logarithmic part at weight `n + 2`, in a form continuous at `0`. -/
theorem logPart_succ_succ_eq (n : ℕ) :
    logPart (n + 2) = fun z => (-1) ^ (n + 1) / ((n + 1).factorial : ℝ) *
      (z ^ (n + 1) * (harmonic (n + 1) : ℝ) - z ^ n * (z * Real.log z)) := by
  funext z
  rw [logPart, show n + 2 - 1 = n + 1 by omega, neg_pow]
  ring

/-- **Derivative of the logarithmic part.** For `y > 0`,
`d/dy [(−y)^{n+1}/(n+1)! (H_{n+1} − log y)] = −(−y)^n/n! (H_n − log y)`. -/
theorem hasDerivAt_logPart (n : ℕ) {y : ℝ} (hy : 0 < y) :
    HasDerivAt (logPart (n + 2)) (-logPart (n + 1) y) y := by
  have e1 : logPart (n + 2) = fun z => (-z) ^ (n + 1) / ((n + 1).factorial : ℝ) *
      ((harmonic (n + 1) : ℝ) - Real.log z) := by
    funext z; rw [logPart, show n + 2 - 1 = n + 1 by omega]
  have h := (((hasDerivAt_neg' y).pow (n + 1)).div_const ((n + 1).factorial : ℝ)).mul
    ((hasDerivAt_const y (harmonic (n + 1) : ℝ)).sub (hasDerivAt_log hy.ne'))
  rw [e1]
  convert h using 1
  (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
  rw [logPart, show n + 1 - 1 = n by omega, harmonic_succ, Nat.factorial_succ]
  simp only [Pi.sub_apply, Pi.pow_apply]
  have : (n.factorial : ℝ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero n
  push_cast
  field_simp
  ring

/-- **Derivative of the finite zeta part.** `d/dy zetaPart (n+2) = −zetaPart (n+1)`. -/
theorem hasDerivAt_zetaPart (n : ℕ) (y : ℝ) :
    HasDerivAt (zetaPart (n + 2)) (-zetaPart (n + 1) y) y := by
  have e : zetaPart (n + 2) = fun z =>
      (∑ k ∈ Finset.range n, zetaR (n + 1 - k) * (-z) ^ (k + 1) / ((k + 1).factorial : ℝ))
        + zetaR (n + 2) := by
    funext z
    rw [zetaPart, show n + 2 - 1 = n + 1 by omega, Finset.sum_range_succ']
    congr 1
    · refine Finset.sum_congr rfl (fun k _ => ?_)
      rw [show n + 2 - (k + 1) = n + 1 - k by omega]
    · simp
  have h := (HasDerivAt.fun_sum (u := Finset.range n)
    (A := fun k z => zetaR (n + 1 - k) * (-z) ^ (k + 1) / ((k + 1).factorial : ℝ))
    (fun k _ => hasDerivAt_negPow (zetaR (n + 1 - k)) k y)).add_const (zetaR (n + 2))
  rw [e]
  convert h using 1
  (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
  rw [zetaPart, show n + 1 - 1 = n by omega, ← Finset.sum_neg_distrib]

/-- **The jet recursion.** For `s = n + 2 ≥ 2` and `0 < y < 2π`, `J_{n+2}' = −J_{n+1}`. -/
theorem hasDerivAt_jet_succ_succ (n : ℕ) {y : ℝ} (hy : 0 < y) (hy2 : y < 2 * π) :
    HasDerivAt (jet (n + 2)) (-jet (n + 1) y) y := by
  have ht := hasDerivAt_tail (n + 1) y (by rw [abs_of_pos hy]; exact hy2)
  have h := ((hasDerivAt_logPart n hy).add (hasDerivAt_zetaPart n y)).add ht
  convert h using 1
  (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
  rw [jet]; ring

/-- `J_1(y) = −log y + T_1(y)`. -/
theorem jet_one_eq : jet 1 = fun y => -Real.log y + tail 1 y := by
  funext y; simp [jet, logPart, zetaPart]

/-- **The weight-one jet derivative.** For `0 < y < 2π`, `J_1'(y) = −1/(eʸ − 1)`. -/
theorem hasDerivAt_jet_one {y : ℝ} (hy : 0 < y) (hy2 : y < 2 * π) :
    HasDerivAt (jet 1) (-(1 / (Real.exp y - 1))) y := by
  have ht := hasDerivAt_tail 0 y (by rw [abs_of_pos hy]; exact hy2)
  have h := (hasDerivAt_log hy.ne').neg.add ht
  rw [jet_one_eq]
  convert h using 1
  (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
  rw [tail_zero_eq y hy hy2]; ring

/-- `J_{n+2}` is continuous at `0` with value `ζ(n+2)`, hence tends to it from the right. -/
theorem tendsto_jet (n : ℕ) : Tendsto (jet (n + 2)) (𝓝[>] 0) (𝓝 (zetaR (n + 2))) := by
  have hl : ContinuousAt (logPart (n + 2)) 0 := by
    rw [logPart_succ_succ_eq]
    have hml : ContinuousAt (fun x : ℝ => x * Real.log x) 0 := continuous_mul_log.continuousAt
    fun_prop (disch := assumption)
  have hz := (hasDerivAt_zetaPart n 0).continuousAt
  have ht := (hasDerivAt_tail (n + 1) 0 (by rw [abs_zero]; positivity)).continuousAt
  have hc : ContinuousAt (jet (n + 2)) 0 := (hl.add hz).add ht
  have h0 : jet (n + 2) 0 = zetaR (n + 2) := by
    have e1 : logPart (n + 2) 0 = 0 := by rw [logPart_succ_succ_eq]; simp
    have e2 : zetaPart (n + 2) 0 = zetaR (n + 2) := by
      rw [zetaPart, show n + 2 - 1 = n + 1 by omega, Finset.sum_range_succ']
      simp
    have e3 : tail (n + 2) 0 = 0 := by simp [tail, tailTerm_succ_zero]
    rw [jet, e1, e2, e3]; ring
  have h := hc.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 0)); rwa [h0] at h

/-! ## The polylogarithm side -/

/-- `Li₀(r) = r/(1 − r)` for `|r| < 1`. -/
theorem realPolylog_zero_eq {r : ℝ} (hr : |r| < 1) : realPolylog 0 r = r / (1 - r) := by
  have h := hasSum_pow_succ (K := ℝ) (x := r) (by rwa [Real.norm_eq_abs])
  rw [realPolylog]
  simp only [pow_zero, div_one]
  rw [h.tsum_eq, div_eq_mul_inv]

/-- `Li₁(r) = −log(1 − r)` for `|r| < 1`. -/
theorem realPolylog_one_eq {r : ℝ} (hr : |r| < 1) : realPolylog 1 r = -Real.log (1 - r) := by
  rw [← (Real.hasSum_pow_div_log_of_abs_lt_one hr).tsum_eq, realPolylog]
  congr 1; funext n; push_cast; ring

/-- `Li₀(e^{−x}) = 1/(eˣ − 1)` for `x > 0`. -/
theorem realPolylog_zero_exp_neg {x : ℝ} (hx : 0 < x) :
    realPolylog 0 (Real.exp (-x)) = 1 / (Real.exp x - 1) := by
  have hr0 : 0 < Real.exp (-x) := Real.exp_pos _
  have hr1 : Real.exp (-x) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  rw [realPolylog_zero_eq (by rw [abs_of_pos hr0]; exact hr1), Real.exp_neg]
  have h1 : 1 < Real.exp x := Real.one_lt_exp_iff.mpr hx
  have h2 : Real.exp x - 1 ≠ 0 := by linarith
  have h3 : Real.exp x ≠ 0 := (Real.exp_pos x).ne'
  field_simp

/-- **Derivative of `Li_{n+1}(e^{−x})`.** For `x > 0`,
`d/dx Li_{n+1}(e^{−x}) = −Li_n(e^{−x})`. -/
theorem hasDerivAt_polylog_exp_neg (n : ℕ) {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun y => realPolylog (n + 1) (Real.exp (-y)))
      (-realPolylog n (Real.exp (-x))) x := by
  have hr0 : 0 < Real.exp (-x) := Real.exp_pos _
  have hr1 : Real.exp (-x) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  have h := (hasDerivAt_realPolylog (s := n + 1) (by omega)
    (by rw [abs_of_pos hr0]; exact hr1) hr0.ne').comp x ((hasDerivAt_neg' x).exp)
  rw [Nat.add_sub_cancel] at h
  convert h using 1
  (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
  field_simp

/-- **Abel limit of `Li_s` at `1` along `e^{−x}`.** For `s ≥ 2`, `Li_s(e^{−x}) → ζ(s)` as
`x → 0⁺`. -/
theorem tendsto_polylog_exp_neg {s : ℕ} (hs : 2 ≤ s) :
    Tendsto (fun y => realPolylog s (Real.exp (-y))) (𝓝[>] 0) (𝓝 (zetaR s)) := by
  have hc : ContinuousOn (fun y => realPolylog s (Real.exp (-y))) (Ici 0) := by
    unfold realPolylog
    refine continuousOn_tsum (u := fun n : ℕ => 1 / ((n + 1 : ℕ) : ℝ) ^ s)
      (fun n => by fun_prop) (summable_one_div_succ_pow hs) (fun n y hy => ?_)
    have hy' : Real.exp (-y) ≤ 1 := by rw [Real.exp_le_one_iff]; simp at hy; linarith
    rw [Real.norm_eq_abs, abs_div, abs_pow, abs_of_pos (Real.exp_pos _),
      abs_of_pos (by positivity : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) ^ s)]
    exact div_le_div_of_nonneg_right (pow_le_one₀ (Real.exp_pos _).le hy') (by positivity)
  have h : Tendsto (fun y => realPolylog s (Real.exp (-y))) (𝓝[>] 0)
      (𝓝 (realPolylog s (Real.exp (-0)))) :=
    ((hc 0 self_mem_Ici).mono Ioi_subset_Ici_self).tendsto
  rwa [neg_zero, Real.exp_zero, realPolylog_one_right_eq_re hs] at h

/-! ## The expansion -/

/-- **The expansion at every weight, as an identity of functions on `(0, 2π)`.** For every
`n ≥ 0` and `0 < x < 2π`, `Li_{n+1}(e^{−x}) = J_{n+1}(x)`. -/
theorem realPolylog_exp_neg_eq_jet (n : ℕ) :
    ∀ x ∈ Ioo 0 (2 * π), realPolylog (n + 1) (Real.exp (-x)) = jet (n + 1) x := by
  have hpi : 0 < π := pi_pos
  induction n with
  | zero =>
    have e := QOU.Archimedean.BlochDefectJetAssembly.eq_zero_of_deriv_zero
      (f := fun y => realPolylog 1 (Real.exp (-y)) - jet 1 y) (f' := fun _ => 0) (b := 2 * π)
      (fun x hx => by
        have h := (hasDerivAt_polylog_exp_neg 0 hx.1).sub (hasDerivAt_jet_one hx.1 hx.2)
        rw [realPolylog_zero_exp_neg hx.1] at h
        convert h using 1; ring)
      (fun _ _ => rfl)
      (by
        have h := ((QOU.Archimedean.BlochDefectCalculus.tendsto_F2_sub_log).neg).sub
          (tendsto_tail 0)
        rw [neg_zero, sub_zero] at h
        refine h.congr' ?_
        filter_upwards [self_mem_nhdsWithin] with y (hy : 0 < y)
        have hr0 : 0 < Real.exp (-y) := Real.exp_pos _
        have hr1 : Real.exp (-y) < 1 := by rw [Real.exp_lt_one_iff]; linarith
        rw [realPolylog_one_eq (by rw [abs_of_pos hr0]; exact hr1), jet_one_eq,
          QOU.Archimedean.BlochDefectCalculus.F2]
        ring)
    intro x hx
    have := e x hx
    (try simp only at this)
    linarith
  | succ n ih =>
    have e := QOU.Archimedean.BlochDefectJetAssembly.eq_zero_of_deriv_zero
      (f := fun y => realPolylog (n + 2) (Real.exp (-y)) - jet (n + 2) y)
      (f' := fun y => -(realPolylog (n + 1) (Real.exp (-y)) - jet (n + 1) y)) (b := 2 * π)
      (fun x hx => by
        have h := (hasDerivAt_polylog_exp_neg (n + 1) hx.1).sub
          (hasDerivAt_jet_succ_succ n hx.1 hx.2)
        convert h using 1; ring)
      (fun x hx => by simp only [ih x hx, sub_self, neg_zero])
      (by
        have h := (tendsto_polylog_exp_neg (s := n + 2) (by omega)).sub (tendsto_jet n)
        rwa [sub_self] at h)
    intro x hx
    have := e x hx
    (try simp only at this)
    linarith

/-- **Exact expansion of `Li_s(e^{−x})` near `x = 0` (Wood (9.3)).** For every integer `s ≥ 1`
and every `0 < x < 2π`,

`Li_s(e^{−x}) = (−x)^{s−1}/(s−1)! (H_{s−1} − log x) + Σ_{k=0}^{s−2} ζ(s−k)(−x)^k/k!
  + Σ_{m ≥ 0} ζ(−m)(−x)^{m+s}/(m+s)!`,

stated as: the Bernoulli tail `Σ_m ζ(−m)(−x)^{m+s}/(m+s)!`, with `ζ(−m) = (−1)^m B_{m+1}/(m+1)`,
sums exactly to `Li_s(e^{−x})` minus the logarithmic term and the finite zeta sum. -/
theorem hasSum_realPolylog_exp_neg {s : ℕ} (hs : 1 ≤ s) {x : ℝ} (hx : 0 < x)
    (hx2 : x < 2 * π) :
    HasSum (fun m : ℕ => (zetaNeg m : ℝ) * (-x) ^ (m + s) / ((m + s).factorial : ℝ))
      (realPolylog s (Real.exp (-x))
        - (-x) ^ (s - 1) / ((s - 1).factorial : ℝ) * ((harmonic (s - 1) : ℝ) - Real.log x)
        - ∑ k ∈ Finset.range (s - 1), zetaR (s - k) * (-x) ^ k / (k.factorial : ℝ)) := by
  obtain ⟨n, rfl⟩ : ∃ n, s = n + 1 := ⟨s - 1, by omega⟩
  have hpi : 0 < π := pi_pos
  have hsum : Summable (tailTerm (n + 1) x) := by
    refine Summable.of_norm_bounded (summable_majorant (n + 1) (abs_nonneg x)
      (by rw [abs_of_pos hx]; exact hx2)) (fun m => ?_)
    rw [Real.norm_eq_abs]; exact abs_tailTerm_le (n + 1) m le_rfl
  have hE := realPolylog_exp_neg_eq_jet n x ⟨hx, hx2⟩
  rw [hE, jet]
  have : logPart (n + 1) x + zetaPart (n + 1) x + tail (n + 1) x
      - (-x) ^ (n + 1 - 1) / ((n + 1 - 1).factorial : ℝ) *
          ((harmonic (n + 1 - 1) : ℝ) - Real.log x)
      - ∑ k ∈ Finset.range (n + 1 - 1), zetaR (n + 1 - k) * (-x) ^ k / (k.factorial : ℝ)
      = tail (n + 1) x := by
    rw [logPart, zetaPart]; ring
  rw [this]
  exact hsum.hasSum

/-- **The same expansion, with the tail in explicit Bernoulli numbers.** For `s ≥ 1`,
`0 < x < 2π`, `Σ_{m ≥ 0} (−1)^s B_{m+1} x^{m+s}/((m+1)(m+s)!)` sums to
`Li_s(e^{−x}) − (−x)^{s−1}/(s−1)! (H_{s−1} − log x) − Σ_{k=0}^{s−2} ζ(s−k)(−x)^k/k!`. -/
theorem hasSum_realPolylog_exp_neg_bernoulli {s : ℕ} (hs : 1 ≤ s) {x : ℝ} (hx : 0 < x)
    (hx2 : x < 2 * π) :
    HasSum (fun m : ℕ => (-1) ^ s * (bernoulli (m + 1) : ℝ) /
        (((m : ℝ) + 1) * ((m + s).factorial : ℝ)) * x ^ (m + s))
      (realPolylog s (Real.exp (-x))
        - (-x) ^ (s - 1) / ((s - 1).factorial : ℝ) * ((harmonic (s - 1) : ℝ) - Real.log x)
        - ∑ k ∈ Finset.range (s - 1), zetaR (s - k) * (-x) ^ k / (k.factorial : ℝ)) := by
  convert hasSum_realPolylog_exp_neg hs hx hx2 using 1
  (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
  funext m
  have hm : (-1 : ℝ) ^ (m * 2) = 1 := Even.neg_one_pow ⟨m, by ring⟩
  have hF : ((m + s).factorial : ℝ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero _
  rw [zetaNeg, neg_pow x, pow_add (-1 : ℝ)]
  push_cast
  field_simp
  linear_combination (-(bernoulli (m + 1) : ℝ)) * hm


end BernoulliJet
end Polylog
