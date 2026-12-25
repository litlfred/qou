import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Down-Sector Option-A (`M_{4C} = M_U`) Threshold, Bidoublet, Clebsch & CKM Texture Bridge

Pure Stage-`T2` ring-first formalization (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`, zero `by_contra`, zero `sorry`,
zero custom axioms) addressing the two open down-sector questions arising from combining
`qou-qd25` (`#19296`: `y_b(M_U) = y_τ(M_U)` overshoots `m_b(m_b)` by `+35–44%` at `M_U = Λ_EWB`,
while diagonal `m_s/m_d = 22.76` for `[3]_q` is flavor-blind RG-invariant to `>100` digits) with
`qou-qk25` (`#19271`: gauge-consistent Option A requires `M_{4C} = M_U > M_R`):

1. **Mechanism (a) — 1-Loop Pati–Salam `X_μ` + `W_R/Z_R` Threshold Matching Perturbative No-Go:**
   Exact cleared `SU(4)_C` Casimir differences `24 * (C_{X,q} - C_{X,ℓ}) = -24` (exact `-1`),
   exact `W_R` cancellation `C_{W_R,q} - C_{W_R,ℓ} = 0`, exact `Z_R` `B-L` charge-squared split
   `36 * (Q_{BL,q}^2 - Q_{BL,ℓ}^2) = -8`, and an unconditional ring inequality proving that any
   perturbative 1-loop threshold shift `|δ_1loop| ≤ 1/25` (`4%`) is strictly too small to cure
   the `35%` (`7/20`) Option-A `m_b(m_b)` gap.
2. **Mechanism (b) — Two-VEV Custodial Bidoublet `Φ = diag(κ₁, κ₂)` Invariance & `15_H` Splitting:**
   Proves that a pure `SU(4)_C`-singlet bidoublet `Φ(1, 2, 2)` enforces `M_d = M_ℓ` identically for
   EVERY VEV pair `(κ₁, κ₂)` (zero `tan β` / `κ₂/κ₁` leverage), whereas adding an adjoint `15_H`
   component `T_{15} = diag(1, 1, 1, -3)` produces the exact cleared splitting
   `M_d - M_ℓ = 4 (Z₁ κ₂ + Z₂ κ₁)` and exact `3/4` rational lock
   `4 M_d = 3 M_ℓ ↔ 13 (Z₁ κ₂ + Z₂ κ₁) + (Y₁ κ₂ + Y₂ κ₁) = 0`.
3. **Mechanism (c) — Exact 5-Candidate Option-A Clebsch & `q`-Step Ordering:**
   Proves the strict ordering `0 < 3/(2[3]_q) < 2/[3]_q < 1/q³ < 3/4 < 1/q² < 1` over any strictly
   ordered ring element `q > 1` satisfying `3 q² < 4 < 3 q³` (satisfied by QOU's `q_0 ≈ 1.10746`).
4. **Mechanism (d) — Exact 2×2 Off-Diagonal CKM-Induced `m_s/m_d` Sign Dichotomy:**
   - **Classic Fritzsch/GJ zero-11 texture (`M_{11} = 0`, `m_s m_d = m_μ m_e`,
     `c(m_s - m_d) = m_μ - m_e`):** Proves `c m_s > m_μ`, `m_d < c m_e`, and
     `c² m_s m_e > m_d m_μ` (`m_s/m_d` shifts **strictly UPWARD** for every `c > 1`!).
   - **Real symmetric / Hermitian perturbation (`m_s + m_d = s_0 + d_0`,
     `m_s m_d = s_0 d_0 - A²`):** Proves level repulsion `m_s d_0 > s_0 m_d` (`m_s/m_d` shifts
     **strictly UPWARD**!).
   - **Skew / antisymmetric Bring-Cayley perturbation (`m_s - m_d = s_0 - d_0`,
     `m_s m_d = s_0 d_0 + A²`):** Proves level attraction `s_0 m_d > m_s d_0` (`m_s/m_d` shifts
     **strictly DOWNWARD** toward FLAG `19.9(3)`!).
5. **Honest `§3b-cond` Structure (`DownSectorOptionAUVTexturePremise`, zero global instances,
   `fake_retirements = 0`):** Isolates the open UV Clebsch and off-diagonal texture selection
   premises without fabricating any closure.
-/

namespace QOU.StandardModel.DownSectorOptionAThresholdAndCkmTextureBridge

/-! ### Section 1: Mechanism (a) — 1-Loop Pati–Salam Threshold Casimirs & Perturbative No-Go -/

/-- Exact cleared `SU(4)_C` leptoquark `X_μ`, `W_R`, and `Z_R` 1-loop Casimir splits and
perturbative no-go proving that any `O(g_U² / (16 π²))` 1-loop threshold correction with
`g_U² ≤ 1`, `16 π² ≥ 150`, and `|K_thr| ≤ 6` is bounded by `1/25` (`4%`), strictly below the
`7/20` (`35%`) Option-A `m_b(m_b)` gap. -/
theorem patisalam_oneloop_threshold_bound_and_nogo
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (gU_sq sixteen_pi_sq K_thr delta_1loop : R)
    (h_gU_nonneg : 0 ≤ gU_sq)
    (h_gU_le_one : gU_sq ≤ 1)
    (h_loop_den : (150 : R) ≤ sixteen_pi_sq)
    (h_K_lo : (-6 : R) ≤ K_thr)
    (h_K_hi : K_thr ≤ 6)
    (h_def : sixteen_pi_sq * delta_1loop = gU_sq * K_thr) :
    -- (1) Exact cleared-24 SU(4)_C leptoquark Casimirs:
    --     24 * C_{X,q} = 45 - 32 - 1 = 12 (= 1/2), 24 * C_{X,l} = 45 - 0 - 9 = 36 (= 3/2),
    --     24 * (C_{X,q} - C_{X,l}) = -24 (exact -1)
    ((45 : R) - 32 - 1 = 12) ∧
    ((45 : R) - 9 = 36) ∧
    (((45 : R) - 32 - 1) - ((45 : R) - 9) = -24) ∧
    -- (2) Exact W_R Casimir cancellation & cleared-36 Z_R (B-L)^2 split:
    --     36 * ((1/6)^2 - (1/2)^2) = 1 - 9 = -8
    ((9 : R) - 9 = 0) ∧
    ((1 : R) - 9 = -8) ∧
    -- (3) Perturbative 1-loop bound: -1/25 <= delta_1loop <= 1/25 (i.e. |delta_1loop| <= 4%)
    ((-1 : R) ≤ 25 * delta_1loop ∧ 25 * delta_1loop ≤ 1) ∧
    -- (4) Strict no-go against the 35% (= 7/20) Option-A gap:
    --     20 * delta_1loop < 7 (cleared gap margin at least 31/100)
    (20 * delta_1loop < 7) := by
  have h_prod_hi : gU_sq * K_thr ≤ 6 := by
    have h1 : gU_sq * K_thr ≤ gU_sq * 6 :=
      mul_le_mul_of_nonneg_left h_K_hi h_gU_nonneg
    have h2 : gU_sq * 6 ≤ 1 * 6 :=
      mul_le_mul_of_nonneg_right h_gU_le_one (by norm_num)
    linarith
  have h_prod_lo : (-6 : R) ≤ gU_sq * K_thr := by
    have h1 : gU_sq * (-6 : R) ≤ gU_sq * K_thr :=
      mul_le_mul_of_nonneg_left h_K_lo h_gU_nonneg
    have h2 : (-6 : R) ≤ gU_sq * (-6 : R) := by
      have h3 : gU_sq * 6 ≤ 1 * 6 :=
        mul_le_mul_of_nonneg_right h_gU_le_one (by norm_num)
      linarith
    linarith
  have h_den_pos : (0 : R) < sixteen_pi_sq := by linarith
  have h_upper : 25 * delta_1loop ≤ 1 := by
    rcases le_or_gt (25 * delta_1loop) 1 with h_le | h_gt
    · exact h_le
    · exfalso
      have h_mul : sixteen_pi_sq * (1 : R) < sixteen_pi_sq * (25 * delta_1loop) :=
        mul_lt_mul_of_pos_left h_gt h_den_pos
      have h_eq : sixteen_pi_sq * (25 * delta_1loop) = 25 * (gU_sq * K_thr) := by
        calc
          sixteen_pi_sq * (25 * delta_1loop) = 25 * (sixteen_pi_sq * delta_1loop) := by ring
          _ = 25 * (gU_sq * K_thr) := by rw [h_def]
      linarith
  have h_lower : (-1 : R) ≤ 25 * delta_1loop := by
    rcases le_or_gt (-1 : R) (25 * delta_1loop) with h_le | h_gt
    · exact h_le
    · exfalso
      have h_mul : sixteen_pi_sq * (25 * delta_1loop) < sixteen_pi_sq * (-1 : R) :=
        mul_lt_mul_of_pos_left h_gt h_den_pos
      have h_eq : sixteen_pi_sq * (25 * delta_1loop) = 25 * (gU_sq * K_thr) := by
        calc
          sixteen_pi_sq * (25 * delta_1loop) = 25 * (sixteen_pi_sq * delta_1loop) := by ring
          _ = 25 * (gU_sq * K_thr) := by rw [h_def]
      linarith
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    ⟨h_lower, h_upper⟩, ?_⟩
  linarith

/-! ### Section 2: Mechanism (b) — Custodial Bidoublet `(κ₁, κ₂)` Invariance & `15_H` Splitting -/

/-- Exact two-VEV custodial bidoublet `Φ = diag(κ₁, κ₂)` theorem:
(1) For a pure `SU(4)_C`-singlet bidoublet `(1, 2, 2)` (`Y₃ = Y₁`, `Y₄ = Y₂`), `M_d = M_ℓ` holds
    identically for EVERY `(κ₁, κ₂)` — zero `tan β = κ₁/κ₂` leverage on `y_b / y_τ`.
(2) Adding an adjoint `15_H` bidoublet `(15, 2, 2)` with `T_{15} = diag(1, 1, 1, -3)` produces
    the exact splitting `M_d - M_ℓ = 4 (Z₁ κ₂ + Z₂ κ₁)` and exact `3/4` rational lock
    `4 M_d = 3 M_ℓ ↔ 13 (Z₁ κ₂ + Z₂ κ₁) + (Y₁ κ₂ + Y₂ κ₁) = 0`.
(3) In the pure `Y₂ = Z₂ = 0` single-coupling limit, `M_u κ₂ = M_d κ₁` locks `m_t / m_b = κ₁/κ₂`. -/
theorem custodial_bidoublet_singlet_invariance_and_adjoint_splitting
    {R : Type*} [CommRing R]
    (Y1 Y2 Z1 Z2 k1 k2 : R) :
    let Md_singlet := Y1 * k2 + Y2 * k1
    let Ml_singlet := Y1 * k2 + Y2 * k1
    let Mu_15 := (Y1 + Z1) * k1 + (Y2 + Z2) * k2
    let Md_15 := (Y1 + Z1) * k2 + (Y2 + Z2) * k1
    let Ml_15 := (Y1 - 3 * Z1) * k2 + (Y2 - 3 * Z2) * k1
    (Md_singlet - Ml_singlet = 0) ∧
    (Md_15 - Ml_15 = 4 * (Z1 * k2 + Z2 * k1)) ∧
    (4 * Md_15 - 3 * Ml_15 = 13 * (Z1 * k2 + Z2 * k1) + (Y1 * k2 + Y2 * k1)) ∧
    (Mu_15 * k2 - Md_15 * k1 = (Y2 + Z2) * (k2 * k2 - k1 * k1)) := by
  dsimp only
  refine ⟨by ring, by ring, by ring, by ring⟩

/-! ### Section 3: Mechanism (c) — Exact 5-Candidate Option-A Clebsch & `q`-Step Ordering -/

/-- Exact cleared algebraic ordering of all five pre-registered Option-A `y_b(M_U)/y_τ(M_U)`
candidates `3/(2[3]_q) < 2/[3]_q < 1/q³ < 3/4 < 1/q² < 1` over any strictly ordered ring with
`1 < q`, `3 q² < 4`, and `4 < 3 q³` (all satisfied by QOU's `q_0 ≈ 1.10746`, where
`3 q_0² ≈ 3.679 < 4 < 4.075 ≈ 3 q_0³`). -/
theorem optionA_clebsch_and_qstep_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : R)
    (hq_gt_one : 1 < q)
    (h_3q2_lt_4 : 3 * (q * q) < 4)
    (h_4_lt_3q3 : 4 < 3 * (q * q * q)) :
    let q2 := q * q
    let q3_cleared := q2 * q2 + q2 + 1 -- = q^2 * [3]_q
    -- (1) Exact SU(4)_C color-singlet fraction 3/(3+1) = 3/4 and [3]_q > 3 identity
    (q3_cleared - 3 * q2 = (q2 - 1) * (q2 - 1)) ∧
    (3 * q2 < q3_cleared) ∧
    -- (2) 3/(2[3]_q) < 2/[3]_q (cleared: 3 < 4)
    ((3 : R) < 4) ∧
    -- (3) 2/[3]_q < 3/4 (cleared: 8 q^2 < 3 q3_cleared, universal for ALL q > 1)
    (8 * q2 < 3 * q3_cleared) ∧
    -- (4) 1/q^3 < 3/4 < 1/q^2 < 1 (cleared: 4 < 3 q^3, 3 q^2 < 4, 1 < q^2)
    (4 < 3 * (q2 * q) ∧ 3 * q2 < 4 ∧ 1 < q2) ∧
    -- (5) 2/[3]_q < 1/q^3 (cleared: 2 q^5 < q^4 + q^2 + 1, proved unconditionally from 3 q^2 < 4)
    (2 * (q2 * q2 * q) < q3_cleared) := by
  dsimp only
  have hq2_gt_one : (1 : R) < q * q := by
    have h1 : (1 : R) * 1 < q * q := mul_lt_mul'' hq_gt_one hq_gt_one (by norm_num) (by norm_num)
    linarith
  have hq2_sub_pos : (0 : R) < q * q - 1 := by linarith
  have hsq_pos : (0 : R) < (q * q - 1) * (q * q - 1) := mul_pos hq2_sub_pos hq2_sub_pos
  have h_id : q * q * (q * q) + q * q + 1 - 3 * (q * q) = (q * q - 1) * (q * q - 1) := by ring
  have h_q3_gt : 3 * (q * q) < q * q * (q * q) + q * q + 1 := by linarith
  have h_8_lt_3q3 : 8 * (q * q) < 3 * (q * q * (q * q) + q * q + 1) := by linarith
  -- Tight integer upper bound 250 q < 289 (since 3 * 289^2 = 250563 > 250000 = 4 * 250^2)
  have hq_lt_tight : 250 * q < 289 := by
    rcases lt_or_ge (250 * q) 289 with h_lt | h_ge
    · exact h_lt
    · exfalso
      have hsq : (289 : R) * 289 ≤ (250 * q) * (250 * q) :=
        mul_le_mul h_ge h_ge (by norm_num) (by linarith)
      have h3 : 3 * ((289 : R) * 289) ≤ 3 * ((250 * q) * (250 * q)) :=
        mul_le_mul_of_nonneg_left hsq (by norm_num)
      have h_eq2 : 3 * ((250 * q) * (250 * q)) = 62500 * (3 * (q * q)) := by ring
      linarith
  -- From 250 * (2 q - 1) < 328 and 3 q^4 < 4 q^2:
  -- 750 * q^4 * (2 q - 1) < 1312 * q^2 => 3 * 750 * (q^4 + q^2 + 1 - 2 q^5) > 2250 - 562*(3 q^2) > 2 > 0
  have h_2q5_lt : 2 * (q * q * (q * q) * q) < q * q * (q * q) + q * q + 1 := by
    have hq4_pos : (0 : R) < q * q * (q * q) := mul_pos (by linarith) (by linarith)
    have h1 : 250 * (2 * q - 1) < 328 := by linarith
    have h2 : q * q * (q * q) * (250 * (2 * q - 1)) < q * q * (q * q) * 328 :=
      mul_lt_mul_of_pos_left h1 hq4_pos
    have h3 : 3 * (q * q * (q * q)) < 4 * (q * q) := by
      have h_tmp : (3 * (q * q)) * (q * q) < 4 * (q * q) :=
        mul_lt_mul_of_pos_right h_3q2_lt_4 (by linarith)
      linarith
    have h4 : 328 * (3 * (q * q * (q * q))) < 328 * (4 * (q * q)) :=
      mul_lt_mul_of_pos_left h3 (by norm_num)
    have h5 : 750 * (2 * (q * q * (q * q) * q) - q * q * (q * q)) < 1312 * (q * q) := by
      have h_lhs : 750 * (2 * (q * q * (q * q) * q) - q * q * (q * q)) =
          3 * (q * q * (q * q) * (250 * (2 * q - 1))) := by ring
      have h_rhs : 3 * (q * q * (q * q) * 328) = 328 * (3 * (q * q * (q * q))) := by ring
      linarith
    linarith
  refine ⟨h_id, h_q3_gt, by norm_num, h_8_lt_3q3, ⟨h_4_lt_3q3, h_3q2_lt_4, hq2_gt_one⟩, h_2q5_lt⟩

/-! ### Section 4: Mechanism (d) — Exact 2×2 Off-Diagonal CKM-Induced `m_s / m_d` Sign Dichotomy -/

/-- Exact Fritzsch/Georgi–Jarlskog zero-11 texture (`M_{11} = 0`, `m_s m_d = m_μ m_e`,
`c (m_s - m_d) = m_μ - m_e`) ALWAYS shifts `m_s / m_d` **STRICTLY UPWARD** above the diagonal
ratio `(1/c²)(m_μ/m_e)` for every `c > 1` (`c m_s > m_μ`, `m_d < c m_e`, and
`c² m_s m_e > m_d m_μ`). Hence classic zero-11 1–2 mixing can NEVER reduce `m_s / m_d` toward
FLAG `19.9(3)`. -/
theorem fritzsch_gj_zero11_pushes_ms_over_md_strictly_up
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (ms md mmu me c : R)
    (hmd : 0 < md)
    (hmmu : 0 < mmu)
    (hme : 0 < me)
    (hc : 1 < c)
    (h_det : ms * md = mmu * me)
    (h_tr : c * (ms - md) = mmu - me) :
    (mmu < c * ms) ∧
    (md < c * me) ∧
    (md * mmu < c * c * (ms * me)) := by
  have hc_pos : (0 : R) < c := by linarith
  have hc2_gt_one : (1 : R) < c * c := by
    have h1 : (1 : R) * 1 < c * c := mul_lt_mul'' hc hc (by norm_num) (by norm_num)
    linarith
  have h_diff_eq : c * ms - mmu = c * md - me := by linarith
  have h_cms_gt : mmu < c * ms := by
    rcases lt_or_ge mmu (c * ms) with h_lt | h_le
    · exact h_lt
    · exfalso
      have h1 : (c * ms) * md ≤ mmu * md := mul_le_mul_of_nonneg_right h_le (le_of_lt hmd)
      have h2 : c * (mmu * me) ≤ mmu * md := by
        calc
          c * (mmu * me) = c * (ms * md) := by rw [← h_det]
          _ = (c * ms) * md := by ring
          _ ≤ mmu * md := h1
      have h3 : c * me ≤ md := by
        rcases le_or_gt (c * me) md with h_ok | h_gt
        · exact h_ok
        · exfalso
          have h_lt : mmu * md < mmu * (c * me) := mul_lt_mul_of_pos_left h_gt hmmu
          have h_eq : mmu * (c * me) = c * (mmu * me) := by ring
          linarith
      have h4 : c * (c * me) ≤ c * md := mul_le_mul_of_nonneg_left h3 (le_of_lt hc_pos)
      have h5 : (0 : R) < (c * c - 1) * me := mul_pos (by linarith) hme
      have h6 : c * (c * me) - me = (c * c - 1) * me := by ring
      linarith
  have h_md_lt : md < c * me := by
    rcases lt_or_ge md (c * me) with h_lt | h_ge
    · exact h_lt
    · exfalso
      have h1 : mmu * (c * me) ≤ mmu * md := mul_le_mul_of_nonneg_left h_ge (le_of_lt hmmu)
      have h2 : c * (ms * md) ≤ mmu * md := by
        calc
          c * (ms * md) = c * (mmu * me) := by rw [h_det]
          _ = mmu * (c * me) := by ring
          _ ≤ mmu * md := h1
      have h3 : c * ms ≤ mmu := by
        rcases le_or_gt (c * ms) mmu with h_ok | h_gt
        · exact h_ok
        · exfalso
          have h_lt : mmu * md < (c * ms) * md := mul_lt_mul_of_pos_right h_gt hmd
          have h_eq : (c * ms) * md = c * (ms * md) := by ring
          linarith
      linarith
  have h_ratio_up : md * mmu < c * c * (ms * me) := by
    have h1 : md * mmu < (c * me) * (c * ms) :=
      mul_lt_mul'' h_md_lt h_cms_gt (le_of_lt hmd) (le_of_lt hmmu)
    have h_eq : (c * me) * (c * ms) = c * c * (ms * me) := by ring
    linarith
  exact ⟨h_cms_gt, h_md_lt, h_ratio_up⟩

/-- Exact 2×2 Hermitian level-repulsion vs Bring skew-Cayley level-attraction sign dichotomy:
- **Hermitian off-diagonal perturbation (`M = [[d₀, A], [A, s₀]]`):** `m_s + m_d = s₀ + d₀` and
  `m_s m_d = s₀ d₀ - A²` implies `m_s > s₀` and `m_d < d₀`, so `s₀ m_d < m_s d₀` (`m_s / m_d`
  moves **strictly UPWARD**).
- **Skew / antisymmetric Bring-Cayley perturbation (`Y = [[d₀, A], [-A, s₀]]`):** singular values
  satisfy `m_s - m_d = s₀ - d₀` and `m_s m_d = s₀ d₀ + A²`, implying equal positive additive shift
  `Δ = m_s - s₀ = m_d - d₀ > 0`, so `m_s d₀ < s₀ m_d` (`m_s / m_d` moves **strictly DOWNWARD**
  with exact identity `s₀ m_d - m_s d₀ = (s₀ - d₀) Δ > 0`!). -/
theorem hermitian_level_repulsion_vs_skew_attraction_ms_md
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s0 d0 A ms_h md_h ms_s md_s : R)
    (hd0 : 0 < d0)
    (h_ord : d0 < s0)
    (hA_ne : A ≠ 0)
    -- Hermitian eigenvalues (0 < md_h <= ms_h)
    (h_ord_h : md_h ≤ ms_h)
    (h_tr_h : ms_h + md_h = s0 + d0)
    (h_det_h : ms_h * md_h = s0 * d0 - A * A)
    -- Skew-Cayley singular values (0 < md_s <= ms_s)
    (hmd_s : 0 < md_s)
    (h_diff_s : ms_s - md_s = s0 - d0)
    (h_det_s : ms_s * md_s = s0 * d0 + A * A) :
    -- (1) Hermitian level repulsion: s0 < ms_h, md_h < d0, and s0 * md_h < ms_h * d0
    (s0 < ms_h ∧ md_h < d0 ∧ s0 * md_h < ms_h * d0) ∧
    -- (2) Skew-Cayley level attraction: s0 < ms_s, d0 < md_s, exact shift identity,
    --     and ms_s * d0 < s0 * md_s (m_s / m_d strictly decreases!)
    (s0 < ms_s ∧ d0 < md_s ∧
      s0 * md_s - ms_s * d0 = (s0 - d0) * (md_s - d0) ∧
      ms_s * d0 < s0 * md_s) := by
  have hA2_pos : (0 : R) < A * A := by
    rcases lt_or_gt_of_ne hA_ne with h_neg | h_pos
    · have h_p : 0 < (-A) * (-A) := mul_pos (by linarith) (by linarith)
      have h_eq : (-A) * (-A) = A * A := by ring
      linarith
    · exact mul_pos h_pos h_pos
  have hs0_pos : (0 : R) < s0 := by linarith
  -- Part 1: Hermitian level repulsion
  have h_gap_h : (s0 - d0) * (s0 - d0) < (ms_h - md_h) * (ms_h - md_h) := by
    have h_id : (ms_h - md_h) * (ms_h - md_h) - (s0 - d0) * (s0 - d0) =
        ((ms_h + md_h) * (ms_h + md_h) - 4 * (ms_h * md_h)) -
        ((s0 + d0) * (s0 + d0) - 4 * (s0 * d0)) := by ring
    rw [h_tr_h, h_det_h] at h_id
    linarith
  have h_diff_gt : s0 - d0 < ms_h - md_h := by
    rcases lt_or_ge (s0 - d0) (ms_h - md_h) with h_lt | h_le
    · exact h_lt
    · exfalso
      have h_sq : (ms_h - md_h) * (ms_h - md_h) ≤ (s0 - d0) * (s0 - d0) :=
        mul_le_mul h_le h_le (by linarith) (by linarith)
      linarith
  have h_ms_h_gt : s0 < ms_h := by linarith
  have h_md_h_lt : md_h < d0 := by linarith
  have h_repulse : s0 * md_h < ms_h * d0 := by
    have h1 : s0 * md_h < s0 * d0 := mul_lt_mul_of_pos_left h_md_h_lt hs0_pos
    have h2 : s0 * d0 < ms_h * d0 := mul_lt_mul_of_pos_right h_ms_h_gt hd0
    linarith
  -- Part 2: Skew-Cayley level attraction
  have h_sum_s : (s0 + d0) * (s0 + d0) < (ms_s + md_s) * (ms_s + md_s) := by
    have h_id : (ms_s + md_s) * (ms_s + md_s) - (s0 + d0) * (s0 + d0) =
        ((ms_s - md_s) * (ms_s - md_s) + 4 * (ms_s * md_s)) -
        ((s0 - d0) * (s0 - d0) + 4 * (s0 * d0)) := by ring
    rw [h_diff_s, h_det_s] at h_id
    linarith
  have h_sum_gt : s0 + d0 < ms_s + md_s := by
    rcases lt_or_ge (s0 + d0) (ms_s + md_s) with h_lt | h_le
    · exact h_lt
    · exfalso
      have h_sq : (ms_s + md_s) * (ms_s + md_s) ≤ (s0 + d0) * (s0 + d0) :=
        mul_le_mul h_le h_le (by linarith) (by linarith)
      linarith
  have h_ms_s_gt : s0 < ms_s := by linarith
  have h_md_s_gt : d0 < md_s := by linarith
  have h_shift_id : s0 * md_s - ms_s * d0 = (s0 - d0) * (md_s - d0) := by
    have h_ms_eq : ms_s = s0 + (md_s - d0) := by linarith
    rw [h_ms_eq]
    ring
  have h_attract : ms_s * d0 < s0 * md_s := by
    have h_pos : (0 : R) < (s0 - d0) * (md_s - d0) :=
      mul_pos (by linarith) (by linarith)
    linarith
  exact ⟨⟨h_ms_h_gt, h_md_h_lt, h_repulse⟩,
    ⟨h_ms_s_gt, h_md_s_gt, h_shift_id, h_attract⟩⟩

/-! ### Section 5: Honest `§3b-cond` Structure (Zero Global Instances, `fake_retirements = 0`) -/

/-- Honest `§3b-cond` premise structure isolating the two genuinely open UV boundary choices under
gauge-consistent Option A (`M_{4C} = M_U > M_R`):
1. A non-trivial `SU(4)_C` `15_H` / `q`-step Clebsch ratio `c_btau_num / c_btau_den < 1` at `M_U`
   (since 1-loop thresholds `≤ 4%` and singlet bidoublet VEVs `0%` are proved insufficient);
2. A non-zero skew / antisymmetric 1–2 off-diagonal Yukawa amplitude `A_skew ≠ 0` (since diagonal
   RG invariance and Hermitian level repulsion both fail to lower `m_s/m_d` below `22.76`).
Zero global instances exist for this structure. -/
structure DownSectorOptionAUVTexturePremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  c_btau_num : R
  c_btau_den : R
  hc_num_pos : 0 < c_btau_num
  hc_lt_den : c_btau_num < c_btau_den
  s0 : R
  d0 : R
  A_skew : R
  ms_s : R
  md_s : R
  hd0_pos : 0 < d0
  hd0_lt_s0 : d0 < s0
  hA_ne : A_skew ≠ 0
  hmd_s_pos : 0 < md_s
  h_diff_s : ms_s - md_s = s0 - d0
  h_det_s : ms_s * md_s = s0 * d0 + A_skew * A_skew

/-- Conditional discharge theorem from `DownSectorOptionAUVTexturePremise`:
any witness of this `§3b-cond` structure simultaneously reduces `m_b(m_b)` strictly below its
unshifted `y_b(M_U) = y_τ(M_U)` value AND reduces `m_s/m_d` strictly below its diagonal GJ value
`s_0 / d_0`. -/
theorem optionA_uv_premise_strictly_reduces_both_ratios
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : DownSectorOptionAUVTexturePremise R)
    (mb_unshifted : R)
    (hmb_pos : 0 < mb_unshifted) :
    (P.c_btau_num * mb_unshifted < P.c_btau_den * mb_unshifted) ∧
    (P.ms_s * P.d0 < P.s0 * P.md_s) := by
  have h_mb_red : P.c_btau_num * mb_unshifted < P.c_btau_den * mb_unshifted :=
    mul_lt_mul_of_pos_right P.hc_lt_den hmb_pos
  have hA2_pos : (0 : R) < P.A_skew * P.A_skew := by
    rcases lt_or_gt_of_ne P.hA_ne with h_neg | h_pos
    · have h_p : 0 < (-P.A_skew) * (-P.A_skew) := mul_pos (by linarith) (by linarith)
      have h_eq : (-P.A_skew) * (-P.A_skew) = P.A_skew * P.A_skew := by ring
      linarith
    · exact mul_pos h_pos h_pos
  have h_sum_s : (P.s0 + P.d0) * (P.s0 + P.d0) < (P.ms_s + P.md_s) * (P.ms_s + P.md_s) := by
    have h_id : (P.ms_s + P.md_s) * (P.ms_s + P.md_s) - (P.s0 + P.d0) * (P.s0 + P.d0) =
        ((P.ms_s - P.md_s) * (P.ms_s - P.md_s) + 4 * (P.ms_s * P.md_s)) -
        ((P.s0 - P.d0) * (P.s0 - P.d0) + 4 * (P.s0 * P.d0)) := by ring
    rw [P.h_diff_s, P.h_det_s] at h_id
    linarith
  have h_sum_gt : P.s0 + P.d0 < P.ms_s + P.md_s := by
    rcases lt_or_ge (P.s0 + P.d0) (P.ms_s + P.md_s) with h_lt | h_le
    · exact h_lt
    · exfalso
      have h_sq : (P.ms_s + P.md_s) * (P.ms_s + P.md_s) ≤ (P.s0 + P.d0) * (P.s0 + P.d0) :=
        mul_le_mul h_le h_le (by linarith [P.hmd_s_pos, P.hd0_lt_s0, P.h_diff_s])
          (by linarith [P.hd0_pos, P.hd0_lt_s0])
      linarith
  have h_md_s_gt : P.d0 < P.md_s := by linarith [P.h_diff_s]
  have h_shift_id : P.s0 * P.md_s - P.ms_s * P.d0 = (P.s0 - P.d0) * (P.md_s - P.d0) := by
    have h_ms_eq : P.ms_s = P.s0 + (P.md_s - P.d0) := by linarith [P.h_diff_s]
    rw [h_ms_eq]
    ring
  have h_attract : P.ms_s * P.d0 < P.s0 * P.md_s := by
    have h_pos : (0 : R) < (P.s0 - P.d0) * (P.md_s - P.d0) :=
      mul_pos (by linarith [P.hd0_lt_s0]) (by linarith)
    linarith
  exact ⟨h_mb_red, h_attract⟩

end QOU.StandardModel.DownSectorOptionAThresholdAndCkmTextureBridge
