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
so the writhe and Hermitian/Jarlskog sections are in Core. The `[Field K]` sections (the singlet
projector, CP-even phases, Casimir scaling and the Markov string tension) stay here until they are
restated over a commutative ring, since the base-ring check bars field binders from Core.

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
/-- Rank-1 colour-singlet $[1^3]$ projector $P_{(1^3)} = \frac{1}{6}|\varepsilon\rangle\langle\varepsilon|$
    on $V_3^{\otimes 3} \cong K^{27}$ over any `[Field K]`. -/
def singletProj3 (K : Type*) [Field K] :
    Matrix (Fin 3 × Fin 3 × Fin 3) (Fin 3 × Fin 3 × Fin 3) K :=
  Matrix.of fun ⟨i₁, j₁, k₁⟩ ⟨i₂, j₂, k₂⟩ =>
    ((leviCivita3 i₁ j₁ k₁ : K) * (leviCivita3 i₂ j₂ k₂ : K)) / 6

/-- Exact idempotency $P_{(1^3)}^2 = P_{(1^3)}$ and rank-1 trace $\mathrm{Tr}(P_{(1^3)}) = 1$
    over any `[Field K]` with `(6 : K) ≠ 0`. -/
theorem singletProj3_idempotent_and_trace_one {K : Type*} [Field K] (h6 : (6 : K) ≠ 0) :
    singletProj3 K * singletProj3 K = singletProj3 K ∧
    Matrix.trace (singletProj3 K) = 1 := by
  have h36 : (36 : K) ≠ 0 := by
    have h66 : (36 : K) = 6 * 6 := by ring
    rw [h66]
    exact mul_ne_zero h6 h6
  have hsum : (∑ x : Fin 3 × Fin 3 × Fin 3, (leviCivita3 x.1 x.2.1 x.2.2 : K) ^ 2) = 6 := by
    have hZ : (∑ x : Fin 3 × Fin 3 × Fin 3, (leviCivita3 x.1 x.2.1 x.2.2) ^ 2) = 6 := by decide
    have hK := congrArg (Int.cast : ℤ → K) hZ
    push_cast at hK
    exact hK
  constructor
  · ext x y
    simp only [Matrix.mul_apply, singletProj3, Matrix.of_apply]
    have hfactor :
        (∑ z : Fin 3 × Fin 3 × Fin 3,
          (leviCivita3 x.1 x.2.1 x.2.2 : K) * (leviCivita3 z.1 z.2.1 z.2.2 : K) / 6 *
            ((leviCivita3 z.1 z.2.1 z.2.2 : K) * (leviCivita3 y.1 y.2.1 y.2.2 : K) / 6)) =
          ((leviCivita3 x.1 x.2.1 x.2.2 : K) * (leviCivita3 y.1 y.2.1 y.2.2 : K) / 36) *
            (∑ z : Fin 3 × Fin 3 × Fin 3, (leviCivita3 z.1 z.2.1 z.2.2 : K) ^ 2) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl ?_
      intro z _
      field_simp [h6, h36]
      ring
    rw [hfactor, hsum]
    field_simp [h6, h36]
    ring
  · simp only [Matrix.trace, Matrix.diag, singletProj3, Matrix.of_apply]
    have htr :
        (∑ x : Fin 3 × Fin 3 × Fin 3,
          (leviCivita3 x.1 x.2.1 x.2.2 : K) * (leviCivita3 x.1 x.2.1 x.2.2 : K) / 6) =
          (∑ x : Fin 3 × Fin 3 × Fin 3, (leviCivita3 x.1 x.2.1 x.2.2 : K) ^ 2) / 6 := by
      rw [Finset.sum_div]
      refine Finset.sum_congr rfl ?_
      intro x _
      ring
    rw [htr, hsum, div_self h6]

/-- **Balanced $[1^3]$ Hecke Eigenvalue & Colour-Strand Exchange Cancellation**:
    In $H_3(q)$ ($\sigma_i^2 = (q - q^{-1})\sigma_i + 1$), the antisymmetric $[1^3]$ representation
    sends $\sigma_i \mapsto -q^{-1}$, so the $\mathrm{SL}_3$-balanced generator $\tilde{\sigma}_i = q \sigma_i$
    acts as $q \cdot (-q^{-1}) = -1$, and for every 3-strand word $w$ its eigenvalue $(-1)^{w(\beta)}$
    cancels the Levi-Civita strand-permutation sign $\mathrm{sgn}(\pi(w))$ identically (`= +1`). -/
theorem balanced_singlet_hecke_phase_eq_one {K : Type*} [Field K] {q : K} (hq : q ≠ 0)
    (w : List BraidCrossing) (hw : ∀ c ∈ w, c.idx + 1 < 3) :
    (q * (-q⁻¹)) ^ (writheWord w) * ((Equiv.Perm.sign (wordPerm 3 w) : ℤ) : K) = 1 := by
  have hqm : q * (-q⁻¹) = -1 := by
    rw [mul_neg, mul_inv_cancel₀ hq]
  rw [hqm]
  induction w with
  | nil =>
    simp [wordPerm, writheWord]
  | cons c rest ih =>
    have hc : c.idx + 1 < 3 := hw c List.mem_cons_self
    have hrest : ∀ c' ∈ rest, c'.idx + 1 < 3 := fun c' hm => hw c' (List.mem_cons_of_mem c hm)
    have hcsign : ((Equiv.Perm.sign (crossingPerm 3 c) : ℤ) : K) = -1 := by
      have h1 := crossingPerm_sign_eq_neg_one hc
      rcases c with ⟨idx, pos⟩
      cases pos <;> (simp [crossingSign] at h1; rw [h1]; norm_num)
    have hpowc : (-1 : K) ^ (crossingSign c) = -1 := by
      rcases c with ⟨idx, pos⟩
      cases pos <;> simp [crossingSign]
    simp only [wordPerm, map_mul, Units.val_mul, Int.cast_mul, writheWord_cons]
    rw [zpow_add₀ (by norm_num : (-1 : K) ≠ 0), hpowc, hcsign]
    calc (-1 : K) * (-1 : K) ^ writheWord rest * (-1 * ((Equiv.Perm.sign (wordPerm 3 rest) : ℤ) : K))
        = (-1 : K) ^ writheWord rest * ((Equiv.Perm.sign (wordPerm 3 rest) : ℤ) : K) := by ring
      _ = 1 := ih hrest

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

/-- **Exact $\mathfrak{su}(3)_c$ Fundamental Casimir Operator $C_2(\mathbf{3}) = \frac{4}{3} I_3$**
    over any `[Field K]` with `(2 : K) ≠ 0` and `(3 : K) ≠ 0`. -/
theorem su3_fundamental_casimir_matrix {K : Type*} [Field K]
    (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0) :
    ((2 : K)⁻¹ • ((∑ a : Fin 3, ∑ b : Fin 3, matUnit3 a b * matUnit3 b a) -
      (3 : K)⁻¹ • (1 : Matrix (Fin 3) (Fin 3) K))) =
      (4 / 3 : K) • (1 : Matrix (Fin 3) (Fin 3) K) := by
  ext i j
  simp only [Matrix.smul_apply, Matrix.sub_apply, Matrix.sum_apply, Matrix.one_apply,
    matUnit3, Matrix.mul_apply, Matrix.of_apply, smul_eq_mul]
  fin_cases i <;> fin_cases j <;>
    (simp [Fin.sum_univ_three]; try (field_simp [h2, h3]; ring))

/-- **Exact $\mathfrak{su}(3)_c$ Adjoint Casimir Eigenvalue $C_2(\mathbf{8}) = 3$ on Traceless Matrices**:
    Over any `[Field K]` with `(2 : K) ≠ 0`, every traceless $X \in \mathfrak{sl}_3(K)$ satisfies
    $\frac{1}{2}\sum_{a,b} [E_{ab}, [E_{ba}, X]] = 3 X$. -/
theorem su3_adjoint_casimir_matrix {K : Type*} [Field K] (h2 : (2 : K) ≠ 0)
    {X : Matrix (Fin 3) (Fin 3) K} (htr : Matrix.trace X = 0) :
    ((2 : K)⁻¹ • (∑ a : Fin 3, ∑ b : Fin 3,
      matComm (matUnit3 a b) (matComm (matUnit3 b a) X))) =
      (3 : K) • X := by
  rw [su3_adjoint_casimir_scaled, htr, mul_zero, zero_smul, sub_zero, smul_smul]
  have h62 : (2 : K)⁻¹ * 6 = 3 := by field_simp [h2]; ring
  rw [h62]

/-- General $\mathfrak{su}(3)_c$ quadratic Casimir eigenvalue $C_2(p, q) = \frac{1}{3}(p^2 + pq + q^2 + 3p + 3q)$
    for highest-weight Dynkin labels $(p, q)$. -/
def su3CasimirDynkin (K : Type*) [Field K] (p q : ℕ) : K :=
  ((p ^ 2 + p * q + q ^ 2 + 3 * p + 3 * q : ℕ) : K) / 3

/-- Exact $\mathfrak{su}(3)_c$ Casimir table, Casimir scaling ratio $C_2(\mathbf{8})/C_2(\mathbf{3}) = 9/4$,
    meson singlet-vs-octet one-gluon exchange, and the $\frac{1}{2}$ baryon Y-junction pairwise law. -/
theorem su3_casimir_scaling_and_baryon_half_law {K : Type*} [Field K]
    (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0) :
    su3CasimirDynkin K 0 0 = 0 ∧
    su3CasimirDynkin K 1 0 = 4 / 3 ∧
    su3CasimirDynkin K 0 1 = 4 / 3 ∧
    su3CasimirDynkin K 2 0 = 10 / 3 ∧
    su3CasimirDynkin K 1 1 = 3 ∧
    su3CasimirDynkin K 3 0 = 6 ∧
    su3CasimirDynkin K 1 1 / su3CasimirDynkin K 1 0 = 9 / 4 ∧
    (su3CasimirDynkin K 0 0 - su3CasimirDynkin K 1 0 - su3CasimirDynkin K 0 1) / 2 = -(4 / 3) ∧
    (su3CasimirDynkin K 1 1 - su3CasimirDynkin K 1 0 - su3CasimirDynkin K 0 1) / 2 = 1 / 6 ∧
    (su3CasimirDynkin K 0 0 - 3 * su3CasimirDynkin K 1 0) / 6 =
      (1 / 2 : K) * ((su3CasimirDynkin K 0 0 - su3CasimirDynkin K 1 0 - su3CasimirDynkin K 0 1) / 2) := by
  have h4 : (4 : K) ≠ 0 := by
    have : (4 : K) = 2 * 2 := by ring
    rw [this]; exact mul_ne_zero h2 h2
  have h6 : (6 : K) ≠ 0 := by
    have : (6 : K) = 2 * 3 := by ring
    rw [this]; exact mul_ne_zero h2 h3
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (unfold su3CasimirDynkin; push_cast; field_simp [h2, h3, h4, h6]; try ring)

/-- Rank-3 positive-crossing Markov trace step $z_3(q) = q^3 / (q^2 + 1 + q^{-2})$. -/
def markovZ3 {K : Type*} [Field K] (q : K) : K :=
  q ^ 3 / (q ^ 2 + 1 + (q ^ 2)⁻¹)

/-- Bar-symmetric rank-3 quantum-dimension reciprocal $z_3^{\mathrm{sym}}(q) = 1 / (q^2 + 1 + q^{-2})$. -/
def markovZ3Sym {K : Type*} [Field K] (q : K) : K :=
  1 / (q ^ 2 + 1 + (q ^ 2)⁻¹)

/-- Negative-crossing / bar-conjugate rank-3 Markov step $z_3^{(-)}(q) = q^{-3} / (q^2 + 1 + q^{-2})$. -/
def markovZ3Neg {K : Type*} [Field K] (q : K) : K :=
  (q ^ 3)⁻¹ / (q ^ 2 + 1 + (q ^ 2)⁻¹)

/-- Exact bridge to `QOU.QInteger.qIntBal q 3` (`[3]_q = (q^3 - q^{-3})/(q - q^{-1}) = q^2 + 1 + q^{-2}`)
    and bar-duality $z_3(q^{-1}) = z_3^{(-)}(q)$, $z_3(q) \cdot z_3^{(-)}(q) = z_3^{\mathrm{sym}}(q)^2$. -/
theorem markovZ3_eq_div_qIntBal_and_bar_duality {K : Type*} [Field K]
    {q : K} (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) :
    qIntBal q 3 = q ^ 2 + 1 + (q ^ 2)⁻¹ ∧
    markovZ3 q = q ^ 3 / qIntBal q 3 ∧
    markovZ3 q⁻¹ = markovZ3Neg q ∧
    markovZ3 q * markovZ3Neg q = (markovZ3Sym q) ^ 2 := by
  have hsub : q - q⁻¹ ≠ 0 := by
    intro h0
    apply hq2
    have hqq : q = q⁻¹ := sub_eq_zero.mp h0
    calc q ^ 2 = q * q := sq q
      _ = q * q⁻¹ := by nth_rw 2 [hqq]
      _ = 1 := mul_inv_cancel₀ hq
  have hq3 : qIntBal q 3 = q ^ 2 + 1 + (q ^ 2)⁻¹ := by
    rw [qIntBal_def]
    rw [div_eq_iff hsub]
    field_simp [hq]
    ring
  refine ⟨hq3, by rw [markovZ3, hq3], ?_, ?_⟩
  · unfold markovZ3 markovZ3Neg
    field_simp [hq]
    try ring
  · unfold markovZ3 markovZ3Neg markovZ3Sym
    field_simp [hq]
    try ring

/-- **Strict Confinement Window $0 < z_3(q) < 1$ on $q \in (0, 3/2]$ and $0 < z_3^{\mathrm{sym}}(q) \le 1/3$**:
    Over any strict ordered field, $z_3^{\mathrm{sym}}(q) \in (0, 1/3]$ for all $q > 0$, while
    $z_3(q) = q^3/[3]_q$ satisfies $0 < z_3(q) < 1$ for every $0 < q \le 3/2$ (enclosing the
    physical QOU substrate $q_0 \approx 1.110 \in (1, 3/2)$), whereas at $q = 2$, $z_3(2) = 32/21 > 1$. -/
theorem markovZ3_confinement_bounds
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) :
    0 < markovZ3Sym q ∧
    markovZ3Sym q ≤ 1 / 3 ∧
    (q ≤ 3 / 2 → 0 < markovZ3 q ∧ markovZ3 q < 1) ∧
    markovZ3 (2 : K) = 32 / 21 := by
  have hq_nz : q ≠ 0 := ne_of_gt hq
  have hq2_pos : 0 < q ^ 2 := sq_pos_of_pos hq
  have hden_ge_three : 3 ≤ q ^ 2 + 1 + (q ^ 2)⁻¹ := by
    have hsq : 0 ≤ (q - q⁻¹) ^ 2 := sq_nonneg (q - q⁻¹)
    have hid : q ^ 2 + 1 + (q ^ 2)⁻¹ - 3 = (q - q⁻¹) ^ 2 := by
      field_simp [hq_nz]; ring
    linarith
  have hden_pos : 0 < q ^ 2 + 1 + (q ^ 2)⁻¹ := by linarith
  refine ⟨div_pos one_pos hden_pos, ?_, ?_, ?_⟩
  · unfold markovZ3Sym
    rw [div_le_div_iff₀ hden_pos (by norm_num : (0 : K) < 3)]
    linarith
  · intro hq_le
    have hq3_pos : 0 < q ^ 3 := pow_pos hq 3
    refine ⟨div_pos hq3_pos hden_pos, ?_⟩
    unfold markovZ3
    rw [div_lt_one hden_pos]
    suffices hpoly : q ^ 5 < q ^ 4 + q ^ 2 + 1 by
      have hmul : q ^ 3 < (q ^ 2 + 1 + (q ^ 2)⁻¹) * 1 := by
        rw [mul_one]
        have hlt_div : q ^ 5 / q ^ 2 < (q ^ 4 + q ^ 2 + 1) / q ^ 2 :=
          div_lt_div_of_pos_right hpoly hq2_pos
        have hlhs : q ^ 5 / q ^ 2 = q ^ 3 := by field_simp [hq_nz]
        have hrhs : (q ^ 4 + q ^ 2 + 1) / q ^ 2 = q ^ 2 + 1 + (q ^ 2)⁻¹ := by
          field_simp [hq_nz]
        rwa [hlhs, hrhs] at hlt_div
      linarith
    have hq2_le : q ^ 2 ≤ 9 / 4 := by nlinarith
    by_cases hq1 : q ≤ 1
    · have h54 : q ^ 5 ≤ q ^ 4 := by
        calc q ^ 5 = q ^ 4 * q := by ring
          _ ≤ q ^ 4 * 1 := mul_le_mul_of_nonneg_left hq1 (pow_nonneg (le_of_lt hq) 4)
          _ = q ^ 4 := mul_one _
      linarith
    · push_neg at hq1
      have hqm1_pos : 0 < q - 1 := sub_pos.mpr hq1
      have hqm1_le : q - 1 ≤ 1 / 2 := by linarith
      have hprod1 : q ^ 2 * (q - 1) ≤ 9 / 8 := by nlinarith
      have hinner : q ^ 2 * (q - 1) - 1 ≤ 1 / 8 := by linarith
      have hkey : q ^ 2 * (q ^ 2 * (q - 1) - 1) ≤ 9 / 32 := by
        by_cases hsign : q ^ 2 * (q - 1) - 1 ≤ 0
        · have hnonpos : q ^ 2 * (q ^ 2 * (q - 1) - 1) ≤ 0 :=
            mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq2_pos) hsign
          linarith
        · push_neg at hsign
          nlinarith
      linarith [show q ^ 5 - q ^ 4 - q ^ 2 = q ^ 2 * (q ^ 2 * (q - 1) - 1) by ring]
  · unfold markovZ3
    norm_num

/-- **Creutz Ratio Exact Perimeter-Cancellation Theorem**:
    Over ANY `[Field K]`, for a Wilson loop $W(R, T) = c_0 \cdot p_{\mathrm{perim}}^{2(R + T)} \cdot z_{\mathrm{area}}^{R \cdot T}$
    with non-zero normalization $c_0$, perimeter factor $p_{\mathrm{perim}}$, and area factor $z_{\mathrm{area}}$,
    the multiplicative Creutz ratio cancels both $c_0$ and $p_{\mathrm{perim}}$ identically, isolating $z_{\mathrm{area}}$. -/
theorem creutz_ratio_cancels_perimeter {K : Type*} [Field K]
    {c₀ pPerim zArea : K} (hc₀ : c₀ ≠ 0) (hp : pPerim ≠ 0) (hz : zArea ≠ 0) (R T : ℕ) :
    let W := fun r t : ℕ => c₀ * pPerim ^ (2 * (r + t)) * zArea ^ (r * t)
    (W (R + 1) (T + 1) * W R T) / (W (R + 1) T * W R (T + 1)) = zArea := by
  intro W
  dsimp only [W]
  have hp1 : pPerim ^ (2 * (R + 1 + T)) ≠ 0 := pow_ne_zero _ hp
  have hp2 : pPerim ^ (2 * (R + (T + 1))) ≠ 0 := pow_ne_zero _ hp
  have hz1 : zArea ^ ((R + 1) * T) ≠ 0 := pow_ne_zero _ hz
  have hz2 : zArea ^ (R * (T + 1)) ≠ 0 := pow_ne_zero _ hz
  have hnum_p :
      pPerim ^ (2 * (R + 1 + (T + 1))) * pPerim ^ (2 * (R + T)) =
        pPerim ^ (2 * (R + 1 + T)) * pPerim ^ (2 * (R + (T + 1))) := by
    rw [← pow_add, ← pow_add]
    congr 1
    omega
  have hnum_z :
      zArea ^ ((R + 1) * (T + 1)) * zArea ^ (R * T) =
        zArea ^ ((R + 1) * T) * zArea ^ (R * (T + 1)) * zArea := by
    rw [← pow_add, ← pow_add, ← pow_succ]
    congr 1
    ring
  calc (c₀ * pPerim ^ (2 * (R + 1 + (T + 1))) * zArea ^ ((R + 1) * (T + 1)) *
          (c₀ * pPerim ^ (2 * (R + T)) * zArea ^ (R * T))) /
        (c₀ * pPerim ^ (2 * (R + 1 + T)) * zArea ^ ((R + 1) * T) *
          (c₀ * pPerim ^ (2 * (R + (T + 1))) * zArea ^ (R * (T + 1))))
      = ((c₀ * c₀) * (pPerim ^ (2 * (R + 1 + (T + 1))) * pPerim ^ (2 * (R + T))) *
          (zArea ^ ((R + 1) * (T + 1)) * zArea ^ (R * T))) /
        ((c₀ * c₀) * (pPerim ^ (2 * (R + 1 + T)) * pPerim ^ (2 * (R + (T + 1)))) *
          (zArea ^ ((R + 1) * T) * zArea ^ (R * (T + 1)))) := by ring
    _ = ((c₀ * c₀) * (pPerim ^ (2 * (R + 1 + T)) * pPerim ^ (2 * (R + (T + 1)))) *
          (zArea ^ ((R + 1) * T) * zArea ^ (R * (T + 1))) * zArea) /
        ((c₀ * c₀) * (pPerim ^ (2 * (R + 1 + T)) * pPerim ^ (2 * (R + (T + 1)))) *
          (zArea ^ ((R + 1) * T) * zArea ^ (R * (T + 1)))) := by
          rw [hnum_p, hnum_z]; ring
    _ = zArea := by
          refine mul_div_cancel_left₀ zArea ?_
          exact mul_ne_zero (mul_ne_zero (mul_ne_zero hc₀ hc₀) (mul_ne_zero hp1 hp2))
            (mul_ne_zero hz1 hz2)

/-- Generic algebraic string-tension scaling $\sigma_{\mathrm{generic}}(\hat{\sigma}, a_{\mathrm{cal}}) = \hat{\sigma} / a_{\mathrm{cal}}^2$. -/
def wilsonStringTension {K : Type*} [Field K] (sigmaHat aCal : K) : K :=
  sigmaHat / (aCal ^ 2)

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
    exact div_pos (neg_pos.mpr hlog_neg) (sq_pos_of_ne_zero ha)
  · unfold wilsonStringTension_real wilsonStringTension
    ring

end CasimirAndStringTension

end QOU.StandardModel.StrongCPWritheCancellationAndStringTension
