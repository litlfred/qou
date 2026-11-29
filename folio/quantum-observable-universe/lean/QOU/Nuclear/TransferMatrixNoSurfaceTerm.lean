import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Observations.QCltMarkovCumulantSlopeSharp

/-!
# QOU.Nuclear.TransferMatrixNoSurfaceTerm — a 1D transfer matrix gives volume + boundary, no surface

Route E of the nucleus A ≥ 5 portfolio (`docs/audits/2026-11-29-nucleus-routes-formalised.md`).

## 1. Dominant eigenvalue

`log_spectral_sum_sub_tendsto`: if `Z_A = Σ_i c_i λ_i^A` (the spectral form of `⟨u|T^A|v⟩` or of
`tr T^A` for a diagonalisable transfer matrix `T`) with one index `i₀` such that `λ_{i₀} > 0`,
`c_{i₀} > 0` and `|λ_i| < λ_{i₀}` for `i ≠ i₀`, then

  `ln Z_A − A·ln λ_{i₀} → ln c_{i₀}`,

i.e. `ln Z_A = A·f + g + o(1)` with `f = ln λ_{i₀}` and `g = ln c_{i₀}`.

## 2. No surface term

`no_surface_term`: if `u_A = f·A + g + o(1)` and also `u_A = a·A − b·A^{2/3} + c + o(1)`, then
`b = 0` (and `a = f`). So a translation-invariant 1D word, whose log trace has the form of §1,
carries **no** `A^{2/3}` term in `L_A` and no `A^{−1/3}` term in `L_A/A`
(`spectral_no_surface_term`).

## 3. The q-CLT form of the same statement

`kap_affine_sharp` (merged, `QCltMarkovCumulantSlopeSharp`): every cumulant `κ_r(S_n)` of the
Markov-tower generator sum is affine in `n` for `n ≥ ⌊r/2⌋ − 1`. Hence every **finite** weighted
cumulant sum — a truncation of the cumulant expansion of `ln τ_n(exp(−βS_n))` — is affine in `n`
from `n ≥ R/2` on (`cumulantSum_affine`), and over `ℝ` it has no `n^{2/3}` term
(`cumulantSum_no_surface_term`). Passing from the truncations to the full log needs a
convergence statement that is not proved here (the Berry–Esseen files control the distribution,
not the log-mgf); the exact affinity of every truncation is what is proved.
-/

namespace QOU.Nuclear.TransferMatrixNoSurfaceTerm

open Filter Topology Finset

/-! ## 1. Dominant eigenvalue -/

/-- **Spectral sum with a dominant term.** `Z_A / λ₀^A → c₀`. -/
theorem spectral_ratio_tendsto {m : ℕ} (c lam : Fin m → ℝ) (i₀ : Fin m) (hlam : 0 < lam i₀)
    (hdom : ∀ i, i ≠ i₀ → |lam i| < lam i₀) :
    Tendsto (fun A : ℕ => (∑ i, c i * lam i ^ A) / lam i₀ ^ A) atTop (𝓝 (c i₀)) := by
  have hterm : ∀ i, Tendsto (fun A : ℕ => c i * (lam i / lam i₀) ^ A) atTop
      (𝓝 (if i = i₀ then c i₀ else 0)) := by
    intro i
    split_ifs with h
    · subst h
      simp [div_self hlam.ne']
    · have hr : |lam i / lam i₀| < 1 := by
        rw [abs_div, abs_of_pos hlam, div_lt_one hlam]
        exact hdom i h
      simpa using (tendsto_pow_atTop_nhds_zero_of_abs_lt_one hr).const_mul (c i)
  have hsum := tendsto_finset_sum (s := (univ : Finset (Fin m))) fun i _ => hterm i
  simp only [Finset.sum_ite_eq', Finset.mem_univ, if_true] at hsum
  refine hsum.congr fun A => ?_
  rw [Finset.sum_div]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [div_pow, mul_div_assoc]

/-- **`ln Z_A = A·ln λ₀ + ln c₀ + o(1)`.** -/
theorem log_spectral_sum_sub_tendsto {m : ℕ} (c lam : Fin m → ℝ) (i₀ : Fin m) (hlam : 0 < lam i₀)
    (hc : 0 < c i₀) (hdom : ∀ i, i ≠ i₀ → |lam i| < lam i₀) :
    Tendsto (fun A : ℕ => Real.log (∑ i, c i * lam i ^ A) - A * Real.log (lam i₀)) atTop
      (𝓝 (Real.log (c i₀))) := by
  have hr := spectral_ratio_tendsto c lam i₀ hlam hdom
  have hlog := (Real.continuousAt_log hc.ne').tendsto.comp hr
  have hev : ∀ᶠ A : ℕ in atTop, (∑ i, c i * lam i ^ A) / lam i₀ ^ A ≠ 0 :=
    hr.eventually_ne hc.ne'
  refine (hlog.congr' ?_)
  filter_upwards [hev] with A hA
  have hp : lam i₀ ^ A ≠ 0 := pow_ne_zero _ hlam.ne'
  have hZ : (∑ i, c i * lam i ^ A) ≠ 0 := by
    intro h; apply hA; rw [h, zero_div]
  simp only [Function.comp]
  rw [Real.log_div hZ hp, Real.log_pow]

/-! ## 2. No surface term -/

/-- **An `o(1)`-affine sequence has no `A^{2/3}` term.** If, for all large `A`,
`f·A + g + ε_A = a·A − b·A^{2/3} + c + η_A` with `ε, η → 0`, then `a = f` and `b = 0`. -/
theorem no_surface_term (f g a b c : ℝ) (ε η : ℕ → ℝ) (hε : Tendsto ε atTop (𝓝 0))
    (hη : Tendsto η atTop (𝓝 0))
    (h : ∀ᶠ A : ℕ in atTop, f * A + g + ε A = a * A - b * (A : ℝ) ^ ((2 : ℝ) / 3) + c + η A) :
    a = f ∧ b = 0 := by
  have hpow : Tendsto (fun A : ℕ => (A : ℝ) ^ (-(1 : ℝ) / 3)) atTop (𝓝 0) := by
    have := (tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 1 / 3)).comp
      tendsto_natCast_atTop_atTop
    refine this.congr fun A => ?_
    simp [neg_div]
  have hinv : Tendsto (fun A : ℕ => (1 : ℝ) / A) atTop (𝓝 0) := tendsto_one_div_atTop_nhds_zero_nat
  have hrest : Tendsto (fun A : ℕ => g - c + ε A - η A) atTop (𝓝 (g - c)) := by
    simpa using ((tendsto_const_nhds (x := g - c)).add hε).sub hη
  have hdiv : Tendsto (fun A : ℕ => b * (A : ℝ) ^ (-(1 : ℝ) / 3) + (g - c + ε A - η A) * (1 / A))
      atTop (𝓝 0) := by
    simpa using (hpow.const_mul b).add (hrest.mul hinv)
  have hid : ∀ᶠ A : ℕ in atTop,
      b * (A : ℝ) ^ (-(1 : ℝ) / 3) + (g - c + ε A - η A) * (1 / A) = a - f := by
    filter_upwards [h, eventually_gt_atTop 0] with A hA hA0
    have hA' : (0 : ℝ) < A := by exact_mod_cast hA0
    have hsplit : (A : ℝ) ^ ((2 : ℝ) / 3) = A * (A : ℝ) ^ (-(1 : ℝ) / 3) := by
      rw [show (2 : ℝ) / 3 = 1 + (-(1 : ℝ) / 3) by norm_num, Real.rpow_add hA', Real.rpow_one]
    rw [hsplit] at hA
    field_simp
    linarith
  have haf : a - f = 0 :=
    tendsto_nhds_unique (tendsto_const_nhds.congr' (hid.mono fun _ h => h.symm)) hdiv
  refine ⟨by linarith, ?_⟩
  by_contra hb
  have hgrow : Tendsto (fun A : ℕ => (A : ℝ) ^ ((2 : ℝ) / 3)) atTop atTop :=
    (tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 2 / 3)).comp tendsto_natCast_atTop_atTop
  have heq : ∀ᶠ A : ℕ in atTop, -(g - c + ε A - η A) / b = (A : ℝ) ^ ((2 : ℝ) / 3) := by
    filter_upwards [h] with A hA
    rw [div_eq_iff hb]
    have : a = f := by linarith
    subst this
    linarith
  exact not_tendsto_nhds_of_tendsto_atTop hgrow _ ((hrest.neg.div_const b).congr' heq)

/-- **A dominant-eigenvalue log trace has no surface term.** -/
theorem spectral_no_surface_term {m : ℕ} (c lam : Fin m → ℝ) (i₀ : Fin m) (hlam : 0 < lam i₀)
    (hc : 0 < c i₀) (hdom : ∀ i, i ≠ i₀ → |lam i| < lam i₀) (a b c' : ℝ) (η : ℕ → ℝ)
    (hη : Tendsto η atTop (𝓝 0))
    (h : ∀ A : ℕ, Real.log (∑ i, c i * lam i ^ A) = a * A - b * (A : ℝ) ^ ((2 : ℝ) / 3) + c' + η A) :
    a = Real.log (lam i₀) ∧ b = 0 := by
  have ht := log_spectral_sum_sub_tendsto c lam i₀ hlam hc hdom
  set ε : ℕ → ℝ := fun A => Real.log (∑ i, c i * lam i ^ A) - A * Real.log (lam i₀)
    - Real.log (c i₀) with hεdef
  have hε : Tendsto ε atTop (𝓝 0) := by
    have := ht.sub_const (Real.log (c i₀))
    simpa [hεdef] using this
  exact no_surface_term (Real.log (lam i₀)) (Real.log (c i₀)) a b c' ε η hε hη
    (Eventually.of_forall fun A => by rw [← h A]; simp only [hεdef]; ring)

/-- Non-vacuity of §1: two eigenvalues `2 > |−1|`, weights `3, 5`. -/
example : Tendsto (fun A : ℕ => Real.log (∑ i : Fin 2, ![3, 5] i * ![2, -1] i ^ A)
    - A * Real.log (![2, -1] (0 : Fin 2))) atTop (𝓝 (Real.log (![3, 5] (0 : Fin 2)))) :=
  log_spectral_sum_sub_tendsto _ _ 0 (by norm_num) (by norm_num) (by
    intro i hi
    fin_cases i
    · exact absurd rfl hi
    · norm_num)

/-! ## 3. The q-CLT form -/

section QClt

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovCumulantsGeneral
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantSlopeSharp

variable {K : Type*} [Field K] {δ ε : K} (T : MarkovTower δ ε)

/-- **Every finite weighted cumulant sum is affine in `n`** for `n + 1 ≥ R/2`. -/
theorem cumulantSum_affine (R : ℕ) (w : ℕ → K) :
    ∃ f g : K, ∀ n : ℕ, R / 2 ≤ n + 1 →
      ∑ r ∈ range (R + 1), w r * kap (mom T n) r = n * f + g := by
  induction R with
  | zero =>
    obtain ⟨c, d, h⟩ := kap_affine_sharp T 0
    exact ⟨w 0 * c, w 0 * d, fun n _ => by
      rw [Finset.sum_range_one, h n (by omega)]; ring⟩
  | succ R ih =>
    obtain ⟨f, g, hfg⟩ := ih
    obtain ⟨c, d, h⟩ := kap_affine_sharp T (R + 1)
    refine ⟨f + w (R + 1) * c, g + w (R + 1) * d, fun n hn => ?_⟩
    rw [Finset.sum_range_succ, hfg n (by omega), h n (by omega)]
    ring

end QClt

/-- **Over `ℝ`, a truncated cumulant sum has no `n^{2/3}` term.** -/
theorem cumulantSum_no_surface_term {δ ε : ℝ}
    (T : QOU.MathlibExt.TemperleyLiebMarkov.MarkovTower δ ε) (R : ℕ) (w : ℕ → ℝ)
    (a b c : ℝ) (η : ℕ → ℝ) (hη : Tendsto η atTop (𝓝 0))
    (h : ∀ n : ℕ, R / 2 ≤ n + 1 →
      ∑ r ∈ range (R + 1), w r *
          QOU.Observations.QCltMarkovCumulantsAllOrders.kap
            (QOU.Observations.QCltMarkovCumulantsGeneral.mom T n) r
        = a * n - b * (n : ℝ) ^ ((2 : ℝ) / 3) + c + η n) :
    b = 0 := by
  obtain ⟨f, g, hfg⟩ := cumulantSum_affine T R w
  refine (no_surface_term f g a b c (fun _ => 0) η tendsto_const_nhds hη ?_).2
  filter_upwards [eventually_ge_atTop (R / 2)] with n hn
  rw [add_zero, ← h n (by omega), hfg n (by omega)]
  ring

end QOU.Nuclear.TransferMatrixNoSurfaceTerm
