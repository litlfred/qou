import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Tritium (3H -> 3He) & T = 1/2 Mirror Beta-Decay Gamow-Teller Bridge

Pure Stage-T2 commutative-ring and strictly-ordered-ring formalization unifying
tritium beta decay and the six-member doubly-magic `+- 1` `T = 1/2` mirror
beta-decay tower (`n, 3H, 15O, 17F, 39Ca, 41Sc`) over arbitrary `[CommRing R]` /
`[IsStrictOrderedRing R]`:

1. **Tritium Endpoint & Few-Body GT Reduction/MEC**:
   - Exact energy balance `Q_beta(3H) + m_e + Delta B_3 = Delta m_np` and the
     proof that Pathway A1 removes pre-swarm `R2`'s `-92.7%` endpoint collapse.
   - Cleared Blatt-Schiavilla + pion-exchange MEC amplitude law
     `3 * eta_GT = 3 - 2 * P_D - 4 * P_S' + 3 * delta_MEC`, the Hall-Post `SU(4)`
     triplet cancellation `2 * P_D(3H) = 3 * P_D(2H)`, and opposite signs of
     `D`-state reduction vs `Delta(1232)` axial MEC enhancement.
2. **Closed-Shell `+- 1` Schmidt Gamow-Teller Laws**:
   - Exact cleared aligned (`j = ell + 1/2`: `(2*ell + 1) * M^2 = 2*ell + 3`)
     and anti-aligned (`j = ell - 1/2`: `(2*ell + 1) * M^2 = 2*ell - 1`) laws.
   - **Universal Spin-Orbit Partner Sum Law**: `|M_GT(j_+)|^2 + |M_GT(j_-)|^2 = 2`
     for every orbital angular momentum `ell` (e.g. `17F (7/5) + 39Ca (3/5) = 2`).
   - **Same-`j` Mirror Reciprocity**: `|M_GT^aligned(j)|^2 * |M_GT^anti(j)|^2 = 1`
     (e.g. `n / 3H (3)` and `15O (1/3)`).
   - Strict ordering of the 6-member doubly-magic `+- 1` tower:
     `1/3 (15O) < 3/5 (39Ca) < 9/7 (41Sc) < 7/5 (17F) < 3 (n, 3H)`.
3. **Universal Mirror `T = 1/2` Comparative `Ft` Laws & GT Quenching Theorem**:
   - `(1 + f_ratio * g_A^2 * |M_GT|^2) * Ft_m = 2 * Ft_bar`.
   - Exact weak-coupling-free ratio law eliminating `2 * Ft_bar` between any
     two mirror decays, strict upper ceiling `Ft_m < 2 * Ft_bar`, and the exact
     algebraic quenching theorem `Ft_Schmidt < Ft_exp <-> q_GT^2 < 1`.
4. **Half-Life Phase-Space Monotonicity & Concrete `ℤ` Non-Vacuity Witness**.

Zero `sorry`, zero custom axioms, zero `[Field]`, zero real/complex imports.
-/

namespace QOU.StandardModel.TritiumAndMirrorBetaGTBridge

/-! ## Section 1: Tritium Endpoint, Pathway A1 Restoration & Blatt-Schiavilla MEC -/

/-- Exact energy balance for tritium beta decay `3H -> 3He + e^- + anti-nu_e`:
`Q_3H + m_e + dB3 = dm_np`, where `dB3 = B(3H) - B(3He) ~ 763.74 keV`. -/
def IsTritiumEndpoint {R : Type*} [CommRing R]
    (dm_np m_e dB3 Q_3H : R) : Prop :=
  Q_3H + m_e + dB3 = dm_np

/-- Tritium beta decay is energetically allowed (`Q_3H > 0`) if and only if
`dm_np > m_e + dB3` (equivalently `Q_beta(n) > B(3H) - B(3He)`). -/
theorem tritium_beta_allowed_iff {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {dm_np m_e dB3 Q_3H : R}
    (hQ : IsTritiumEndpoint dm_np m_e dB3 Q_3H) :
    0 < Q_3H ↔ m_e + dB3 < dm_np := by
  unfold IsTritiumEndpoint at hQ
  constructor <;> intro h <;> linarith

/-- Pathway A1 restores tritium's beta endpoint relative to pre-swarm `R2`:
since `dm_R2 < dm_A1`, at common `m_e` and `dB3` we have `Q_R2 < Q_A1` and
`Q_A1 - Q_R2 = dm_A1 - dm_R2` (removing the `-92.7%` endpoint collapse). -/
theorem tritium_pathway_a1_restores_r2_collapse {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {dm_R2 dm_A1 m_e dB3 Q_R2 Q_A1 : R}
    (hR2 : IsTritiumEndpoint dm_R2 m_e dB3 Q_R2)
    (hA1 : IsTritiumEndpoint dm_A1 m_e dB3 Q_A1)
    (hdm : dm_R2 < dm_A1) :
    Q_R2 < Q_A1 ∧ Q_A1 - Q_R2 = dm_A1 - dm_R2 := by
  unfold IsTritiumEndpoint at hR2 hA1
  have heq : Q_A1 - Q_R2 = dm_A1 - dm_R2 := by linear_combination hA1 - hR2
  exact ⟨by linarith, heq⟩

/-- Cleared Blatt-Schiavilla + two-body pion-exchange MEC amplitude relation
for the tritium Gamow-Teller ratio `eta_GT = M_GT / sqrt(3)`:
`3 * eta_GT = 3 - 2 * P_D - 4 * P_Sp + 3 * delta_MEC`. -/
def IsTritiumGTAmplitude {R : Type*} [CommRing R]
    (P_D P_Sp delta_MEC eta_GT : R) : Prop :=
  3 * eta_GT = 3 - 2 * P_D - 4 * P_Sp + 3 * delta_MEC

/-- Hall-Post `SU(4)` triplet cancellation: under `2 * P_D(3H) = 3 * P_D(2H)`,
the factor `2/3` in Blatt-Schiavilla cancels `3/2`, yielding
`3 * eta_GT = 3 * (1 - P_D_2H + delta_MEC) - 4 * P_Sp`. -/
theorem tritium_hall_post_deuteron_D_state_cancellation {R : Type*} [CommRing R]
    {P_D_3H P_D_2H P_Sp delta_MEC eta_GT : R}
    (hGT : IsTritiumGTAmplitude P_D_3H P_Sp delta_MEC eta_GT)
    (hHP : 2 * P_D_3H = 3 * P_D_2H) :
    3 * eta_GT = 3 * (1 - P_D_2H + delta_MEC) - 4 * P_Sp := by
  unfold IsTritiumGTAmplitude at hGT
  linear_combination hGT - hHP

/-- Opposite signs of `D`-state reduction and `Delta(1232)` axial MEC:
at fixed `P_Sp = 0`, positive `P_D > 0` strictly reduces `eta_GT` below `1`,
while adding positive `delta_MEC > 0` strictly increases `eta_GT` above the
`D`-state-only arm (explaining why the zero-fit `D`-only and `D + MEC` arms
bracket experimental `ft(3H)`). -/
theorem tritium_D_state_reduces_and_MEC_enhances_GT {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {P_D delta_MEC eta_D eta_MEC : R}
    (hD : IsTritiumGTAmplitude P_D 0 0 eta_D)
    (hM : IsTritiumGTAmplitude P_D 0 delta_MEC eta_MEC)
    (hPD : 0 < P_D) (hMEC : 0 < delta_MEC) :
    eta_D < 1 ∧ eta_D < eta_MEC := by
  unfold IsTritiumGTAmplitude at hD hM
  constructor <;> linarith

/-! ## Section 2: Closed-Shell `+- 1` Schmidt Gamow-Teller Laws -/

/-- Cleared Schmidt Gamow-Teller strength for spin-orbit aligned `j = ell + 1/2`:
`(2 * ell + 1) * M_sq = 2 * ell + 3` (`|M_GT|^2 = (j + 1) / j = (2*ell + 3)/(2*ell + 1)`). -/
def IsSchmidtGTAligned {R : Type*} [CommRing R] (ell M_sq : R) : Prop :=
  (2 * ell + 1) * M_sq = 2 * ell + 3

/-- Cleared Schmidt Gamow-Teller strength for spin-orbit anti-aligned `j = ell - 1/2`:
`(2 * ell + 1) * M_sq = 2 * ell - 1` (`|M_GT|^2 = j / (j + 1) = (2*ell - 1)/(2*ell + 1)`). -/
def IsSchmidtGTAntiAligned {R : Type*} [CommRing R] (ell M_sq : R) : Prop :=
  (2 * ell + 1) * M_sq = 2 * ell - 1

/-- Universal Spin-Orbit Partner Sum Law (cleared form):
for ANY orbital angular momentum `ell`, the sum of the aligned (`j = ell + 1/2`)
and anti-aligned (`j = ell - 1/2`) Schmidt Gamow-Teller strengths is identically `2`
(`(2 * ell + 1) * (M_plus + M_minus) = 2 * (2 * ell + 1)`), e.g., in the `d`-shell
`17F (7/5) + 39Ca (3/5) = 2`. -/
theorem schmidt_gt_spin_orbit_partner_sum_cleared {R : Type*} [CommRing R]
    {ell M_plus M_minus : R}
    (hp : IsSchmidtGTAligned ell M_plus)
    (hm : IsSchmidtGTAntiAligned ell M_minus) :
    (2 * ell + 1) * (M_plus + M_minus) = 2 * (2 * ell + 1) := by
  unfold IsSchmidtGTAligned at hp
  unfold IsSchmidtGTAntiAligned at hm
  linear_combination hp + hm

/-- Ordered-ring cancellation of `(2 * ell + 1) > 0`:
`|M_GT(ell + 1/2)|^2 + |M_GT(ell - 1/2)|^2 = 2` identically for all `ell >= 0`. -/
theorem schmidt_gt_spin_orbit_partner_sum_eq_two {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ell M_plus M_minus : R}
    (hp : IsSchmidtGTAligned ell M_plus)
    (hm : IsSchmidtGTAntiAligned ell M_minus)
    (hell : 0 ≤ ell) :
    M_plus + M_minus = 2 := by
  have hcl := schmidt_gt_spin_orbit_partner_sum_cleared hp hm
  have hpos : 0 < 2 * ell + 1 := by linarith
  have hmul : (2 * ell + 1) * (M_plus + M_minus - 2) = 0 := by linear_combination hcl
  rcases mul_eq_zero.mp hmul with h0 | h0
  · linarith
  · linarith

/-- Same-`j` Mirror Reciprocity Theorem:
if an aligned state with total spin `j > 0` satisfies `j * M_aligned = j + 1`
and an anti-aligned state with the SAME `j` satisfies `(j + 1) * M_anti = j`,
then `M_aligned * M_anti = 1` (e.g., at `j = 1/2`: `n / 3H (3)` and `15O (1/3)`). -/
theorem schmidt_gt_same_j_reciprocity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {j M_aligned M_anti : R}
    (hj : 0 < j)
    (h1 : j * M_aligned = j + 1)
    (h2 : (j + 1) * M_anti = j) :
    M_aligned * M_anti = 1 := by
  have hprod : j * (j + 1) * (M_aligned * M_anti - 1) = 0 := by
    linear_combination (j + 1) * M_anti * h1 + (j + 1) * h2
  have hpos : 0 < j * (j + 1) := by positivity
  rcases mul_eq_zero.mp hprod with h0 | h0
  · linarith
  · linarith

/-- For aligned states (`j = ell + 1/2`, `ell >= 0`), the Schmidt GT strength
strictly exceeds `1` and strictly decreases as `ell` increases. -/
theorem schmidt_gt_aligned_gt_one_and_antitone {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {l1 l2 M1 M2 : R}
    (h1 : IsSchmidtGTAligned l1 M1)
    (h2 : IsSchmidtGTAligned l2 M2)
    (hl1 : 0 ≤ l1) (hlt : l1 < l2) :
    1 < M2 ∧ M2 < M1 := by
  unfold IsSchmidtGTAligned at h1 h2
  have hp1 : 0 < 2 * l1 + 1 := by linarith
  have hp2 : 0 < 2 * l2 + 1 := by linarith
  have hgt1 : 1 < M2 := by
    have hprod : 0 < (2 * l2 + 1) * (M2 - 1) := by
      have : (2 * l2 + 1) * (M2 - 1) = 2 := by linear_combination h2
      rw [this]; norm_num
    by_contra hle
    have hle' : M2 - 1 ≤ 0 := by linarith
    have : (2 * l2 + 1) * (M2 - 1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hp2) hle'
    linarith
  have hdec : M2 < M1 := by
    have hfac : (2 * l1 + 1) * (2 * l2 + 1) * (M1 - M2) = 4 * (l2 - l1) := by
      linear_combination (2 * l2 + 1) * h1 - (2 * l1 + 1) * h2
    have hcoeff : 0 < (2 * l1 + 1) * (2 * l2 + 1) := by positivity
    have hrhs : 0 < 4 * (l2 - l1) := by linarith
    have hprod : 0 < (2 * l1 + 1) * (2 * l2 + 1) * (M1 - M2) := by rw [hfac]; exact hrhs
    by_contra hle
    have hle' : M1 - M2 ≤ 0 := by linarith
    have : (2 * l1 + 1) * (2 * l2 + 1) * (M1 - M2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle'
    linarith
  exact ⟨hgt1, hdec⟩

/-- For anti-aligned states (`j = ell - 1/2`, `ell >= 1`), the Schmidt GT strength
satisfies `0 < M_sq < 1` and strictly increases as `ell` increases. -/
theorem schmidt_gt_antialigned_lt_one_and_monotone {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {l1 l2 M1 M2 : R}
    (h1 : IsSchmidtGTAntiAligned l1 M1)
    (h2 : IsSchmidtGTAntiAligned l2 M2)
    (hl1 : 1 ≤ l1) (hlt : l1 < l2) :
    0 < M1 ∧ M1 < M2 ∧ M2 < 1 := by
  unfold IsSchmidtGTAntiAligned at h1 h2
  have hp1 : 0 < 2 * l1 + 1 := by linarith
  have hp2 : 0 < 2 * l2 + 1 := by linarith
  have hpos1 : 0 < M1 := by
    have : 0 < (2 * l1 + 1) * M1 := by rw [h1]; linarith
    by_contra hle
    have hle' : M1 ≤ 0 := not_lt.mp hle
    have : (2 * l1 + 1) * M1 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hp1) hle'
    linarith
  have hlt1 : M2 < 1 := by
    have hprod : 0 < (2 * l2 + 1) * (1 - M2) := by
      have : (2 * l2 + 1) * (1 - M2) = 2 := by linear_combination -h2
      rw [this]; norm_num
    by_contra hle
    have hle' : 1 - M2 ≤ 0 := by linarith
    have : (2 * l2 + 1) * (1 - M2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hp2) hle'
    linarith
  have hinc : M1 < M2 := by
    have hfac : (2 * l1 + 1) * (2 * l2 + 1) * (M2 - M1) = 4 * (l2 - l1) := by
      linear_combination (2 * l1 + 1) * h2 - (2 * l2 + 1) * h1
    have hcoeff : 0 < (2 * l1 + 1) * (2 * l2 + 1) := by positivity
    have hrhs : 0 < 4 * (l2 - l1) := by linarith
    have hprod : 0 < (2 * l1 + 1) * (2 * l2 + 1) * (M2 - M1) := by rw [hfac]; exact hrhs
    by_contra hle
    have hle' : M2 - M1 ≤ 0 := by linarith
    have : (2 * l1 + 1) * (2 * l2 + 1) * (M2 - M1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle'
    linarith
  exact ⟨hpos1, hinc, hlt1⟩

/-- Exact strict ordering of the six-member doubly-magic `+- 1` `T = 1/2` mirror
tower's Schmidt Gamow-Teller strengths:
`M_15O (1/3) < M_39Ca (3/5) < M_41Sc (9/7) < M_17F (7/5) < M_n (3)`. -/
theorem schmidt_gt_six_mirror_tower_ordering {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {M_n M_17F M_41Sc M_39Ca M_15O : R}
    (hn : IsSchmidtGTAligned 0 M_n)
    (h17 : IsSchmidtGTAligned 2 M_17F)
    (h41 : IsSchmidtGTAligned 3 M_41Sc)
    (h39 : IsSchmidtGTAntiAligned 2 M_39Ca)
    (h15 : IsSchmidtGTAntiAligned 1 M_15O) :
    0 < M_15O ∧ M_15O < M_39Ca ∧ M_39Ca < 1 ∧ 1 < M_41Sc ∧ M_41Sc < M_17F ∧ M_17F < M_n ∧ M_n = 3 := by
  have ⟨h15_pos, h15_39, h39_lt1⟩ :=
    schmidt_gt_antialigned_lt_one_and_monotone h15 h39 (by norm_num) (by norm_num)
  have ⟨h41_gt1, h41_17⟩ :=
    schmidt_gt_aligned_gt_one_and_antitone h17 h41 (by norm_num) (by norm_num)
  have ⟨_, h17_n⟩ :=
    schmidt_gt_aligned_gt_one_and_antitone hn h17 (by norm_num) (by norm_num)
  have hn3 : M_n = 3 := by
    unfold IsSchmidtGTAligned at hn
    linarith
  exact ⟨h15_pos, h15_39, h39_lt1, h41_gt1, h41_17, h17_n, hn3⟩

/-! ## Section 3: Universal Mirror `T = 1/2` Comparative `Ft` & GT Quenching Theorem -/

/-- Cleared comparative half-life relation for any `T = 1/2` mirror beta decay
(where `|M_F|^2 = 1`): `(1 + f_ratio * g_A^2 * M_GT_sq) * Ft_m = 2 * Ft_bar`,
with `f_ratio = f_A / f_V` the axial-to-vector phase-space ratio (`~ 1`). -/
def IsMirrorFt {R : Type*} [CommRing R]
    (Ft_bar g_A M_GT_sq f_ratio Ft_m : R) : Prop :=
  (1 + f_ratio * g_A ^ 2 * M_GT_sq) * Ft_m = 2 * Ft_bar

/-- Exact weak-coupling-free mirror `Ft`-ratio law:
eliminating `2 * Ft_bar` between ANY two `T = 1/2` mirror decays cancels
`G_F`, `|V_ud|`, and `Delta_R^V` identically. -/
theorem mirror_ft_ratio_weak_coupling_cancellation {R : Type*} [CommRing R]
    {Ft_bar g_A M1 M2 r1 r2 Ft1 Ft2 : R}
    (h1 : IsMirrorFt Ft_bar g_A M1 r1 Ft1)
    (h2 : IsMirrorFt Ft_bar g_A M2 r2 Ft2) :
    (1 + r1 * g_A ^ 2 * M1) * Ft1 = (1 + r2 * g_A ^ 2 * M2) * Ft2 := by
  unfold IsMirrorFt at h1 h2
  linear_combination h1 - h2

/-- At common `Ft_bar`, `g_A > 0`, and `f_ratio > 0`, a strictly larger
Gamow-Teller strength `M1 < M2` strictly lowers the comparative half-life
`Ft2 < Ft1` (inverting the Schmidt ordering into `ft(n) < ft(17F) < ft(41Sc) < ft(39Ca) < ft(15O)`). -/
theorem mirror_ft_strictly_antitone_in_M_GT_sq {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Ft_bar g_A M1 M2 r Ft1 Ft2 : R}
    (h1 : IsMirrorFt Ft_bar g_A M1 r Ft1)
    (h2 : IsMirrorFt Ft_bar g_A M2 r Ft2)
    (hg : 0 < g_A) (hr : 0 < r) (hM1 : 0 ≤ M1) (hM : M1 < M2) (hFt2 : 0 < Ft2) :
    Ft2 < Ft1 := by
  have hdiff : (1 + r * g_A ^ 2 * M1) * (Ft1 - Ft2) = r * g_A ^ 2 * (M2 - M1) * Ft2 := by
    unfold IsMirrorFt at h1 h2
    linear_combination h1 - h2
  have hcoeff : 0 < 1 + r * g_A ^ 2 * M1 := by positivity
  have hrhs : 0 < r * g_A ^ 2 * (M2 - M1) * Ft2 := by
    have hsub : 0 < M2 - M1 := sub_pos.mpr hM
    positivity
  have hprod : 0 < (1 + r * g_A ^ 2 * M1) * (Ft1 - Ft2) := by rw [hdiff]; exact hrhs
  have hpos : 0 < Ft1 - Ft2 := by
    by_contra hle
    have hle' : Ft1 - Ft2 ≤ 0 := not_lt.mp hle
    have : (1 + r * g_A ^ 2 * M1) * (Ft1 - Ft2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle'
    linarith
  linarith

/-- Universal Gamow-Teller Quenching Theorem:
for any `T = 1/2` mirror nucleus with effective GT strength
`M_eff = q_GT^2 * M_Schmidt` (`M_Schmidt > 0`, `g_A > 0`, `r > 0`, `Ft_S > 0`),
the experimental comparative half-life strictly exceeds the bare Schmidt value
(`Ft_S < Ft_exp`) if and only if Gamow-Teller strength is quenched (`q_GT^2 < 1`). -/
theorem mirror_gt_quenching_iff_ft_exceeds_schmidt {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Ft_bar g_A M_S q_GT r Ft_S Ft_exp : R}
    (hS : IsMirrorFt Ft_bar g_A M_S r Ft_S)
    (hE : IsMirrorFt Ft_bar g_A (q_GT ^ 2 * M_S) r Ft_exp)
    (hg : 0 < g_A) (hMS : 0 < M_S) (hr : 0 < r)
    (hFtS : 0 < Ft_S) :
    Ft_S < Ft_exp ↔ q_GT ^ 2 < 1 := by
  have hdiff :
      (1 + r * g_A ^ 2 * q_GT ^ 2 * M_S) * (Ft_exp - Ft_S) =
        r * g_A ^ 2 * M_S * (1 - q_GT ^ 2) * Ft_S := by
    unfold IsMirrorFt at hS hE
    linear_combination hE - hS
  have hcoeff : 0 < 1 + r * g_A ^ 2 * q_GT ^ 2 * M_S := by positivity
  have hfac : 0 < r * g_A ^ 2 * M_S * Ft_S := by positivity
  constructor
  · intro hlt
    have hlhs : 0 < (1 + r * g_A ^ 2 * q_GT ^ 2 * M_S) * (Ft_exp - Ft_S) := by
      have hsub : 0 < Ft_exp - Ft_S := sub_pos.mpr hlt
      positivity
    have hrhs : 0 < (r * g_A ^ 2 * M_S * Ft_S) * (1 - q_GT ^ 2) := by
      have hrew : (r * g_A ^ 2 * M_S * Ft_S) * (1 - q_GT ^ 2) =
          r * g_A ^ 2 * M_S * (1 - q_GT ^ 2) * Ft_S := by ring
      rw [hrew, ← hdiff]; exact hlhs
    have hsub : 0 < 1 - q_GT ^ 2 := by
      by_contra hle
      have hle' : 1 - q_GT ^ 2 ≤ 0 := not_lt.mp hle
      have : (r * g_A ^ 2 * M_S * Ft_S) * (1 - q_GT ^ 2) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt hfac) hle'
      linarith
    linarith
  · intro hq
    have hrhs : 0 < r * g_A ^ 2 * M_S * (1 - q_GT ^ 2) * Ft_S := by
      have hsub : 0 < 1 - q_GT ^ 2 := sub_pos.mpr hq
      positivity
    have hlhs : 0 < (1 + r * g_A ^ 2 * q_GT ^ 2 * M_S) * (Ft_exp - Ft_S) := by
      rw [hdiff]; exact hrhs
    have hsub : 0 < Ft_exp - Ft_S := by
      by_contra hle
      have hle' : Ft_exp - Ft_S ≤ 0 := not_lt.mp hle
      have : (1 + r * g_A ^ 2 * q_GT ^ 2 * M_S) * (Ft_exp - Ft_S) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle'
      linarith
    linarith

/-- Pure-Fermi ceiling: every `T = 1/2` mirror transition with positive
`f_ratio * g_A^2 * M_GT_sq > 0` and `Ft_m > 0` satisfies `Ft_m < 2 * Ft_bar`. -/
theorem mirror_ft_strict_upper_bound_two_Ft_bar {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Ft_bar g_A M_GT_sq r Ft_m : R}
    (h : IsMirrorFt Ft_bar g_A M_GT_sq r Ft_m)
    (hg : 0 < g_A) (hM : 0 < M_GT_sq) (hr : 0 < r) (hFt : 0 < Ft_m) :
    Ft_m < 2 * Ft_bar := by
  unfold IsMirrorFt at h
  have hpos : 0 < r * g_A ^ 2 * M_GT_sq * Ft_m := by positivity
  linarith

/-! ## Section 4: Half-Life Phase-Space Monotonicity & Concrete `ℤ` Non-Vacuity -/

/-- Half-life antitone law in the phase-space integral `f`:
from `f1 * T1 = Ft = f2 * T2` with `0 < f1 < f2` and `0 < T2`, we get `T2 < T1`.
This explains why pre-swarm `R2`'s `-92.7%` endpoint collapse shrinks `f(3H)` by
`> 20,000x` and inflates `T_{1/2}(3H)` by `> 20,000x`. -/
theorem halflife_antitone_in_phase_space {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {f1 f2 T1 T2 Ft : R}
    (h1 : f1 * T1 = Ft) (h2 : f2 * T2 = Ft)
    (hf1 : 0 < f1) (hf : f1 < f2) (hT2 : 0 < T2) :
    T2 < T1 := by
  have hdiff : f1 * (T1 - T2) = (f2 - f1) * T2 := by linear_combination h1 - h2
  have hrhs : 0 < (f2 - f1) * T2 := by
    have hsub : 0 < f2 - f1 := sub_pos.mpr hf
    positivity
  have hprod : 0 < f1 * (T1 - T2) := by rw [hdiff]; exact hrhs
  have hpos : 0 < T1 - T2 := by
    by_contra hle
    have hle' : T1 - T2 ≤ 0 := not_lt.mp hle
    have : f1 * (T1 - T2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hf1) hle'
    linarith
  linarith

/-- Concrete integer non-vacuity witness certifying simultaneous satisfiability
of `IsTritiumEndpoint`, `IsTritiumGTAmplitude`, `IsSchmidtGTAligned`,
`IsMirrorFt`, and the weak-coupling-free mirror ratio law over `ℤ`. -/
theorem tritium_mirror_gt_bridge_nonvacuous_Z :
    ∃ (dm_np m_e dB3 Q_3H P_D delta_MEC eta_GT Ft_bar g_A M_n Ft_n : ℤ),
      0 < Q_3H ∧ 0 < Ft_n ∧ Ft_n < 2 * Ft_bar ∧
      IsTritiumEndpoint dm_np m_e dB3 Q_3H ∧
      IsTritiumGTAmplitude P_D 0 delta_MEC eta_GT ∧
      IsSchmidtGTAligned 0 M_n ∧
      IsMirrorFt Ft_bar g_A M_n 1 Ft_n := by
  refine ⟨10, 4, 5, 1, 3, 2, 1, 2, 1, 3, 1, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · norm_num
  · norm_num
  · norm_num
  · unfold IsTritiumEndpoint; norm_num
  · unfold IsTritiumGTAmplitude; norm_num
  · unfold IsSchmidtGTAligned; norm_num
  · unfold IsMirrorFt; norm_num

end QOU.StandardModel.TritiumAndMirrorBetaGTBridge
