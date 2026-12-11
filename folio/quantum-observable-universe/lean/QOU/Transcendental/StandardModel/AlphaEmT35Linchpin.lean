import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.BraidsAndKnots.WeakVertexT35TraceClosedForm
import QOU.Nuclear.HadronChargeLineCoulomb
import QOU.Transcendental.Nuclear.HadronChargeLineCoulombReal
import QOU.Nuclear.WeakVertexTwoTerm
import QOU.MassTheory.EmCouplingBringZeroMode
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal
import QOU.MassTheory.BringSchwingerNormalizationDerivation
import QOU.Core.AlphaEmT35Linchpin

/-!
# Unconditional `[10]_q` `T(3,5)` Linchpin, Cartan-Commutant Inner Derivation, and `2 ln t = -α_EM(q)` Hadron-Line Bridge: the archimedean step

The algebraic part of this module lives in `QOU.Core.AlphaEmT35Linchpin` (same namespace, same
declaration names). This file keeps what needs the real place.

The ring-level `[10]_q` / Alexander / Burau / Rosso–Jones identities live in Core over a commutative
ring (`q⁻¹` as `Ring.inverse q`, quotients as `* Ring.inverse`, nonvanishing as `IsUnit`; the
`(2,1)` block of `σ₀σ₁` as `heckeM21`). Over a field each specialises by `isUnit_iff_ne_zero`
and `Ring.inverse_eq_inv'`. This file keeps the statements about the field objects of
`QOU.QBeta.WeakVertexTwoTerm` (`nrm`, `P3`, `Econn`, `kappa`, `twoTerm`, defined over a
characteristic-zero field), and the real place: `weakVertex_shift_invariance` and the hadron-line
bridge `t = exp(-α/2)`.

Archimedean step: T2 weakVertex_shift_invariance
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
  have hkp : kappa q (fun i => Qp i + cp) = kappa q Qp := by
    rw [QOU.QBeta.WeakVertexTwoTerm.kappa_eq q _ hn, QOU.QBeta.WeakVertexTwoTerm.kappa_eq q Qp hn]
    unfold nrm at hn ⊢
    field_simp
    ring
  have hkm : kappa q (fun i => Qm i + cm) = kappa q Qm := by
    rw [QOU.QBeta.WeakVertexTwoTerm.kappa_eq q _ hn, QOU.QBeta.WeakVertexTwoTerm.kappa_eq q Qm hn]
    unfold nrm at hn ⊢
    field_simp
    ring
  have hec_p : Econn q (fun i => Qp i + cp) = Econn q Qp := by
    rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq, QOU.QBeta.WeakVertexTwoTerm.Econn_eq, hkp]
  have hec_m : Econn q (fun i => Qm i + cm) = Econn q Qm := by
    rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq, QOU.QBeta.WeakVertexTwoTerm.Econn_eq, hkm]
  refine ⟨hkp, hec_p, ?_⟩
  simp only [twoTerm, QOU.QBeta.WeakVertexTwoTerm.tTwo, hec_p, hec_m]

/-- **Gauge Charge-Scaling Covariance of `twoTerm`:**
Under charge-unit rescaling `Qp ↦ s • Qp`, `Qm ↦ s • Qm` (`s ≠ 0`), `twoTerm` is strictly
scale-invariant under `c_em ↦ s⁻¹ * c_em`:
`twoTerm q (s⁻¹ * c_em) (s • Qp) (s • Qm) = twoTerm q c_em Qp Qm`. -/
theorem twoTerm_gauge_scale_invariance {K : Type*} [Field K] [CharZero K]
    (q c_em s : K) (hs : s ≠ 0) (Qp Qm : Fin 3 → K) :
    twoTerm q (s⁻¹ * c_em) (fun i => s * Qp i) (fun i => s * Qm i) =
      twoTerm q c_em Qp Qm := by
  have hkp : kappa q (fun i => s * Qp i) = s * kappa q Qp := by
    simp [kappa, Matrix.trace_fin_three, Matrix.mul_apply, diagonal]
    ring
  have hkm : kappa q (fun i => s * Qm i) = s * kappa q Qm := by
    simp [kappa, Matrix.trace_fin_three, Matrix.mul_apply, diagonal]
    ring
  have hec_p : Econn q (fun i => s * Qp i) = s • Econn q Qp := by
    rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq, QOU.QBeta.WeakVertexTwoTerm.Econn_eq, hkp, smul_smul]
  have hec_m : Econn q (fun i => s * Qm i) = s • Econn q Qm := by
    rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq, QOU.QBeta.WeakVertexTwoTerm.Econn_eq, hkm, smul_smul]
  simp only [twoTerm, QOU.QBeta.WeakVertexTwoTerm.tTwo, hec_p, hec_m,
    Matrix.smul_mul, Matrix.trace_smul, smul_eq_mul]
  field_simp [hs]

/-- **Cartan Inner-Derivation Hilbert–Schmidt Variance Identity on `P₃`:**
`-(1/2) Tr([diag(Q), P₃]²) = (1/2) ∑_{i,j} ([diag(Q), P₃]_{i,j})² = Tr(diag(Q²) P₃) - (Tr(diag(Q) P₃))²`. -/
theorem innerDeriv_P3_hilbert_schmidt_variance {K : Type*} [Field K] [CharZero K]
    (q : K) (Q : Fin 3 → K) (hn : nrm q ≠ 0) :
    -(1 / 2 : K) * (innerDeriv (diagonal Q) (P3 q) * innerDeriv (diagonal Q) (P3 q)).trace =
      (1 / 2 : K) * ∑ i : Fin 3, ∑ j : Fin 3, (innerDeriv (diagonal Q) (P3 q) i j) ^ 2 ∧
    -(1 / 2 : K) * (innerDeriv (diagonal Q) (P3 q) * innerDeriv (diagonal Q) (P3 q)).trace =
      (diagonal (fun i => (Q i) ^ 2) * P3 q).trace - (diagonal Q * P3 q).trace ^ 2 := by
  have hp3_entry : ∀ i j : Fin 3, P3 q i j = (nrm q)⁻¹ * vvT q i j := fun _ _ => rfl
  have hd_entry : ∀ i j : Fin 3, innerDeriv (diagonal Q) (P3 q) i j =
      (Q i - Q j) * ((nrm q)⁻¹ * vvT q i j) := by
    intro i j
    rw [innerDeriv_diagonal_apply, hp3_entry]
  have hlhs :
      (innerDeriv (diagonal Q) (P3 q) * innerDeriv (diagonal Q) (P3 q)).trace =
        -∑ i : Fin 3, ∑ j : Fin 3, ((Q i - Q j) * ((nrm q)⁻¹ * vvT q i j)) ^ 2 := by
    simp only [Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three, hd_entry, vvT,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    ring
  have hrhs1 :
      ∑ i : Fin 3, ∑ j : Fin 3, (innerDeriv (diagonal Q) (P3 q) i j) ^ 2 =
        ∑ i : Fin 3, ∑ j : Fin 3, ((Q i - Q j) * ((nrm q)⁻¹ * vvT q i j)) ^ 2 := by
    simp only [hd_entry]
  refine ⟨by rw [hlhs, hrhs1]; ring, ?_⟩
  rw [hlhs]
  unfold nrm at hn
  simp only [Fin.sum_univ_three, Matrix.trace_fin_three, Matrix.diagonal_mul, hp3_entry, vvT, nrm]
  simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons]
  field_simp [hn]
  ring

/-- **Gatermann–Parrilo Wedderburn Isotypic Decomposition & Frobenius Norm of `E(Q)^conn`:**
`E(Q)^conn = κ(Q) • P₃ + (-κ(Q)/2) • (1 - P₃)` and `Tr((E(Q)^conn)²) = (3/2) κ(Q)²`. -/
theorem Econn_wedderburn_and_trace_sq {K : Type*} [Field K] [CharZero K]
    (q : K) (Q : Fin 3 → K) (hn : nrm q ≠ 0) :
    Econn q Q = kappa q Q • P3 q + (-kappa q Q / 2) • (1 - P3 q) ∧
    (Econn q Q * Econn q Q).trace = (3 / 2 : K) * (kappa q Q) ^ 2 := by
  refine ⟨?_, ?_⟩
  · rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq]
    ext i j
    simp only [Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
    ring
  · rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq]
    have hP3_idem := QOU.QBeta.WeakVertexTwoTerm.P3_idem q hn
    have htrP3 := QOU.QBeta.WeakVertexTwoTerm.trace_P3 q hn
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
  constructor
  · intro hpsd
    have hv := hpsd ![1, q, q ^ 2]
    have hw := hpsd ![q, -1, 0]
    have hv_eq :
        quadForm (1 + c_em • Econn q Q) ![1, q, q ^ 2] =
          (1 + c_em * kappa q Q) * nrm q := by
      rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq]
      unfold quadForm P3 vvT nrm
      simp [Fin.sum_univ_three]
      field_simp [hn_expanded]
      ring
    have hw_eq :
        quadForm (1 + c_em • Econn q Q) ![q, -1, 0] =
          (1 - c_em * kappa q Q / 2) * (q ^ 2 + 1) := by
      rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq]
      unfold quadForm P3 vvT nrm
      simp [Fin.sum_univ_three]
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
      rw [QOU.QBeta.WeakVertexTwoTerm.Econn_eq]
      unfold quadForm P3 vvT nrm
      simp [Fin.sum_univ_three]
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

/-- Archimedean `ℝ` specialisation of `dressedKernel_posSemidef_iff` (prescribed `§7c` `_real` bridge). -/
theorem dressedKernel_posSemidef_iff_real (q c_em : ℝ) (Q : Fin 3 → ℝ) :
    (∀ x : Fin 3 → ℝ, 0 ≤ quadForm (1 + c_em • Econn q Q) x) ↔
      (-1 ≤ c_em * kappa q Q ∧ c_em * kappa q Q ≤ 2) :=
  dressedKernel_posSemidef_iff (F := ℝ) q c_em Q

/-- Hadron charge-line coupling `t(α) = exp(-α / 2)` on `ℝ` (`Uses Real.exp — archimedean wall`). -/
noncomputable def hadronLineParam (α : ℝ) : ℝ :=
  Real.exp (-α / 2)

theorem hadronLineParam_pos (α : ℝ) : 0 < hadronLineParam α := by
  unfold hadronLineParam
  exact Real.exp_pos _

/-- Exact logarithmic coupling identity: `2 * log (hadronLineParam α) = -α`. -/
theorem two_log_hadronLineParam_eq_neg_alpha (α : ℝ) :
    2 * Real.log (hadronLineParam α) = -α := by
  unfold hadronLineParam
  rw [Real.log_exp]
  ring

/-- **Bidirectional Equivalence (`2 ln t = -α ↔ t = exp(-α / 2)`):**
For any `t > 0`, the `HadronChargeLineCoulomb` pair splitting `2 log t` equals `-α` if and only if
`t = exp(-α / 2)`. -/
theorem two_log_eq_neg_alpha_iff (t α : ℝ) (ht : 0 < t) :
    2 * Real.log t = -α ↔ t = hadronLineParam α := by
  unfold hadronLineParam
  constructor
  · intro h
    have hlog : Real.log t = -α / 2 := by linarith
    rw [← hlog, Real.exp_log ht]
  · rintro rfl
    exact two_log_hadronLineParam_eq_neg_alpha α

/-- Exact hadron-line pair energy and `(pp - nn)` splitting at `t = exp(-α / 2)` (`qou-ha6c`). -/
theorem hadronLine_emEnergy_and_pp_sub_nn (Ef : ℕ → ℕ → ℝ) (hiso : Ef 2 2 = Ef 1 1)
    (α : ℝ) (nA nB : ℕ) :
    QOU.QBeta.HadronChargeLineCoulomb.emEnergy (hadronLineParam α) nA nB =
      -α * ((QOU.QBeta.HadronChargeLineCoulomb.chargeOf nA : ℝ) *
        (QOU.QBeta.HadronChargeLineCoulomb.chargeOf nB : ℝ)) ∧
    (Ef 2 2 + QOU.QBeta.HadronChargeLineCoulomb.emEnergy (hadronLineParam α) 2 2) -
      (Ef 1 1 + QOU.QBeta.HadronChargeLineCoulomb.emEnergy (hadronLineParam α) 1 1) = -α := by
  have ht := hadronLineParam_pos α
  refine ⟨?_, ?_⟩
  · rw [QOU.QBeta.HadronChargeLineCoulomb.log_monodromy _ ht, two_log_hadronLineParam_eq_neg_alpha]
  · rw [QOU.QBeta.HadronChargeLineCoulomb.total_pp_sub_nn Ef hiso _ ht,
      two_log_hadronLineParam_eq_neg_alpha]

/-- Exact double-braiding holonomy square `(hadronLineParam α)² = exp(-α)`. -/
theorem hadronLineParam_sq (α : ℝ) :
    (hadronLineParam α) ^ 2 = Real.exp (-α) := by
  unfold hadronLineParam
  rw [← Real.exp_nat_mul]
  congr 1
  ring

/-- **Rigorous Alternating Taylor Jet Bounds for `1 - t² = 1 - exp(-α)` (`hadronLine_jet_bounds`):**
For every `α ≥ 0`, the double-braiding chordal holonomy defect `1 - (hadronLineParam α)²` satisfies
`α - α²/2 ≤ 1 - t² ≤ α - α²/2 + α³/6` (and `1 - t² ≤ α`). -/
theorem hadronLine_jet_bounds (α : ℝ) (hα : 0 ≤ α) :
    1 - (hadronLineParam α) ^ 2 ≤ α ∧
    α - α ^ 2 / 2 ≤ 1 - (hadronLineParam α) ^ 2 ∧
    1 - (hadronLineParam α) ^ 2 ≤ α - α ^ 2 / 2 + α ^ 3 / 6 := by
  rw [hadronLineParam_sq]
  have h1 : 1 - α ≤ Real.exp (-α) := by
    have := Real.add_one_le_exp (-α)
    linarith
  have hub1 : 1 - Real.exp (-α) ≤ α := by linarith
  have hg2_mono : MonotoneOn (fun x : ℝ => 1 - x + x ^ 2 / 2 - Real.exp (-x)) (Set.Ici 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
    · fun_prop
    · fun_prop
    · intro x hx
      have hderiv : HasDerivAt (fun y : ℝ => 1 - y + y ^ 2 / 2 - Real.exp (-y))
          (-1 + x + Real.exp (-x)) x := by
        have hd1 : HasDerivAt (fun y : ℝ => 1 - y + y ^ 2 / 2) (-1 + x) x := by
          convert ((hasDerivAt_const x (1 : ℝ)).sub (hasDerivAt_id x)).add
            (((hasDerivAt_pow 2 x).div_const 2)) using 1
          ring
        have hd2 : HasDerivAt (fun y : ℝ => Real.exp (-y)) (-Real.exp (-x)) x := by
          simpa using (Real.hasDerivAt_exp (-x)).comp x (hasDerivAt_id x).neg
        convert hd1.sub hd2 using 1
        ring
      rw [hderiv.deriv]
      have := Real.add_one_le_exp (-x)
      linarith
  have hg2_nonneg : 0 ≤ 1 - α + α ^ 2 / 2 - Real.exp (-α) := by
    have h0 := hg2_mono (Set.self_mem_Ici) hα hα
    simp at h0
    linarith
  have hg3_mono : MonotoneOn (fun x : ℝ => x - x ^ 2 / 2 + x ^ 3 / 6 - (1 - Real.exp (-x)))
      (Set.Ici 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
    · fun_prop
    · fun_prop
    · intro x hx
      have hx0 : 0 ≤ x := (Set.mem_Ioi.mp (interior_Ici (a := (0 : ℝ)) ▸ hx)).le
      have hderiv : HasDerivAt (fun y : ℝ => y - y ^ 2 / 2 + y ^ 3 / 6 - (1 - Real.exp (-y)))
          (1 - x + x ^ 2 / 2 - Real.exp (-x)) x := by
        have hd1 : HasDerivAt (fun y : ℝ => y - y ^ 2 / 2 + y ^ 3 / 6)
            (1 - x + x ^ 2 / 2) x := by
          convert ((hasDerivAt_id x).sub ((hasDerivAt_pow 2 x).div_const 2)).add
            ((hasDerivAt_pow 3 x).div_const 6) using 1
          ring
        have hd2 : HasDerivAt (fun y : ℝ => 1 - Real.exp (-y)) (Real.exp (-x)) x := by
          have hexp : HasDerivAt (fun y : ℝ => Real.exp (-y)) (-Real.exp (-x)) x := by
            simpa using (Real.hasDerivAt_exp (-x)).comp x (hasDerivAt_id x).neg
          convert (hasDerivAt_const x (1 : ℝ)).sub hexp using 1
          ring
        exact hd1.sub hd2
      rw [hderiv.deriv]
      have h0 := hg2_mono (Set.self_mem_Ici) hx0 hx0
      simp at h0
      linarith
  have hg3_nonneg : 0 ≤ α - α ^ 2 / 2 + α ^ 3 / 6 - (1 - Real.exp (-α)) := by
    have h0 := hg3_mono (Set.self_mem_Ici) hα hα
    simp at h0
    linarith
  exact ⟨hub1, by linarith, by linarith⟩

/-- **Unique Zero-Parameter `c_em` Pinning Characterization (`cEm_normalization_characterization`):**
Characterizes the three parameter-free normalization conditions fixing `c_em` without empirical input:
1. **Monodromy log-coupling matching:** `c_em = -2 log (hadronLineParam α)` uniquely pins `c_em = α`.
2. **Chordal holonomy defect matching:** `c_em = 1 - (hadronLineParam α)²` uniquely pins
   `c_em = 1 - exp(-α)` (agreeing with `α` to `O(α²)` via `hadronLine_jet_bounds`).
3. **Categorical Lagrangian Reeb-scale matching:** equating the two-term nucleon Coulomb prefactor
   `(1 - q⁻¹)² * (c_em / 3)` (`NucleonQEDCovariance`) to the `CategoricalLagrangian` matter Reeb
   prefactor `(1 - q⁻¹) * (k / 3)` (`1 - q⁻¹ ≠ 0`) uniquely pins `c_em = k / (1 - q⁻¹)`. -/
theorem cEm_normalization_characterization (c_em α q k : ℝ) (hq1 : 1 - q⁻¹ ≠ 0) :
    (c_em = -2 * Real.log (hadronLineParam α) ↔ c_em = α) ∧
    (c_em = 1 - (hadronLineParam α) ^ 2 ↔ c_em = 1 - Real.exp (-α)) ∧
    ((1 - q⁻¹) ^ 2 * (c_em / 3) = (1 - q⁻¹) * (k / 3) ↔ c_em = k / (1 - q⁻¹)) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [show -2 * Real.log (hadronLineParam α) = -(2 * Real.log (hadronLineParam α)) by ring,
      two_log_hadronLineParam_eq_neg_alpha, neg_neg]
  · rw [hadronLineParam_sq]
  · constructor
    · intro h
      have h' : (1 - q⁻¹) * c_em = k := by
        have hmul : (1 - q⁻¹) * ((1 - q⁻¹) * c_em - k) = 0 := by linear_combination 3 * h
        rcases mul_eq_zero.mp hmul with hzero | hsub
        · exact absurd hzero hq1
        · linarith
      rw [eq_div_iff hq1, mul_comm]
      exact h'
    · rintro rfl
      field_simp [hq1]

end ArchimedeanHadronLineBridge

end QOU.StandardModel.AlphaEmT35Linchpin
