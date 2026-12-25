import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.BraidsAndKnots.WeakVertexT35TraceClosedForm
import QOU.Nuclear.HadronChargeLineCoulomb
import QOU.Transcendental.Nuclear.HadronChargeLineCoulombReal
import QOU.Transcendental.Nuclear.HadronChargeLineCoulombReal.SplitNeZeroIff
import QOU.Nuclear.WeakVertexTwoTerm
import QOU.MassTheory.EmCouplingBringZeroMode
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal
import QOU.MassTheory.BringSchwingerNormalizationDerivation
import QOU.Core.AlphaEmT35Linchpin

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Unconditional `[10]_q` `T(3,5)` Linchpin, Cartan-Commutant Inner Derivation, and `2 ln t = -α_EM(q)` Hadron-Line Bridge: the archimedean step

The algebraic part of this module lives in `QOU.Core.AlphaEmT35Linchpin` (same namespace, same
declaration names). This file keeps what needs the real place.

The ring-level `[10]_q` / Alexander / Burau / Rosso–Jones identities live in Core over a commutative
ring (`q⁻¹` as `Ring.inverse q`, quotients as `* Ring.inverse`, nonvanishing as `IsUnit`; the
`(2,1)` block of `σ₀σ₁` as `heckeM21`). Over a field each specialises by `isUnit_iff_ne_zero`
and `Ring.inverse_eq_inv'`. The objects of `QOU.QBeta.WeakVertexTwoTerm` (`nrm`, `P3`, `Econn`,
`kappa`, `twoTerm`) are defined over a commutative ring as well, and the gauge-scaling covariance
`twoTerm_gauge_scale_invariance` and the Hilbert–Schmidt variance identity
`innerDeriv_P3_hilbert_schmidt_variance` are in Core, where they are read off basis-free
`Module.End` statements (`QOU.Core.RankOneTrace`: the variance identity for a rank-one idempotent
and the linearity of the connected expectation in the charge operator). This file keeps the statements over a field
of characteristic zero or an ordered field (the shift invariance, the Wedderburn form of `E(Q)^conn`
and the positivity criterion), and the real place: `weakVertex_shift_invariance` and the
hadron-line bridge `t = exp(-α/2)`.

Archimedean step: T2 weakVertex_shift_invariance

Archimedean step: T3 `weakVertex_shift_invariance`. The remaining 8 statement(s) of this file are one per module in the `AlphaEmT35Linchpin/` chain; import `QOU.Transcendental.StandardModel.AlphaEmT35Linchpin.CEmNormalizationCharacterization` for all of them.

-/

namespace QOU.StandardModel.AlphaEmT35Linchpin

open Matrix
open QOU.QInteger (qIntBal qIntBal_def qIntBalCl qIntBalCl_one)
open QOU.Braiding.WeakVertexT35 (stdGen0 stdGen1 stdGen_M stdGen_M_cubed_eq_one chi21_T35)

section GenusFourDiophantine

end GenusFourDiophantine

section AlexanderAndTreeLaurent

section CommRingDivisionFree

variable {R : Type*} [CommRing R]

end CommRingDivisionFree

end AlexanderAndTreeLaurent

section CartanInnerDerivationAndTwoTerm

section WeakVertexGaugeAndPositivity

open QOU.QBeta.WeakVertexTwoTerm (nrm vvT P3 Econn kappa twoTerm)

/-- **Gauge Zero-Point Shift Invariance of `kappa`, `Econn`, and `twoTerm`:**
Shifting `Q ↦ Q + c` (the kernel of `Q ↦ innerDeriv (diagonal Q)`) leaves `kappa q Q`,
`Econn q Q`, and `twoTerm q c_em Qp Qm` identically invariant. -/
theorem weakVertex_shift_invariance {K : Type*} [Field K] [CharZero K]
    (q c_em cp cm : K) (Qp Qm : Fin 3 → K) (hn : nrm q ≠ 0) :
    kappa q (fun i => Qp i + cp) = kappa q Qp ∧
    Econn q (fun i => Qp i + cp) = Econn q Qp ∧
    twoTerm q c_em (fun i => Qp i + cp) (fun i => Qm i + cm) = twoTerm q c_em Qp Qm := by
  have hn' : IsUnit (nrm q) := isUnit_iff_ne_zero.mpr hn
  have h2 : IsUnit (2 : K) := isUnit_iff_ne_zero.mpr two_ne_zero
  have h3 : IsUnit (3 : K) := isUnit_iff_ne_zero.mpr (by norm_num)
  have hkp : kappa q (fun i => Qp i + cp) = kappa q Qp := by
    rw [QOU.QBeta.WeakVertexTwoTerm.kappa_eq q _ hn', QOU.QBeta.WeakVertexTwoTerm.kappa_eq q Qp hn']
    simp only [Ring.inverse_eq_inv']
    unfold nrm at hn ⊢
    field_simp
    ring
  have hkm : kappa q (fun i => Qm i + cm) = kappa q Qm := by
    rw [QOU.QBeta.WeakVertexTwoTerm.kappa_eq q _ hn', QOU.QBeta.WeakVertexTwoTerm.kappa_eq q Qm hn']
    simp only [Ring.inverse_eq_inv']
    unfold nrm at hn ⊢
    field_simp
    ring
  have hec_p : Econn q (fun i => Qp i + cp) = Econn q Qp := by
    rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq _ _ h2 h3, QOU.QBeta.WeakVertexTwoTerm.Econn_eq _ _ h2 h3,
      hkp]
  have hec_m : Econn q (fun i => Qm i + cm) = Econn q Qm := by
    rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq _ _ h2 h3, QOU.QBeta.WeakVertexTwoTerm.Econn_eq _ _ h2 h3,
      hkm]
  refine ⟨hkp, hec_p, ?_⟩
  simp only [twoTerm, QOU.QBeta.WeakVertexTwoTerm.tTwo, hec_p, hec_m]

/-- **Gatermann–Parrilo Wedderburn Isotypic Decomposition & Frobenius Norm of `E(Q)^conn`:**
`E(Q)^conn = κ(Q) • P₃ + (-κ(Q)/2) • (1 - P₃)` and `Tr((E(Q)^conn)²) = (3/2) κ(Q)²`. -/
theorem Econn_wedderburn_and_trace_sq {K : Type*} [Field K] [CharZero K]
    (q : K) (Q : Fin 3 → K) (hn : nrm q ≠ 0) :
    Econn q Q = kappa q Q • P3 q + (-kappa q Q / 2) • (1 - P3 q) ∧
    (Econn q Q * Econn q Q).trace = (3 / 2 : K) * (kappa q Q) ^ 2 := by
  have h2 : IsUnit (2 : K) := isUnit_iff_ne_zero.mpr two_ne_zero
  have h3 : IsUnit (3 : K) := isUnit_iff_ne_zero.mpr (by norm_num)
  have hn' : IsUnit (nrm q) := isUnit_iff_ne_zero.mpr hn
  have h32 : (3 * Ring.inverse 2 : K) = 3 / 2 := by rw [Ring.inverse_eq_inv]; ring
  have h12 : (Ring.inverse 2 : K) = 1 / 2 := by rw [Ring.inverse_eq_inv]; ring
  refine ⟨?_, ?_⟩
  · rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq q Q h2 h3, h32, h12]
    ext i j
    simp only [Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
    ring
  · rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq q Q h2 h3, h32, h12]
    have hP3_idem := QOU.QBeta.WeakVertexTwoTerm.P3_idem q hn'
    have htrP3 := QOU.QBeta.WeakVertexTwoTerm.trace_P3 q hn'
    have hsq :
        ((3 / 2 : K) • P3 q - (1 / 2 : K) • (1 : Matrix (Fin 3) (Fin 3) K)) *
          ((3 / 2 : K) • P3 q - (1 / 2 : K) • (1 : Matrix (Fin 3) (Fin 3) K)) =
        (3 / 4 : K) • P3 q + (1 / 4 : K) • (1 : Matrix (Fin 3) (Fin 3) K) := by
      ext i j
      have hij := congr_fun (congr_fun hP3_idem i) j
      simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.smul_mul, Matrix.mul_smul,
        one_mul, mul_one, Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply,
        smul_eq_mul]
      rw [hij]
      ring
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, hsq, Matrix.trace_smul, Matrix.trace_add,
      Matrix.trace_smul, Matrix.trace_smul, htrP3, Matrix.trace_one, Fintype.card_fin]
    simp only [smul_eq_mul]
    norm_num
    ring

/-- **Exact Gatermann–Parrilo / Verstichel–van Aggelen Positivity Theorem for `1 + c_em • E(Q)^conn`:**
Over any strict ordered field `F`, the dressed two-term commutant kernel
`1 + c_em • Econn q Q` is positive semidefinite on `W_{±1}` (`∀ x, 0 ≤ xᵀ (1 + c_em E^conn) x`)
**if and only if** `-1 ≤ c_em * kappa q Q ∧ c_em * kappa q Q ≤ 2`. -/
theorem dressedKernel_posSemidef_iff {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (q c_em : F) (Q : Fin 3 → F) :
    (∀ x : Fin 3 → F, 0 ≤ quadForm (1 + c_em • Econn q Q) x) ↔
      (-1 ≤ c_em * kappa q Q ∧ c_em * kappa q Q ≤ 2) := by
  have hn_pos : 0 < nrm q := by
    unfold nrm
    positivity
  have hn : nrm q ≠ 0 := ne_of_gt hn_pos
  have hn_expanded : 1 + q ^ 2 + q ^ 4 ≠ 0 := hn
  have hq2_pos : 0 < q ^ 2 + 1 := by positivity
  have h2 : IsUnit (2 : F) := isUnit_iff_ne_zero.mpr two_ne_zero
  have h3 : IsUnit (3 : F) := isUnit_iff_ne_zero.mpr (by norm_num)
  have h32 : (3 * Ring.inverse 2 : F) = 3 / 2 := by rw [Ring.inverse_eq_inv]; ring
  have h12 : (Ring.inverse 2 : F) = 1 / 2 := by rw [Ring.inverse_eq_inv]; ring
  constructor
  · intro hpsd
    have hv := hpsd ![1, q, q ^ 2]
    have hw := hpsd ![q, -1, 0]
    have hv_eq :
        quadForm (1 + c_em • Econn q Q) ![1, q, q ^ 2] =
          (1 + c_em * kappa q Q) * nrm q := by
      rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq q Q h2 h3, h32, h12]
      unfold quadForm P3 vvT nrm
      simp [Fin.sum_univ_three, Ring.inverse_eq_inv]
      field_simp [hn_expanded]
      ring
    have hw_eq :
        quadForm (1 + c_em • Econn q Q) ![q, -1, 0] =
          (1 - c_em * kappa q Q / 2) * (q ^ 2 + 1) := by
      rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq q Q h2 h3, h32, h12]
      unfold quadForm P3 vvT nrm
      simp [Fin.sum_univ_three, Ring.inverse_eq_inv]
      field_simp [hn_expanded]
      ring
    rw [hv_eq] at hv
    rw [hw_eq] at hw
    have h1 : 0 ≤ 1 + c_em * kappa q Q := nonneg_of_mul_nonneg_left hv hn_pos
    have h2 : 0 ≤ 1 - c_em * kappa q Q / 2 := nonneg_of_mul_nonneg_left hw hq2_pos
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨hlow, hhigh⟩ x
    have hexpand :
        quadForm (1 + c_em • Econn q Q) x =
          ((1 + c_em * kappa q Q) * (x 0 + q * x 1 + q ^ 2 * x 2) ^ 2 +
            (1 - c_em * kappa q Q / 2) *
              ((q * x 0 - x 1) ^ 2 + (q ^ 2 * x 0 - x 2) ^ 2 + (q ^ 2 * x 1 - q * x 2) ^ 2)) /
            nrm q := by
      rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq q Q h2 h3, h32, h12]
      unfold quadForm P3 vvT nrm
      simp [Fin.sum_univ_three, Ring.inverse_eq_inv]
      field_simp [hn_expanded]
      ring
    rw [hexpand]
    apply div_nonneg _ (le_of_lt hn_pos)
    have ha : 0 ≤ 1 + c_em * kappa q Q := by linarith
    have hb : 0 ≤ 1 - c_em * kappa q Q / 2 := by linarith
    positivity

end WeakVertexGaugeAndPositivity

end CartanInnerDerivationAndTwoTerm

section ArchimedeanHadronLineBridge

open QOU.QBeta.WeakVertexTwoTerm (Econn kappa)

/-- Hadron charge-line coupling `t(α) = exp(-α / 2)` on `ℝ` (`Uses Real.exp — archimedean wall`). -/
noncomputable def hadronLineParam (α : ℝ) : ℝ :=
  Real.exp (-α / 2)


end ArchimedeanHadronLineBridge
end QOU.StandardModel.AlphaEmT35Linchpin
