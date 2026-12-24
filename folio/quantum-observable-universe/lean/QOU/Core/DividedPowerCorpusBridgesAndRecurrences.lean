/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QCalculus.QDifferenceConfluentObstruction
import QCalculus.BindingQGaussianHabiro
import QCalculus.QHeatKernelHabiroExpansion
import QOU.MassTheory.KeystoneBridgeC1Binding
import QOU.Nuclear.SecondOrderGPMTCabledAlphaAndCarbon12
import QOU.Core.GaroufalidisZagierTorsionDenominators

/-!
# Bundled statement of `thm:divided-power-corpus-bridges-and-recurrences`

Assembles the four items of the block from the modules that prove them, over **every**
commutative ring `A` with a divided-power structure `hI : DividedPowers I` and `a ∈ I`
(no field binder, no factorial inverted):

1. the involution carrier's depth-2 kernel and period–carrier strip, the identification of
   `DividedPowers.involution` with the involution count, the `q = 1` Gaussian skeleton
   (`2 L₂^num(1) = L₂^den(1)`, `L₃^num(1) = L₄^num(1) = L₅^num(1) = 0`) and the classical
   divided-power exponent with `F_I' = K_Gauss' F_I`;
2. the Mayer–Ursell ODE `F_Z' = F_μ' F_Z` and, under `μ₁ = μ₂ = 0`, `Z₁ … Z₈`;
3. the torsion-unit moment ODE `F_M' = F_κ' F_M`, the identification of the `ℚ` moment
   sequence with `A301732 / A301733`, and the `1925` denominator bound;
4. the divided-power heat-kernel ODE and the `2`- and `12`-cleared Habiro jet remainders.
-/

namespace QOU.Core.DividedPowerCorpusBridgesAndRecurrences

open QOU.Mass.QDifferenceConfluentObstruction
open QOU.Mass.BindingQGaussianHabiro
open QOU.Mass.KeystoneBridgeC1Binding
open QOU.Nuclear.SecondOrderGPMTCabledAlphaAndCarbon12
open QOU.Core.GaroufalidisZagierTorsionDenominators
open QOU.QBeta.QHeatKernelHabiroExpansion
open QOU.QBeta.HabiroEvaluationTrichotomy

/-- **`thm:divided-power-corpus-bridges-and-recurrences`, items 1–4** (see the module
docstring). -/
theorem divided_power_corpus_bridges_and_recurrences {A : Type*} [CommRing A] {I : Ideal A}
    (hI : DividedPowers I) {a : A} (ha : a ∈ I) :
    -- Item 1: involution carrier, factorial strip, q-Gaussian skeleton
    ((∀ m : ℕ, DividedPowers.involution m = InvolutionNumbers.involutionNumber m) ∧
      (∀ f : ℕ → A, (∀ n, f (n + 2) = f (n + 1) + ((n + 1 : ℕ) : A) * f n) → ∀ n : ℕ,
        ((n + 2 : ℕ) : A) * (f (n + 2) * hI.dpow (n + 2) a) =
          a * (f (n + 1) * hI.dpow (n + 1) a) + a ^ 2 * (f n * hI.dpow n a)) ∧
      (∀ (f : ℕ → A) (m : ℕ),
        (m.factorial : A) * (((m + 1 : ℕ) : A) * (f (m + 1) * hI.dpow (m + 1) a)) =
          f (m + 1) * a ^ (m + 1)) ∧
      (2 * L2num (1 : A) = L2den (1 : A) ∧ L3num (1 : A) = 0 ∧ L4num (1 : A) = 0 ∧
        L5num (1 : A) = 0) ∧
      (qGaussianClassicalDPExponent hI a =
          PowerSeries.C a * PowerSeries.X + PowerSeries.C (hI.dpow 2 a) * PowerSeries.X ^ 2 ∧
        PowerSeries.derivative A (qGaussianClassicalDPExponent hI a) =
          PowerSeries.C a + PowerSeries.C (a ^ 2) * PowerSeries.X ∧
        PowerSeries.derivative A
            (DividedPowers.dpSeries hI (fun m => (DividedPowers.involution m : A)) a) =
          PowerSeries.derivative A (qGaussianClassicalDPExponent hI a) *
            DividedPowers.dpSeries hI (fun m => (DividedPowers.involution m : A)) a)) ∧
    -- Item 2: Mayer–Ursell cluster cumulants
    (∀ μ : ℕ → A,
      PowerSeries.derivative A (DividedPowers.dpSeries hI (ursellClusterSeq μ) a) =
          PowerSeries.derivative A (DividedPowers.dpSeries hI μ a) *
            DividedPowers.dpSeries hI (ursellClusterSeq μ) a ∧
        (μ 1 = 0 → μ 2 = 0 →
          ursellClusterSeq μ 1 = 0 ∧ ursellClusterSeq μ 2 = 0 ∧
            ursellClusterSeq μ 3 = μ 3 ∧ ursellClusterSeq μ 4 = μ 4 ∧
            ursellClusterSeq μ 5 = μ 5 ∧
            ursellClusterSeq μ 6 = 10 * (μ 3) ^ 2 + μ 6 ∧
            ursellClusterSeq μ 7 = μ 7 + 35 * μ 3 * μ 4 ∧
            ursellClusterSeq μ 8 = μ 8 + 56 * μ 3 * μ 5 + 35 * μ 4 ^ 2)) ∧
    -- Item 3: torsion-unit saddle cumulants and localisation
    ((∀ κ : ℕ → A,
        PowerSeries.derivative A (DividedPowers.dpSeries hI (garoufalidisMomentSeq κ) a) =
          PowerSeries.derivative A (DividedPowers.dpSeries hI κ a) *
            DividedPowers.dpSeries hI (garoufalidisMomentSeq κ) a) ∧
      (∀ n : ℕ,
        garoufalidisMomentSeq
          (fun k => if k = 0 then (0 : ℚ) else (Nat.factorial k : ℚ) * scaledCumulant k) n =
        garoufalidisExpCoeff n) ∧
      ((∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ), (scaledCumulant k).den ∣ 1925) ∧
        (∀ n ∈ ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ), (garoufalidisExpCoeff n).den ∣ 1925) ∧
        Nat.Coprime 1925 6)) ∧
    -- Item 4: cleared Habiro heat-kernel jets
    (PowerSeries.derivative A (hI.exp a) = PowerSeries.C a * hI.exp a ∧
      (∀ q α : A,
        (2 * qPoch q 0 + 2 * α * qPoch q 1 + hI.dpow 2 α * qPoch q 2) -
            2 * (1 + α * (1 - q) + hI.dpow 2 α * (1 - q) ^ 2) =
          -hI.dpow 2 α * (1 - q) ^ 3) ∧
      (∀ q α : A,
        (12 * qPoch q 0 + 12 * α * qPoch q 1 + 6 * hI.dpow 2 α * qPoch q 2 +
              (2 * hI.dpow 3 α + hI.dpow 2 α) * qPoch q 3) -
            12 * (1 + α * (1 - q) + hI.dpow 2 α * (1 - q) ^ 2 + hI.dpow 3 α * (1 - q) ^ 3) =
          (1 - q) ^ 4 * ((2 * hI.dpow 3 α + hI.dpow 2 α) * (-9 + 5 * (1 - q) - (1 - q) ^ 2)))) :=
  ⟨⟨involution_eq_involutionNumber,
      fun f hrec n => dp_normalized_classical_kernel hI ha f hrec n,
      fun f m => (dp_period_carrier_strip hI ha f m).2,
      ⟨L2_classical_cleared_two, L3num_vanishes_at_one, L4num_vanishes_at_one,
        L5num_vanishes_at_one⟩,
      qGaussian_classical_dp_exponent_and_involution_ode hI ha⟩,
    fun μ => ⟨ursellClusterSeq_moment_cumulant_ode hI ha μ, fun h1 h2 =>
      let h := ursellClusterSeq_twoBody_screened μ h1 h2
      let h' := ursellClusterSeq_twoBody_screened_seven_eight μ h1 h2
      ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2, h'.1, h'.2⟩⟩,
    ⟨fun κ => garoufalidisMomentSeq_moment_cumulant_ode hI ha κ,
      garoufalidisMomentSeq_eq_garoufalidisExpCoeff, garoufalidis_den_dvd_1925⟩,
    ⟨dp_heatKernel_exp_ode hI ha, dp_heatKernel_quadratic_jet_remainder hI,
      dp_heatKernel_cubic_jet_remainder hI⟩⟩

end QOU.Core.DividedPowerCorpusBridgesAndRecurrences
