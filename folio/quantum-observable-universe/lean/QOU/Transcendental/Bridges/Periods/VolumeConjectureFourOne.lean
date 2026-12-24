import QOU.Transcendental.Bridges.Exponential.CosRootOfUnity
import QOU.Transcendental.Bridges.Exponential.Exp
import QOU.Transcendental.Bridges.Periods.Pi
import QOU.Transcendental.Bridges.Periods.ClausenPiThird
import QOU.Transcendental.Realisation.CutOrderRealisation
import QOU.Transcendental.Realisation.PolynomialCutRealisation
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

/-!
# QOU.Transcendental.Bridges.Periods.VolumeConjectureFourOne — the 4₁ volume conjecture holds on cuts

Bean `qou-tnz2`; owner rulings 2026-12-04 (21:01Z "Adopt all families as drafted";
21:56Z algebraic numbers reach the real place by root isolation). Periods family.
Only another bridge or the root imports this file.

Human statements:
* `realise_kashaevCut`: *for `N ≥ 4` the cut `kashaevCut N` (the integer polynomial
  `kashaevPoly N` at the root-isolation cut of `cos(2π/N)`) has real point
  `J_N(4₁) = Σ_{k<N} ∏_{j≤k} (2 − 2cos(2πj/N))`*;
* `volumeConjectureFourOneCut`: **the 4₁ volume conjecture in cut form is a theorem**:
  for rationals `0 < a`, `0 < b` with `2πa < Vol(4₁) < 2πb` (witnessed on probe boxes
  of `(π, S)`), eventually `exp(Na) < J_N(4₁) < exp(Nb)` by rational probes.

It is derived from the proved real limit `(2π/N) log J_N → Vol(4₁)`
(`QOU.Knot.FigureEightVolume.tendsto_log_kashaev_vol`), with the bridges
`π = value piStep`, `Vol(4₁) = 2Cl₂(π/3) = √3·value clausenThirdStep`,
`exp x = value (expStep x)` and `realise (cosCut N) = cos(2π/N)`.

Archimedean step: T2 volumeConjectureFourOneCut

No `sorry`, no axiom, no `[Coev]`, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.VolumeConjectureFourOne

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.ExpStep
open QOU.Core.PolynomialCut QOU.Core.AlgebraicRootCut QOU.Core.VolumeConjectureCuts
open QOU.Core.PeriodConjectureCuts QOU.Core.PeriodTranscendenceCuts
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation
open QOU.Transcendental.Realisation.CutOrderRealisation
open QOU.Transcendental.Realisation.PolynomialCutRealisation
open QOU.Transcendental.Bridges.Exponential.CosRootOfUnity
open QOU.Knot.FigureEightVolume Polynomial Real Filter

/-- **`kashaevCut N` names `J_N(4₁)`.** -/
theorem realise_kashaevCut (N : ℕ) (hN : 4 ≤ N) :
    realise (kashaevCut N) (kashaevCut_located N) = kashaev N := by
  have h := realise_polyCut (kashaevPoly N) (cosCut N) (rootCut_located _ (cosLeft_le_one N))
  rw [realise_cosCut N hN] at h
  refine h.trans ?_
  rw [kashaev_eq_sum, kashaevPoly, Polynomial.map_sum, eval_finset_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Polynomial.map_prod, eval_prod, kashaevProd]
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [Polynomial.map_sub, Polynomial.map_mul, Chebyshev.map_T, eval_sub, eval_mul,
    Chebyshev.T_real_cos]
  simp only [Polynomial.map_ofNat, eval_ofNat, Int.cast_natCast]
  ring_nf

theorem realise_expCut (x : ℚ) :
    realise (expStep x).realCut (expStep x).located = Real.exp x :=
  (QOU.Transcendental.Bridges.Exponential.Exp.exp_eq_value x).symm

/-- `Vol(4₁) = √3 · S` with `S` the real point of `clausenThirdCut`. -/
theorem vol_eq (h : clausenThirdCut.Located) :
    VOL_4_1 = √3 * realise clausenThirdCut h := by
  have e : VOL_4_1 = QOU.Transcendental.Volumes.volFigureEightSeries := by
    rw [VOL_4_1, QOU.Transcendental.Volumes.volFigureEightSeries,
      QOU.Transcendental.Volumes.clausenPiThird, ClausenFunctionMathlibFiller.Cl_2]
    congr 1; congr 1; funext k; ring_nf
  rw [e, QOU.Transcendental.Bridges.Periods.ClausenPiThird.volFigureEightSeries_eq]
  rfl

theorem vol_nonneg : 0 ≤ VOL_4_1 := by
  refine ge_of_tendsto tendsto_log_kashaev_vol (Filter.eventually_atTop.mpr ⟨1, fun N hN => ?_⟩)
  have := kashaev_ge_one N hN
  have : 0 ≤ Real.log (kashaev N) := Real.log_nonneg this
  positivity

/-- The real value of `volAbove t` at `(π, S)` is `3S² − 4t²π²`. -/
theorem evalR_volAbove (t : ℚ) (h : ∀ i, (![piCut, clausenThirdCut] i).Located) :
    evalR (volAbove t) (realiseTuple ![piCut, clausenThirdCut] h) =
      3 * realise clausenThirdCut (h 1) ^ 2 - 4 * (t : ℝ) ^ 2 * realise piCut (h 0) ^ 2 := by
  simp only [evalR, volAbove, MvPolynomial.eval_map, MvPolynomial.eval₂_sub,
    MvPolynomial.eval₂_mul, MvPolynomial.eval₂_C, MvPolynomial.eval₂_pow, MvPolynomial.eval₂_X,
    realiseTuple]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, eq_ratCast]
  push_cast; ring

/-- **The 4₁ volume conjecture, cut form, is a theorem.** -/
theorem volumeConjectureFourOneCut : VolumeConjectureFourOneCut := by
  intro a b ha hb hA hB
  have h : ∀ i, (![piCut, clausenThirdCut] i).Located := fun i => by
    fin_cases i
    · exact piCut_located
    · exact clausenThirdCut_located
  have hpi : realise piCut (h 0) = π := (QOU.Transcendental.Bridges.Periods.Pi.pi_eq_value).symm
  have hV := vol_eq (h 1)
  have hV0 := vol_nonneg
  have h3 : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hA' := evalR_pos_of_polyPos _ _ h hA
  rw [evalR_volAbove, hpi] at hA'
  have hB' := evalR_pos_of_polyPos _ _ h hB
  rw [show evalR (-volAbove b) = fun x => -evalR (volAbove b) x from by
    funext x; simp [evalR]] at hB'
  simp only at hB'
  rw [evalR_volAbove, hpi] at hB'
  have ha' : (0 : ℝ) < a := by exact_mod_cast ha
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  -- `2πa < Vol < 2πb`
  have hlo : 2 * π * a < VOL_4_1 := by
    have hsq : (2 * π * a) ^ 2 < VOL_4_1 ^ 2 := by
      simp only [hV, mul_pow, h3]; nlinarith
    exact lt_of_pow_lt_pow_left₀ 2 hV0 hsq
  have hhi : VOL_4_1 < 2 * π * b := by
    have hsq : VOL_4_1 ^ 2 < (2 * π * b) ^ 2 := by
      simp only [hV, mul_pow, h3]; nlinarith
    exact lt_of_pow_lt_pow_left₀ 2 (by positivity) hsq
  have hev := (tendsto_log_kashaev_vol.eventually (Ioo_mem_nhds hlo hhi))
  obtain ⟨N₀, hN₀⟩ := Filter.eventually_atTop.mp hev
  refine ⟨max N₀ 4, fun N hN => ?_⟩
  have hN4 : 4 ≤ N := le_trans (le_max_right _ _) hN
  obtain ⟨l1, l2⟩ := hN₀ N (le_trans (le_max_left _ _) hN)
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  have hJ : 0 < kashaev N := lt_of_lt_of_le one_pos (kashaev_ge_one N (by omega))
  have hc : 0 < 2 * π / (N : ℝ) := by positivity
  have hla : (N : ℝ) * a < Real.log (kashaev N) := by
    have : 2 * π / N * (N * a) < 2 * π / N * Real.log (kashaev N) := by
      have e : 2 * π / N * (N * a) = 2 * π * a := by field_simp
      rw [e]; exact l1
    exact lt_of_mul_lt_mul_left this hc.le
  have hlb : Real.log (kashaev N) < (N : ℝ) * b := by
    have : 2 * π / N * Real.log (kashaev N) < 2 * π / N * (N * b) := by
      have e : 2 * π / N * (N * b) = 2 * π * b := by field_simp
      rw [e]; exact l2
    exact lt_of_mul_lt_mul_left this hc.le
  constructor
  · apply cutLt_of_realise_lt _ _ (expStep _).located (kashaevCut_located N)
    rw [realise_expCut, realise_kashaevCut N hN4]
    push_cast
    exact (Real.lt_log_iff_exp_lt hJ).mp hla
  · apply cutLt_of_realise_lt _ _ (kashaevCut_located N) (expStep _).located
    rw [realise_expCut, realise_kashaevCut N hN4]
    push_cast
    exact (Real.log_lt_iff_lt_exp hJ).mp hlb

end QOU.Transcendental.Bridges.Periods.VolumeConjectureFourOne
