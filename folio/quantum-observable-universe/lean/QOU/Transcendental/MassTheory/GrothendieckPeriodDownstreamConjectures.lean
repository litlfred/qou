import QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.MassTheory.SingleVolumeIrrationality
import QOU.MassTheory.BorelZagierQouVolumes
import BraidKnotOctonion.BringFigureEightDepth2Witness
import BraidKnotOctonion.BringTrilogDepth3Witness
import QOU.Observations.QouInfraDischargesGoncharovZeta5
import QOU.Observations.Conjectures
import QOU.Core.GrothendieckPeriodDownstreamConjectures

/-!
# `QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures` — Downstream QOU Conjectures Contingent on GPC & Schanuel (`qou-cv7z`): the archimedean step

The algebraic part of this module lives in `QOU.Core.GrothendieckPeriodDownstreamConjectures` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `gpc_all_three_qou_volumes_transcendental` (kept with it, because their statements or proofs are analytic or use it: `hyperbolicVolumeIndependenceOfGPC`, `singleVolumeIrrationalOfGPC`, `borelZagierQOUOfGPC`, `singleVolumeIrrationalityOfGPC`, `borelZagierQouVolumesOfGPC`, `gpc_four_periods_qLinearIndependent`, `bringFigureEightDepth2_grouplike_transcendental_of_gpc`, `kashaevSurreal_volume_transcendental_of_gpc`, `schanuel_torsion_log_transcendental`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T3 gpc_all_three_qou_volumes_transcendental
-/

namespace QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures

open MotivicPeriodFiltration
open QOU.Core.GrothendieckPeriod
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky
open QOU.BraidKnot
open QOU.AppendixSurreals
open scoped BigOperators

/-- **Conditional Discharge of `HyperbolicVolumeIndependence` (`conj:hyperbolic-volume-transcendence`, `0 sorry`):**
Under `[GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi vol_4_1 catalan_G vol_5_2)]`,
the three QOU volumes `(vol_4_1, vol_5_2, vol_B3 = 8 * catalan_G)` have zero non-trivial polynomial
relations over `ℚ`. -/
def hyperbolicVolumeIndependenceOfGPC
    [h : GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol_4_1 catalan_G vol_5_2)] :
    HyperbolicVolumeIndependence where
  no_relation S f hsupp hsum ijk := by
    by_cases hmem : ijk ∈ S
    · let P : MvPolynomial (Fin 4) ℚ :=
        ∑ u ∈ S, MvPolynomial.monomial (expTripleToFin4 u) (f u * (8 : ℚ) ^ u.2.2)
      have hP_eval : MvPolynomial.aeval ![Real.pi, vol_4_1, catalan_G, vol_5_2] P = 0 := by
        simp only [P, map_sum, MvPolynomial.aeval_monomial, Algebra.algebraMap_eq_smul_one]
        rw [← hsum]
        refine Finset.sum_congr rfl fun u _ => ?_
        rw [Finsupp.prod_pow]
        unfold vol_B3
        simp only [Fin.prod_univ_four, expTripleToFin4, Finsupp.equivFunOnFinite_symm_apply_toFun,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
          Matrix.head_cons, Matrix.tail_cons, Rat.smul_def, mul_one, pow_zero, one_mul]
        push_cast
        ring
      have hP0 : P = 0 :=
        (algebraicIndependent_iff.mp h.periods_algebraically_independent) P hP_eval
      have hc := congrArg (MvPolynomial.coeff (expTripleToFin4 ijk)) hP0
      simp only [P, MvPolynomial.coeff_sum, MvPolynomial.coeff_monomial,
        MvPolynomial.coeff_zero] at hc
      rw [Finset.sum_eq_single ijk] at hc
      · simp only [if_true] at hc
        have h8_ne : (8 : ℚ) ^ ijk.2.2 ≠ 0 := pow_ne_zero _ (by norm_num)
        exact (mul_eq_zero.mp hc).resolve_right h8_ne
      · intro u _ hu_ne
        exact if_neg (fun heq => hu_ne (expTripleToFin4_injective heq))
      · intro habs
        exact False.elim (habs hmem)
    · exact hsupp ijk hmem

/-- **Conditional Discharge of `SingleVolumeIrrational` (`0 sorry`):** -/
def singleVolumeIrrationalOfGPC
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol_4_1 catalan_G vol_5_2)] :
    QOU.Archimedean.SingleVolumeIrrational := by
  letI : HyperbolicVolumeIndependence := hyperbolicVolumeIndependenceOfGPC
  exact implies_single_irrational

/-- **Conditional Discharge of `BorelZagierQOU` (`0 sorry`):** -/
def borelZagierQOUOfGPC
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol_4_1 catalan_G vol_5_2)] :
    BorelZagierQOU := by
  letI : HyperbolicVolumeIndependence := hyperbolicVolumeIndependenceOfGPC
  exact implies_borel_zagier

/-- **All Three QOU Volumes (`vol_4_1`, `vol_5_2`, `vol_B3 = 8 * catalan_G`) Are Transcendental under GPC:** -/
theorem gpc_all_three_qou_volumes_transcendental
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol_4_1 catalan_G vol_5_2)] :
    Transcendental ℚ vol_4_1 ∧
    Transcendental ℚ vol_5_2 ∧
    Transcendental ℚ vol_B3 := by
  obtain ⟨_, _, h41, hG, h52⟩ :=
    gpc_four_knot_periods_independent_and_transcendental Real.pi vol_4_1 catalan_G vol_5_2
  refine ⟨h41, h52, ?_⟩
  intro halg
  apply hG
  have hmul : IsAlgebraic ℚ (algebraMap ℚ ℝ (1 / 8) * vol_B3) :=
    (isAlgebraic_algebraMap (1 / 8)).mul halg
  have heq : algebraMap ℚ ℝ (1 / 8) * vol_B3 = catalan_G := by
    unfold vol_B3
    rw [map_div₀, map_one, map_ofNat]
    ring
  rwa [heq] at hmul

/-- **Conditional Discharge of `SingleVolumeIrrationality` (`cj21f`, `0 sorry`):** -/
noncomputable def singleVolumeIrrationalityOfGPC
    (vol41 catalanG vol52 : ℝ)
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol41 catalanG vol52)] :
    SingleVolumeIrrationality where
  vol41 := vol41
  vol52 := vol52
  volBorromean := 8 * catalanG
  vol41_irrational :=
    irrational_of_transcendental_rat
      (gpc_four_knot_periods_independent_and_transcendental Real.pi vol41 catalanG vol52).2.2.1
  vol52_irrational :=
    irrational_of_transcendental_rat
      (gpc_four_knot_periods_independent_and_transcendental Real.pi vol41 catalanG vol52).2.2.2.2
  volBorromean_irrational := by
    apply irrational_of_transcendental_rat
    intro halg
    have hG := (gpc_four_knot_periods_independent_and_transcendental Real.pi vol41 catalanG vol52).2.2.2.1
    apply hG
    have hmul : IsAlgebraic ℚ (algebraMap ℚ ℝ (1 / 8) * (8 * catalanG)) :=
      (isAlgebraic_algebraMap (1 / 8)).mul halg
    have heq : algebraMap ℚ ℝ (1 / 8) * (8 * catalanG) = catalanG := by
      rw [map_div₀, map_one, map_ofNat]
      ring
    rwa [heq] at hmul

/-- **Conditional Discharge of `BorelZagierQouVolumes` (`cj2d5`, `0 sorry`) + 4-Period `ℚ`-Linear Independence:** -/
noncomputable def borelZagierQouVolumesOfGPC
    (vol41 catalanG vol52 : ℝ)
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol41 catalanG vol52)] :
    BorelZagierQouVolumes where
  vol41 := vol41
  vol52 := vol52
  volBorromean := 8 * catalanG
  qLinearIndependent a b c hrel := by
    have halg4 : AlgebraicIndependent ℚ ![Real.pi, vol41, catalanG, vol52] :=
      (gpc_four_knot_periods_independent_and_transcendental Real.pi vol41 catalanG vol52).1
    have hlin := (linearIndependent_fintype_iff ![Real.pi, vol41, catalanG, vol52]).mp
      (linearIndependent_of_algebraicIndependent halg4)
    let coeff : Fin 4 → ℚ := ![0, a, 8 * c, b]
    have hsum : ∑ i : Fin 4, coeff i • (![Real.pi, vol41, catalanG, vol52] i) = 0 := by
      simp only [Fin.sum_univ_four, coeff, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        Rat.smul_def]
      push_cast
      linarith
    have ha : a = 0 := by simpa [coeff] using hlin coeff hsum 1
    have h8c : 8 * c = 0 := by simpa [coeff] using hlin coeff hsum 2
    have hb : b = 0 := by simpa [coeff] using hlin coeff hsum 3
    exact ⟨ha, hb, (mul_eq_zero.mp h8c).resolve_left (by norm_num)⟩

theorem gpc_four_periods_qLinearIndependent
    (vol41 catalanG vol52 : ℝ)
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol41 catalanG vol52)] :
    LinearIndependent ℚ ![Real.pi, vol41, vol52, 8 * catalanG] := by
  have halg4 : AlgebraicIndependent ℚ ![Real.pi, vol41, catalanG, vol52] :=
    (gpc_four_knot_periods_independent_and_transcendental Real.pi vol41 catalanG vol52).1
  have hlin := (linearIndependent_fintype_iff ![Real.pi, vol41, catalanG, vol52]).mp
    (linearIndependent_of_algebraicIndependent halg4)
  rw [linearIndependent_fintype_iff]
  intro c hc i₀
  let coeff : Fin 4 → ℚ := ![c 0, c 1, 8 * c 3, c 2]
  have hsum : ∑ i : Fin 4, coeff i • (![Real.pi, vol41, catalanG, vol52] i) = 0 := by
    simp only [Fin.sum_univ_four, coeff, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      Rat.smul_def] at hc ⊢
    push_cast at hc ⊢
    linarith
  fin_cases i₀
  · simpa [coeff] using hlin coeff hsum 0
  · simpa [coeff] using hlin coeff hsum 1
  · simpa [coeff] using hlin coeff hsum 3
  · have h3 : 8 * c 3 = 0 := by simpa [coeff] using hlin coeff hsum 2
    exact (mul_eq_zero.mp h3).resolve_left (by norm_num)

/-- **Conditional Transcendence of the Depth-2 Grouplike Standard Part (`cj27e`, `0 sorry`):**
Composing `[BringFigureEightDepth2Witness figureEightVolume grouplikeStd]` with GPC proves that
`grouplikeStd = std(2 Im Li₂^q(e^{iπ/3}))` is transcendental and irrational over `ℚ`. -/
theorem bringFigureEightDepth2_grouplike_transcendental_of_gpc
    (figureEightVolume grouplikeStd catalanG vol52 : ℝ)
    [hw : BringFigureEightDepth2Witness figureEightVolume grouplikeStd]
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi figureEightVolume catalanG vol52)] :
    Transcendental ℚ grouplikeStd ∧ Irrational grouplikeStd := by
  have htr : Transcendental ℚ figureEightVolume :=
    (gpc_four_knot_periods_independent_and_transcendental
      Real.pi figureEightVolume catalanG vol52).2.2.1
  rw [hw.identifies] at htr
  exact ⟨htr, irrational_of_transcendental_rat htr⟩

/-- **Surreal Kashaev Standard-Part Transcendence under GPC (`0 sorry`):**
Under `[KashaevSurreal K KnotType kashaevLogModulus vol]` and `[GrothendieckPeriodConjecture ℝ ...]`,
the surreal standard-part Kashaev asymptotics at `k41` and `k52` are transcendental and irrational
over `ℚ`. -/
theorem kashaevSurreal_volume_transcendental_of_gpc
    {K : Type*} [SurrealField K]
    {KnotType : Type} (kashaevLogModulus : KnotType → K) (vol : KnotType → ℝ)
    (k41 k52 : KnotType) (catalanG : ℝ)
    [hk : KashaevSurreal K Real.pi KnotType kashaevLogModulus vol]
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi (vol k41) catalanG (vol k52))] :
    Transcendental ℚ
      (standardPart (2 * SurrealField.ofReal Real.pi * kashaevLogModulus k41 / omegaSurreal K)) ∧
    Irrational
      (standardPart (2 * SurrealField.ofReal Real.pi * kashaevLogModulus k41 / omegaSurreal K)) ∧
    Transcendental ℚ
      (standardPart (2 * SurrealField.ofReal Real.pi * kashaevLogModulus k52 / omegaSurreal K)) := by
  obtain ⟨_, _, h41, _, h52⟩ :=
    gpc_four_knot_periods_independent_and_transcendental Real.pi (vol k41) catalanG (vol k52)
  rw [hk.st_volume_eq_asymptotic k41, hk.st_volume_eq_asymptotic k52]
  exact ⟨h41, irrational_of_transcendental_rat h41, h52⟩

/-- **Conditional Transcendence of the $4_1$ Reidemeister Torsion Logarithm under `SchanuelConjecture` (`0 sorry`):**
Under `[SchanuelConjecture ℂ Complex.exp]`, any nonzero `z₀ : ℂ` (`z₀ ≠ 0`) whose exponential
satisfies `4 * (Complex.exp z₀) ^ 2 = 3` (modeling `z₀ = ln|τ_DG(4₁)| = ½ ln(3/4)`) is
transcendental over `ℚ`. -/
theorem schanuel_torsion_log_transcendental
    [SchanuelConjecture ℂ Complex.exp]
    {z₀ : ℂ} (hz0 : z₀ ≠ 0) (htors : 4 * (Complex.exp z₀) ^ 2 = 3) :
    Transcendental ℚ z₀ := by
  have hlin : LinearIndependent ℚ ![z₀] := by
    rw [linearIndependent_iff']
    intro s c hc i₀ hi₀
    have hi0_eq : i₀ = 0 := Fin.eq_zero i₀
    subst hi0_eq
    have hs : s = {0} := by
      ext j
      have hj : j = 0 := Fin.eq_zero j
      subst hj
      simp [hi₀]
    rw [hs, Finset.sum_singleton] at hc
    simp only [Matrix.cons_val_zero, Algebra.smul_def] at hc
    have hmap0 : algebraMap ℚ ℂ (c 0) = 0 := (mul_eq_zero.mp hc).resolve_right hz0
    exact (algebraMap ℚ ℂ).injective (by rwa [map_zero])
  have hexp_alg : IsAlgebraic ℚ (Complex.exp z₀) := by
    refine ⟨Polynomial.C 4 * Polynomial.X ^ 2 - Polynomial.C 3, ?_, ?_⟩
    · intro h0
      have hev := congrArg (Polynomial.eval (0 : ℚ)) h0
      norm_num at hev
    · have h4 : (algebraMap ℚ ℂ) 4 = 4 := map_ofNat (algebraMap ℚ ℂ) 4
      have h3 : (algebraMap ℚ ℂ) 3 = 3 := map_ofNat (algebraMap ℚ ℂ) 3
      simp only [map_sub, map_mul, map_pow, Polynomial.aeval_C, Polynomial.aeval_X, h4, h3]
      rw [htors, sub_self]
  exact (schanuel_implies_hermite_lindemann (expMap := Complex.exp) hlin).2.2 hexp_alg

end QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures
