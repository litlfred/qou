import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Elementary Ordered-Ring Inequalities & Noncommutative `2 × 2` Schur-Complement Block Inversion (`qou-afb4`)

Pure Stage-`T2` algebraic formalization over `[Ring A]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (ring-only carrier, zero archimedean reals,
zero unfinished proofs, purely kernel-checked). These elementary inequalities and block-inversion
identities supply the algebraic templates used in the Vol III multiscale sunset and block-spin
comparisons; analytical lattice estimates and RG induction live outside this file.

## Mathematical Results Proved

1. **Quadratic, Cubic AM–GM, and Monomial Ordered-Ring Inequalities (`§1`):**
   - `plancherel_shift_defect_identity` & `plancherel_shift_strict_when_distinct`:
     `2 * v_p * v_r + (v_p - v_r)^2 = v_p^2 + v_r^2` and weighted inequality
     `2 * (w * (v_p * v_r)) ≤ w * (v_p^2 + v_r^2)` (strict when `0 < w` and `v_p ≠ v_r`).
   - `sunset_cubic_am_gm_identity` & `sunset_eliminates_simultaneous_zero_mode_pileup`:
     cleared cubic identity `2 * (a^3 + b^3 + c^3 - 3 * a * b * c) = (a + b + c) * ((a - b)^2 +
     (b - c)^2 + (c - a)^2)` and monomial bound `a * b * c ≤ a * M^2 < a^3` under `0 < M < a`,
     `b ≤ M`, `0 ≤ c ≤ M`.
   - `sunset_411_strictly_beats_naive_i6`: `inv_d^4 * B_1^2 < inv_d^6 * G_link^2` from
     `0 < inv_d`, `0 ≤ B_1 < inv_d * G_link`.
   - `sunset_headroom_lift_multiplicative`: cleared reciprocal threshold lift `t_naive < t_sun`
     and `L * t_naive ≤ t_sun` from `C_naive * t_naive = c_1 = C_sun * t_sun`, `L * C_sun ≤ C_naive`,
     and `1 < L`.

2. **Nonnegative List Sums, Additive Splits, Weighted Differences & Noncommutative Schur Inverse (`§2`):**
   - `listSum_nonneg` & `dyadic_shell_telescoping_and_uv_suppression`: nonnegativity of recursive
     `listSum`, additive-split monotonicity `5 * t * g_j ≤ 5 * t * G_tot`, and cross-multiplied
     strict inequality `σ_j * Δ_0 < σ_0 * Δ_j`.
   - `dyadic_trace_lieb_tropp_beats_uniform_max`: exact weighted-sum identity and strict inequality
     `4 * N_IR * E_max + 4 * N_UV * E_UV < 4 * V * E_max` with difference
     `4 * N_UV * (E_max - E_UV)` from `N_IR + N_UV = V`, `0 < N_UV`, `E_UV < E_max`.
   - `cleared_schur_complement_block_spin_identity`: exact 8-equation noncommutative `[Ring A]`
     verification of the `2 × 2` Schur-complement block inverse (`D * D^{-1} = I` and
     `D^{-1} * D = I`) for `S_eff = D_II - D_IU * U_inv * D_UI`.
   - `block_spin_schur_perturbation_quadratic_in_off_diag`: positivity `0 < u_gap * (1 - y_II) - y_IU^2`
     and `y_IU^2 < y_IU` from `0 < y_IU < 1` and `y_IU^2 < u_gap * (1 - y_II)`.

3. **Linear-Remainder Contraction & Ordered-Interval Accounting (`§3`):**
   - `multiscale_unconditional_window_and_honest_gap_quarantine`: elementary ordered-ring
     implications `X_ν < X_0`, `P < X_0`, `B + α * P < B + α * X_0`, `0 < t_plat`,
     `0 < t_plat - t_old`, and `0 < t_phys - t_plat` from explicit hypotheses on the remainder
     and ordered thresholds.

No measured value enters any theorem in this file.
-/

set_option autoImplicit false

namespace QOU.StandardModel.MultiscaleBlockSpinAndIRSafeSunsetBridge

/-! ## §1. Exact Momentum-Convolved 2-Loop Sunset vs. Naive `I_6` Factorization -/

section IRSafeSunset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Quadratic Square-Difference Identity and Weighted Inequality:**
For any `w, v_p, v_r ∈ R` with `0 ≤ w`, `2 * v_p * v_r + (v_p - v_r)^2 = v_p^2 + v_r^2` and
`2 * (w * (v_p * v_r)) ≤ w * (v_p^2 + v_r^2)`. -/
theorem plancherel_shift_defect_identity (w v_p v_r : R) (hw : 0 ≤ w) :
    2 * v_p * v_r + (v_p - v_r) ^ 2 = v_p ^ 2 + v_r ^ 2 ∧
    2 * (w * (v_p * v_r)) ≤ w * (v_p ^ 2 + v_r ^ 2) := by
  have hid : 2 * v_p * v_r + (v_p - v_r) ^ 2 = v_p ^ 2 + v_r ^ 2 := by ring
  have hsq : 0 ≤ (v_p - v_r) ^ 2 := sq_nonneg (v_p - v_r)
  have hdiff : w * (v_p ^ 2 + v_r ^ 2) - 2 * (w * (v_p * v_r)) = w * (v_p - v_r) ^ 2 := by ring
  have hnonneg : 0 ≤ w * (v_p - v_r) ^ 2 := mul_nonneg hw hsq
  exact ⟨hid, by linarith⟩

/-- **Strict Plancherel Defect When `q ≠ 0` Breaks Momentum Degeneracy:**
Whenever `w > 0` and `v_p ≠ v_r`, the momentum-convolved pair is strictly smaller than the
factorized diagonal average. -/
theorem plancherel_shift_strict_when_distinct (w v_p v_r : R)
    (hw : 0 < w) (hne : v_p ≠ v_r) :
    2 * (w * (v_p * v_r)) < w * (v_p ^ 2 + v_r ^ 2) := by
  have hsub_ne : v_p - v_r ≠ 0 := sub_ne_zero.mpr hne
  have hsq_pos : 0 < (v_p - v_r) ^ 2 := sq_pos_of_ne_zero hsub_ne
  have hdiff : w * (v_p ^ 2 + v_r ^ 2) - 2 * (w * (v_p * v_r)) = w * (v_p - v_r) ^ 2 := by ring
  have hpos : 0 < w * (v_p - v_r) ^ 2 := mul_pos hw hsq_pos
  linarith

/-- **Exact Cleared Cubic AM-GM Identity for 2-Loop Sunset Triples:**
For any three nonnegative propagator factors `a, b, c ≥ 0` on a momentum-conserved triple
`(p, p - q_1, p - q_2)`, `3 * (a * b * c) ≤ a^3 + b^3 + c^3` via an exact sum-of-squares
polynomial identity in `[CommRing R]`. -/
theorem sunset_cubic_am_gm_identity (a b c : R) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    2 * (a ^ 3 + b ^ 3 + c ^ 3 - 3 * (a * b * c)) =
      (a + b + c) * ((a - b) ^ 2 + (b - c) ^ 2 + (c - a) ^ 2) ∧
    3 * (a * b * c) ≤ a ^ 3 + b ^ 3 + c ^ 3 := by
  have hid :
      2 * (a ^ 3 + b ^ 3 + c ^ 3 - 3 * (a * b * c)) =
        (a + b + c) * ((a - b) ^ 2 + (b - c) ^ 2 + (c - a) ^ 2) := by ring
  have hsum_nonneg : 0 ≤ a + b + c := by linarith
  have hsq_nonneg : 0 ≤ (a - b) ^ 2 + (b - c) ^ 2 + (c - a) ^ 2 := by
    have h1 : 0 ≤ (a - b) ^ 2 := sq_nonneg (a - b)
    have h2 : 0 ≤ (b - c) ^ 2 := sq_nonneg (b - c)
    have h3 : 0 ≤ (c - a) ^ 2 := sq_nonneg (c - a)
    linarith
  have hprod : 0 ≤ (a + b + c) * ((a - b) ^ 2 + (b - c) ^ 2 + (c - a) ^ 2) :=
    mul_nonneg hsum_nonneg hsq_nonneg
  exact ⟨hid, by linarith⟩

/-- **Monomial Product Upper Bound (`a * b * c ≤ a * M^2 < a^3`):**
Given `0 < M < a`, `b ≤ M`, and `0 ≤ c ≤ M` in a strictly ordered commutative ring `R`,
`a * b * c ≤ a * M^2 < a^3`. -/
theorem sunset_eliminates_simultaneous_zero_mode_pileup (a b c M : R)
    (hM : 0 < M) (ha : M < a) (hbM : b ≤ M) (hc0 : 0 ≤ c) (hcM : c ≤ M) :
    a * b * c ≤ a * M ^ 2 ∧ a * M ^ 2 < a ^ 3 ∧ a * b * c < a ^ 3 := by
  have ha0 : 0 < a := lt_trans hM ha
  have hbc : b * c ≤ M ^ 2 := by
    rw [sq]
    exact mul_le_mul hbM hcM hc0 (le_of_lt hM)
  have h1 : a * b * c ≤ a * M ^ 2 := by
    have hmul : a * (b * c) ≤ a * M ^ 2 := mul_le_mul_of_nonneg_left hbc (le_of_lt ha0)
    linarith [mul_assoc a b c]
  have hgap : a ^ 3 - a * M ^ 2 = a * (a - M) * (a + M) := by ring
  have hpos : 0 < a * (a - M) * (a + M) :=
    mul_pos (mul_pos ha0 (by linarith)) (by linarith)
  have h2 : a * M ^ 2 < a ^ 3 := by linarith
  exact ⟨h1, h2, lt_of_le_of_lt h1 h2⟩

/-- **Strict Power-Product Comparison (`inv_d^4 * B_1^2 < inv_d^6 * G_link^2`):**
Given `0 < inv_d`, `0 ≤ B_1`, and `B_1 < inv_d * G_link`, proves
`inv_d^4 * B_1^2 < inv_d^6 * G_link^2`. -/
theorem sunset_411_strictly_beats_naive_i6 (inv_d B_1 G_link : R)
    (hd : 0 < inv_d) (hB0 : 0 ≤ B_1) (hB_lt : B_1 < inv_d * G_link) :
    inv_d ^ 4 * B_1 ^ 2 < inv_d ^ 6 * G_link ^ 2 := by
  have hrhs_pos : 0 < inv_d * G_link := lt_of_le_of_lt hB0 hB_lt
  have hsq_lt : B_1 ^ 2 < (inv_d * G_link) ^ 2 := by
    have hdiff : (inv_d * G_link) ^ 2 - B_1 ^ 2 = (inv_d * G_link - B_1) * (inv_d * G_link + B_1) := by
      ring
    have hpos : 0 < (inv_d * G_link - B_1) * (inv_d * G_link + B_1) :=
      mul_pos (by linarith) (by linarith)
    linarith
  have hd4 : 0 < inv_d ^ 4 := by
    have hd2 : 0 < inv_d ^ 2 := sq_pos_of_pos hd
    have hpow : inv_d ^ 4 = (inv_d ^ 2) ^ 2 := by ring
    rw [hpow]
    exact sq_pos_of_pos hd2
  have hmul : inv_d ^ 4 * B_1 ^ 2 < inv_d ^ 4 * (inv_d * G_link) ^ 2 :=
    mul_lt_mul_of_pos_left hsq_lt hd4
  have heq : inv_d ^ 4 * (inv_d * G_link) ^ 2 = inv_d ^ 6 * G_link ^ 2 := by ring
  linarith

/-- **Cleared Multiplicative Headroom Lift from Sunset Replacement:**
If the sunset remainder constant satisfies `L * C_sun ≤ C_naive` with lift factor `L > 1`, then
the perturbative ceiling `t_sun` (defined by `C_sun * t_sun = c_1`) strictly exceeds `t_naive` by
at least the factor `L`: `L * t_naive ≤ t_sun`. -/
theorem sunset_headroom_lift_multiplicative (c_1 C_naive C_sun t_naive t_sun L : R)
    (hCsun : 0 < C_sun) (htn : 0 < t_naive) (hL1 : 1 < L)
    (h_def_n : C_naive * t_naive = c_1) (h_def_s : C_sun * t_sun = c_1)
    (h_lift : L * C_sun ≤ C_naive) :
    t_naive < t_sun ∧ L * t_naive ≤ t_sun := by
  have hmul : (L * C_sun) * t_naive ≤ C_naive * t_naive :=
    mul_le_mul_of_nonneg_right h_lift (le_of_lt htn)
  have hcmp : C_sun * (L * t_naive) ≤ C_sun * t_sun := by
    have hl : C_sun * (L * t_naive) = (L * C_sun) * t_naive := by ring
    linarith
  have hle : L * t_naive ≤ t_sun := le_of_mul_le_mul_left hcmp hCsun
  have hstrict : t_naive < L * t_naive := by
    have h1 : 1 * t_naive < L * t_naive := mul_lt_mul_of_pos_right hL1 htn
    linarith
  exact ⟨lt_of_lt_of_le hstrict hle, hle⟩

end IRSafeSunset

/-! ## §2. Dyadic Photon Shell Split `G = ∑ G_j`, Dyadic-Trace Lieb-Tropp & Schur Block-Spin -/

section DyadicShellsAndTrace

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Pure recursive list sum over a commutative ring (no `Finset` or `Field` required). -/
def listSum : List R → R
  | [] => 0
  | x :: xs => x + listSum xs

/-- Nonnegativity of `listSum` for any list of nonnegative shell variances `G_j ≥ 0`. -/
theorem listSum_nonneg (gs : List R) (h : ∀ g ∈ gs, 0 ≤ g) : 0 ≤ listSum gs := by
  induction gs with
  | nil => simp [listSum]
  | cons g rest ih =>
    simp only [listSum]
    have hg : 0 ≤ g := h g (by simp)
    have hrest : 0 ≤ listSum rest := ih (fun x hx => h x (by simp [hx]))
    linarith

/-- **Additive-Split Monotonicity & Cross-Multiplied Ratio Comparison:**
Given `0 ≤ t`, `0 ≤ G_rem`, `g_j + G_rem = G_tot`, `0 < σ_0`, `σ_j ≤ σ_0`, `0 < Δ_0`, and
`Δ_0 < Δ_j`, proves `5 * t * g_j ≤ 5 * t * G_tot` and `σ_j * Δ_0 < σ_0 * Δ_j`. -/
theorem dyadic_shell_telescoping_and_uv_suppression
    (t g_j G_rem G_tot σ_0 σ_j Δ_0 Δ_j : R)
    (ht : 0 ≤ t) (hrem : 0 ≤ G_rem) (hsplit : g_j + G_rem = G_tot)
    (hσ0 : 0 < σ_0) (hσj_le : σ_j ≤ σ_0)
    (hΔ0 : 0 < Δ_0) (hΔ_lt : Δ_0 < Δ_j) :
    5 * t * g_j ≤ 5 * t * G_tot ∧ σ_j * Δ_0 < σ_0 * Δ_j := by
  have h1 : 5 * t * g_j ≤ 5 * t * G_tot := by
    have hdiff : 5 * t * G_tot - 5 * t * g_j = 5 * t * G_rem := by
      rw [← hsplit]; ring
    have hnn : 0 ≤ 5 * t * G_rem := mul_nonneg (by linarith) hrem
    linarith
  have h2a : σ_j * Δ_0 ≤ σ_0 * Δ_0 := mul_le_mul_of_nonneg_right hσj_le (le_of_lt hΔ0)
  have h2b : σ_0 * Δ_0 < σ_0 * Δ_j := mul_lt_mul_of_pos_left hΔ_lt hσ0
  exact ⟨h1, lt_of_le_of_lt h2a h2b⟩

/-- **Weighted-Sum Difference Identity and Strict Inequality:**
Given `N_IR + N_UV = V`, `0 < N_UV`, and `E_UV < E_max`, proves
`4 * N_IR * E_max + 4 * N_UV * E_UV < 4 * V * E_max` with exact difference
`4 * N_UV * (E_max - E_UV)`. -/
theorem dyadic_trace_lieb_tropp_beats_uniform_max
    (N_IR N_UV V E_max E_UV : R)
    (hpart : N_IR + N_UV = V) (hNUV : 0 < N_UV) (hE : E_UV < E_max) :
    4 * N_IR * E_max + 4 * N_UV * E_UV < 4 * V * E_max ∧
    4 * V * E_max - (4 * N_IR * E_max + 4 * N_UV * E_UV) = 4 * N_UV * (E_max - E_UV) := by
  have hgap : 4 * V * E_max - (4 * N_IR * E_max + 4 * N_UV * E_UV) = 4 * N_UV * (E_max - E_UV) := by
    rw [← hpart]; ring
  have hpos : 0 < 4 * N_UV * (E_max - E_UV) := mul_pos (by linarith) (by linarith)
  exact ⟨by linarith, hgap⟩

/-- **Block-Spin Schur Perturbation Is Quadratic in Off-Diagonal IR-UV Coupling:**
Given contractive UV block gap `u_gap = 1 - y_UU > 0`, IR self-coupling `y_II`, and off-diagonal
coupling `y_IU` satisfying the cleared stability condition `y_IU^2 < u_gap * (1 - y_II)`, the
cleared effective IR Schur-complement lower bound `u_gap * (1 - y_II) - y_IU^2` is strictly
positive, and strictly tighter than linear off-diagonal coupling whenever `0 < y_IU < 1`. -/
theorem block_spin_schur_perturbation_quadratic_in_off_diag
    (u_gap y_II y_IU : R)
    (hyIU_pos : 0 < y_IU) (hyIU_lt : y_IU < 1)
    (hstab : y_IU ^ 2 < u_gap * (1 - y_II)) :
    0 < u_gap * (1 - y_II) - y_IU ^ 2 ∧ y_IU ^ 2 < y_IU := by
  have hquad : y_IU ^ 2 < y_IU := by
    have hdiff : y_IU - y_IU ^ 2 = y_IU * (1 - y_IU) := by ring
    have hpos : 0 < y_IU * (1 - y_IU) := mul_pos hyIU_pos (by linarith)
    linarith
  exact ⟨by linarith, hquad⟩

end DyadicShellsAndTrace

section NoncommutativeSchurBlockSpin

variable {A : Type*} [Ring A]

/-- **Exact Noncommutative `2 × 2` Block-Spin Schur-Complement Inverse (`[Ring A]`):**
For any block operator `D = [[D_II, D_IU], [D_UI, D_UU]]` over a noncommutative ring `[Ring A]`
with invertible UV block `D_UU * U_inv = 1 = U_inv * D_UU` and invertible effective IR Schur
complement `S_eff := D_II - D_IU * U_inv * D_UI` (`S_eff * S_inv = 1 = S_inv * S_eff`), the
explicit block-spin inverse
- `inv_II = S_inv`,
- `inv_IU = -(S_inv * D_IU * U_inv)`,
- `inv_UI = -(U_inv * D_UI * S_inv)`,
- `inv_UU = U_inv + U_inv * D_UI * S_inv * D_IU * U_inv`
satisfies all 8 exact block matrix equations `D * D^{-1} = I` and `D^{-1} * D = I`. -/
theorem cleared_schur_complement_block_spin_identity
    (D_II D_IU D_UI D_UU U_inv S_inv : A)
    (hU_r : D_UU * U_inv = 1) (hU_l : U_inv * D_UU = 1)
    (hS_r : (D_II - D_IU * U_inv * D_UI) * S_inv = 1)
    (hS_l : S_inv * (D_II - D_IU * U_inv * D_UI) = 1) :
    let inv_II : A := S_inv
    let inv_IU : A := -(S_inv * D_IU * U_inv)
    let inv_UI : A := -(U_inv * D_UI * S_inv)
    let inv_UU : A := U_inv + U_inv * D_UI * S_inv * D_IU * U_inv
    -- Right inverse D * D^{-1} = I
    (D_II * inv_II + D_IU * inv_UI = 1) ∧
    (D_II * inv_IU + D_IU * inv_UU = 0) ∧
    (D_UI * inv_II + D_UU * inv_UI = 0) ∧
    (D_UI * inv_IU + D_UU * inv_UU = 1) ∧
    -- Left inverse D^{-1} * D = I
    (inv_II * D_II + inv_IU * D_UI = 1) ∧
    (inv_II * D_IU + inv_IU * D_UU = 0) ∧
    (inv_UI * D_II + inv_UU * D_UI = 0) ∧
    (inv_UI * D_IU + inv_UU * D_UU = 1) := by
  dsimp only
  have h1 : D_II * S_inv + D_IU * -(U_inv * D_UI * S_inv) = 1 := by
    calc D_II * S_inv + D_IU * -(U_inv * D_UI * S_inv)
        = (D_II - D_IU * U_inv * D_UI) * S_inv := by noncomm_ring
      _ = 1 := hS_r
  have h2 : D_II * -(S_inv * D_IU * U_inv) + D_IU * (U_inv + U_inv * D_UI * S_inv * D_IU * U_inv) = 0 := by
    calc D_II * -(S_inv * D_IU * U_inv) + D_IU * (U_inv + U_inv * D_UI * S_inv * D_IU * U_inv)
        = D_IU * U_inv - ((D_II - D_IU * U_inv * D_UI) * S_inv) * D_IU * U_inv := by noncomm_ring
      _ = D_IU * U_inv - 1 * D_IU * U_inv := by rw [hS_r]
      _ = 0 := by noncomm_ring
  have h3 : D_UI * S_inv + D_UU * -(U_inv * D_UI * S_inv) = 0 := by
    calc D_UI * S_inv + D_UU * -(U_inv * D_UI * S_inv)
        = D_UI * S_inv - (D_UU * U_inv) * D_UI * S_inv := by noncomm_ring
      _ = D_UI * S_inv - 1 * D_UI * S_inv := by rw [hU_r]
      _ = 0 := by noncomm_ring
  have h4 : D_UI * -(S_inv * D_IU * U_inv) + D_UU * (U_inv + U_inv * D_UI * S_inv * D_IU * U_inv) = 1 := by
    calc D_UI * -(S_inv * D_IU * U_inv) + D_UU * (U_inv + U_inv * D_UI * S_inv * D_IU * U_inv)
        = (D_UU * U_inv) + ((D_UU * U_inv) * D_UI - D_UI) * S_inv * D_IU * U_inv := by noncomm_ring
      _ = 1 + (1 * D_UI - D_UI) * S_inv * D_IU * U_inv := by rw [hU_r]
      _ = 1 := by noncomm_ring
  have h5 : S_inv * D_II + -(S_inv * D_IU * U_inv) * D_UI = 1 := by
    calc S_inv * D_II + -(S_inv * D_IU * U_inv) * D_UI
        = S_inv * (D_II - D_IU * U_inv * D_UI) := by noncomm_ring
      _ = 1 := hS_l
  have h6 : S_inv * D_IU + -(S_inv * D_IU * U_inv) * D_UU = 0 := by
    calc S_inv * D_IU + -(S_inv * D_IU * U_inv) * D_UU
        = S_inv * D_IU - S_inv * D_IU * (U_inv * D_UU) := by noncomm_ring
      _ = S_inv * D_IU - S_inv * D_IU * 1 := by rw [hU_l]
      _ = 0 := by noncomm_ring
  have h7 : -(U_inv * D_UI * S_inv) * D_II + (U_inv + U_inv * D_UI * S_inv * D_IU * U_inv) * D_UI = 0 := by
    calc -(U_inv * D_UI * S_inv) * D_II + (U_inv + U_inv * D_UI * S_inv * D_IU * U_inv) * D_UI
        = U_inv * D_UI - U_inv * D_UI * (S_inv * (D_II - D_IU * U_inv * D_UI)) := by noncomm_ring
      _ = U_inv * D_UI - U_inv * D_UI * 1 := by rw [hS_l]
      _ = 0 := by noncomm_ring
  have h8 : -(U_inv * D_UI * S_inv) * D_IU + (U_inv + U_inv * D_UI * S_inv * D_IU * U_inv) * D_UU = 1 := by
    calc -(U_inv * D_UI * S_inv) * D_IU + (U_inv + U_inv * D_UI * S_inv * D_IU * U_inv) * D_UU
        = (U_inv * D_UU) + U_inv * D_UI * S_inv * D_IU * (U_inv * D_UU) - U_inv * D_UI * S_inv * D_IU := by
            noncomm_ring
      _ = 1 + U_inv * D_UI * S_inv * D_IU * 1 - U_inv * D_UI * S_inv * D_IU := by rw [hU_l]
      _ = 1 := by noncomm_ring
  exact ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩

end NoncommutativeSchurBlockSpin

/-! ## §3. Zero-Global-Instance Tier-2 Quarantine & Honest Infinite-Volume Gap Accounting -/

section HonestQuarantine

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Linear-Remainder Contraction and Ordered-Interval Inequalities:**
Under the explicit hypotheses `0 < α`, `0 < t_phys`, `0 ≤ V_var`,
`X_ν = X_0 - c_1 * t_phys + R_2`, `R_2 ≤ C_eff * t_phys^2`, `P = X_ν - V_var`,
`C_eff * t_phys < c_1`, and `0 < t_old < t_plat < t_phys`, proves
`X_ν < X_0`, `P < X_0`, `B + α * P < B + α * X_0`, `0 < t_plat`,
`0 < t_plat - t_old`, and `0 < t_phys - t_plat`. -/
theorem multiscale_unconditional_window_and_honest_gap_quarantine
    (X_0 X_ν P B α c_1 C_eff R_2 V_var t_phys t_old t_plat : R)
    (hα : 0 < α) (ht_phys : 0 < t_phys) (hV : 0 ≤ V_var)
    (hX_eq : X_ν = X_0 - c_1 * t_phys + R_2)
    (hR2 : R_2 ≤ C_eff * t_phys ^ 2)
    (hP_eq : P = X_ν - V_var)
    (hcross : C_eff * t_phys < c_1)
    (ht_old_pos : 0 < t_old) (h_beats_old : t_old < t_plat) (h_honest_gap : t_plat < t_phys) :
    X_ν < X_0 ∧ P < X_0 ∧ B + α * P < B + α * X_0 ∧
    0 < t_plat ∧ 0 < t_plat - t_old ∧ 0 < t_phys - t_plat := by
  have hmul : C_eff * t_phys ^ 2 < c_1 * t_phys := by
    have h1 : (C_eff * t_phys) * t_phys < c_1 * t_phys :=
      mul_lt_mul_of_pos_right hcross ht_phys
    have h2 : (C_eff * t_phys) * t_phys = C_eff * t_phys ^ 2 := by ring
    linarith
  have hX : X_ν < X_0 := by linarith
  have hP : P < X_0 := by linarith
  have hsel : B + α * P < B + α * X_0 := by
    have hmulP : α * P < α * X_0 := mul_lt_mul_of_pos_left hP hα
    linarith
  exact ⟨hX, hP, hsel, lt_trans ht_old_pos h_beats_old, by linarith, by linarith⟩

end HonestQuarantine

/-- **Bundled Ring-First Package Theorem:** Unites the elementary ordered-ring inequalities
over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` and the noncommutative `2 × 2`
Schur-complement block-inversion identities over `[Ring A]` (`0 sorry`, zero `[Field]` or
`Matrix` binders):
1. Quadratic square-difference identity (weak and strict), cubic AM–GM sum-of-squares identity,
   and monomial product bound `a * b * c ≤ a * M^2 < a^3`;
2. Strict power-product inequality `inv_d^4 * B_1^2 < inv_d^6 * G_link^2` and cleared reciprocal
   threshold lift `t_naive < t_sun`, `L * t_naive ≤ t_sun`;
3. Nonnegative recursive `listSum`, additive-split monotonicity and cross-multiplied strict
   inequality, and weighted-sum difference identity;
4. Exact 8-equation noncommutative `2 × 2` Schur-complement block inverse over `[Ring A]`,
   quadratic perturbation positivity (`y_IU^2 < y_IU`), and linear-remainder contraction /
   ordered-interval inequalities. -/
theorem multiscale_block_spin_and_ir_safe_sunset_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {A : Type*} [Ring A] :
    ((∀ w v_p v_r : R, 0 ≤ w →
        2 * v_p * v_r + (v_p - v_r) ^ 2 = v_p ^ 2 + v_r ^ 2 ∧
        2 * (w * (v_p * v_r)) ≤ w * (v_p ^ 2 + v_r ^ 2))
      ∧ (∀ w v_p v_r : R, 0 < w → v_p ≠ v_r →
        2 * (w * (v_p * v_r)) < w * (v_p ^ 2 + v_r ^ 2))
      ∧ (∀ a b c : R, 0 ≤ a → 0 ≤ b → 0 ≤ c →
        2 * (a ^ 3 + b ^ 3 + c ^ 3 - 3 * (a * b * c)) =
          (a + b + c) * ((a - b) ^ 2 + (b - c) ^ 2 + (c - a) ^ 2) ∧
        3 * (a * b * c) ≤ a ^ 3 + b ^ 3 + c ^ 3)
      ∧ (∀ a b c M : R, 0 < M → M < a → b ≤ M → 0 ≤ c → c ≤ M →
        a * b * c ≤ a * M ^ 2 ∧ a * M ^ 2 < a ^ 3 ∧ a * b * c < a ^ 3))
    ∧ ((∀ inv_d B_1 G_link : R, 0 < inv_d → 0 ≤ B_1 → B_1 < inv_d * G_link →
        inv_d ^ 4 * B_1 ^ 2 < inv_d ^ 6 * G_link ^ 2)
      ∧ (∀ c_1 C_naive C_sun t_naive t_sun L : R,
        0 < C_sun → 0 < t_naive → 1 < L →
        C_naive * t_naive = c_1 → C_sun * t_sun = c_1 → L * C_sun ≤ C_naive →
        t_naive < t_sun ∧ L * t_naive ≤ t_sun))
    ∧ ((∀ gs : List R, (∀ g ∈ gs, 0 ≤ g) → 0 ≤ listSum gs)
      ∧ (∀ t g_j G_rem G_tot σ_0 σ_j Δ_0 Δ_j : R,
        0 ≤ t → 0 ≤ G_rem → g_j + G_rem = G_tot →
        0 < σ_0 → σ_j ≤ σ_0 → 0 < Δ_0 → Δ_0 < Δ_j →
        5 * t * g_j ≤ 5 * t * G_tot ∧ σ_j * Δ_0 < σ_0 * Δ_j)
      ∧ (∀ N_IR N_UV V E_max E_UV : R,
        N_IR + N_UV = V → 0 < N_UV → E_UV < E_max →
        4 * N_IR * E_max + 4 * N_UV * E_UV < 4 * V * E_max ∧
        4 * V * E_max - (4 * N_IR * E_max + 4 * N_UV * E_UV) = 4 * N_UV * (E_max - E_UV)))
    ∧ ((∀ D_II D_IU D_UI D_UU U_inv S_inv : A,
        D_UU * U_inv = 1 → U_inv * D_UU = 1 →
        (D_II - D_IU * U_inv * D_UI) * S_inv = 1 →
        S_inv * (D_II - D_IU * U_inv * D_UI) = 1 →
        let inv_II : A := S_inv
        let inv_IU : A := -(S_inv * D_IU * U_inv)
        let inv_UI : A := -(U_inv * D_UI * S_inv)
        let inv_UU : A := U_inv + U_inv * D_UI * S_inv * D_IU * U_inv
        (D_II * inv_II + D_IU * inv_UI = 1) ∧
        (D_II * inv_IU + D_IU * inv_UU = 0) ∧
        (D_UI * inv_II + D_UU * inv_UI = 0) ∧
        (D_UI * inv_IU + D_UU * inv_UU = 1) ∧
        (inv_II * D_II + inv_IU * D_UI = 1) ∧
        (inv_II * D_IU + inv_IU * D_UU = 0) ∧
        (inv_UI * D_II + inv_UU * D_UI = 0) ∧
        (inv_UI * D_IU + inv_UU * D_UU = 1))
      ∧ (∀ u_gap y_II y_IU : R,
        0 < y_IU → y_IU < 1 → y_IU ^ 2 < u_gap * (1 - y_II) →
        0 < u_gap * (1 - y_II) - y_IU ^ 2 ∧ y_IU ^ 2 < y_IU)
      ∧ (∀ X_0 X_ν P B α c_1 C_eff R_2 V_var t_phys t_old t_plat : R,
        0 < α → 0 < t_phys → 0 ≤ V_var →
        X_ν = X_0 - c_1 * t_phys + R_2 →
        R_2 ≤ C_eff * t_phys ^ 2 →
        P = X_ν - V_var →
        C_eff * t_phys < c_1 →
        0 < t_old → t_old < t_plat → t_plat < t_phys →
        X_ν < X_0 ∧ P < X_0 ∧ B + α * P < B + α * X_0 ∧
        0 < t_plat ∧ 0 < t_plat - t_old ∧ 0 < t_phys - t_plat)) := by
  exact ⟨⟨plancherel_shift_defect_identity,
      plancherel_shift_strict_when_distinct,
      sunset_cubic_am_gm_identity,
      sunset_eliminates_simultaneous_zero_mode_pileup⟩,
    ⟨sunset_411_strictly_beats_naive_i6,
      sunset_headroom_lift_multiplicative⟩,
    ⟨listSum_nonneg,
      dyadic_shell_telescoping_and_uv_suppression,
      dyadic_trace_lieb_tropp_beats_uniform_max⟩,
    ⟨cleared_schur_complement_block_spin_identity,
      block_spin_schur_perturbation_quadratic_in_off_diag,
      multiscale_unconditional_window_and_honest_gap_quarantine⟩⟩

end QOU.StandardModel.MultiscaleBlockSpinAndIRSafeSunsetBridge
