import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.StandardModel.ThetaQcdFramingCp
import ToricConicOpt.ConfinementLayerTower
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.Core.StrongCPWritheCancellationAndStringTension

/-!
# StrongCPWritheCancellationAndStringTension: the archimedean step

The algebraic part of this module lives in `QOU.Core.StrongCPWritheCancellationAndStringTension` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters only through `Real.log` and `Real.exp` in `wilsonStringTension_real` and
`markovAreaDecay_real`. `QuadI.ofReal` is the ring-generic embedding `R → R[i]`, not `Complex.ofReal`,
so the writhe and Hermitian/Jarlskog sections are in Core. The singlet projector, the balanced Hecke
phase, the Casimir table, the Markov step `markovZ3`, the Creutz ratio and `wilsonStringTension` are
restated in Core over a commutative ring without fractions (integral singlet Gram matrix, Casimir in
units of `C₂/3`, non-numeral units inverted by `Ring.inverse`, Creutz ratio cross-multiplied; owner
ruling 2026-12-07). The CP-even phase lemmas stay here until `ThetaQcdFramingCp.IsPurePhase` and
`ColorSectorCPEven` are restated over a commutative ring, since the base-ring check bars field
binders from Core. The former `[Field K]` statements are in fsh-guts
(`retired-lean/strongcp-field-2026-12-07`).

Archimedean step: T2 markovAreaDecay_real
-/
set_option autoImplicit false

namespace QOU.StandardModel.StrongCPWritheCancellationAndStringTension

open scoped BigOperators
open Matrix
open QOU.StandardModel.ThetaQCDFraming (BarInvolution IsCPEven IsPurePhase ColorSectorCPEven)
open QOU.MathlibInfra.ConfinementLayerTower (ConfinementLayer natConfigToInt configCost)
open QOU.QInteger (qIntBal qIntBal_def)

-- ============================================================================
-- §1. Topological Writhe Cancellation, [1^3] Singlet Projector & ColorSectorCPEven
-- ============================================================================

section TopologicalWritheAndSinglet
/-- Integer-exponent framing phase $q^m$ ($m \in \mathbb{Z}$) is a pure phase whenever `bar q = q⁻¹`. -/
theorem purePhase_zpow {K : Type*} [Field K] [BarInvolution K]
    {q : K} (hq : q ≠ 0) (hbarq : BarInvolution.bar q = q⁻¹) (m : ℤ) :
    IsPurePhase (q ^ m) := by
  unfold IsPurePhase
  cases m with
  | ofNat n =>
    simp only [Int.ofNat_eq_coe, zpow_natCast]
    exact QOU.StandardModel.ThetaQCDFraming.bar_qpow hbarq n
  | negSucc n =>
    simp only [zpow_negSucc, inv_inv]
    have hbar_inv : ∀ x : K, x ≠ 0 → BarInvolution.bar x⁻¹ = (BarInvolution.bar x)⁻¹ := by
      intro x hx
      have hmul : BarInvolution.bar x * BarInvolution.bar x⁻¹ = 1 := by
        rw [← BarInvolution.bar_mul, mul_inv_cancel₀ hx, BarInvolution.bar_one]
      exact (inv_eq_of_mul_eq_one_right hmul).symm
    rw [hbar_inv (q ^ (n + 1)) (pow_ne_zero _ hq),
      QOU.StandardModel.ThetaQCDFraming.bar_qpow hbarq (n + 1), inv_inv]

/-- CP-evenness criterion for signed writhe framing phases $q^m$ ($m \in \mathbb{Z}$):
    `IsCPEven (q ^ m) ↔ q ^ (2 * m) = 1`. -/
theorem cpEven_zpow_iff {K : Type*} [Field K] [BarInvolution K]
    {q : K} (hq : q ≠ 0) (hbarq : BarInvolution.bar q = q⁻¹) (m : ℤ) :
    IsCPEven (q ^ m) ↔ q ^ (2 * m) = 1 := by
  have hpure : BarInvolution.bar (q ^ m) = (q ^ m)⁻¹ := purePhase_zpow hq hbarq m
  unfold IsCPEven
  rw [hpure]
  have hqm : q ^ m ≠ 0 := zpow_ne_zero m hq
  constructor
  · intro h
    calc q ^ (2 * m) = q ^ (m + m) := by rw [two_mul]
      _ = q ^ m * q ^ m := zpow_add₀ hq m m
      _ = q ^ m * (q ^ m)⁻¹ := by rw [h]
      _ = 1 := mul_inv_cancel₀ hqm
  · intro h
    have hmul : q ^ m * q ^ m = 1 := by
      rw [← zpow_add₀ hq m m, ← two_mul]
      exact h
    exact inv_eq_of_mul_eq_one_left hmul

/-- **Constructive Discharge of `ColorSectorCPEven` on Mirror-Paired Vacuum Configurations**:
    For ANY braid word `w` (in particular `t29GluonBraidWord`, realizing $T(2,9) \oplus \overline{T(2,9)}$),
    the closed mirror-paired framing phase $q^{w(\beta \oplus \overline{\beta})} = q^0 = 1$ satisfies all
    axioms of `ColorSectorCPEven K` with `framingPhase = 1` ($\theta_{\mathrm{top}} = 0$). -/
def colorSectorCPEvenOfMirrorPair (K : Type*) [Field K] [BarInvolution K]
    (q : K) (hq : q ≠ 0) (hbarq : BarInvolution.bar q = q⁻¹)
    (w : List BraidCrossing) : ColorSectorCPEven K where
  framingPhase := q ^ (writheWord (w ++ mirrorWord w))
  framing_nonzero := zpow_ne_zero _ hq
  framing_pure := purePhase_zpow hq hbarq _
  framing_cp_even := by
    rw [(writheWord_mirror_pair_eq_zero w).1, zpow_zero]
    exact BarInvolution.bar_one

theorem colorSectorCPEvenOfMirrorPair_eq_one {K : Type*} [Field K] [BarInvolution K]
    (q : K) (hq : q ≠ 0) (hbarq : BarInvolution.bar q = q⁻¹)
    (w : List BraidCrossing) :
    (colorSectorCPEvenOfMirrorPair K q hq hbarq w).framingPhase = 1 := by
  change q ^ (writheWord (w ++ mirrorWord w)) = 1
  rw [(writheWord_mirror_pair_eq_zero w).1, zpow_zero]

/-- **Strict Exclusion of $\theta_{\mathrm{top}} = \pi$ (`Θ = -1`) at Any Ordered Real Substrate $q > 0, q \neq 1$**:
    Over any ordered field, if $q > 0$ and $q \neq 1$, then `IsCPEven (q ^ m)` holds **if and only if**
    $m = 0$, forcing $q^m = +1$ ($\theta_{\mathrm{top}} = 0$) and strictly ruling out $q^m = -1$ ($\theta = \pi$),
    while simultaneously proving that a single unpaired $T(2,9)$ tube ($m = 9$) is NOT CP-even. -/
theorem cpEven_zpow_iff_zero_and_ne_neg_one
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [BarInvolution K]
    {q : K} (hq_pos : 0 < q) (hq_ne_one : q ≠ 1) (hbarq : BarInvolution.bar q = q⁻¹) (m : ℤ) :
    (IsCPEven (q ^ m) ↔ m = 0) ∧
    (IsCPEven (q ^ m) → q ^ m = 1 ∧ q ^ m ≠ -1) ∧
    ¬ IsCPEven (q ^ (writheWord t29GluonBraidWord)) := by
  have hq_nz : q ≠ 0 := ne_of_gt hq_pos
  have hzpow_eq_one_iff : ∀ k : ℤ, q ^ k = 1 ↔ k = 0 := by
    intro k
    constructor
    · intro hk
      cases k with
      | ofNat n =>
        rcases Nat.eq_zero_or_pos n with rfl | hn_pos
        · rfl
        · rw [Int.ofNat_eq_coe, zpow_natCast] at hk
          rcases lt_or_gt_of_ne hq_ne_one with hlt | hgt
          · exact absurd hk (ne_of_lt (pow_lt_one₀ (le_of_lt hq_pos) hlt (Nat.ne_of_gt hn_pos)))
          · exact absurd hk (ne_of_gt (one_lt_pow₀ hgt (Nat.ne_of_gt hn_pos)))
      | negSucc n =>
        rw [zpow_negSucc, inv_eq_one] at hk
        rcases lt_or_gt_of_ne hq_ne_one with hlt | hgt
        · exact absurd hk (ne_of_lt (pow_lt_one₀ (le_of_lt hq_pos) hlt (Nat.succ_ne_zero n)))
        · exact absurd hk (ne_of_gt (one_lt_pow₀ hgt (Nat.succ_ne_zero n)))
    · rintro rfl
      exact zpow_zero q
  have hiff : IsCPEven (q ^ m) ↔ m = 0 := by
    rw [cpEven_zpow_iff hq_nz hbarq m, hzpow_eq_one_iff (2 * m)]
    omega
  refine ⟨hiff, ?_, ?_⟩
  · intro hcp
    have hm0 : m = 0 := hiff.mp hcp
    subst hm0
    rw [zpow_zero]
    exact ⟨rfl, by linarith⟩
  · rw [substrate_and_gluon_writhe_identities.2.2.1, cpEven_zpow_iff hq_nz hbarq 9,
      hzpow_eq_one_iff (2 * 9)]
    omega

end TopologicalWritheAndSinglet

-- ============================================================================
-- §3. SU(3)_c Quadratic Casimir Scaling & Markov-Trace / ConfinementLayer String Tension
-- ============================================================================

section CasimirAndStringTension

/-- Archimedean Wilson string tension $\sigma_{\mathrm{model}}(z, a_{\mathrm{cal}}) = (-\ln z) / a_{\mathrm{cal}}^2$ over `ℝ`. -/
noncomputable def wilsonStringTension_real (z aCal : ℝ) : ℝ :=
  wilsonStringTension (-Real.log z) aCal

/-- **Archimedean Exponential Area-Law & Strict String-Tension Positivity (`_real` pair of `markovAreaDecay`)**:
    For any Markov step $0 < z < 1$ (in particular $z = z_3(q)$ on $q \in (0, 3/2]$) and lattice spacing
    $a_{\mathrm{cal}} \neq 0$, $z^A = \exp(-(-\ln z) \cdot A)$, $\sigma_{\mathrm{model}}(z, a_{\mathrm{cal}}) > 0$,
    and Casimir scaling relates the adjoint and fundamental tensions by $\sigma_{\mathbf{8}} = \frac{9}{4}\sigma_{\mathbf{3}}$. -/
theorem markovAreaDecay_real {z aCal : ℝ} (hz0 : 0 < z) (hz1 : z < 1) (ha : aCal ≠ 0) (A : ℕ) :
    z ^ A = Real.exp (-((-Real.log z) * (A : ℝ))) ∧
    0 < wilsonStringTension_real z aCal ∧
    wilsonStringTension ((9 / 4 : ℝ) * (-Real.log z)) aCal =
      (9 / 4 : ℝ) * wilsonStringTension_real z aCal := by
  refine ⟨?_, ?_, ?_⟩
  · have hexp : z = Real.exp (Real.log z) := (Real.exp_log hz0).symm
    conv_lhs => rw [hexp]
    rw [← Real.exp_nat_mul]
    congr 1
    ring
  · unfold wilsonStringTension_real wilsonStringTension
    have hlog_neg : Real.log z < 0 := Real.log_neg hz0 hz1
    rw [Ring.inverse_eq_inv']
    exact mul_pos (neg_pos.mpr hlog_neg) (inv_pos.mpr (sq_pos_of_ne_zero ha))
  · unfold wilsonStringTension_real wilsonStringTension
    ring

end CasimirAndStringTension

end QOU.StandardModel.StrongCPWritheCancellationAndStringTension
