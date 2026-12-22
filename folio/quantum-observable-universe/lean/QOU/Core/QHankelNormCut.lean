/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelOrthogonalityCut

/-!
# The Darboux step of the q-Hankel norm on cuts (QHankel cut chain, stage 4c-i)

Stage 4c-i of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"). Over an ordered commutative ring `K` with
`[Archimedean K]`, positive elements units (`hU`). No `tsum`, no real number.

The real file proves that the squared norm `Σ_k Q^k G_t(k)²` does not change under `t ↦ p t`
(`qhankel_normSq_darboux_step`). Its proof splits each term with Darboux raising into
`u_k − t v_k`, `u_k = p^k G_t(k) G_{pt}(k)`, `v_k = p^{k+1} G_t(k) G_{pt}(k+1)`, shifts the `v`
sum by one, and closes with Darboux lowering. On a finite window the shift leaves two boundary
terms, and on cuts the two Darboux relations hold up to null defects:

* `darboux_window_algebra` (any commutative ring): the window identity
  `Σ W G² − Σ W H² + t (v_top − v_bottom) = Σ (W G d_raise + P H d_lower)`, for any `G, H`
  and the defects defined as what is left over.
* `null_latticeBox_norm_window`: for every window `[a, a + N)`,
  `Σ Q^k G_t(k)² − Σ Q^k G_{pt}(k)² + t (v_{a+N−1} − v_{a−1})` is null in the stage.
* `top_darboux_boundary_small`, `bottom_darboux_boundary_small`: both boundary terms are small on
  cuts past some window width (the top one at every stage, the bottom one eventually), from the
  unit-ball bound and stage 3e's `bottom_state_bound`.

No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelNormCut

open Finset QOU.Transcendental.Nuclear.QHankelReal QOU.Core.QHankelEulerCut
  QOU.Core.QHankelPhiCut QOU.Core.QHankelLatticeBoundsCut QOU.Core.QHankelLatticeDarbouxCut
  QOU.Core.QHankelWindowCut QOU.Core.QHankelLatticeCut QOU.Core.QHankelLatticeBottomCut
  QOU.Core.QHankelOrthogonalityCut

/-! ## The window identity of the Darboux step (any commutative ring) -/

section Algebra

variable {K : Type*} [CommRing K]

/-- **Darboux step on a window.** If each square splits by raising,
`W_k G_k² = P_k G_k H_k − t P_{k+1} G_k H_{k+1} + W_k G_k ρ_k`, and lowering gives
`P_k G_k H_k − t P_k G_{k−1} H_k = W_k H_k² + P_k H_k λ_k`, then over any window the two weighted
square sums differ by the boundary terms `v_k = P_{k+1} G_k H_{k+1}` and the defect sum. -/
theorem darboux_window_algebra (t : K) (W P G H ρ lam : ℤ → K)
    (hraise : ∀ k, W k * G k * G k =
      P k * G k * H k - t * (P (k + 1) * G k * H (k + 1)) + W k * G k * ρ k)
    (hlower : ∀ k, P k * G k * H k - t * (P k * G (k - 1) * H k) =
      W k * H k * H k + P k * H k * lam k)
    (a : ℤ) (N : ℕ) :
    ∑ i ∈ range N, W (a + i) * G (a + i) * G (a + i) -
        ∑ i ∈ range N, W (a + i) * H (a + i) * H (a + i) +
      t * (P (a + N) * G (a + N - 1) * H (a + N) - P a * G (a - 1) * H a) =
      ∑ i ∈ range N, (W (a + i) * G (a + i) * ρ (a + i) + P (a + i) * H (a + i) * lam (a + i)) := by
  induction N with
  | zero => simp
  | succ N ih =>
    simp only [sum_range_succ]
    have h1 := hraise (a + N)
    have h2 := hlower (a + N)
    push_cast
    rw [show a + ((N : ℤ) + 1) = a + N + 1 by ring, show a + (N : ℤ) + 1 - 1 = a + N by ring]
    linear_combination ih + h1 + h2

end Algebra

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-! ## The Darboux step on cuts -/

/-- **The Darboux step of the norm on cuts.** For every window `[a, a + N)`, eventually in the
stage, `Σ Q^k G_t(k)² − Σ Q^k G_{pt}(k)²` equals `−t (v_{a+N−1} − v_{a−1})` up to a null
sequence, with `v_k = p^{k+1} G_t(k) G_{pt}(k+1)`. -/
theorem null_latticeBox_norm_window [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x)
    {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) (t : Kˣ) (a : ℤ) (N : ℕ) :
    Null (fun n =>
      ∑ i ∈ range N, (((p ^ 2) ^ (a + i) : Kˣ) : K) * latticeBox p t (a + i) n *
          latticeBox p t (a + i) n -
        ∑ i ∈ range N, (((p ^ 2) ^ (a + i) : Kˣ) : K) * latticeBox p (p * t) (a + i) n *
          latticeBox p (p * t) (a + i) n +
        (t : K) * (((p ^ (a + N) : Kˣ) : K) * latticeBox p t (a + N - 1) n *
            latticeBox p (p * t) (a + N) n -
          ((p ^ a : Kˣ) : K) * latticeBox p t (a - 1) n * latticeBox p (p * t) a n)) := by
  set W : ℤ → K := fun k => (((p ^ 2) ^ k : Kˣ) : K)
  set P : ℤ → K := fun k => ((p ^ k : Kˣ) : K)
  -- the two defects
  set ρ : ℤ → ℕ → K := fun k n => latticeBox p t k n -
    ((p ^ (-k) : Kˣ) : K) * latticeBox p (p * t) k n +
    ((p ^ (1 - k) : Kˣ) : K) * (t : K) * latticeBox p (p * t) (k + 1) n
  set lam : ℤ → ℕ → K := fun k n => latticeBox p t k n - (t : K) * latticeBox p t (k - 1) n -
    ((p ^ k : Kˣ) : K) * latticeBox p (p * t) k n
  have eW : ∀ k, W k = P k * P k := by
    intro k; simp only [W, P]; rw [← Units.val_mul, ← zpow_mul_comm, ← mul_zpow, sq]
  have e1 : ∀ k, W k * ((p ^ (-k) : Kˣ) : K) = P k := by
    intro k; simp only [W, P]; rw [← Units.val_mul]; congr 1; group
  have e2 : ∀ k, W k * ((p ^ (1 - k) : Kˣ) : K) = P (k + 1) := by
    intro k; simp only [W, P]; rw [← Units.val_mul]; congr 1; group
  have key : ∀ n,
      ∑ i ∈ range N, (((p ^ 2) ^ (a + i) : Kˣ) : K) * latticeBox p t (a + i) n *
          latticeBox p t (a + i) n -
        ∑ i ∈ range N, (((p ^ 2) ^ (a + i) : Kˣ) : K) * latticeBox p (p * t) (a + i) n *
          latticeBox p (p * t) (a + i) n +
        (t : K) * (((p ^ (a + N) : Kˣ) : K) * latticeBox p t (a + N - 1) n *
            latticeBox p (p * t) (a + N) n -
          ((p ^ a : Kˣ) : K) * latticeBox p t (a - 1) n * latticeBox p (p * t) a n) =
      ∑ i ∈ range N, (W (a + i) * latticeBox p t (a + i) n * ρ (a + i) n +
        P (a + i) * latticeBox p (p * t) (a + i) n * lam (a + i) n) := by
    intro n
    refine darboux_window_algebra (t : K) W P (fun k => latticeBox p t k n)
      (fun k => latticeBox p (p * t) k n) (fun k => ρ k n) (fun k => lam k n) ?_ ?_ a N
    · intro k
      simp only [ρ]
      linear_combination (latticeBox p t k n * latticeBox p (p * t) k n) * e1 k -
        (t : K) * latticeBox p t k n * latticeBox p (p * t) (k + 1) n * e2 k
    · intro k
      simp only [lam]
      linear_combination (-(latticeBox p (p * t) k n * latticeBox p (p * t) k n)) * eW k
  simp only [key]
  refine null_sum hU N (fun i _ => ?_)
  obtain ⟨B₁, hB₁, hb₁⟩ := exists_latticeBox_bound hU hp0 hp1 t (a + i)
  obtain ⟨B₂, hB₂, hb₂⟩ := exists_latticeBox_bound hU hp0 hp1 (p * t) (a + i)
  have hr := Null.mul_bounded hU hB₁ hb₁ (null_latticeBox_darboux_raise hU hp0 hp1 t (a + i))
  have hl := Null.mul_bounded hU hB₂ hb₂ (null_latticeBox_darboux_lower hU hp0 hp1 t (a + i))
  have h := (hr.const_mul hU (W (a + i))).add hU (hl.const_mul hU (P (a + i)))
  convert h using 2 with n
  simp only [ρ, lam]
  ring

/-! ## The two boundary terms -/

/-- On the nonnegative side, `|G_t(j)| ≤ A²` at every stage, for `0 < t ≤ 1`. -/
theorem abs_latticeBox_natCast_le {A : K} {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1)
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs ((p : K) ^ 2) w k ≤ A)
    {t : Kˣ} (ht0 : 0 < (t : K)) (ht1 : (t : K) ≤ 1) (j n : ℕ) :
    |latticeBox p t (j : ℤ) n| ≤ A * A := by
  have hQ0 : 0 < (p : K) ^ 2 := by positivity
  have hQ1 : (p : K) ^ 2 < 1 := by nlinarith
  have hb : |(p : K) ^ 2 * (t : K) ^ 2| ≤ 1 := by
    rw [abs_of_pos (by positivity)]
    have : (t : K) ^ 2 ≤ 1 := pow_le_one₀ ht0.le ht1
    nlinarith
  have hz : |((p : K) ^ 2) ^ (j + 1)| ≤ 1 := by
    rw [abs_of_pos (by positivity)]; exact pow_le_one₀ hQ0.le hQ1.le
  rw [latticeBox_natCast, abs_mul, abs_of_pos (pow_pos ht0 j)]
  calc (t : K) ^ j * |phiBox ((p : K) ^ 2) ((p : K) ^ 2 * (t : K) ^ 2) (((p : K) ^ 2) ^ (j + 1)) n|
      ≤ 1 * (A * A) := mul_le_mul (pow_le_one₀ ht0.le ht1) (abs_phiBox_le hQ0 hQ1 hA hb hz n)
        (abs_nonneg _) zero_le_one
    _ = A * A := one_mul _

/-- **The top boundary term of the Darboux step is small on cuts:** past some `M`, at every
stage, `|p^M G_t(M − 1) G_{pt}(M)| ≤ η`. -/
theorem top_darboux_boundary_small [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x)
    {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K))
    (ht1 : (t : K) ≤ 1) {η : K} (hη : 0 < η) :
    ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M → ∀ n : ℕ,
      |((p ^ (M : ℤ) : Kˣ) : K) * latticeBox p t ((M : ℤ) - 1) n *
        latticeBox p (p * t) (M : ℤ) n| ≤ η := by
  have hQ0 : 0 < (p : K) ^ 2 := by positivity
  have hQ1 : (p : K) ^ 2 < 1 := by nlinarith
  obtain ⟨A, hA0, hA⟩ := exists_uniform_sum_bound hU hQ0 hQ1
  have hpt0 : 0 < ((p * t : Kˣ) : K) := by rw [Units.val_mul]; positivity
  have hpt1 : ((p * t : Kˣ) : K) ≤ 1 := by
    rw [Units.val_mul]; nlinarith
  obtain ⟨M₀, hM₀⟩ := exists_pow_mul_le_forall hp0 hp1 (B := A * A * (A * A)) (by positivity) hη
  refine ⟨M₀ + 1, fun M hM n => ?_⟩
  obtain ⟨j, rfl⟩ : ∃ j : ℕ, M = j + 1 := ⟨M - 1, by omega⟩
  have e : ((j + 1 : ℕ) : ℤ) - 1 = ((j : ℕ) : ℤ) := by push_cast; ring
  rw [e, zpow_natCast, Units.val_pow_eq_pow_val, abs_mul, abs_mul, abs_of_pos (pow_pos hp0 _)]
  have h1 := abs_latticeBox_natCast_le hp0 hp1 hA ht0 ht1 j n
  have h2 := abs_latticeBox_natCast_le hp0 hp1 hA hpt0 hpt1 (j + 1) n
  have h3 := hM₀ (j + 1) (by omega)
  calc (p : K) ^ (j + 1) * |latticeBox p t (j : ℤ) n| * |latticeBox p (p * t) ((j + 1 : ℕ) : ℤ) n|
      ≤ (p : K) ^ (j + 1) * (A * A) * (A * A) :=
        mul_le_mul (mul_le_mul_of_nonneg_left h1 (by positivity)) h2 (abs_nonneg _)
          (by positivity)
    _ = (p : K) ^ (j + 1) * (A * A * (A * A)) := by ring
    _ ≤ η := h3

-- the bottom bound threads four eventual bounds through `Kˣ` powers; elaboration needs room
set_option maxHeartbeats 400000 in
/-- **The bottom boundary term of the Darboux step is small on cuts:** past some `M`,
eventually in the stage, `|p^{−M} G_t(−M − 1) G_{pt}(−M)| ≤ η`. -/
theorem bottom_darboux_boundary_small [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x)
    {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K))
    (ht1 : (t : K) ≤ 1) {η : K} (hη : 0 < η) :
    ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M → ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      |((p ^ (-(M : ℤ)) : Kˣ) : K) * latticeBox p t (-(M : ℤ) - 1) n *
        latticeBox p (p * t) (-(M : ℤ)) n| ≤ η := by
  set Q := (p : K) ^ 2 with hQ
  have hQ0 : 0 < Q := by positivity
  have hQ1 : Q < 1 := by nlinarith
  have hd1 : 0 < 1 - Q := by linarith
  obtain ⟨A, hA0, hA⟩ := exists_uniform_sum_bound hU hQ0 hQ1
  obtain ⟨c, hc0, hc⟩ := qPoch_uniform_lower hQ0 hQ1
  set d := c * (1 - Q) with hd
  have hd0 : 0 < d := mul_pos hc0 hd1
  have hpt0 : 0 < ((p * t : Kˣ) : K) := by rw [Units.val_mul]; positivity
  have hpt1 : ((p * t : Kˣ) : K) ≤ 1 := by
    rw [Units.val_mul]; nlinarith
  have hστ : ∀ u : Kˣ, ((u⁻¹ : Kˣ) : K) * (u : K) = 1 := fun u => by
    rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
  -- the tolerance `γ = min 1 (d² η) / 4`
  set ζ := min 1 (d ^ 2 * η) with hζ
  have hζ0 : 0 < ζ := lt_min one_pos (by positivity)
  have h4 := hU 4 (by norm_num)
  have e4 := Ring.mul_inverse_cancel (4 : K) h4
  set γ := ζ * Ring.inverse 4 with hγ
  have hγ0 : 0 < γ := mul_pos hζ0 (QOU.Core.RingInverse.inverse_pos_of_pos (by norm_num) h4)
  have h4γ : 4 * γ = ζ := by rw [hγ]; linear_combination ζ * e4
  obtain ⟨M₀, hM₀⟩ := exists_pow_mul_le_forall hp0 hp1 (B := 2 * A) (by positivity) hγ0
  refine ⟨M₀ + 1, fun M hM => ?_⟩
  obtain ⟨j, rfl⟩ : ∃ j : ℕ, M = j + 1 := ⟨M - 1, by omega⟩
  set π := (p : K) ^ (j + 1) with hπ
  have hπ0 : 0 < π := pow_pos hp0 _
  have hπ1 : π ≤ 1 := pow_le_one₀ hp0.le hp1.le
  have hQπ : Q ^ (j + 1) = π * π := by rw [hQ, hπ]; ring
  have hε : 0 < π * γ := mul_pos hπ0 hγ0
  obtain ⟨n₁, hn₁⟩ := bottom_state_bound hU hQ0 hQ1 hc0.le hc hA ht0 ht1 (hστ t) (j + 1) hε
  obtain ⟨n₂, hn₂⟩ := bottom_state_bound hU hQ0 hQ1 hc0.le hc hA hpt0 hpt1 (hστ (p * t)) j hε
  refine ⟨max n₁ n₂, fun n hn => ?_⟩
  have b₁ := hn₁ n (le_of_max_le_left hn)
  have b₂ := hn₂ n (le_of_max_le_right hn)
  have e₁ : -((j + 1 : ℕ) : ℤ) - 1 = -(((j + 1 : ℕ) : ℤ) + 1) := by ring
  have e₂ : -((j + 1 : ℕ) : ℤ) = -((j : ℤ) + 1) := by push_cast; ring
  rw [e₁, e₂, latticeBox_negSucc, latticeBox_negSucc]
  rw [← e₂]
  have hPinv : ((p ^ (-((j + 1 : ℕ) : ℤ)) : Kˣ) : K) * π = 1 := by
    rw [hπ, ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_add,
      neg_add_cancel, zpow_zero, Units.val_one]
  have hP0 : 0 < ((p ^ (-((j + 1 : ℕ) : ℤ)) : Kˣ) : K) := units_zpow_pos hp0 _
  set x₁ := ((t⁻¹ : Kˣ) : K) ^ (j + 1 + 1) *
    phiBox Q (Q * (t : K) ^ 2) (Ring.inverse Q ^ (j + 1)) n with hx₁
  set x₂ := (((p * t)⁻¹ : Kˣ) : K) ^ (j + 1) *
    phiBox Q (Q * ((p * t : Kˣ) : K) ^ 2) (Ring.inverse Q ^ j) n with hx₂
  clear_value x₁ x₂ π γ ζ d
  -- each state is below `π (2 A π + γ)`
  have hβ : ∀ r : ℕ, j ≤ r → 2 * A * (Q ^ ((r + 1) * r / 2) * Q ^ (r + 1)) + π * γ ≤
      π * (2 * A * π + γ) := by
    intro r hr
    have hq1 : Q ^ ((r + 1) * r / 2) ≤ 1 := pow_le_one₀ hQ0.le hQ1.le
    have hq2 : Q ^ (r + 1) ≤ Q ^ (j + 1) := pow_le_pow_of_le_one hQ0.le hQ1.le (by omega)
    have : Q ^ ((r + 1) * r / 2) * Q ^ (r + 1) ≤ π * π := by
      rw [← hQπ]
      calc Q ^ ((r + 1) * r / 2) * Q ^ (r + 1) ≤ 1 * Q ^ (j + 1) :=
            mul_le_mul hq1 hq2 (by positivity) zero_le_one
        _ = Q ^ (j + 1) := one_mul _
    nlinarith
  have c₁ : d * |x₁| ≤ π * (2 * A * π + γ) := by
    have := hβ (j + 1) (by omega); rw [hd]; linarith
  have c₂ : d * |x₂| ≤ π * (2 * A * π + γ) := by
    have := hβ j le_rfl; rw [hd]; linarith
  have h2Aπ : π * (2 * A) ≤ γ := by rw [hπ]; exact hM₀ (j + 1) (by omega)
  have hsmall : 2 * A * π + γ ≤ 2 * γ := by linarith
  have hζ1 : ζ ≤ 1 := by rw [hζ]; exact min_le_left _ _
  have hζ2 : ζ ≤ d ^ 2 * η := by rw [hζ]; exact min_le_right _ _
  -- `d² |P x₁ x₂| = P (d|x₁|)(d|x₂|) ≤ P π² (2γ)² = π (2γ)² ≤ 4γ² ≤ ζ ≤ d² η`
  have hprod : d * |x₁| * (d * |x₂|) ≤ π * (2 * γ) * (π * (2 * γ)) := by
    have u₁ : d * |x₁| ≤ π * (2 * γ) := c₁.trans (mul_le_mul_of_nonneg_left hsmall hπ0.le)
    have u₂ : d * |x₂| ≤ π * (2 * γ) := c₂.trans (mul_le_mul_of_nonneg_left hsmall hπ0.le)
    exact mul_le_mul u₁ u₂ (mul_nonneg hd0.le (abs_nonneg _))
      (mul_nonneg hπ0.le (mul_nonneg zero_le_two hγ0.le))
  refine le_of_mul_le_mul_left ?_ (pow_pos hd0 2)
  rw [abs_mul, abs_mul, abs_of_pos hP0]
  calc d ^ 2 * (((p ^ (-((j + 1 : ℕ) : ℤ)) : Kˣ) : K) * |x₁| * |x₂|)
      = ((p ^ (-((j + 1 : ℕ) : ℤ)) : Kˣ) : K) * (d * |x₁| * (d * |x₂|)) := by ring
    _ ≤ ((p ^ (-((j + 1 : ℕ) : ℤ)) : Kˣ) : K) * (π * (2 * γ) * (π * (2 * γ))) :=
        mul_le_mul_of_nonneg_left hprod hP0.le
    _ = π * (4 * γ * γ) := by linear_combination (π * (4 * γ * γ)) * hPinv
    _ ≤ 1 * (4 * γ * 1) := by
        have hγ1 : γ ≤ 1 := by linarith
        exact mul_le_mul hπ1 (mul_le_mul_of_nonneg_left hγ1 (by linarith))
          (mul_nonneg (by linarith) hγ0.le) zero_le_one
    _ ≤ d ^ 2 * η := by linarith

end QOU.Core.QHankelNormCut
