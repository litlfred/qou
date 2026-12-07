import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic


/-!
# QOU.Archimedean.hadron_q_self_correction — Hadron self-deformation of q

A multi-nucleon Hopf link with net signed crossing number ℓ_net(p,n)
shifts the local substrate parameter from q₀ to q_eff = q₀ + δq,
where δq = ℓ_net(p,n)/A² · ℏ_q².

The net signed crossing counts the imbalance between positive
(proton-proton) and negative (neutron-neutron) Hopf crossings:
ℓ_net = C(p,2) - C(n,2) = (p(p-1) - n(n-1))/2.

For beta decay, the differential shift Δq_eff = (A-1)/A² · ℏ_q²
is always positive (daughter has more proton crossings), increasing
the effective Q-value and shortening the half-life.

LaTeX labels: `def:hadron-q-self-correction`, `prop:hadron-q-self-correction-sign` (`qEff_sign`)

## References
- [leitner2026] §6/hadron-q-self-correction

**Ground ring**: `ℝ` (archimedean realisation). The self-deformation
`δq` uses the field inverse `q₀⁻¹` and division by `A²`, and the
positivity / smallness theorems use the strict order, so these
statements live past the substrate→archimedean wall (§7c) and are
stated over `ℝ` at the evaluation `q ↦ q₀`. The net signed crossing
count stays an integer (`ℤ`).
-/

namespace QOU.Archimedean

/-- Net signed crossing number: ℓ_net(p,n) = C(p,2) - C(n,2). -/
-- Ref: [leitner2026] §6/hadron-q-self-correction
def netSignedCrossing (p n : ℕ) : ℤ :=
  (p * (p - 1) : ℤ) / 2 - (n * (n - 1) : ℤ) / 2

/-- Self-deformation of the substrate parameter by a nucleus.
    δq(p,n) = ℓ_net(p,n)/A² · ℏ_q² where ℏ_q = 1 - q₀⁻¹. -/
-- Ref: [leitner2026] §6/hadron-q-self-correction
noncomputable def deltaQ (q₀ : ℝ) (p n : ℕ) : ℝ :=
  let A := (p + n : ℝ)
  let hbar := 1 - q₀⁻¹
  (netSignedCrossing p n : ℝ) / A ^ 2 * hbar ^ 2

/-- Effective substrate parameter: q_eff = q₀ + δq. -/
-- Ref: [leitner2026] §6/hadron-q-self-correction
noncomputable def qEff (q₀ : ℝ) (p n : ℕ) : ℝ :=
  q₀ + deltaQ q₀ p n

/-- The net signed crossing count is non-positive for neutron-rich
    nuclei (`p < n`): the triangular number `C(n,2)` dominates `C(p,2)`. -/
-- Ref: [leitner2026] §6/hadron-q-self-correction
theorem netSignedCrossing_nonpos (p n : ℕ) (hn : p < n) :
    netSignedCrossing p n ≤ 0 := by
  unfold netSignedCrossing
  have hpn : (p : ℤ) ≤ n := by exact_mod_cast Nat.le_of_lt hn
  have hp1 : ((p : ℤ) * (p - 1)) ≤ (n * (n - 1)) := by
    nlinarith [Int.natCast_nonneg p, Int.natCast_nonneg n]
  omega

/-- For neutron-rich nuclei (n > p), the self-deformation is negative:
    the excess of negative crossings slightly reduces q. -/
-- Ref: [leitner2026] §6/hadron-q-self-correction
theorem deltaQ_neg_neutron_rich (q₀ : ℝ) (p n : ℕ) (hn : p < n) :
    deltaQ q₀ p n ≤ 0 := by
  unfold deltaQ
  simp only
  apply mul_nonpos_of_nonpos_of_nonneg
  · apply div_nonpos_of_nonpos_of_nonneg
    · have : netSignedCrossing p n ≤ 0 := netSignedCrossing_nonpos p n hn
      exact_mod_cast this
    · positivity
  · exact sq_nonneg _

/-- Differential self-deformation across a single beta decay:
    Δq_eff = δq(p+1, n-1) - δq(p, n).

    This is the physically relevant quantity for half-lives:
    it determines how the effective Q-value differs from the
    background-q prediction. -/
-- Ref: [leitner2026] §6/hadron-q-self-correction
noncomputable def deltaDeltaQ (q₀ : ℝ) (p n : ℕ) : ℝ :=
  deltaQ q₀ (p + 1) (n - 1) - deltaQ q₀ p n

/-- The differential shift equals (A-1)/A² · ℏ_q² and is always
    positive: the daughter nucleus (one more proton) has a higher
    effective q than the parent. -/
-- Ref: [leitner2026] §6/hadron-q-self-correction
noncomputable def differentialShift (q₀ : ℝ) (A : ℕ) : ℝ :=
  ((A : ℝ) - 1) / (A : ℝ) ^ 2 * (1 - q₀⁻¹) ^ 2

/-- The differential shift is non-negative when A ≥ 1 and q₀ > 0. -/
-- Ref: [leitner2026] §6/hadron-q-self-correction
theorem differentialShift_nonneg (q₀ : ℝ) (A : ℕ) (hA : 1 ≤ A) :
    0 ≤ differentialShift q₀ A := by
  unfold differentialShift
  apply mul_nonneg
  · apply div_nonneg
    · have : (1 : ℝ) ≤ (A : ℝ) := by exact_mod_cast hA
      linarith
    · positivity
  · exact sq_nonneg _

/-- The differential shift is small: for all A and q₀ = 1.1097,
    Δq_eff < ℏ_q² < 0.01. -/
-- Ref: [leitner2026] §6/hadron-q-self-correction
theorem differentialShift_small (A : ℕ) (hA : 1 ≤ A) :
    differentialShift 1.1097 A < 0.01 := by
  unfold differentialShift
  have hA_pos : (0 : ℝ) < (A : ℝ) := by exact_mod_cast Nat.lt_of_lt_of_le Nat.zero_lt_one hA
  have hA2_pos : (0 : ℝ) < (A : ℝ) ^ 2 := by positivity
  have h1 : ((A : ℝ) - 1) / (A : ℝ) ^ 2 ≤ 1 := by
    rw [div_le_one hA2_pos]
    nlinarith
  have h2 : (1 - (1.1097 : ℝ)⁻¹) ^ 2 < 0.01 := by norm_num
  calc differentialShift 1.1097 A
      = ((A : ℝ) - 1) / (A : ℝ) ^ 2 * (1 - (1.1097 : ℝ)⁻¹) ^ 2 := rfl
    _ ≤ 1 * (1 - (1.1097 : ℝ)⁻¹) ^ 2 := by
        apply mul_le_mul_of_nonneg_right h1 (sq_nonneg _)
    _ < 1 * 0.01 := by
        apply mul_lt_mul_of_pos_left h2 (by norm_num : (0 : ℝ) < 1)
    _ = 0.01 := by ring

/-- q_eff > 1 when q₀ > 1: the effective parameter stays in the
    non-classical regime (self-deformation is too small to change this). -/
-- Ref: [leitner2026] §6/hadron-q-self-correction
theorem qEff_gt_one (q₀ : ℝ) (hq : 1 < q₀) (p n : ℕ)
    (hsmall : |deltaQ q₀ p n| < q₀ - 1) :
    1 < qEff q₀ p n := by
  unfold qEff
  have := abs_lt.mp hsmall
  linarith [this.1]

/-- Top-level alias matching the manifest declaration: the
    self-deformation is the net signed crossing count over `A²`,
    weighted by `ℏ_q² = (1 - q₀⁻¹)²`. -/
-- Ref: [leitner2026] §6/hadron-q-self-correction
theorem hadron_q_self_correction (q₀ : ℝ) (p n : ℕ) :
    deltaQ q₀ p n
      = (netSignedCrossing p n : ℝ) / (p + n : ℝ) ^ 2 * (1 - q₀⁻¹) ^ 2 := rfl

/-! ### What follows from the formula (`prf:hadron-q-self-correction`)

The formula for `δq` is the block's modelling postulate (it is `rfl` above).
The algebra the narrative proof derives from it is proved here: the
factorisation `2·ℓ_net = (p − n)(A − 1)`, the sign of `δq` for `A ≥ 2`, and the
step `A − 1` in `ℓ_net` under one `β⁻` conversion. -/

/-- `2·ℓ_net(p, n) = (p − n)(p + n − 1)`: the triangular numbers `p(p−1)/2` are
    exact, so the halving in `netSignedCrossing` loses nothing. -/
theorem two_mul_netSignedCrossing (p n : ℕ) :
    2 * netSignedCrossing p n = ((p : ℤ) - n) * ((p : ℤ) + n - 1) := by
  unfold netSignedCrossing
  have hp : (2 : ℤ) ∣ (p : ℤ) * ((p : ℤ) - 1) := (Int.even_mul_pred_self (p : ℤ)).two_dvd
  have hn : (2 : ℤ) ∣ (n : ℤ) * ((n : ℤ) - 1) := (Int.even_mul_pred_self (n : ℤ)).two_dvd
  obtain ⟨a, ha⟩ := hp
  obtain ⟨b, hb⟩ := hn
  rw [ha, hb, Int.mul_ediv_cancel_left _ two_ne_zero, Int.mul_ediv_cancel_left _ two_ne_zero]
  linear_combination hb - ha

/-- One `β⁻` conversion `(p, n) ↦ (p + 1, n − 1)` raises `ℓ_net` by `A − 1`. -/
theorem netSignedCrossing_beta_step (p n : ℕ) (hn : 1 ≤ n) :
    netSignedCrossing (p + 1) (n - 1) - netSignedCrossing p n = (p : ℤ) + n - 1 := by
  have h1 := two_mul_netSignedCrossing (p + 1) (n - 1)
  have h2 := two_mul_netSignedCrossing p n
  have hc : ((n - 1 : ℕ) : ℤ) = (n : ℤ) - 1 := by omega
  rw [hc] at h1
  push_cast at h1
  have : 2 * (netSignedCrossing (p + 1) (n - 1) - netSignedCrossing p n)
      = 2 * ((p : ℤ) + n - 1) := by rw [mul_sub, h1, h2]; ring
  omega

/-- For `A = p + n ≥ 2`, `ℓ_net` has the sign of `p − n`: negative when
    neutron-rich. -/
theorem netSignedCrossing_neg (p n : ℕ) (hn : p < n) (hA : 2 ≤ p + n) :
    netSignedCrossing p n < 0 := by
  have h := two_mul_netSignedCrossing p n
  have h1 : (p : ℤ) - n < 0 := by omega
  have h2 : 0 < (p : ℤ) + n - 1 := by omega
  nlinarith

/-- For `A = p + n ≥ 2`, `ℓ_net` is positive when proton-rich. -/
theorem netSignedCrossing_pos (p n : ℕ) (hp : n < p) (hA : 2 ≤ p + n) :
    0 < netSignedCrossing p n := by
  have h := two_mul_netSignedCrossing p n
  have h1 : 0 < (p : ℤ) - n := by omega
  have h2 : 0 < (p : ℤ) + n - 1 := by omega
  nlinarith

/-- **Sign of the self-deformation.** For `A ≥ 2` and `q₀ ≠ 1` (so `ℏ_q ≠ 0`),
    `q_eff < q₀` for a neutron-rich nucleus and `q_eff > q₀` for a proton-rich
    one. -/
theorem qEff_sign (q₀ : ℝ) (hq : q₀ ≠ 1) (p n : ℕ) (hA : 2 ≤ p + n) :
    (p < n → qEff q₀ p n < q₀) ∧ (n < p → q₀ < qEff q₀ p n) := by
  have hh : (1 - q₀⁻¹) ≠ 0 := by
    intro h
    apply hq
    have : q₀⁻¹ = 1 := by linarith
    simpa using congrArg (·⁻¹) this
  have hh2 : 0 < (1 - q₀⁻¹) ^ 2 := by positivity
  have hApos : (0 : ℝ) < ((p : ℝ) + n) ^ 2 := by
    have : (2 : ℝ) ≤ (p : ℝ) + n := by exact_mod_cast hA
    positivity
  unfold qEff deltaQ
  simp only
  constructor
  · intro hlt
    have hl : (netSignedCrossing p n : ℝ) < 0 := by exact_mod_cast netSignedCrossing_neg p n hlt hA
    have : (netSignedCrossing p n : ℝ) / ((p : ℝ) + n) ^ 2 * (1 - q₀⁻¹) ^ 2 < 0 :=
      mul_neg_of_neg_of_pos (div_neg_of_neg_of_pos hl hApos) hh2
    linarith
  · intro hlt
    have hl : (0 : ℝ) < netSignedCrossing p n := by exact_mod_cast netSignedCrossing_pos p n hlt hA
    have : 0 < (netSignedCrossing p n : ℝ) / ((p : ℝ) + n) ^ 2 * (1 - q₀⁻¹) ^ 2 :=
      mul_pos (div_pos hl hApos) hh2
    linarith

/-- **Change under one `β⁻` step.** At fixed `A = p + n` with `n ≥ 1`,
    `δq(p + 1, n − 1) − δq(p, n) = (A − 1)·ℏ_q²/A²`. -/
theorem deltaDeltaQ_eq_differentialShift (q₀ : ℝ) (p n : ℕ) (hn : 1 ≤ n) :
    deltaDeltaQ q₀ p n = differentialShift q₀ (p + n) := by
  have hstep := netSignedCrossing_beta_step p n hn
  have hstepR : (netSignedCrossing (p + 1) (n - 1) : ℝ)
      = netSignedCrossing p n + ((p : ℝ) + n - 1) := by
    have : netSignedCrossing (p + 1) (n - 1) = netSignedCrossing p n + ((p : ℤ) + n - 1) := by
      linarith
    rw [this]; push_cast; ring
  have hA : (((p + 1 : ℕ) : ℝ) + ((n - 1 : ℕ) : ℝ)) = (p : ℝ) + n := by
    have : (n - 1 : ℕ) + 1 = n := by omega
    have h' : ((n - 1 : ℕ) : ℝ) = (n : ℝ) - 1 := by
      rw [← this]; push_cast; ring
    rw [h']; push_cast; ring
  unfold deltaDeltaQ deltaQ differentialShift
  simp only
  rw [hA, hstepR]
  push_cast
  ring

end QOU.Archimedean
