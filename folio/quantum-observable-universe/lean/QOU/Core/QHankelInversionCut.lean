/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelUnitNormCut

/-!
# q-Hankel kernel orthonormality and inversion on cuts (QHankel cut chain, stage 4c-iii)

Stage 4c-iii of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"). Over an ordered commutative ring `K` with
`[Archimedean K]`, positive elements units (`hU`). No `tsum`, no real number.

The real file builds the symmetric kernel `K_H(m, k) = p^{m+k} J(m + k)` and proves
`Σ_k K_H(m, k) K_H(k, n) = δ_{mn}` (`qhankel_kernel_orthonormal`), then inversion and
Plancherel for finitely supported sequences (`qhankel_inversion_and_plancherel`). On cuts, with
the unnormalised lattice boxes, the right-hand sides carry the factor `E_n(Q)²`:

* `window_shift`: shifting a window by `m` adds `m` terms at the top and removes `m` at the
  bottom.
* `winSmall_top_term`, `winSmall_bottom_term`: a single term at a fixed distance from either end
  of the window `[−M, M)` is window-small.
* `winSmall_shifted_norm`: the norm over the shifted window `[−M + m, M + m)` is `E_n(Q)²` up to
  a window-small error, for every `m ∈ ℤ`.
* `winSmall_kernel_orthonormal`: `Σ_{k ∈ [−M, M)} K(m, k) K(k, n) − δ_{mn} E_n(Q)²` is
  window-small.
* `winSmall_inversion`, `winSmall_plancherel`: inversion and the Plancherel identity for every
  finitely supported `c : ℤ →₀ K`, up to window-small errors.

No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelInversionCut

open Finset QOU.Transcendental.Nuclear.QHankelReal QOU.Core.QHankelEulerCut
  QOU.Core.QHankelPhiCut QOU.Core.QHankelLatticeCut QOU.Core.QHankelLatticeBoundsCut
  QOU.Core.QHankelLatticeDarbouxCut QOU.Core.QHankelWindowCut QOU.Core.QHankelOrthogonalityCut
  QOU.Core.QHankelNormCut QOU.Core.QHankelUnitNormCut

/-! ## Shifting a window -/

section Algebra

variable {K : Type*} [AddCommGroup K]

/-- Shifting the window `[a, a + N)` up by `m ≥ 0`. -/
theorem window_shift (f : ℤ → K) (a : ℤ) (N m : ℕ) :
    ∑ i ∈ range N, f (a + m + i) =
      ∑ i ∈ range N, f (a + i) + ∑ r ∈ range m, f (a + N + r) - ∑ r ∈ range m, f (a + r) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have step : ∑ i ∈ range N, f (a + ((m + 1 : ℕ) : ℤ) + i) =
        ∑ i ∈ range N, f (a + m + i) + f (a + m + N) - f (a + m) := by
      have h1 := sum_range_succ (fun i : ℕ => f (a + m + i)) N
      have h2 := sum_range_succ' (fun i : ℕ => f (a + m + i)) N
      have e : ∀ i : ℕ, f (a + ((m + 1 : ℕ) : ℤ) + i) = f (a + m + ((i + 1 : ℕ) : ℤ)) := by
        intro i; congr 1; push_cast; ring
      simp only [e]
      have h3 := eq_sub_of_add_eq (h2.symm.trans h1)
      rw [h3]
      simp only [Nat.cast_zero, add_zero]
    rw [step, ih, sum_range_succ, sum_range_succ]
    rw [show a + (N : ℤ) + (m : ℤ) = a + m + N by ring]
    abel

end Algebra

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-! ## More on window-small sequences -/

theorem _root_.QOU.Core.QHankelUnitNormCut.WinSmall.const_mul (hU : ∀ x : K, 0 < x → IsUnit x) (c : K) {f : ℕ → ℕ → K}
    (hf : WinSmall f) : WinSmall (fun M n => c * f M n) := by
  intro η hη
  have hC : (0 : K) < |c| + 1 := by positivity
  have hCu := hU _ hC
  have eC := Ring.mul_inverse_cancel _ hCu
  have hδ := mul_pos hη (QOU.Core.RingInverse.inverse_pos_of_pos hC hCu)
  obtain ⟨M₀, hM₀⟩ := hf _ hδ
  refine ⟨M₀, fun M hM => ?_⟩
  obtain ⟨n₀, hn₀⟩ := hM₀ M hM
  refine ⟨n₀, fun n hn => ?_⟩
  rw [abs_mul]
  calc |c| * |f M n| ≤ (|c| + 1) * (η * Ring.inverse (|c| + 1)) :=
        mul_le_mul (by linarith) (hn₀ n hn) (abs_nonneg _) hC.le
    _ = η := by linear_combination η * eC

theorem _root_.QOU.Core.QHankelUnitNormCut.WinSmall.sub (hU : ∀ x : K, 0 < x → IsUnit x) {f g : ℕ → ℕ → K} (hf : WinSmall f)
    (hg : WinSmall g) : WinSmall (fun M n => f M n - g M n) :=
  (hf.add hU hg.neg).congr (fun M n => by ring)

theorem winSmall_finset_sum (hU : ∀ x : K, 0 < x → IsUnit x) {ι : Type*} [DecidableEq ι]
    (s : Finset ι)
    {f : ι → ℕ → ℕ → K} (hf : ∀ i ∈ s, WinSmall (f i)) :
    WinSmall (fun M n => ∑ i ∈ s, f i M n) := by
  induction s using Finset.induction_on with
  | empty => simpa using (winSmall_zero (K := K))
  | insert a s ha ih =>
    have h := (hf a (mem_insert_self a s)).add hU (ih (fun i hi => hf i (mem_insert_of_mem hi)))
    exact h.congr (fun M n => by rw [sum_insert ha])

omit [IsStrictOrderedRing K] in
/-- Shifting the window width keeps a sequence window-small. -/
theorem _root_.QOU.Core.QHankelUnitNormCut.WinSmall.shift {f : ℕ → ℕ → K} (hf : WinSmall f) (r : ℕ) :
    WinSmall (fun M n => f (M + r) n) := by
  intro η hη
  obtain ⟨M₀, hM₀⟩ := hf η hη
  exact ⟨M₀, fun M hM => hM₀ (M + r) (by omega)⟩

/-! ## Single terms at the two ends of the window -/

/-- The weighted square at `k`. -/
def sqTerm (p t : Kˣ) (k : ℤ) (n : ℕ) : K :=
  (((p ^ 2) ^ k : Kˣ) : K) * latticeBox p t k n * latticeBox p t k n

/-- **A term at a fixed distance above the window is window-small** (at every stage). -/
theorem winSmall_top_term [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x) {p : Kˣ}
    (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K)) (ht1 : (t : K) ≤ 1)
    (r : ℤ) : WinSmall (fun M n => sqTerm p t ((M : ℤ) + r) n) := by
  have hQ0 : 0 < (p : K) ^ 2 := by positivity
  have hQ1 : (p : K) ^ 2 < 1 := by nlinarith
  obtain ⟨A, hA0, hA⟩ := exists_uniform_sum_bound hU hQ0 hQ1
  intro η hη
  have hAA : 0 ≤ A * A * (A * A) := mul_nonneg (mul_self_nonneg A) (mul_self_nonneg A)
  obtain ⟨M₀, hM₀⟩ := exists_pow_mul_le_forall hQ0 hQ1 hAA hη
  refine ⟨M₀ + r.natAbs, fun M hM => ⟨0, fun n _ => ?_⟩⟩
  obtain ⟨j, hj⟩ : ∃ j : ℕ, (j : ℤ) = (M : ℤ) + r := ⟨_, Int.toNat_of_nonneg (by omega)⟩
  dsimp only
  unfold sqTerm
  rw [← hj, weight_natCast]
  have hb := abs_latticeBox_natCast_le hp0 hp1 hA ht0 ht1 j n
  have hW : 0 < ((p : K) ^ 2) ^ j := pow_pos hQ0 _
  rw [abs_mul, abs_mul, abs_of_pos hW]
  calc ((p : K) ^ 2) ^ j * |latticeBox p t (j : ℤ) n| * |latticeBox p t (j : ℤ) n|
      ≤ ((p : K) ^ 2) ^ j * (A * A) * (A * A) :=
        mul_le_mul (mul_le_mul_of_nonneg_left hb hW.le) hb (abs_nonneg _) (by positivity)
    _ = ((p : K) ^ 2) ^ j * (A * A * (A * A)) := by ring
    _ ≤ η := hM₀ j (by omega)

/-- **A term at a fixed distance above the bottom of the window is window-small.** -/
theorem winSmall_bottom_term [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x) {p : Kˣ}
    (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K)) (ht1 : (t : K) ≤ 1)
    (r : ℤ) : WinSmall (fun M n => sqTerm p t (-(M : ℤ) + r) n) := by
  set Q := (p : K) ^ 2 with hQ
  have hQ0 : 0 < Q := by positivity
  have hQ1 : Q < 1 := by nlinarith
  obtain ⟨A, hA0, hA⟩ := exists_uniform_sum_bound hU hQ0 hQ1
  obtain ⟨c, hc0, hc⟩ := qPoch_uniform_lower hQ0 hQ1
  have hd0 : 0 < c * (1 - Q) := mul_pos hc0 (by linarith)
  have hd2 : 0 < (c * (1 - Q)) ^ 2 := pow_pos hd0 2
  intro η hη
  set B := (2 * A * (t : K) + 1) * (2 * A * (t : K) + 1) with hB
  have hB0 : 0 ≤ B := mul_self_nonneg _
  obtain ⟨J, hJ⟩ := exists_pow_mul_le_forall hQ0 hQ1 hB0 (mul_pos hd2 hη)
  refine ⟨J + r.natAbs + 1, fun M hM => ?_⟩
  obtain ⟨j, hj⟩ : ∃ j : ℕ, (j : ℤ) = (M : ℤ) - r - 1 := ⟨_, Int.toNat_of_nonneg (by omega)⟩
  obtain ⟨n₀, hn₀⟩ := neg_terms_le hU hp0 hp1 hA hc0.le hc ht0 ht1 one_pos (j + 1)
  refine ⟨n₀, fun n hn => ?_⟩
  have hb := hn₀ n hn j (by omega)
  have e : -(M : ℤ) + r = -((j : ℤ) + 1) := by omega
  have hQu : 0 < ((p ^ 2 : Kˣ) : K) := by rw [Units.val_pow_eq_pow_val]; positivity
  have h0 : 0 ≤ sqTerm p t (-(M : ℤ) + r) n := by
    unfold sqTerm; rw [mul_assoc]
    exact mul_nonneg (units_zpow_pos hQu _).le (mul_self_nonneg _)
  dsimp only
  rw [abs_of_nonneg h0]
  refine le_of_mul_le_mul_left ?_ hd2
  unfold sqTerm
  rw [e]
  calc (c * (1 - Q)) ^ 2 * ((((p ^ 2) ^ (-((j : ℤ) + 1)) : Kˣ) : K) *
        latticeBox p t (-((j : ℤ) + 1)) n * latticeBox p t (-((j : ℤ) + 1)) n)
      ≤ Q ^ (j + 1) * B := hb
    _ ≤ (c * (1 - Q)) ^ 2 * η := hJ (j + 1) (by omega)

/-! ## The norm over shifted windows -/

/-- **The norm over the window `[−M + m, M + m)` is `E_n(Q)²` up to a window-small error**, for
every shift `m ∈ ℤ`. -/
theorem winSmall_shifted_norm [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x) {p : Kˣ}
    (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K)) (ht1 : (t : K) ≤ 1)
    (m : ℤ) :
    WinSmall (fun M n => ∑ i ∈ range (2 * M), sqTerm p t (-(M : ℤ) + m + i) n -
      qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n * qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n) := by
  have hnorm : WinSmall (fun M n => winNorm p t M n -
      qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n * qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n) :=
    fun η hη => latticeBox_unit_normalization_cut hU hp0 hp1 ht0 ht1 hη
  have htop : ∀ m' : ℕ, WinSmall (fun M n => ∑ r ∈ range m', sqTerm p t ((M : ℤ) + r) n) :=
    fun m' => winSmall_sum hU m' (fun r _ => winSmall_top_term hU hp0 hp1 ht0 ht1 r)
  have hbot : ∀ m' : ℕ, WinSmall (fun M n => ∑ r ∈ range m', sqTerm p t (-(M : ℤ) + r) n) :=
    fun m' => winSmall_sum hU m' (fun r _ => winSmall_bottom_term hU hp0 hp1 ht0 ht1 r)
  rcases Int.eq_nat_or_neg m with ⟨m', rfl | rfl⟩
  · -- shift up by `m'`
    have h := (hnorm.add hU (htop m')).sub hU (hbot m')
    refine h.congr (fun M n => ?_)
    have hs := window_shift (fun k => sqTerm p t k n) (-(M : ℤ)) (2 * M) m'
    simp only at hs
    rw [hs, show -(M : ℤ) + ((2 * M : ℕ) : ℤ) = (M : ℤ) by push_cast; ring]
    unfold winNorm sqTerm
    ring
  · -- shift down by `m'`: shifting `[−M − m', M − m')` up by `m'` gives `[−M, M)`
    have htop' : WinSmall (fun M n => ∑ r ∈ range m', sqTerm p t ((M : ℤ) + ((r : ℤ) - m')) n) :=
      winSmall_sum hU m' (fun r _ => winSmall_top_term hU hp0 hp1 ht0 ht1 ((r : ℤ) - m'))
    have hbot' : WinSmall (fun M n => ∑ r ∈ range m', sqTerm p t (-(M : ℤ) + ((r : ℤ) - m')) n) :=
      winSmall_sum hU m' (fun r _ => winSmall_bottom_term hU hp0 hp1 ht0 ht1 ((r : ℤ) - m'))
    have h := (hnorm.sub hU htop').add hU hbot'
    refine h.congr (fun M n => ?_)
    have hs := window_shift (fun k => sqTerm p t k n) (-(M : ℤ) - m') (2 * M) m'
    have L1 : ∑ i ∈ range (2 * M), sqTerm p t (-(M : ℤ) - m' + m' + i) n = winNorm p t M n := by
      unfold winNorm; exact sum_congr rfl (fun i _ => by unfold sqTerm; congr 3 <;> ring)
    have L3 : ∑ r ∈ range m', sqTerm p t (-(M : ℤ) - m' + ((2 * M : ℕ) : ℤ) + r) n =
        ∑ r ∈ range m', sqTerm p t ((M : ℤ) + ((r : ℤ) - m')) n :=
      sum_congr rfl (fun r _ => by congr 1; push_cast; ring)
    have L4 : ∑ r ∈ range m', sqTerm p t (-(M : ℤ) - m' + r) n =
        ∑ r ∈ range m', sqTerm p t (-(M : ℤ) + ((r : ℤ) - m')) n :=
      sum_congr rfl (fun r _ => by congr 1; ring)
    simp only at hs
    rw [L1, L3, L4] at hs
    have L2 : ∑ i ∈ range (2 * M), sqTerm p t (-(M : ℤ) + -(m' : ℤ) + i) n =
        ∑ i ∈ range (2 * M), sqTerm p t (-(M : ℤ) - m' + i) n :=
      sum_congr rfl (fun i _ => by rw [← sub_eq_add_neg])
    rw [L2]
    linear_combination hs

/-! ## The kernel -/

/-- The unnormalised symmetric q-Hankel kernel `K(m, k) = p^{m+k} G_t(m + k)` at stage `n`. -/
def kernel (p t : Kˣ) (m k : ℤ) (n : ℕ) : K :=
  ((p ^ (m + k) : Kˣ) : K) * latticeBox p t (m + k) n

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem kernel_symm (p t : Kˣ) (m k : ℤ) (n : ℕ) : kernel p t m k n = kernel p t k m n := by
  unfold kernel; rw [add_comm]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem kernel_mul_kernel (p t : Kˣ) (m k s : ℤ) (n : ℕ) :
    kernel p t m k n * kernel p t k s n =
      ((p ^ (m + s) : Kˣ) : K) * ((((p ^ 2) ^ k : Kˣ) : K) * latticeBox p t (k + m) n *
        latticeBox p t (k + s) n) := by
  unfold kernel
  have e : ((p ^ (m + k) : Kˣ) : K) * ((p ^ (k + s) : Kˣ) : K) =
      ((p ^ (m + s) : Kˣ) : K) * (((p ^ 2) ^ k : Kˣ) : K) := by
    rw [← Units.val_mul, ← Units.val_mul]; congr 1; group
  rw [add_comm m k] at e ⊢
  linear_combination (latticeBox p t (k + m) n * latticeBox p t (k + s) n) * e

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem kernel_mul_kernel_self (p t : Kˣ) (m k : ℤ) (n : ℕ) :
    kernel p t m k n * kernel p t k m n = sqTerm p t (k + m) n := by
  rw [kernel_mul_kernel, sqTerm]
  have e : ((p ^ (m + m) : Kˣ) : K) * (((p ^ 2) ^ k : Kˣ) : K) = (((p ^ 2) ^ (k + m) : Kˣ) : K) := by
    rw [← Units.val_mul]; congr 1; group
  linear_combination (latticeBox p t (k + m) n * latticeBox p t (k + m) n) * e

/-! ## Kernel orthonormality on cuts -/

/-- **Kernel orthonormality on cuts:** `Σ_{k ∈ [−M, M)} K(m, k) K(k, s) − δ_{ms} E_n(Q)²` is
window-small. With `J = G / E(Q)` this is the cut form of `qhankel_kernel_orthonormal`. -/
theorem winSmall_kernel_orthonormal [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x) {p : Kˣ}
    (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K)) (ht1 : (t : K) ≤ 1)
    (m s : ℤ) :
    WinSmall (fun M n => ∑ i ∈ range (2 * M),
        kernel p t m (-(M : ℤ) + i) n * kernel p t (-(M : ℤ) + i) s n -
      if m = s then qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n *
        qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n else 0) := by
  by_cases hms : m = s
  · subst hms
    refine (winSmall_shifted_norm hU hp0 hp1 ht0 ht1 m).congr (fun M n => ?_)
    simp only [if_true]
    congr 1
    exact sum_congr rfl (fun i _ => by
      rw [kernel_mul_kernel_self]; congr 1; ring)
  · have horth : WinSmall (fun M n => ∑ i ∈ range (2 * M),
        (((p ^ 2) ^ (-(M : ℤ) + i) : Kˣ) : K) * latticeBox p t (-(M : ℤ) + i + m) n *
          latticeBox p t (-(M : ℤ) + i + s) n) :=
      fun η hη => latticeBox_orthogonality_cut' hU hp0 hp1 ht0 ht1 hms hη
    refine (horth.const_mul hU ((p ^ (m + s) : Kˣ) : K)).congr (fun M n => ?_)
    simp only [hms, if_false, sub_zero, mul_sum]
    exact sum_congr rfl (fun i _ => by rw [kernel_mul_kernel])

/-! ## Inversion and Plancherel on cuts -/

/-- The q-Hankel transform of a finitely supported `c` at stage `n`. -/
def transform (p t : Kˣ) (c : ℤ →₀ K) (k : ℤ) (n : ℕ) : K :=
  ∑ s ∈ c.support, kernel p t k s n * c s

/-- **q-Hankel inversion on cuts:** `Σ_{k ∈ [−M, M)} K(m, k) (ℋc)(k) − c(m) E_n(Q)²` is
window-small, the cut form of the inversion half of `qhankel_inversion_and_plancherel`. -/
theorem winSmall_inversion [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x) {p : Kˣ}
    (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K)) (ht1 : (t : K) ≤ 1)
    (c : ℤ →₀ K) (m : ℤ) :
    WinSmall (fun M n => ∑ i ∈ range (2 * M), kernel p t m (-(M : ℤ) + i) n *
        transform p t c (-(M : ℤ) + i) n -
      c m * (qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n *
        qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n)) := by
  have h := winSmall_finset_sum hU c.support (fun s _ =>
    (winSmall_kernel_orthonormal hU hp0 hp1 ht0 ht1 m s).const_mul hU (c s))
  refine h.congr (fun M n => ?_)
  set E2 := qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n * qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n
  have hδ : ∑ s ∈ c.support, c s * (if m = s then E2 else 0) = c m * E2 := by
    by_cases hm : m ∈ c.support
    · rw [sum_eq_single m]
      · simp
      · intro s _ hsm; simp [Ne.symm hsm]
      · intro hn; exact absurd hm hn
    · rw [Finsupp.notMem_support_iff.mp hm, zero_mul]
      exact sum_eq_zero (fun s hs => by
        have : m ≠ s := fun h => hm (h ▸ hs)
        simp [this])
  have hswap : ∑ i ∈ range (2 * M), kernel p t m (-(M : ℤ) + i) n *
      transform p t c (-(M : ℤ) + i) n =
      ∑ s ∈ c.support, c s * ∑ i ∈ range (2 * M),
        kernel p t m (-(M : ℤ) + i) n * kernel p t (-(M : ℤ) + i) s n := by
    unfold transform
    simp only [mul_sum]
    rw [sum_comm]
    exact sum_congr rfl (fun s _ => sum_congr rfl (fun i _ => by ring))
  rw [hswap, ← hδ, ← sum_sub_distrib]
  exact sum_congr rfl (fun s _ => by ring)

/-- **Plancherel on cuts:** `Σ_{k ∈ [−M, M)} (ℋc)(k)² − (Σ_s c(s)²) E_n(Q)²` is window-small. -/
theorem winSmall_plancherel [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x) {p : Kˣ}
    (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K)) (ht1 : (t : K) ≤ 1)
    (c : ℤ →₀ K) :
    WinSmall (fun M n => ∑ i ∈ range (2 * M), transform p t c (-(M : ℤ) + i) n *
        transform p t c (-(M : ℤ) + i) n -
      (∑ s ∈ c.support, c s * c s) * (qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n *
        qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n)) := by
  have h := winSmall_finset_sum hU c.support (fun m _ =>
    (winSmall_inversion hU hp0 hp1 ht0 ht1 c m).const_mul hU (c m))
  refine h.congr (fun M n => ?_)
  have hswap : ∑ i ∈ range (2 * M), transform p t c (-(M : ℤ) + i) n *
      transform p t c (-(M : ℤ) + i) n =
      ∑ m ∈ c.support, c m * ∑ i ∈ range (2 * M),
        kernel p t m (-(M : ℤ) + i) n * transform p t c (-(M : ℤ) + i) n := by
    have e : ∀ i : ℕ, transform p t c (-(M : ℤ) + i) n *
        transform p t c (-(M : ℤ) + i) n = ∑ m ∈ c.support,
          c m * (kernel p t m (-(M : ℤ) + i) n * transform p t c (-(M : ℤ) + i) n) := by
      intro i
      conv_lhs => rw [transform]
      rw [sum_mul]
      exact sum_congr rfl (fun m _ => by rw [kernel_symm]; unfold transform; ring)
    simp only [e, mul_sum]
    rw [sum_comm]
  rw [hswap, sum_mul, ← sum_sub_distrib]
  exact sum_congr rfl (fun m _ => by ring)

end QOU.Core.QHankelInversionCut
