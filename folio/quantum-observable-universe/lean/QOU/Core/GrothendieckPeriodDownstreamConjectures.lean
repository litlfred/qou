import Mathlib.Data.Complex.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
import QOU.Core.GrothendieckPeriodConjecture
import QOU.BraidsAndKnots.KnotTheory
import QOU.BraidsAndKnots.KnotRegistry
import QOU.LiftingDescent.YekutieliTriple
import QOU.MassTheory.ArchimedeanMassFormula
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.NumberTheory.Real.Irrational
import QOU.MassTheory.SingleVolumeIrrationality
import QOU.MassTheory.BorelZagierQouVolumes
import BraidKnotOctonion.BringFigureEightDepth2Witness
import BraidKnotOctonion.BringTrilogDepth3Witness
import QOU.Observations.QouInfraDischargesGoncharovZeta5
import QOU.Observations.Conjectures

/-!
# `QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures` — Downstream QOU Conjectures Contingent on GPC & Schanuel (`qou-cv7z`)

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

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
open QOU.Archimedean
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
  rw [linearIndependent_iff']
  intro s c hc i₀ hi₀
  let P : MvPolynomial ι ℚ := ∑ i ∈ s, MvPolynomial.C (c i) * MvPolynomial.X i
  have hP_eval : MvPolynomial.aeval v P = 0 := by
    simp only [P, map_sum, map_mul, MvPolynomial.aeval_C, MvPolynomial.aeval_X]
    rw [← hc]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  have hP0 : P = 0 := (algebraicIndependent_iff.mp halg) P hP_eval
  have hcoeff := congrArg (fun p : MvPolynomial ι ℚ => p.coeff (Finsupp.single i₀ 1)) hP0
  simp only [P, MvPolynomial.coeff_sum, MvPolynomial.coeff_C_mul, MvPolynomial.coeff_X',
    MvPolynomial.coeff_zero] at hcoeff
  rw [Finset.sum_eq_single i₀] at hcoeff
  · simpa using hcoeff
  · intro j _ hji₀
    have hne : Finsupp.single j 1 ≠ Finsupp.single i₀ 1 := by
      intro heq
      have h1 := Finsupp.ext_iff.mp heq j
      simp [hji₀] at h1
    have hz : (MvPolynomial.X j : MvPolynomial ι ℚ).coeff (Finsupp.single i₀ 1) = 0 := by
      rw [← MvPolynomial.notMem_support_iff, MvPolynomial.support_X]
      simpa using hne.symm
    rw [hz, mul_zero]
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

/-! ## §3 — Discharge of `SingleVolumeIrrationality` (`cj21f`) & `BorelZagierQouVolumes` (`cj2d5`) -/

/-! ## §4 — Composition with `BringFigureEightDepth2Witness` (`cj27e`) -/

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

end QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures
