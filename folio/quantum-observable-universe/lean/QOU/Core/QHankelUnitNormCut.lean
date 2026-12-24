/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelNormCut

/-!
# Unit normalisation of the q-Hankel lattice state on cuts (QHankel cut chain, stage 4c-ii)

Stage 4c-ii of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"). Over an ordered commutative ring `K` with
`[Archimedean K]`, positive elements units (`hU`). No `tsum`, no real number.

The real file proves `Σ_k Q^k J(k)² = 1` (`qhankel_unit_normalization`), where `J = G/E(Q)`, by
moving `t` to `p^m t` with the Darboux step and letting `m → ∞` (Tannery). On cuts the target
reads `Σ_{k ∈ [−M, M)} Q^k G_t(k)² ≈ E_n(Q)²`:

* `WinSmall`: a double sequence `f M n` is *window-small* when for every `η > 0`, past some
  window width `M`, eventually in the stage `n`, `|f M n| ≤ η`. It is closed under sums.
* `window_split`: the window `[−M, M)` splits into its negative half and `[0, M)`.
* `bottom_state_bound_tau`: stage 3e's bottom bound keeping the factor `τ^{r+1}`.
* `abs_latticeBox_zero_sq_sub_le`: `(1 − Q) |G_τ(0)² − E_n(Q)²| ≤ 4 A³ τ`.
* `neg_terms_le`, `pos_term_le`, `winNorm_tail`: off `0` the window norm `N_τ(M)` is of order
  `τ` plus any tolerance, so `N_τ(M) ≈ G_τ(0)²` for small `τ` (the Tannery step of the real
  proof, with explicit rates).
* `winSmall_darboux_step`, `winSmall_darboux_iter`: `N_t(M) − N_{p^m t}(M)` is window-small
  (stage 4c-i's Darboux step and its two boundary terms).
* `latticeBox_unit_normalization_cut`: past some window width, eventually in the stage,
  `|N_t(M) − E_n(Q)²| ≤ ε`, the cut form of `qhankel_unit_normalization`.

No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelUnitNormCut

open Finset QOU.Transcendental.Nuclear.QHankelReal QOU.Core.QHankelEulerCut
  QOU.Core.QHankelPhiCut QOU.Core.QHankelLatticeCut QOU.Core.QHankelLatticeBoundsCut
  QOU.Core.QHankelLatticeNegCut QOU.Core.QHankelLatticeDarbouxCut QOU.Core.QHankelCasoratianCut
  QOU.Core.QHankelLatticeBottomCut QOU.Core.QHankelWindowCut QOU.Core.QHankelOrthogonalityCut
  QOU.Core.QHankelNormCut

/-! ## Splitting the symmetric window -/

section Algebra

variable {K : Type*} [AddCommMonoid K]

/-- The window `[−M, M)` is its negative half `{−(j+1) : j < M}` and `[0, M)`. -/
theorem window_split (f : ℤ → K) (M : ℕ) :
    ∑ i ∈ range (2 * M), f (-(M : ℤ) + i) =
      ∑ j ∈ range M, f (-((j : ℤ) + 1)) + ∑ j ∈ range M, f (j : ℤ) := by
  induction M with
  | zero => simp
  | succ M ih =>
    rw [show 2 * (M + 1) = 2 * M + 1 + 1 by ring, sum_range_succ, sum_range_succ',
      sum_range_succ (fun j => f (-((j : ℤ) + 1))), sum_range_succ (fun j => f (j : ℤ))]
    have e : ∀ i : ℕ, f (-((M + 1 : ℕ) : ℤ) + ((i + 1 : ℕ) : ℤ)) = f (-(M : ℤ) + i) := by
      intro i; congr 1; push_cast; ring
    have h0 : f (-((M + 1 : ℕ) : ℤ) + ((0 : ℕ) : ℤ)) = f (-((M : ℤ) + 1)) := by
      congr 1
    have h1 : f (-((M + 1 : ℕ) : ℤ) + ((2 * M + 1 : ℕ) : ℤ)) = f (M : ℤ) := by
      congr 1; push_cast; ring
    rw [Finset.sum_congr rfl (fun i _ => e i), ih, h0, h1]
    abel

end Algebra

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-! ## Window-small double sequences -/

/-- `f M n` is window-small: for every `η > 0`, past some window width, eventually in the
stage, `|f M n| ≤ η`. -/
def WinSmall (f : ℕ → ℕ → K) : Prop :=
  ∀ η : K, 0 < η → ∃ M₀, ∀ M, M₀ ≤ M → ∃ n₀, ∀ n, n₀ ≤ n → |f M n| ≤ η

theorem WinSmall.add (hU : ∀ x : K, 0 < x → IsUnit x) {f g : ℕ → ℕ → K} (hf : WinSmall f)
    (hg : WinSmall g) : WinSmall (fun M n => f M n + g M n) := by
  intro η hη
  have h2 := hU 2 two_pos
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  have hδ := mul_pos hη (QOU.Core.RingInverse.inverse_pos_of_pos two_pos h2)
  obtain ⟨M₁, hM₁⟩ := hf _ hδ
  obtain ⟨M₂, hM₂⟩ := hg _ hδ
  refine ⟨max M₁ M₂, fun M hM => ?_⟩
  obtain ⟨n₁, hn₁⟩ := hM₁ M (le_of_max_le_left hM)
  obtain ⟨n₂, hn₂⟩ := hM₂ M (le_of_max_le_right hM)
  refine ⟨max n₁ n₂, fun n hn => ?_⟩
  have a := hn₁ n (le_of_max_le_left hn)
  have b := hn₂ n (le_of_max_le_right hn)
  calc |f M n + g M n| ≤ |f M n| + |g M n| := abs_add_le _ _
    _ ≤ 2 * (η * Ring.inverse 2) := by linarith
    _ = η := by linear_combination η * e2

omit [IsStrictOrderedRing K] in
theorem WinSmall.congr {f g : ℕ → ℕ → K} (hf : WinSmall f) (h : ∀ M n, f M n = g M n) :
    WinSmall g := by
  intro η hη
  obtain ⟨M₀, hM₀⟩ := hf η hη
  exact ⟨M₀, fun M hM => by
    obtain ⟨n₀, hn₀⟩ := hM₀ M hM
    exact ⟨n₀, fun n hn => by rw [← h]; exact hn₀ n hn⟩⟩

theorem winSmall_zero : WinSmall (fun _ _ : ℕ => (0 : K)) :=
  fun _ hη => ⟨0, fun _ _ => ⟨0, fun _ _ => by simpa using hη.le⟩⟩

theorem winSmall_sum (hU : ∀ x : K, 0 < x → IsUnit x) {f : ℕ → ℕ → ℕ → K} (m : ℕ)
    (hf : ∀ l, l < m → WinSmall (f l)) : WinSmall (fun M n => ∑ l ∈ range m, f l M n) := by
  induction m with
  | zero => simpa using (winSmall_zero (K := K))
  | succ m ih =>
    simp only [sum_range_succ]
    exact (ih (fun l hl => hf l (by omega))).add hU (hf m (by omega))

omit [IsStrictOrderedRing K] in
theorem WinSmall.neg {f : ℕ → ℕ → K} (hf : WinSmall f) : WinSmall (fun M n => -f M n) := by
  intro η hη
  obtain ⟨M₀, hM₀⟩ := hf η hη
  exact ⟨M₀, fun M hM => by
    obtain ⟨n₀, hn₀⟩ := hM₀ M hM
    exact ⟨n₀, fun n hn => by rw [abs_neg]; exact hn₀ n hn⟩⟩

theorem WinSmall.const_mul_le {f : ℕ → ℕ → K} {c : K} (hc : |c| ≤ 1) (hf : WinSmall f) :
    WinSmall (fun M n => c * f M n) := by
  intro η hη
  obtain ⟨M₀, hM₀⟩ := hf η hη
  exact ⟨M₀, fun M hM => by
    obtain ⟨n₀, hn₀⟩ := hM₀ M hM
    exact ⟨n₀, fun n hn => by
      rw [abs_mul]
      calc |c| * |f M n| ≤ 1 * η := mul_le_mul hc (hn₀ n hn) (abs_nonneg _) zero_le_one
        _ = η := one_mul η⟩⟩

omit [IsStrictOrderedRing K] in
/-- A family that is null in the stage for each fixed window is window-small. -/
theorem winSmall_of_null {f : ℕ → ℕ → K} (hf : ∀ M, Null (f M)) : WinSmall f :=
  fun η hη => ⟨0, fun M _ => hf M η hη⟩

/-! ## The bottom state keeping its `τ` factor -/

/-- **Stage 3e's bottom bound with the factor `τ^{r+1}` kept:** eventually
`c (1 − Q) |σ^{r+1} Φ_n(Q τ², Q^{−r})| ≤ 2 A Q^{r(r+1)/2} Q^{r+1} τ^{r+1} + ε`. -/
theorem bottom_state_bound_tau [Archimedean K] {Q c A τ σ : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (hc0 : 0 ≤ c) (hc : ∀ n, c ≤ 2 * qPoch Q Q n)
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs Q w k ≤ A)
    (hτ0 : 0 < τ) (hτ1 : τ ≤ 1) (hστ : σ * τ = 1) (r : ℕ) {ε : K} (hε : 0 < ε) :
    ∃ M, ∀ n, M ≤ n →
      c * (1 - Q) * |σ ^ (r + 1) * phiBox Q (Q * τ ^ 2) (Ring.inverse Q ^ r) n| ≤
        2 * A * (Q ^ ((r + 1) * r / 2) * Q ^ (r + 1)) * τ ^ (r + 1) + ε := by
  have hσ0 : 0 < σ := by
    by_contra h; push_neg at h; nlinarith
  have hτr : 0 < τ ^ (r + 1) := pow_pos hτ0 _
  have hστr : σ ^ (r + 1) * τ ^ (r + 1) = 1 := by rw [← mul_pow, hστ, one_pow]
  have ha : |Q * τ ^ 2| ≤ Q := by
    rw [abs_of_pos (by positivity)]
    exact mul_le_of_le_one_right hQ0.le (pow_le_one₀ hτ0.le hτ1)
  obtain ⟨M, hM⟩ := phiBox_neg_side_bound hU hQ0 hQ1 ha hc0 hc hA r (mul_pos hε hτr)
  refine ⟨M, fun n hn => ?_⟩
  have h := hM n hn
  set Φ := phiBox Q (Q * τ ^ 2) (Ring.inverse Q ^ r) n
  set T := Q ^ ((r + 1) * r / 2)
  have hpow : |Q * τ ^ 2| ^ (r + 1) = Q ^ (r + 1) * (τ ^ (r + 1) * τ ^ (r + 1)) := by
    rw [abs_of_pos (by positivity), mul_pow, ← pow_mul, ← mul_pow, ← sq, ← pow_mul]
  rw [hpow] at h
  have hσr0 : 0 ≤ σ ^ (r + 1) := pow_nonneg hσ0.le _
  rw [abs_mul, abs_of_nonneg hσr0]
  calc c * (1 - Q) * (σ ^ (r + 1) * |Φ|) = σ ^ (r + 1) * (c * (1 - Q) * |Φ|) := by ring
    _ ≤ σ ^ (r + 1) * (2 * A * (T * (Q ^ (r + 1) * (τ ^ (r + 1) * τ ^ (r + 1)))) +
          ε * τ ^ (r + 1)) := mul_le_mul_of_nonneg_left h hσr0
    _ = 2 * A * (T * Q ^ (r + 1)) * τ ^ (r + 1) * (σ ^ (r + 1) * τ ^ (r + 1)) +
          ε * (σ ^ (r + 1) * τ ^ (r + 1)) := by ring
    _ = 2 * A * (T * Q ^ (r + 1)) * τ ^ (r + 1) + ε := by rw [hστr]; ring

/-! ## The state at `0` against `E(Q)` -/

/-- **`G_τ(0)² ≈ E_n(Q)²`:** `(1 − Q) |G_τ(0)² − E_n(Q)²| ≤ 4 A³ τ` for `0 < τ ≤ 1` with
`2 Q τ² ≤ 1 − Q`, at every stage `n ≥ 1`. -/
theorem abs_latticeBox_zero_sq_sub_le (hU : ∀ x : K, 0 < x → IsUnit x) {A : K} {p : Kˣ}
    (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1)
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs ((p : K) ^ 2) w k ≤ A)
    {τ : Kˣ} (hτ0 : 0 < (τ : K)) (hτ1 : (τ : K) ≤ 1)
    (hsmall : 2 * ((p : K) ^ 2 * (τ : K) ^ 2) ≤ 1 - (p : K) ^ 2) {n : ℕ} (hn : 1 ≤ n) :
    (1 - (p : K) ^ 2) *
        |latticeBox p τ 0 n * latticeBox p τ 0 n -
          qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n * qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n| ≤
      4 * A ^ 3 * (τ : K) := by
  set Q := (p : K) ^ 2 with hQ
  have hQ0 : 0 < Q := by positivity
  have hQ1 : Q < 1 := by nlinarith
  have hA0 : 0 ≤ A := by
    have := hA 0 (by simp) 1
    rw [Finset.sum_range_one] at this
    exact (eAbs_nonneg Q 0 0).trans this
  have hG : latticeBox p τ 0 n = phiBox Q Q (Q * (τ : K) ^ 2) n := by
    have := latticeBox_natCast p τ 0 n
    rw [Nat.cast_zero, pow_zero, one_mul, zero_add, pow_one] at this
    rw [this, phiBox_symm]
  have hQ1' : |Q| ≤ 1 := by rw [abs_of_pos hQ0]; exact hQ1.le
  have hz : 2 * |Q * (τ : K) ^ 2| ≤ 1 - Q := by rw [abs_of_pos (by positivity)]; exact hsmall
  have hdiff := abs_phiBox_sub_qExpEulerSum_le hU hQ0 hQ1 hA hQ1' hz hn
  have hτ2 : |Q * (τ : K) ^ 2| ≤ A ^ 0 * (τ : K) := by
    rw [abs_of_pos (by positivity), pow_zero, one_mul]
    have : (τ : K) ^ 2 ≤ τ := by nlinarith
    nlinarith
  rw [hG]
  set G0 := phiBox Q Q (Q * (τ : K) ^ 2) n
  set E := qExpEulerSum Q Q n
  have hτ2' : (τ : K) ^ 2 ≤ 1 := pow_le_one₀ hτ0.le hτ1
  have hb' : |Q * (τ : K) ^ 2| ≤ 1 := by rw [abs_of_pos (by positivity)]; nlinarith
  have hGb : |G0| ≤ A * A := abs_phiBox_le hQ0 hQ1 hA hQ1' hb' n
  have hEb : |E| ≤ A := abs_qExpEulerSum_le hA hQ1' n
  have hA1 : 1 ≤ A := by
    have := hA 0 (by simp) 1
    rw [Finset.sum_range_one] at this
    have h0 : eAbs Q 0 0 = 1 := by simp [eAbs, qExpEulerTerm]
    linarith
  have hsum : |G0 + E| ≤ 2 * (A * A) := by
    have : |E| ≤ A * A := hEb.trans (le_mul_of_one_le_left hA0 hA1)
    calc |G0 + E| ≤ |G0| + |E| := abs_add_le _ _
      _ ≤ 2 * (A * A) := by linarith
  have hfac : G0 * G0 - E * E = (G0 - E) * (G0 + E) := by ring
  rw [hfac, abs_mul]
  calc (1 - Q) * (|G0 - E| * |G0 + E|) = ((1 - Q) * |G0 - E|) * |G0 + E| := by ring
    _ ≤ (2 * A * |Q * (τ : K) ^ 2|) * (2 * (A * A)) :=
        mul_le_mul hdiff hsum (abs_nonneg _) (by positivity)
    _ ≤ (2 * A * (A ^ 0 * (τ : K))) * (2 * (A * A)) := by
        apply mul_le_mul_of_nonneg_right _ (by positivity)
        exact mul_le_mul_of_nonneg_left hτ2 (by positivity)
    _ = 4 * A ^ 3 * (τ : K) := by ring

/-! ## The weights -/

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem weight_neg_mul (p : Kˣ) (j : ℕ) :
    (((p ^ 2) ^ (-((j : ℤ) + 1)) : Kˣ) : K) * ((p : K) ^ 2) ^ (j + 1) = 1 := by
  rw [show ((p : K) ^ 2) ^ (j + 1) = (((p ^ 2) ^ (((j + 1 : ℕ) : ℤ)) : Kˣ) : K) by
      rw [zpow_natCast, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val],
    ← Units.val_mul, ← zpow_add, show -((j : ℤ) + 1) + ((j + 1 : ℕ) : ℤ) = 0 by push_cast; ring,
    zpow_zero, Units.val_one]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem weight_natCast (p : Kˣ) (j : ℕ) :
    (((p ^ 2) ^ (j : ℤ) : Kˣ) : K) = ((p : K) ^ 2) ^ j := by
  rw [zpow_natCast, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]

/-! ## Terms of the window sum -/

/-- On the nonnegative side, `|G_τ(j)| ≤ τ^j A²`. -/
theorem abs_latticeBox_natCast_le_pow {A : K} {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1)
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs ((p : K) ^ 2) w k ≤ A)
    {τ : Kˣ} (hτ0 : 0 < (τ : K)) (hτ1 : (τ : K) ≤ 1) (j n : ℕ) :
    |latticeBox p τ (j : ℤ) n| ≤ (τ : K) ^ j * (A * A) := by
  have hQ0 : 0 < (p : K) ^ 2 := by positivity
  have hQ1 : (p : K) ^ 2 < 1 := by nlinarith
  have hb : |(p : K) ^ 2 * (τ : K) ^ 2| ≤ 1 := by
    rw [abs_of_pos (by positivity)]
    have : (τ : K) ^ 2 ≤ 1 := pow_le_one₀ hτ0.le hτ1
    nlinarith
  have hz : |((p : K) ^ 2) ^ (j + 1)| ≤ 1 := by
    rw [abs_of_pos (by positivity)]; exact pow_le_one₀ hQ0.le hQ1.le
  rw [latticeBox_natCast, abs_mul, abs_of_pos (pow_pos hτ0 j)]
  exact mul_le_mul_of_nonneg_left (abs_phiBox_le hQ0 hQ1 hA hb hz n) (pow_pos hτ0 j).le

/-- A nonnegative-side term past `0`: `Q^{j+1} G_τ(j+1)² ≤ Q^j (τ A⁴)`. -/
theorem pos_term_le {A : K} {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1)
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs ((p : K) ^ 2) w k ≤ A)
    {τ : Kˣ} (hτ0 : 0 < (τ : K)) (hτ1 : (τ : K) ≤ 1) (j n : ℕ) :
    (((p ^ 2) ^ ((j + 1 : ℕ) : ℤ) : Kˣ) : K) * latticeBox p τ ((j + 1 : ℕ) : ℤ) n *
        latticeBox p τ ((j + 1 : ℕ) : ℤ) n ≤ ((p : K) ^ 2) ^ j * ((τ : K) * (A * A * (A * A))) := by
  have hQ0 : 0 < (p : K) ^ 2 := by positivity
  have hQ1 : (p : K) ^ 2 < 1 := by nlinarith
  have hb := abs_latticeBox_natCast_le_pow hp0 hp1 hA hτ0 hτ1 (j + 1) n
  have hτj : (τ : K) ^ (j + 1) ≤ τ := by
    rw [pow_succ]; exact mul_le_of_le_one_left hτ0.le (pow_le_one₀ hτ0.le hτ1)
  set G := latticeBox p τ ((j + 1 : ℕ) : ℤ) n
  have hAA : 0 ≤ A * A := mul_self_nonneg A
  have hG : |G| ≤ (τ : K) * (A * A) := hb.trans (mul_le_mul_of_nonneg_right hτj hAA)
  have hGG : G * G ≤ (τ : K) * (A * A * (A * A)) := by
    have h1 : G * G = |G| * |G| := (abs_mul_abs_self G).symm
    have h2 : |G| * |G| ≤ ((τ : K) * (A * A)) * ((τ : K) * (A * A)) :=
      mul_le_mul hG hG (abs_nonneg _) (by positivity)
    have h3 : ((τ : K) * (A * A)) * ((τ : K) * (A * A)) ≤ (τ : K) * (A * A * (A * A)) := by
      have : (τ : K) * (τ : K) ≤ τ := mul_le_of_le_one_left hτ0.le hτ1
      nlinarith [mul_nonneg hAA hAA]
    linarith
  rw [weight_natCast, mul_assoc]
  calc ((p : K) ^ 2) ^ (j + 1) * (G * G) ≤ ((p : K) ^ 2) ^ (j + 1) * ((τ : K) * (A * A * (A * A))) :=
        mul_le_mul_of_nonneg_left hGG (by positivity)
    _ ≤ ((p : K) ^ 2) ^ j * ((τ : K) * (A * A * (A * A))) := by
        apply mul_le_mul_of_nonneg_right _ (by positivity)
        rw [pow_succ]; exact mul_le_of_le_one_right (by positivity) hQ1.le

/-- **The negative-side terms on cuts:** for each window width `M`, eventually in the stage, every
term `Q^{−(j+1)} G_τ(−(j+1))²`, `j < M`, is below `Q^{j+1} (2 A τ + γ)²` after the factor
`(c (1 − Q))²`. -/
theorem neg_terms_le [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x) {p : Kˣ}
    (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {A c : K}
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs ((p : K) ^ 2) w k ≤ A)
    (hc0 : 0 ≤ c) (hc : ∀ n, c ≤ 2 * qPoch ((p : K) ^ 2) ((p : K) ^ 2) n)
    {τ : Kˣ} (hτ0 : 0 < (τ : K)) (hτ1 : (τ : K) ≤ 1) {γ : K} (hγ : 0 < γ) (M : ℕ) :
    ∃ n₀, ∀ n, n₀ ≤ n → ∀ j, j < M →
      (c * (1 - (p : K) ^ 2)) ^ 2 *
          ((((p ^ 2) ^ (-((j : ℤ) + 1)) : Kˣ) : K) * latticeBox p τ (-((j : ℤ) + 1)) n *
            latticeBox p τ (-((j : ℤ) + 1)) n) ≤
        ((p : K) ^ 2) ^ (j + 1) * ((2 * A * (τ : K) + γ) * (2 * A * (τ : K) + γ)) := by
  set Q := (p : K) ^ 2 with hQ
  have hQ0 : 0 < Q := by positivity
  have hQ1 : Q < 1 := by nlinarith
  have hA0 : 0 ≤ A := by
    have := hA 0 (by simp) 1
    rw [Finset.sum_range_one] at this
    exact (eAbs_nonneg Q 0 0).trans this
  have hστ : ((τ⁻¹ : Kˣ) : K) * (τ : K) = 1 := by
    rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
  have one : ∀ j : ℕ, ∃ n₀, ∀ n, n₀ ≤ n →
      (c * (1 - Q)) ^ 2 *
          ((((p ^ 2) ^ (-((j : ℤ) + 1)) : Kˣ) : K) * latticeBox p τ (-((j : ℤ) + 1)) n *
            latticeBox p τ (-((j : ℤ) + 1)) n) ≤
        Q ^ (j + 1) * ((2 * A * (τ : K) + γ) * (2 * A * (τ : K) + γ)) := by
    intro j
    obtain ⟨n₀, hn₀⟩ := bottom_state_bound_tau hU hQ0 hQ1 hc0 hc hA hτ0 hτ1 hστ j
      (mul_pos (pow_pos hQ0 (j + 1)) hγ)
    refine ⟨n₀, fun n hn => ?_⟩
    have hb := hn₀ n hn
    rw [latticeBox_negSucc]
    set x := ((τ⁻¹ : Kˣ) : K) ^ (j + 1) * phiBox Q (Q * (τ : K) ^ 2) (Ring.inverse Q ^ j) n
    have hT : Q ^ ((j + 1) * j / 2) ≤ 1 := pow_le_one₀ hQ0.le hQ1.le
    have hτj : (τ : K) ^ (j + 1) ≤ τ := by
      rw [pow_succ]; exact mul_le_of_le_one_left hτ0.le (pow_le_one₀ hτ0.le hτ1)
    have hQj : 0 < Q ^ (j + 1) := pow_pos hQ0 _
    have hβ : c * (1 - Q) * |x| ≤ Q ^ (j + 1) * (2 * A * (τ : K) + γ) := by
      have h1 : 2 * A * (Q ^ ((j + 1) * j / 2) * Q ^ (j + 1)) * (τ : K) ^ (j + 1) ≤
          Q ^ (j + 1) * (2 * A * (τ : K)) := by
        have hτp : 0 ≤ (τ : K) ^ (j + 1) := (pow_pos hτ0 _).le
        calc 2 * A * (Q ^ ((j + 1) * j / 2) * Q ^ (j + 1)) * (τ : K) ^ (j + 1)
            = Q ^ (j + 1) * (2 * A) * (Q ^ ((j + 1) * j / 2) * (τ : K) ^ (j + 1)) := by ring
          _ ≤ Q ^ (j + 1) * (2 * A) * (1 * (τ : K)) := by
              apply mul_le_mul_of_nonneg_left _ (by positivity)
              exact mul_le_mul hT hτj hτp zero_le_one
          _ = Q ^ (j + 1) * (2 * A * (τ : K)) := by ring
      linarith
    have hW := weight_neg_mul p j
    have hW0 : 0 < (((p ^ 2) ^ (-((j : ℤ) + 1)) : Kˣ) : K) := units_zpow_pos (by
      rw [Units.val_pow_eq_pow_val]; positivity) _
    have hd0 : 0 ≤ c * (1 - Q) := mul_nonneg hc0 (by linarith)
    have hsq : (c * (1 - Q) * |x|) * (c * (1 - Q) * |x|) ≤
        (Q ^ (j + 1) * (2 * A * (τ : K) + γ)) * (Q ^ (j + 1) * (2 * A * (τ : K) + γ)) :=
      mul_le_mul hβ hβ (mul_nonneg hd0 (abs_nonneg _)) (by positivity)
    have hxx : x * x = |x| * |x| := (abs_mul_abs_self x).symm
    calc (c * (1 - Q)) ^ 2 * ((((p ^ 2) ^ (-((j : ℤ) + 1)) : Kˣ) : K) * x * x)
        = (((p ^ 2) ^ (-((j : ℤ) + 1)) : Kˣ) : K) *
            ((c * (1 - Q) * |x|) * (c * (1 - Q) * |x|)) := by rw [mul_assoc _ x x, hxx]; ring
      _ ≤ (((p ^ 2) ^ (-((j : ℤ) + 1)) : Kˣ) : K) *
            ((Q ^ (j + 1) * (2 * A * (τ : K) + γ)) * (Q ^ (j + 1) * (2 * A * (τ : K) + γ))) :=
          mul_le_mul_of_nonneg_left hsq hW0.le
      _ = Q ^ (j + 1) * ((2 * A * (τ : K) + γ) * (2 * A * (τ : K) + γ)) := by
          linear_combination (Q ^ (j + 1) * ((2 * A * (τ : K) + γ) * (2 * A * (τ : K) + γ))) * hW
  induction M with
  | zero => exact ⟨0, fun _ _ j hj => absurd hj (Nat.not_lt_zero j)⟩
  | succ M ih =>
    obtain ⟨n₁, hn₁⟩ := ih
    obtain ⟨n₂, hn₂⟩ := one M
    refine ⟨max n₁ n₂, fun n hn j hj => ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with h | rfl
    · exact hn₁ n (le_of_max_le_left hn) j h
    · exact hn₂ n (le_of_max_le_right hn)

/-! ## The window norm and its tail -/

/-- The window norm `Σ_{k ∈ [−M, M)} Q^k G_t(k)²` at stage `n`. -/
def winNorm (p t : Kˣ) (M n : ℕ) : K :=
  ∑ i ∈ range (2 * M), (((p ^ 2) ^ (-(M : ℤ) + i) : Kˣ) : K) * latticeBox p t (-(M : ℤ) + i) n *
    latticeBox p t (-(M : ℤ) + i) n

/-- **The window norm concentrates at `0` for small `τ`:** for `M ≥ 1`, eventually in the stage,
`(1 − Q) d² |N_τ(M) − G_τ(0)²| ≤ d² τ A⁴ + (2 A τ + γ)²`, with `d = c (1 − Q)`. -/
theorem winNorm_tail [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x) {p : Kˣ}
    (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {A c : K}
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs ((p : K) ^ 2) w k ≤ A)
    (hc0 : 0 ≤ c) (hc : ∀ n, c ≤ 2 * qPoch ((p : K) ^ 2) ((p : K) ^ 2) n)
    {τ : Kˣ} (hτ0 : 0 < (τ : K)) (hτ1 : (τ : K) ≤ 1) {γ : K} (hγ : 0 < γ) {M : ℕ} (hM : 1 ≤ M) :
    ∃ n₀, ∀ n, n₀ ≤ n →
      (1 - (p : K) ^ 2) * (c * (1 - (p : K) ^ 2)) ^ 2 *
          |winNorm p τ M n - latticeBox p τ 0 n * latticeBox p τ 0 n| ≤
        (c * (1 - (p : K) ^ 2)) ^ 2 * ((τ : K) * (A * A * (A * A))) +
          (2 * A * (τ : K) + γ) * (2 * A * (τ : K) + γ) := by
  set Q := (p : K) ^ 2 with hQ
  have hQ0 : 0 < Q := by positivity
  have hQ1 : Q < 1 := by nlinarith
  have hQu : 0 < ((p ^ 2 : Kˣ) : K) := by rw [Units.val_pow_eq_pow_val]; positivity
  set d := c * (1 - Q) with hd
  have hd0 : 0 ≤ d := mul_nonneg hc0 (by linarith)
  obtain ⟨n₀, hn₀⟩ := neg_terms_le hU hp0 hp1 hA hc0 hc hτ0 hτ1 hγ M
  refine ⟨n₀, fun n hn => ?_⟩
  set W : ℤ → K := fun k => (((p ^ 2) ^ k : Kˣ) : K)
  set f : ℤ → K := fun k => W k * latticeBox p τ k n * latticeBox p τ k n
  have hf0 : ∀ k, 0 ≤ f k := fun k => by
    simp only [f, W]; rw [mul_assoc]
    exact mul_nonneg (units_zpow_pos hQu k).le (mul_self_nonneg _)
  obtain ⟨M', rfl⟩ : ∃ M', M = M' + 1 := ⟨M - 1, by omega⟩
  have hsplit : winNorm p τ (M' + 1) n - latticeBox p τ 0 n * latticeBox p τ 0 n =
      ∑ j ∈ range (M' + 1), f (-((j : ℤ) + 1)) + ∑ j ∈ range M', f ((j + 1 : ℕ) : ℤ) := by
    have h := window_split f (M' + 1)
    have h0 : f ((0 : ℕ) : ℤ) = latticeBox p τ 0 n * latticeBox p τ 0 n := by
      simp only [f, W, Nat.cast_zero, zpow_zero, Units.val_one, one_mul]
    rw [sum_range_succ' (fun j => f (j : ℤ)), h0] at h
    unfold winNorm
    change ∑ i ∈ range (2 * (M' + 1)), f (-((M' + 1 : ℕ) : ℤ) + i) - _ = _
    rw [h]; ring
  set Nn := ∑ j ∈ range (M' + 1), f (-((j : ℤ) + 1))
  set Pp := ∑ j ∈ range M', f ((j + 1 : ℕ) : ℤ)
  have hN0 : 0 ≤ Nn := sum_nonneg (fun j _ => hf0 _)
  have hP0 : 0 ≤ Pp := sum_nonneg (fun j _ => hf0 _)
  have hgeom := one_sub_mul_geom_sum_le hQ0
  set B := (2 * A * (τ : K) + γ) * (2 * A * (τ : K) + γ)
  have hB0 : 0 ≤ B := mul_self_nonneg _
  have hNb : (1 - Q) * (d ^ 2 * Nn) ≤ B := by
    have h1 : d ^ 2 * Nn ≤ ∑ j ∈ range (M' + 1), Q ^ (j + 1) * B := by
      rw [mul_sum]
      exact sum_le_sum (fun j hj => hn₀ n hn j (mem_range.mp hj))
    have h2 : ∑ j ∈ range (M' + 1), Q ^ (j + 1) * B = Q * B * ∑ j ∈ range (M' + 1), Q ^ j := by
      rw [mul_sum]; exact sum_congr rfl (fun j _ => by ring)
    have h3 := hgeom (M' + 1)
    calc (1 - Q) * (d ^ 2 * Nn) ≤ (1 - Q) * (Q * B * ∑ j ∈ range (M' + 1), Q ^ j) :=
          mul_le_mul_of_nonneg_left (h1.trans h2.le) (by linarith)
      _ = Q * B * ((1 - Q) * ∑ j ∈ range (M' + 1), Q ^ j) := by ring
      _ ≤ Q * B * 1 := mul_le_mul_of_nonneg_left h3 (by positivity)
      _ ≤ 1 * B := by nlinarith
      _ = B := one_mul B
  have hPb : (1 - Q) * Pp ≤ (τ : K) * (A * A * (A * A)) := by
    set C := (τ : K) * (A * A * (A * A))
    have hC0 : 0 ≤ C := mul_nonneg hτ0.le (mul_nonneg (mul_self_nonneg A) (mul_self_nonneg A))
    have h1 : Pp ≤ ∑ j ∈ range M', Q ^ j * C :=
      sum_le_sum (fun j _ => pos_term_le hp0 hp1 hA hτ0 hτ1 j n)
    have h3 := hgeom M'
    calc (1 - Q) * Pp ≤ (1 - Q) * ∑ j ∈ range M', Q ^ j * C :=
          mul_le_mul_of_nonneg_left h1 (by linarith)
      _ = C * ((1 - Q) * ∑ j ∈ range M', Q ^ j) := by rw [← sum_mul]; ring
      _ ≤ C * 1 := mul_le_mul_of_nonneg_left h3 hC0
      _ = C := mul_one C
  rw [hsplit, abs_of_nonneg (add_nonneg hN0 hP0)]
  have hd2 : 0 ≤ d ^ 2 := sq_nonneg d
  calc (1 - Q) * d ^ 2 * (Nn + Pp) = (1 - Q) * (d ^ 2 * Nn) + d ^ 2 * ((1 - Q) * Pp) := by ring
    _ ≤ B + d ^ 2 * ((τ : K) * (A * A * (A * A))) :=
        add_le_add hNb (mul_le_mul_of_nonneg_left hPb hd2)
    _ = d ^ 2 * ((τ : K) * (A * A * (A * A))) + B := by ring

/-! ## The Darboux steps on windows -/

/-- **One Darboux step moves the window norm by a window-small amount:**
`N_t(M) − N_{pt}(M)` is window-small for `0 < t ≤ 1`. -/
theorem winSmall_darboux_step [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x) {p : Kˣ}
    (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K)) (ht1 : (t : K) ≤ 1) :
    WinSmall (fun M n => winNorm p t M n - winNorm p (p * t) M n) := by
  set top : ℕ → ℕ → K := fun M n => ((p ^ (M : ℤ) : Kˣ) : K) * latticeBox p t ((M : ℤ) - 1) n *
    latticeBox p (p * t) (M : ℤ) n
  set bot : ℕ → ℕ → K := fun M n => ((p ^ (-(M : ℤ)) : Kˣ) : K) *
    latticeBox p t (-(M : ℤ) - 1) n * latticeBox p (p * t) (-(M : ℤ)) n
  have hnull : WinSmall (fun M n => winNorm p t M n - winNorm p (p * t) M n +
      (t : K) * (top M n - bot M n)) := by
    refine winSmall_of_null (fun M => ?_)
    have h := null_latticeBox_norm_window hU hp0 hp1 t (-(M : ℤ)) (2 * M)
    have e : -(M : ℤ) + ((2 * M : ℕ) : ℤ) = (M : ℤ) := by push_cast; ring
    rw [e] at h
    simpa only [winNorm, top, bot] using h
  have htop : WinSmall top := by
    intro η hη
    obtain ⟨M₀, hM₀⟩ := top_darboux_boundary_small hU hp0 hp1 ht0 ht1 hη
    exact ⟨M₀, fun M hM => ⟨0, fun n _ => hM₀ M hM n⟩⟩
  have hbot : WinSmall bot := fun η hη => bottom_darboux_boundary_small hU hp0 hp1 ht0 ht1 hη
  have ht : |(t : K)| ≤ 1 := by rw [abs_of_pos ht0]; exact ht1
  have h := (hnull.add hU (htop.const_mul_le ht).neg).add hU (hbot.const_mul_le ht)
  exact h.congr (fun M n => by ring)

/-- **`m` Darboux steps:** `N_t(M) − N_{p^m t}(M)` is window-small. -/
theorem winSmall_darboux_iter [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x) {p : Kˣ}
    (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K)) (ht1 : (t : K) ≤ 1)
    (m : ℕ) : WinSmall (fun M n => winNorm p t M n - winNorm p (p ^ m * t) M n) := by
  induction m with
  | zero => simpa using (winSmall_zero (K := K))
  | succ m ih =>
    have hm0 : 0 < ((p ^ m * t : Kˣ) : K) := by
      rw [Units.val_mul, Units.val_pow_eq_pow_val]; positivity
    have hm1 : ((p ^ m * t : Kˣ) : K) ≤ 1 := by
      rw [Units.val_mul, Units.val_pow_eq_pow_val]
      exact mul_le_one₀ (pow_le_one₀ hp0.le hp1.le) ht0.le ht1
    have h := ih.add hU (winSmall_darboux_step hU hp0 hp1 hm0 hm1)
    have e : p * (p ^ m * t) = p ^ (m + 1) * t := by rw [pow_succ', mul_assoc]
    rw [e] at h
    exact h.congr (fun M n => by ring)

/-! ## Unit normalisation on cuts -/

/-- **q-Hankel unit normalisation on cuts.** For `0 < p < 1`, `0 < t ≤ 1` and every `ε > 0`,
past some window width `M`, eventually in the stage `n`,
`|Σ_{k ∈ [−M, M)} Q^k G_t(k)² − E_n(Q)²| ≤ ε`. Dividing by `E(Q)²` this is the cut form of
`qhankel_unit_normalization` (`Σ_k Q^k J(k)² = 1` with `J = G / E(Q)`). -/
theorem latticeBox_unit_normalization_cut [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x)
    {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K))
    (ht1 : (t : K) ≤ 1) {ε : K} (hε : 0 < ε) :
    ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M → ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      |winNorm p t M n - qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n *
        qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n| ≤ ε := by
  set Q := (p : K) ^ 2 with hQ
  have hQ0 : 0 < Q := by positivity
  have hQ1 : Q < 1 := by nlinarith
  have h1Q : 0 < 1 - Q := by linarith
  obtain ⟨A, hA0, hA⟩ := exists_uniform_sum_bound hU hQ0 hQ1
  obtain ⟨c, hc0, hc⟩ := qPoch_uniform_lower hQ0 hQ1
  have hd0 : 0 < c * (1 - Q) := mul_pos hc0 h1Q
  set d := c * (1 - Q) with hd
  have hd2 : 0 < d ^ 2 := pow_pos hd0 2
  have hDk : 0 < (1 - Q) * d ^ 2 := mul_pos h1Q hd2
  -- tolerances
  have h2 := hU 2 two_pos
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  have hη0 : 0 < ε * Ring.inverse 2 :=
    mul_pos hε (QOU.Core.RingInverse.inverse_pos_of_pos two_pos h2)
  set η := ε * Ring.inverse 2 with hη
  have hζ0 : 0 < min 1 ((1 - Q) * d ^ 2 * η) := lt_min one_pos (mul_pos hDk hη0)
  set ζ := min 1 ((1 - Q) * d ^ 2 * η) with hζ
  have hζ1 : ζ ≤ 1 := min_le_left _ _
  have hζ2 : ζ ≤ (1 - Q) * d ^ 2 * η := min_le_right _ _
  have h4 := hU 4 (by norm_num)
  have e4 := Ring.mul_inverse_cancel (4 : K) h4
  have hγ0 : 0 < ζ * Ring.inverse 4 :=
    mul_pos hζ0 (QOU.Core.RingInverse.inverse_pos_of_pos (by norm_num) h4)
  set γ := ζ * Ring.inverse 4 with hγ
  have h4γ : 4 * γ = ζ := by rw [hγ]; linear_combination ζ * e4
  have hγ1 : γ ≤ 1 := by linarith
  -- the Darboux depth `m`
  have hA3 : 0 ≤ A ^ 3 := pow_nonneg hA0 3
  have hAA : 0 ≤ A * A * (A * A) := mul_nonneg (mul_self_nonneg A) (mul_self_nonneg A)
  have hBc : 0 ≤ d ^ 2 * (A * A * (A * A)) + 4 * A * A + 4 * A + d ^ 2 * (4 * A ^ 3) := by
    have := mul_nonneg hd2.le hAA
    have := mul_nonneg hd2.le (mul_nonneg (by norm_num : (0 : K) ≤ 4) hA3)
    nlinarith [mul_self_nonneg A]
  obtain ⟨m₁, hm₁⟩ := exists_pow_mul_le_forall hp0 hp1 hBc hγ0
  obtain ⟨m₂, hm₂⟩ := exists_pow_mul_le_forall hp0 hp1 (B := 2) zero_le_two h1Q
  set m := max m₁ m₂
  have hpm1 := hm₁ m (le_max_left _ _)
  have hpm2 := hm₂ m (le_max_right _ _)
  set τ : Kˣ := p ^ m * t with hτdef
  have hτv : (τ : K) = (p : K) ^ m * (t : K) := by
    rw [hτdef, Units.val_mul, Units.val_pow_eq_pow_val]
  have hpm0 : 0 < (p : K) ^ m := pow_pos hp0 m
  have hτ0 : 0 < (τ : K) := by rw [hτv]; exact mul_pos hpm0 ht0
  have hτle : (τ : K) ≤ (p : K) ^ m := by rw [hτv]; exact mul_le_of_le_one_right hpm0.le ht1
  have hτ1 : (τ : K) ≤ 1 := hτle.trans (pow_le_one₀ hp0.le hp1.le)
  have hsmall : 2 * (Q * (τ : K) ^ 2) ≤ 1 - Q := by
    have h1 : (τ : K) ^ 2 ≤ τ := by rw [sq]; exact mul_le_of_le_one_left hτ0.le hτ1
    have h2 : Q * (τ : K) ^ 2 ≤ (τ : K) ^ 2 := mul_le_of_le_one_left (sq_nonneg _) hQ1.le
    linarith
  clear_value τ m γ ζ η d
  -- window width
  obtain ⟨M₁, hM₁⟩ := winSmall_darboux_iter hU hp0 hp1 ht0 ht1 m η hη0
  refine ⟨max M₁ 1, fun M hM => ?_⟩
  obtain ⟨n₁, hn₁⟩ := hM₁ M (le_of_max_le_left hM)
  obtain ⟨n₂, hn₂⟩ := winNorm_tail hU hp0 hp1 hA hc0.le hc hτ0 hτ1 hγ0 (le_of_max_le_right hM)
  refine ⟨max (max n₁ n₂) 1, fun n hn => ?_⟩
  have hD := hn₁ n (by omega)
  simp only at hD
  rw [← hτdef] at hD
  have hT := hn₂ n (by omega)
  rw [← hQ, ← hd] at hT
  have hG := abs_latticeBox_zero_sq_sub_le hU hp0 hp1 hA hτ0 hτ1 hsmall (n := n) (by omega)
  set E := qExpEulerSum Q Q n
  set G0 := latticeBox p τ 0 n * latticeBox p τ 0 n
  set Nt := winNorm p t M n
  set Nτ := winNorm p τ M n
  -- `(1 − Q) d² |N_τ − E²| ≤ τ Bc + γ ≤ 2γ ≤ ζ`
  have hτB : (τ : K) * (d ^ 2 * (A * A * (A * A)) + 4 * A * A + 4 * A + d ^ 2 * (4 * A ^ 3)) ≤ γ :=
    (mul_le_mul_of_nonneg_right hτle hBc).trans hpm1
  have hsq : (2 * A * (τ : K) + γ) * (2 * A * (τ : K) + γ) ≤
      (τ : K) * (4 * A * A + 4 * A) + γ := by
    have hττ : (τ : K) * τ ≤ τ := mul_le_of_le_one_left hτ0.le hτ1
    have hγγ : γ * γ ≤ γ := mul_le_of_le_one_left hγ0.le hγ1
    have hτγ : (τ : K) * γ ≤ τ := mul_le_of_le_one_right hτ0.le hγ1
    have h1 : 4 * (A * A) * ((τ : K) * τ) ≤ 4 * (A * A) * τ :=
      mul_le_mul_of_nonneg_left hττ (mul_nonneg (by norm_num) (mul_self_nonneg A))
    have h2' : 4 * A * ((τ : K) * γ) ≤ 4 * A * τ :=
      mul_le_mul_of_nonneg_left hτγ (by linarith)
    have hexp : (2 * A * (τ : K) + γ) * (2 * A * (τ : K) + γ) =
        4 * (A * A) * ((τ : K) * τ) + 4 * A * ((τ : K) * γ) + γ * γ := by ring
    have hexp2 : (τ : K) * (4 * A * A + 4 * A) = 4 * (A * A) * τ + 4 * A * τ := by ring
    linarith
  have hNE : (1 - Q) * d ^ 2 * |Nτ - E * E| ≤ ζ := by
    have htri : |Nτ - E * E| ≤ |Nτ - G0| + |G0 - E * E| := by
      have := abs_add_le (Nτ - G0) (G0 - E * E)
      rwa [sub_add_sub_cancel] at this
    calc (1 - Q) * d ^ 2 * |Nτ - E * E|
        ≤ (1 - Q) * d ^ 2 * (|Nτ - G0| + |G0 - E * E|) := mul_le_mul_of_nonneg_left htri hDk.le
      _ = (1 - Q) * d ^ 2 * |Nτ - G0| + d ^ 2 * ((1 - Q) * |G0 - E * E|) := by ring
      _ ≤ (d ^ 2 * ((τ : K) * (A * A * (A * A))) +
            (2 * A * (τ : K) + γ) * (2 * A * (τ : K) + γ)) + d ^ 2 * (4 * A ^ 3 * (τ : K)) :=
          add_le_add hT (mul_le_mul_of_nonneg_left hG hd2.le)
      _ ≤ (τ : K) * (d ^ 2 * (A * A * (A * A)) + 4 * A * A + 4 * A + d ^ 2 * (4 * A ^ 3)) + γ := by
          have hexp3 : (τ : K) * (d ^ 2 * (A * A * (A * A)) + 4 * A * A + 4 * A +
              d ^ 2 * (4 * A ^ 3)) = d ^ 2 * ((τ : K) * (A * A * (A * A))) +
                (τ : K) * (4 * A * A + 4 * A) + d ^ 2 * (4 * A ^ 3 * (τ : K)) := by ring
          linarith
      _ ≤ γ + γ := by linarith
      _ ≤ ζ := by linarith
  have hNE' : |Nτ - E * E| ≤ η := by
    refine le_of_mul_le_mul_left ?_ hDk
    calc (1 - Q) * d ^ 2 * |Nτ - E * E| ≤ ζ := hNE
      _ ≤ (1 - Q) * d ^ 2 * η := hζ2
  calc |Nt - E * E| ≤ |Nt - Nτ| + |Nτ - E * E| := by
        have := abs_add_le (Nt - Nτ) (Nτ - E * E)
        rwa [sub_add_sub_cancel] at this
    _ ≤ η + η := add_le_add hD hNE'
    _ = ε := by rw [hη]; linear_combination ε * e2

end QOU.Core.QHankelUnitNormCut
