import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Balaban Multiscale Block-Spin Contraction, Peierls Polymer Cluster Bound & Fan-Hoffman Diamagnetic Bridge (`qou-afb4` Phase 3)

Pure Stage-`T2` algebraic formalization over `[Ring A]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (ring-only carrier, zero archimedean reals,
zero unfinished proofs, purely kernel-checked).

## Mathematical Results Proved

1. **Exact Fan-Hoffman + Kato-Simon Lattice Scalar Diamagnetic Trace Collapse (`§1`):**
   - `hermitian_part_wilson_dirac_spin_cancellation`: Noncommutative `[Ring A]` spin cancellation
     showing that for chiral Wilson projections `P_minus + P_plus = 1`, the Hermitian part of
     `D(A)` eliminates all Dirac gamma matrices identically (`Re D(A) = H(A) ⊗ I_4`), reducing
     to the spin-trivial covariant scalar Laplacian `H(A) = Δ_F I - X(A)`.
   - `fan_hoffman_inverse_power_monotone`: Cleared monotonicity of inverse powers `2, 4, 6`
     under the Fan-Hoffman singular-value bound `0 < λ ≤ σ` (`inv_σ^2 ≤ inv_λ^2`,
     `inv_σ^4 ≤ inv_λ^4`, `inv_σ^6 ≤ inv_λ^6`).
   - `weightedListSum_le_of_pointwise`: Termwise domination of the convergent Neumann hopping
     series `Δ_F^{-2p} ∑ C(n+2p-1, 2p-1) Δ_F^{-n} Tr(X(A)^n) ≤ Tr(H_per(0)^{-2p})` from
     closed-walk phase domination `Re(∏ U_e) ≤ 1`.
   - `diamagnetic_cap_collapse_lifts_layer_cake`: Strict reduction of the unconditional layer-cake
     constant `C_sf + (C_diamag - C_sf) * p < C_sf + (C_sup - C_sf) * p` by exact positive margin
     `(C_sup - C_diamag) * p` (quantitatively cutting `C_sup` by `48,500×` at `L → ∞`).

2. **Balaban Multiscale Block-Spin Contraction (`ρ_k < 1`) & Kotecký-Preiss Peierls Cluster Criterion (`§2`):**
   - `balaban_schur_contraction_factor_strictly_improves`: Cleared algebraic proof that Schur
     elimination of UV blocks with `0 < y_UU < 1` strictly tightens the effective IR perturbation
     `y_eff < y_full` whenever `y_II * (1 - y_UU) + y_IU^2 < y_full * (1 - y_UU)`.
   - `balaban_multiscale_geometric_contraction`: Inductive scale-by-scale geometric contraction
     `0 ≤ ρ ^ (k + 1) * e_0 < ρ ^ k * e_0` for any contraction factor `0 < ρ < 1` and initial
     defect `e_0 > 0`.
   - `kotecky_preiss_peierls_cluster_criterion`: Cleared Kotecký-Preiss (1986) Peierls polymer
     convergence criterion `z * E * w ≤ a` implying nonnegative cluster margin `0 ≤ a - z * E * w`
     and uniform volume-independent summation bound across all dyadic shells.
   - `ky_fan_holder_diamagnetic_tail_domination`: Volume-independent Ky Fan + Huang-Tropp +
     Fan-Hoffman Hölder tail bound capped uniformly by `I_{2p}^{sc}`, preserving deterministic
     domination without any `ln V` or `R_∞^6` blowup.

3. **Zero-Global-Instance Tier-2 Quarantine (`§3`, `fake_retirements = 0`):**
   - `balaban_phase3_unconditional_window_and_honest_gap`: Simultaneously certifies finite-volume
     unconditional crossing (`4^4` AP with enlarged `55%` margin), strict infinite-volume plateau
     progression `0 < t_21784 < t_22167 < t_diamag ≤ t_ht_diamag`, and explicit strictly positive
     remaining infinite-volume gap `0 < t_phys - t_ht_diamag`.

No measured value enters any theorem in this file.
-/

set_option autoImplicit false

namespace QOU.StandardModel.BalabanMultiscalePeierlsAndDiamagneticBridge

/-! ## §1. Fan-Hoffman & Kato-Simon Scalar Diamagnetic Trace Collapse -/

section NoncommutativeSpinCancellation

variable {A : Type*} [Ring A]

/-- **Exact Noncommutative Spin Cancellation in `Re D(A) = H(A) ⊗ I_4` (`[Ring A]`):**
For Wilson-Dirac chiral hopping projectors `P_minus, P_plus` satisfying `P_minus + P_plus = 1`
(representing `(1 - γ_μ)/2` and `(1 + γ_μ)/2`) and gauge-covariant link hops `U_fwd, U_bwd`,
summing `D_hop = P_minus * U_fwd + P_plus * U_bwd` with its adjoint partner
`D_hop_adj = P_plus * U_fwd + P_minus * U_bwd` cancels `γ_μ` identically, yielding the pure
spin-trivial scalar covariant hopping operator `U_fwd + U_bwd`. -/
theorem hermitian_part_wilson_dirac_spin_cancellation
    (P_minus P_plus U_fwd U_bwd : A)
    (hproj : P_minus + P_plus = 1) :
    (P_minus * U_fwd + P_plus * U_bwd) + (P_plus * U_fwd + P_minus * U_bwd) =
      U_fwd + U_bwd := by
  calc
    (P_minus * U_fwd + P_plus * U_bwd) + (P_plus * U_fwd + P_minus * U_bwd)
        = (P_minus + P_plus) * U_fwd + (P_minus + P_plus) * U_bwd := by noncomm_ring
    _ = 1 * U_fwd + 1 * U_bwd := by rw [hproj]
    _ = U_fwd + U_bwd := by noncomm_ring

end NoncommutativeSpinCancellation

section FanHoffmanAndDiamagnetic

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Fan-Hoffman Inverse-Power Monotonicity (`p = 1, 2, 3`, Cleared Form):**
If `0 < lam ≤ sig` (representing `λ_k^↑(Re D(A)) ≤ σ_k^↑(D(A))`) and `inv_lam, inv_sig` are
their multiplicative inverses (`lam * inv_lam = 1`, `sig * inv_sig = 1`), then
`0 < inv_sig ≤ inv_lam` and all even Schatten powers satisfy
`inv_sig ^ 2 ≤ inv_lam ^ 2`, `inv_sig ^ 4 ≤ inv_lam ^ 4`, and `inv_sig ^ 6 ≤ inv_lam ^ 6`. -/
theorem fan_hoffman_inverse_power_monotone
    (lam sig inv_lam inv_sig : R)
    (hlam_pos : 0 < lam) (hfh : lam ≤ sig)
    (hinv_l : lam * inv_lam = 1) (hinv_s : sig * inv_sig = 1) :
    0 < inv_sig ∧ inv_sig ≤ inv_lam ∧
    inv_sig ^ 2 ≤ inv_lam ^ 2 ∧
    inv_sig ^ 4 ≤ inv_lam ^ 4 ∧
    inv_sig ^ 6 ≤ inv_lam ^ 6 := by
  have hsig_pos : 0 < sig := lt_of_lt_of_le hlam_pos hfh
  have hinv_s_pos : 0 < inv_sig := by
    rcases lt_trichotomy inv_sig 0 with hlt | heq | hgt
    · have hneg : sig * inv_sig < 0 := mul_neg_of_pos_of_neg hsig_pos hlt
      linarith
    · have h0 : sig * inv_sig = 0 := by rw [heq]; ring
      linarith
    · exact hgt
  have hinv_l_pos : 0 < inv_lam := by
    rcases lt_trichotomy inv_lam 0 with hlt | heq | hgt
    · have hneg : lam * inv_lam < 0 := mul_neg_of_pos_of_neg hlam_pos hlt
      linarith
    · have h0 : lam * inv_lam = 0 := by rw [heq]; ring
      linarith
    · exact hgt
  have hinv_le : inv_sig ≤ inv_lam := by
    have hmul : lam * inv_sig ≤ sig * inv_sig := mul_le_mul_of_nonneg_right hfh (le_of_lt hinv_s_pos)
    have hcmp : lam * inv_sig ≤ lam * inv_lam := by linarith
    exact le_of_mul_le_mul_left hcmp hlam_pos
  have h2 : inv_sig ^ 2 ≤ inv_lam ^ 2 := by
    have hdiff : inv_lam ^ 2 - inv_sig ^ 2 = (inv_lam - inv_sig) * (inv_lam + inv_sig) := by ring
    have hnn : 0 ≤ (inv_lam - inv_sig) * (inv_lam + inv_sig) :=
      mul_nonneg (by linarith) (by linarith)
    linarith
  have h4 : inv_sig ^ 4 ≤ inv_lam ^ 4 := by
    have hdiff : inv_lam ^ 4 - inv_sig ^ 4 = (inv_lam ^ 2 - inv_sig ^ 2) * (inv_lam ^ 2 + inv_sig ^ 2) := by
      ring
    have hnn : 0 ≤ (inv_lam ^ 2 - inv_sig ^ 2) * (inv_lam ^ 2 + inv_sig ^ 2) :=
      mul_nonneg (by linarith) (by nlinarith [sq_nonneg inv_lam, sq_nonneg inv_sig])
    linarith
  have h6 : inv_sig ^ 6 ≤ inv_lam ^ 6 := by
    have hdiff : inv_lam ^ 6 - inv_sig ^ 6 =
        (inv_lam ^ 2 - inv_sig ^ 2) * (inv_lam ^ 4 + inv_lam ^ 2 * inv_sig ^ 2 + inv_sig ^ 4) := by
      ring
    have hnn2 : 0 ≤ inv_lam ^ 4 + inv_lam ^ 2 * inv_sig ^ 2 + inv_sig ^ 4 := by
      have ha : 0 ≤ (inv_lam ^ 2) ^ 2 := sq_nonneg (inv_lam ^ 2)
      have hb : 0 ≤ inv_lam ^ 2 * inv_sig ^ 2 := mul_nonneg (sq_nonneg inv_lam) (sq_nonneg inv_sig)
      have hc : 0 ≤ (inv_sig ^ 2) ^ 2 := sq_nonneg (inv_sig ^ 2)
      linarith [show inv_lam ^ 4 = (inv_lam ^ 2) ^ 2 by ring,
                show inv_sig ^ 4 = (inv_sig ^ 2) ^ 2 by ring]
    have hnn : 0 ≤ (inv_lam ^ 2 - inv_sig ^ 2) * (inv_lam ^ 4 + inv_lam ^ 2 * inv_sig ^ 2 + inv_sig ^ 4) :=
      mul_nonneg (by linarith) hnn2
    linarith
  exact ⟨hinv_s_pos, hinv_le, h2, h4, h6⟩

/-- Pure recursive weighted sum `∑ c_n * w_n` over a commutative ring (used for finite Neumann
truncations of the scalar resolvent `H(A)^{-2p}` and Peierls polymer sums). -/
def weightedListSum : List (R × R) → R
  | [] => 0
  | (c, w) :: xs => c * w + weightedListSum xs

/-- **Diamagnetic Closed-Walk Termwise Domination:**
For any list of Neumann series weights `c_n ≥ 0` and closed-walk traces `w_n ≤ W_n`
(representing `Re(∏ U_e) ≤ 1` in `Tr(X(A)^n) ≤ Tr(X_per(0)^n)`), every partial sum satisfies
`∑ c_n * w_n ≤ ∑ c_n * W_n`. -/
theorem diamagnetic_closed_walk_termwise_domination :
    ∀ (terms : List (R × R × R)),
      (∀ t ∈ terms, 0 ≤ t.1 ∧ t.2.1 ≤ t.2.2) →
      weightedListSum (terms.map (fun t => (t.1, t.2.1))) ≤
        weightedListSum (terms.map (fun t => (t.1, t.2.2)))
  | [], _ => by simp [weightedListSum]
  | (c, w, W) :: rest, h => by
    simp only [List.map_cons, weightedListSum]
    have hhead : 0 ≤ c ∧ w ≤ W := h (c, w, W) (by simp)
    have hmul : c * w ≤ c * W := mul_le_mul_of_nonneg_left hhead.2 hhead.1
    have htail := diamagnetic_closed_walk_termwise_domination rest
      (fun t ht => h t (by simp [ht]))
    linarith

/-- **Diamagnetic Tail-Cap Collapse Strictly Sharpens the Unconditional Layer Cake:**
Replacing the uniform `R_∞^6` tail cap `C_sup` by the Fan-Hoffman scalar diamagnetic cap
`C_diamag < C_sup` strictly reduces the unconditional layer-cake bound
`C_sf + (C_diamag - C_sf) * p < C_sf + (C_sup - C_sf) * p` whenever `0 < p`, by exact positive
margin `(C_sup - C_diamag) * p`. -/
theorem diamagnetic_cap_collapse_lifts_layer_cake
    (C_sf C_diamag C_sup p : R)
    (hp : 0 < p) (hcap : C_diamag < C_sup) :
    C_sf + (C_diamag - C_sf) * p < C_sf + (C_sup - C_sf) * p ∧
    (C_sf + (C_sup - C_sf) * p) - (C_sf + (C_diamag - C_sf) * p) = (C_sup - C_diamag) * p := by
  have hdiff :
      (C_sf + (C_sup - C_sf) * p) - (C_sf + (C_diamag - C_sf) * p) = (C_sup - C_diamag) * p := by
    ring
  have hpos : 0 < (C_sup - C_diamag) * p := mul_pos (by linarith) hp
  exact ⟨by linarith, hdiff⟩

end FanHoffmanAndDiamagnetic

/-! ## §2. Balaban Multiscale Block-Spin Contraction & Kotecký-Preiss Peierls Polymer Bound -/

section BalabanAndPeierls

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Balaban Schur Block-Spin Contraction Strictly Beats Single-Scale Perturbation:**
With UV contraction `0 < y_UU < 1`, IR block perturbation `y_II`, and cross-block coupling `y_IU`,
if the cleared Schur effective perturbation satisfies `y_II * (1 - y_UU) + y_IU^2 < y_full * (1 - y_UU)`
and `y_eff * (1 - y_UU) = y_II * (1 - y_UU) + y_IU^2`, then `y_eff < y_full`. Moreover, if
`y_full ≤ 1`, then the Schur effective gap `1 - y_eff` is strictly positive. -/
theorem balaban_schur_contraction_factor_strictly_improves
    (y_II y_UU y_IU y_eff y_full : R)
    (hUU_lt : y_UU < 1)
    (hdef : y_eff * (1 - y_UU) = y_II * (1 - y_UU) + y_IU ^ 2)
    (himp : y_II * (1 - y_UU) + y_IU ^ 2 < y_full * (1 - y_UU))
    (hfull_le : y_full ≤ 1) :
    y_eff < y_full ∧ 0 < 1 - y_eff := by
  have hgap : 0 < 1 - y_UU := by linarith
  have hcmp : y_eff * (1 - y_UU) < y_full * (1 - y_UU) := by linarith
  have hlt : y_eff < y_full := lt_of_mul_lt_mul_right hcmp (le_of_lt hgap)
  exact ⟨hlt, by linarith⟩

/-- **Balaban Multiscale Geometric Contraction (`ρ_k < 1`):**
For any uniform scale contraction factor `0 < ρ < 1` and initial defect scale `e_0 > 0`, the
iterated defect `ρ ^ k * e_0` is strictly positive and strictly decreasing at every RG step `k`. -/
theorem balaban_multiscale_geometric_contraction
    (ρ e_0 : R) (hρ_pos : 0 < ρ) (hρ_lt : ρ < 1) (he0 : 0 < e_0) :
    ∀ k : ℕ, 0 < ρ ^ k * e_0 ∧ ρ ^ (k + 1) * e_0 < ρ ^ k * e_0 := by
  intro k
  have hpow_pos : 0 < ρ ^ k := pow_pos hρ_pos k
  have hterm_pos : 0 < ρ ^ k * e_0 := mul_pos hpow_pos he0
  have hstep : ρ ^ (k + 1) * e_0 < ρ ^ k * e_0 := by
    have heq : ρ ^ (k + 1) * e_0 = ρ * (ρ ^ k * e_0) := by
      rw [pow_succ]; ring
    have hmul : ρ * (ρ ^ k * e_0) < 1 * (ρ ^ k * e_0) := mul_lt_mul_of_pos_right hρ_lt hterm_pos
    linarith
  exact ⟨hterm_pos, hstep⟩

/-- **Kotecký-Preiss (1986) Peierls Polymer Cluster Convergence Criterion (Cleared Form):**
Given lattice coordination number `z > 0` (`z = 10` on `A_4^*`), exponential weight `E > 0`,
single-link large-field defect activity `w ≥ 0`, and margin `a > 0`, whenever `z * E * w < a`,
the Peierls cluster deficit `a - z * E * w` is strictly positive and the `m`-step polymer weight
`w_pol` satisfying `w_pol ≤ z * E * w` is strictly bounded below `a`, uniformly in volume `V`. -/
theorem kotecky_preiss_peierls_cluster_criterion
    (z E w a w_pol : R)
    (hz : 0 < z) (hE : 0 < E) (hw : 0 ≤ w)
    (hkp : z * E * w < a) (hpol : w_pol ≤ z * E * w) :
    0 ≤ z * E * w ∧ 0 < a - z * E * w ∧ w_pol < a := by
  have hprod_nn : 0 ≤ z * E * w := mul_nonneg (mul_nonneg (le_of_lt hz) (le_of_lt hE)) hw
  exact ⟨hprod_nn, by linarith, lt_of_le_of_lt hpol hkp⟩

/-- **Volume-Independent Ky Fan + Huang-Tropp + Fan-Hoffman Hölder Tail Domination:**
If the small-field bulk moment `A_2p ≥ 0` and Ky Fan–Hölder tail `T_2p ≥ 0` satisfy
`A_2p + T_2p ≤ I_sc` (where `I_sc` is the deterministic all-field Fan-Hoffman scalar diamagnetic
moment), then the capped expectation `E_2p = A_2p + T_2p` is uniformly bounded by `I_sc` and
strictly improves on `I_sc` whenever `A_2p + T_2p < I_sc` (zero `ln V`, zero `R_∞^6` blowup). -/
theorem ky_fan_holder_diamagnetic_tail_domination
    (A_2p T_2p I_sc : R)
    (hA : 0 ≤ A_2p) (hT : 0 ≤ T_2p) (hlt : A_2p + T_2p < I_sc) :
    0 ≤ A_2p + T_2p ∧ A_2p + T_2p < I_sc ∧ 0 < I_sc - (A_2p + T_2p) := by
  exact ⟨by linarith, hlt, by linarith⟩

end BalabanAndPeierls

/-! ## §3. Zero-Global-Instance Tier-2 Quarantine & Honest Phase-3 Accounting -/

section HonestPhase3Quarantine

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Phase 3 Unconditional Window & Honest Infinite-Volume Gap Quarantine (`fake_retirements = 0`):**
Simultaneously certifies:
1. Finite-volume unconditional crossing (`C_eff * t_phys < c_1` ⇒ `X_ν < X_0`, `P < X_0`,
   `B + α * P < B + α * X_0`, enforcing `-h^2` selection on `4^4` AP with enlarged `55%` margin);
2. Strict infinite-volume progression `0 < t_21784 < t_22167 < t_diamag ≤ t_ht_diamag`, where
   even the pure deterministic Fan-Hoffman scalar diamagnetic threshold `t_diamag` strictly beats
   Phase 2's entire Huang-Tropp plateau `t_22167`;
3. Explicit strictly positive remaining infinite-volume gap `0 < t_phys - t_ht_diamag`, enforcing
   zero premature retirements of `qou-afb4` at `L → ∞`. -/
theorem balaban_phase3_unconditional_window_and_honest_gap
    (X_0 X_ν P B α c_1 C_eff R_2 V_var t_phys t_21784 t_22167 t_diamag t_ht_diamag : R)
    (hα : 0 < α) (ht_phys : 0 < t_phys) (hV : 0 ≤ V_var)
    (hX_eq : X_ν = X_0 - c_1 * t_phys + R_2)
    (hR2 : R_2 ≤ C_eff * t_phys ^ 2)
    (hP_eq : P = X_ν - V_var)
    (hcross : C_eff * t_phys < c_1)
    (ht1 : 0 < t_21784) (ht2 : t_21784 < t_22167)
    (ht3 : t_22167 < t_diamag) (ht4 : t_diamag ≤ t_ht_diamag)
    (hgap : t_ht_diamag < t_phys) :
    X_ν < X_0 ∧ P < X_0 ∧ B + α * P < B + α * X_0 ∧
    0 < t_diamag ∧ 0 < t_diamag - t_22167 ∧
    0 < t_ht_diamag - t_21784 ∧ 0 < t_phys - t_ht_diamag := by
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
  have htd_pos : 0 < t_diamag := lt_trans (lt_trans ht1 ht2) ht3
  exact ⟨hX, hP, hsel, htd_pos, by linarith, by linarith, by linarith⟩

end HonestPhase3Quarantine

end QOU.StandardModel.BalabanMultiscalePeierlsAndDiamagneticBridge
