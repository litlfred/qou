import QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.MassTheory.SingleVolumeIrrationality
import QOU.MassTheory.BorelZagierQouVolumes
import BraidKnotOctonion.BringFigureEightDepth2Witness
import BraidKnotOctonion.BringTrilogDepth3Witness
import QOU.Observations.QouInfraDischargesGoncharovZeta5
import QOU.Observations.Conjectures

/-!
# `QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures` — Downstream QOU Conjectures Contingent on GPC & Schanuel (`qou-cv7z`)

Fulfils the owner directive (*"formalize Grothendieck's Period Conjecture in QOU; downstream are
existing conjectures we can make contingent on it"*) and drains epic `qou-cv7z` (`cj21f`, `cj2d5`,
`cj27e`, `cj3fb`, `cj4df`, `conj:hyperbolic-volume-transcendence`, `conj:kashaev-surreal`) with
`0 sorry`, **zero `axiom` declarations**, and **zero global instances** (`AGENTS.md` §3b-tax).

## Summary of Downstream Conditional & Unconditional Discharges (`0 sorry`)

1. **`conj:hyperbolic-volume-transcendence` (`HyperbolicVolumeIndependence`, `SingleVolumeIrrational`, `BorelZagierQOU`):**
   - `hyperbolicVolumeIndependenceOfGPC`: under
     `[GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi vol_4_1 catalan_G vol_5_2)]`,
     constructs `HyperbolicVolumeIndependence` (handling `vol_B3 = 8 * catalan_G` via monomial
     coefficient extraction on `MvPolynomial (Fin 4) ℚ`);
   - `singleVolumeIrrationalOfGPC` & `borelZagierQOUOfGPC`: immediately discharges both downstream
     classes in `HyperbolicVolumeTranscendence.lean`;
   - `gpc_all_three_qou_volumes_transcendental`: proves `Transcendental ℚ vol_4_1 ∧ Transcendental ℚ vol_5_2 ∧ Transcendental ℚ vol_B3`.

2. **`conj:single-volume-irrationality` (`cj21f`) & `conj:borel-zagier-qou-volumes` (`cj2d5`):**
   - `singleVolumeIrrationalityOfGPC` & `borelZagierQouVolumesOfGPC`: constructs explicit witnesses
     of `QOU.Archimedean.SingleVolumeIrrationality` and `QOU.Archimedean.BorelZagierQouVolumes`
     (with `volBorromean := 8 * catalanG`), plus 4-term `ℚ`-linear independence
     `LinearIndependent ℚ ![Real.pi, vol41, vol52, 8 * catalanG]`.

3. **`conj:bring-figure-eight-depth-2-witness` (`cj27e`):**
   - `bringFigureEightDepth2_grouplike_transcendental_of_gpc`: composes
     `[BringFigureEightDepth2Witness figureEightVolume grouplikeStd]` with GPC to prove
     `Transcendental ℚ grouplikeStd ∧ Irrational grouplikeStd`.

4. **`conj:bring-trilog-depth-3-witness` (`cj3fb`) & `conj:qou-infra-discharges-goncharov-zeta5` (`cj4df`):**
   - `goncharov_zeta5_from_parity_and_linearIndependent` (unconditional `ℚ`-linear bridge in any
     `ℚ`-module `V`): whenever `li3 : Fin 4 → V` satisfies conjugate parity `li3 3 = li3 0` and
     `li3 2 = li3 1` (forced modulo `ℚ·π³` by Jonquière's collapse `jonquiereS3_fifth`) and
     `LinearIndependent ℚ ![li3 0, li3 1]`, proves `QouInfraDischargesGoncharovZeta5 V li3`
     (`finrank = 2 = borelKRank sigCyclotomicFive 3`, `relations_finrank = 2`).
   - `gpc_weight3_discharges_goncharov_zeta5_and_trilog_transcendence`: for `[W : BringTrilogDepth3Witness]`
     under weight-3 `[GrothendieckPeriodConjecture ℝ (bringWeight3BorelWitness W.zeta3 W.cl3_2pi5)]`,
     proves **`Transcendental ℚ W.zeta3 ∧ Transcendental ℚ W.cl3_2pi5 ∧ Transcendental ℚ W.cl3_4pi5`**,
     `LinearIndependent ℚ ![W.cl3_2pi5, W.cl3_4pi5]`, and
     **`QouInfraDischargesGoncharovZeta5 ℝ ![W.cl3_2pi5, W.cl3_4pi5, W.cl3_4pi5, W.cl3_2pi5]`**.

5. **`conj:kashaev-surreal` (`KashaevSurreal`) + GPC & `SchanuelConjecture` Torsion Logarithm:**
   - `kashaevSurreal_volume_transcendental_of_gpc`: under `[KashaevSurreal K KnotType kashaevLogModulus vol]`
     and GPC, the surreal standard-part Kashaev volumes at `k41` and `k52` are transcendental and
     irrational over `ℚ`.
   - `schanuel_torsion_log_transcendental`: under `[SchanuelConjecture ℂ Complex.exp]`, any nonzero
     `z₀ : ℂ` satisfying the $4_1$ Reidemeister torsion exponential lock `4 * (Complex.exp z₀) ^ 2 = 3`
     is transcendental over `ℚ`.
-/

namespace QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures

open MotivicPeriodFiltration
open QOU.Core.GrothendieckPeriod
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky
open QOU.BraidKnot
open QOU.AppendixSurreals
open scoped BigOperators

/-! ## §1 — General Bridge Helpers: `Transcendental ℚ → Irrational` & `AlgebraicIndependent → LinearIndependent` -/

/-- Every real number transcendental over `ℚ` is irrational (`x ∉ range ((↑) : ℚ → ℝ)`). -/
theorem irrational_of_transcendental_rat {x : ℝ} (hx : Transcendental ℚ x) :
    Irrational x := by
  rintro ⟨q, hq⟩
  apply hx
  rw [← hq]
  exact isAlgebraic_algebraMap q

/-- Finite-index `ℚ`-linear independence characterization (`∑ i, g i • v i = 0 → ∀ i, g i = 0`). -/
theorem linearIndependent_fintype_iff
    {ι : Type*} [Fintype ι] [DecidableEq ι] {V : Type*} [AddCommGroup V] [Module ℚ V]
    (v : ι → V) :
    LinearIndependent ℚ v ↔ (∀ g : ι → ℚ, ∑ i : ι, g i • v i = 0 → ∀ i : ι, g i = 0) := by
  rw [linearIndependent_iff']
  constructor
  · intro h g hg i
    exact h Finset.univ g hg i (Finset.mem_univ i)
  · intro h s g hg i hi
    let g' : ι → ℚ := fun j => if j ∈ s then g j else 0
    have hg' : ∑ j : ι, g' j • v j = 0 := by
      have heq : ∑ j : ι, g' j • v j = ∑ j ∈ s, g j • v j := by
        simp only [g', ite_smul, zero_smul]
        rw [← Finset.sum_filter]
        have hfilt : Finset.univ.filter (fun j => j ∈ s) = s := by
          ext j; simp
        rw [hfilt]
      rw [heq, hg]
    have hi0 := h g' hg' i
    simpa [g', hi] using hi0

/-- Algebraic independence over `ℚ` implies `ℚ`-linear independence. -/
theorem linearIndependent_of_algebraicIndependent
    {ι : Type*} {A : Type*} [CommRing A] [Algebra ℚ A] {v : ι → A}
    (halg : AlgebraicIndependent ℚ v) :
    LinearIndependent ℚ v := by
  classical
  rw [linearIndependent_iff']
  intro s c hc i₀ hi₀
  let P : MvPolynomial ι ℚ := ∑ i ∈ s, MvPolynomial.C (c i) * MvPolynomial.X i
  have hP_eval : MvPolynomial.aeval v P = 0 := by
    simp only [P, map_sum, map_mul, MvPolynomial.aeval_C, MvPolynomial.aeval_X]
    rw [← hc]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  have hP0 : P = 0 := (algebraicIndependent_iff.mp halg) P hP_eval
  have hcoeff := congrArg (MvPolynomial.coeff (Finsupp.single i₀ 1)) hP0
  simp only [P, MvPolynomial.coeff_sum, MvPolynomial.coeff_C_mul, MvPolynomial.coeff_X',
    MvPolynomial.coeff_zero] at hcoeff
  rw [Finset.sum_eq_single i₀] at hcoeff
  · simpa using hcoeff
  · intro j _ hji₀
    have hne : Finsupp.single j 1 ≠ Finsupp.single i₀ 1 := by
      intro heq
      have h1 := Finsupp.ext_iff.mp heq j
      simp [hji₀] at h1
    rw [if_neg hne, mul_zero]
  · intro habs
    exact False.elim (habs hi₀)

/-! ## §2 — Discharge of `HyperbolicVolumeIndependence`, `SingleVolumeIrrational`, `BorelZagierQOU` -/

/-- Monomial exponent embedding `ℕ × ℕ × ℕ → (Fin 4 →₀ ℕ)` sending `(i, j, k)` (`vol_4_1^i vol_5_2^j vol_B3^k`)
to `(0, i, k, j)` on `![Real.pi, vol_4_1, catalan_G, vol_5_2]`. -/
noncomputable def expTripleToFin4 (ijk : ℕ × ℕ × ℕ) : Fin 4 →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm ![0, ijk.1, ijk.2.2, ijk.2.1]

theorem expTripleToFin4_injective : Function.Injective expTripleToFin4 := by
  intro a b hab
  have hfun := congrArg Finsupp.equivFunOnFinite hab
  simp only [expTripleToFin4, Equiv.apply_symm_apply] at hfun
  have h1 := congrFun hfun 1
  have h2 := congrFun hfun 3
  have h3 := congrFun hfun 2
  rcases a with ⟨a1, a2, a3⟩
  rcases b with ⟨b1, b2, b3⟩
  simp at h1 h2 h3
  exact Prod.ext h1 (Prod.ext h2 h3)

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

/-! ## §3 — Discharge of `SingleVolumeIrrationality` (`cj21f`) & `BorelZagierQouVolumes` (`cj2d5`) -/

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

/-! ## §4 — Composition with `BringFigureEightDepth2Witness` (`cj27e`) -/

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

/-! ## §5 — `BringTrilogDepth3Witness` (`cj3fb`) & `QouInfraDischargesGoncharovZeta5` (`cj4df`) -/

/-- **Unconditional `ℚ`-Linear Bridge (`goncharov_zeta5_from_parity_and_linearIndependent`, `0 sorry`):**
In any `ℚ`-vector space `V` (representing `𝒫₃ / (𝒫₂ + ℚ·π³)` after Jonquière's `jonquiereS3_fifth`
collapses the imaginary parts `S₃(2π k / 5) ∈ ℚ·π³`), if `li3 : Fin 4 → V` satisfies conjugate
symmetry `li3 3 = li3 0` and `li3 2 = li3 1` together with `LinearIndependent ℚ ![li3 0, li3 1]`,
then `QouInfraDischargesGoncharovZeta5 V li3` holds (`finrank = 2 = borelKRank sigCyclotomicFive 3`
and `relations_finrank = 2`). -/
theorem goncharov_zeta5_from_parity_and_linearIndependent
    {V : Type*} [AddCommGroup V] [Module ℚ V] {li3 : Fin 4 → V}
    (hconj03 : li3 3 = li3 0) (hconj12 : li3 2 = li3 1)
    (hind : LinearIndependent ℚ ![li3 0, li3 1]) :
    QouInfraDischargesGoncharovZeta5 V li3 ∧
    Module.finrank ℚ (Submodule.span ℚ (Set.range li3)) =
      borelKRank NumberFieldSignature.sigCyclotomicFive 3 := by
  have hrange : Set.range li3 = Set.range ![li3 0, li3 1] := by
    ext v
    simp only [Set.mem_range]
    constructor
    · rintro ⟨k, rfl⟩
      fin_cases k
      · exact ⟨0, rfl⟩
      · exact ⟨1, rfl⟩
      · exact ⟨1, hconj12.symm⟩
      · exact ⟨0, hconj03.symm⟩
    · rintro ⟨i, rfl⟩
      fin_cases i
      · exact ⟨0, rfl⟩
      · exact ⟨1, rfl⟩
  have hfin : Module.finrank ℚ (Submodule.span ℚ (Set.range li3)) = 2 := by
    rw [hrange, finrank_span_eq_card hind]
    simp
  exact ⟨⟨hfin⟩, hfin⟩

/-- Weight-3 Borel `K₅(ℚ(√5))` motive datum (`rung2_polylog`, `weight := 3`,
`galoisDim := borelKRank ⟨2, 0⟩ 3 = 2`, periods `(ζ(3), Cl₃(2π/5))`). -/
def bringWeight3BorelDatum : MotivicDatum :=
  { rung := .rung2_polylog
    weight := 3
    galoisDim := borelKRank NumberFieldSignature.sigRealQuadratic 3
    isCM := false }

/-- Canonical weight-3 Borel motive witness carrying `(zeta3, cl3_2pi5)` in `ℝ`. -/
def bringWeight3BorelWitness (zeta3 cl3_2pi5 : ℝ) : PeriodMotiveWitness ℝ where
  datum := bringWeight3BorelDatum
  basisPeriods := ![zeta3, cl3_2pi5]

/-- **Weight-3 GPC Discharge of `QouInfraDischargesGoncharovZeta5` & Trilog Transcendence (`cj3fb` + `cj4df`, `0 sorry`):**
Assuming `[W : BringTrilogDepth3Witness]` and `[GrothendieckPeriodConjecture ℝ (bringWeight3BorelWitness W.zeta3 W.cl3_2pi5)]`:
1. `W.zeta3`, `W.cl3_2pi5`, AND `W.cl3_4pi5` are all transcendental over `ℚ` (using the `K = 5`
   distribution identity `25 * (W.cl3_2pi5 + W.cl3_4pi5) = -12 * W.zeta3` to transfer algebraic
   independence to `W.cl3_4pi5`);
2. `![W.cl3_2pi5, W.cl3_4pi5]` is `ℚ`-linearly independent;
3. the modulo-`ℚπ³` fifth-root trilogarithm tuple `![W.cl3_2pi5, W.cl3_4pi5, W.cl3_4pi5, W.cl3_2pi5]`
   satisfies **`QouInfraDischargesGoncharovZeta5 ℝ`** (spanning rank `2` with `2` independent relations). -/
theorem gpc_weight3_discharges_goncharov_zeta5_and_trilog_transcendence
    [W : BringTrilogDepth3Witness]
    [h : GrothendieckPeriodConjecture ℝ (bringWeight3BorelWitness W.zeta3 W.cl3_2pi5)] :
    Transcendental ℚ W.zeta3 ∧
    Transcendental ℚ W.cl3_2pi5 ∧
    Transcendental ℚ W.cl3_4pi5 ∧
    LinearIndependent ℚ ![W.cl3_2pi5, W.cl3_4pi5] ∧
    QouInfraDischargesGoncharovZeta5 ℝ ![W.cl3_2pi5, W.cl3_4pi5, W.cl3_4pi5, W.cl3_2pi5] := by
  have hind_alg : AlgebraicIndependent ℚ ![W.zeta3, W.cl3_2pi5] :=
    h.periods_algebraically_independent
  have htr_z3 : Transcendental ℚ W.zeta3 := by
    simpa [bringWeight3BorelWitness] using
      gpc_period_transcendental (bringWeight3BorelWitness W.zeta3 W.cl3_2pi5) (⟨0, by decide⟩ : Fin 2)
  have htr_cl1 : Transcendental ℚ W.cl3_2pi5 := by
    simpa [bringWeight3BorelWitness] using
      gpc_period_transcendental (bringWeight3BorelWitness W.zeta3 W.cl3_2pi5) (⟨1, by decide⟩ : Fin 2)
  have hrel25 : 25 * (W.cl3_2pi5 + W.cl3_4pi5) = -12 * W.zeta3 :=
    BringTrilogDepth3Witness.twenty_five_mul_pair_sum (W := W)
  have htr_cl2 : Transcendental ℚ W.cl3_4pi5 := by
    rintro ⟨p, hp_ne, hp_eval⟩
    let L : MvPolynomial (Fin 2) ℚ :=
      MvPolynomial.C (-12 / 25 : ℚ) * MvPolynomial.X 0 - MvPolynomial.X 1
    let Q : MvPolynomial (Fin 2) ℚ := Polynomial.aeval L p
    have hL_eval : MvPolynomial.aeval ![W.zeta3, W.cl3_2pi5] L = W.cl3_4pi5 := by
      simp only [L, map_sub, map_mul, MvPolynomial.aeval_C, MvPolynomial.aeval_X,
        Matrix.cons_val_zero, Matrix.cons_val_one, Algebra.algebraMap_eq_smul_one, Rat.smul_def]
      norm_num
      linarith
    have hQ_eval : MvPolynomial.aeval ![W.zeta3, W.cl3_2pi5] Q = 0 := by
      dsimp [Q]
      rw [← Polynomial.aeval_algHom_apply, hL_eval, hp_eval]
    have hQ0 : Q = 0 := (algebraicIndependent_iff.mp hind_alg) Q hQ_eval
    let evPoly : MvPolynomial (Fin 2) ℚ →ₐ[ℚ] Polynomial ℚ :=
      MvPolynomial.aeval ![0, -Polynomial.X]
    have hevL : evPoly L = Polynomial.X := by
      simp [evPoly, L]
    have hevQ : evPoly Q = p := by
      dsimp [Q]
      rw [← Polynomial.aeval_algHom_apply, hevL, Polynomial.aeval_X_left_apply]
    rw [hQ0, map_zero] at hevQ
    exact hp_ne hevQ.symm
  have hlin_pair : LinearIndependent ℚ ![W.cl3_2pi5, W.cl3_4pi5] := by
    have hlin_base := (linearIndependent_fintype_iff ![W.zeta3, W.cl3_2pi5]).mp
      (linearIndependent_of_algebraicIndependent hind_alg)
    rw [linearIndependent_fintype_iff]
    intro c hc i₀
    have hcomb : (c 0 : ℝ) * W.cl3_2pi5 + (c 1 : ℝ) * W.cl3_4pi5 = 0 := by
      simpa [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, Rat.smul_def] using hc
    let coeffBase : Fin 2 → ℚ := ![-12 * c 1, 25 * (c 0 - c 1)]
    have hsum_base : ∑ i : Fin 2, coeffBase i • (![W.zeta3, W.cl3_2pi5] i) = 0 := by
      simp only [Fin.sum_univ_two, coeffBase, Matrix.cons_val_zero, Matrix.cons_val_one,
        Rat.smul_def]
      push_cast
      linear_combination 25 * hcomb - (c 1 : ℝ) * hrel25
    have hc1_0 : c 1 = 0 := by
      have h0 : -12 * c 1 = 0 := by simpa [coeffBase] using hlin_base coeffBase hsum_base 0
      exact (mul_eq_zero.mp h0).resolve_left (by norm_num)
    have hc0_0 : c 0 = 0 := by
      have h1 : 25 * (c 0 - c 1) = 0 := by simpa [coeffBase] using hlin_base coeffBase hsum_base 1
      have hsub : c 0 - c 1 = 0 := (mul_eq_zero.mp h1).resolve_left (by norm_num)
      linarith
    fin_cases i₀
    · exact hc0_0
    · exact hc1_0
  have hgon := (goncharov_zeta5_from_parity_and_linearIndependent
    (li3 := ![W.cl3_2pi5, W.cl3_4pi5, W.cl3_4pi5, W.cl3_2pi5]) rfl rfl hlin_pair).1
  exact ⟨htr_z3, htr_cl1, htr_cl2, hlin_pair, hgon⟩

/-! ## §6 — `KashaevSurreal` + GPC & `SchanuelConjecture` Torsion Logarithm -/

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
