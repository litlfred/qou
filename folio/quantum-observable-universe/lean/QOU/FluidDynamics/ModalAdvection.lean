/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.Antidiag.Prod
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic

/-!
# The stated `L²` bound on the advection fails in the Fourier model

Velocities are finite sums of modes `v_k`, `k` an integer, and the advection is
`B(v)_m = ∑_{k + l = m} w_k v_k v_l` with increasing weights `w` (the balanced `q`-integers in
the `q`-Fourier model).

* `ladyzhenskaya_fails`: no constant `C` gives `‖B(v)‖² ≤ C ‖v‖² ‖Dv‖²`.
* `enstrophy_rate_bound_fails`: no constant `C` gives `dΩ/dt ≤ (C ‖v‖² / ν - ν) Ω`.

Over an ordered commutative ring; the inverses that occur are given.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ModalAdvection

open Finset

section Defs
variable {K : Type*} [CommRing K]

/-- The `m`-th mode of the advection `v · D v`: `∑_{k + l = m} w_k v_k v_l`. -/
def adv (w v : ℕ → K) (m : ℕ) : K :=
  ∑ p ∈ antidiagonal m, w p.1 * v p.1 * v p.2

/-- Energy of the first `R` modes. -/
def energy (v : ℕ → K) (R : ℕ) : K := ∑ k ∈ range R, v k ^ 2

/-- Enstrophy of the first `R` modes. -/
def enstrophy (w v : ℕ → K) (R : ℕ) : K := ∑ k ∈ range R, (w k * v k) ^ 2

/-- Squared norm of the Laplacian on the first `R` modes. -/
def palinstrophy (w v : ℕ → K) (R : ℕ) : K := ∑ k ∈ range R, (w k ^ 2 * v k) ^ 2

/-- Squared norm of the advection on the first `R` modes. -/
def advSq (w v : ℕ → K) (R : ℕ) : K := ∑ m ∈ range R, adv w v m ^ 2

/-- The pairing of the advection with the Laplacian, `∑ w_m² v_m B(v)_m`. -/
def stretching (w v : ℕ → K) (R : ℕ) : K :=
  ∑ m ∈ range R, w m ^ 2 * v m * adv w v m

/-- The rate `dΩ/dt = ∑ 2 w_m² v_m v_m'` of the enstrophy along
`v_m' = -B(v)_m - ν w_m² v_m`. -/
def enstrophyRate (w v : ℕ → K) (ν : K) (R : ℕ) : K :=
  ∑ m ∈ range R, 2 * (w m ^ 2 * v m) * (-adv w v m - ν * (w m ^ 2 * v m))

theorem enstrophyRate_eq (w v : ℕ → K) (ν : K) (R : ℕ) :
    enstrophyRate w v ν R = -2 * stretching w v R - 2 * ν * palinstrophy w v R := by
  simp only [enstrophyRate, stretching, palinstrophy, mul_sum, ← sum_sub_distrib]
  exact sum_congr rfl fun m _ => by ring

theorem adv_smul (w v : ℕ → K) (c : K) (m : ℕ) :
    adv w (fun k => c * v k) m = c ^ 2 * adv w v m := by
  simp only [adv, mul_sum]
  exact sum_congr rfl fun p _ => by ring

theorem energy_smul (v : ℕ → K) (c : K) (R : ℕ) :
    energy (fun k => c * v k) R = c ^ 2 * energy v R := by
  simp only [energy, mul_sum]; exact sum_congr rfl fun p _ => by ring

theorem enstrophy_smul (w v : ℕ → K) (c : K) (R : ℕ) :
    enstrophy w (fun k => c * v k) R = c ^ 2 * enstrophy w v R := by
  simp only [enstrophy, mul_sum]; exact sum_congr rfl fun p _ => by ring

theorem palinstrophy_smul (w v : ℕ → K) (c : K) (R : ℕ) :
    palinstrophy w (fun k => c * v k) R = c ^ 2 * palinstrophy w v R := by
  simp only [palinstrophy, mul_sum]; exact sum_congr rfl fun p _ => by ring

theorem stretching_smul (w v : ℕ → K) (c : K) (R : ℕ) :
    stretching w (fun k => c * v k) R = c ^ 3 * stretching w v R := by
  simp only [stretching, mul_sum, adv_smul]; exact sum_congr rfl fun p _ => by ring

end Defs

section Ordered
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The three-block velocity, where `i k` is the inverse of the weight `w k`: `1` on
`[0, 2n)`, `a i_k` on `[2n, 3n)`, and `a b i_k²` from `3n` on, with `a = w_{2n}` and
`b = w_{3n}`. -/
def blocks (w i : ℕ → K) (n k : ℕ) : K :=
  if k < 2 * n then 1 else if k < 3 * n then w (2 * n) * i k
  else w (2 * n) * w (3 * n) * i k ^ 2

variable {w i : ℕ → K}

/-- The hypotheses on the weights: `w` is monotone, `w 0 ≥ 0`, and `w k` is positive with
inverse `i k` for `k ≥ 1`. The balanced quantum integers `[k]_q`, `q > 0`, satisfy them over
an ordered field. -/
structure Weights (w i : ℕ → K) : Prop where
  mono : Monotone w
  zero : 0 ≤ w 0
  one : 0 < w 1
  inv : ∀ k, 1 ≤ k → w k * i k = 1

namespace Weights

variable (h : Weights w i)
include h

theorem pos {k : ℕ} (hk : 1 ≤ k) : 0 < w k := h.one.trans_le (h.mono hk)

theorem nonneg (k : ℕ) : 0 ≤ w k := h.zero.trans (h.mono (Nat.zero_le k))

theorem inv_pos {k : ℕ} (hk : 1 ≤ k) : 0 < i k :=
  pos_of_mul_pos_right (by rw [h.inv k hk]; exact one_pos) (h.pos hk).le

theorem mul_inv_le_one {j k : ℕ} (hj : j ≤ k) (hk : 1 ≤ k) : w j * i k ≤ 1 := by
  rw [← h.inv k hk]; exact mul_le_mul_of_nonneg_right (h.mono hj) (h.inv_pos hk).le

theorem blocks_nonneg {n : ℕ} (hn : 1 ≤ n) (k : ℕ) : 0 ≤ blocks w i n k := by
  have ha := h.pos (k := 2 * n) (by omega)
  have hb := h.pos (k := 3 * n) (by omega)
  unfold blocks
  split_ifs with h1 h2
  · exact zero_le_one
  · have := h.inv_pos (k := k) (by omega); positivity
  · have := h.inv_pos (k := k) (by omega); positivity

theorem blocks_le_one {n : ℕ} (hn : 1 ≤ n) (k : ℕ) : blocks w i n k ≤ 1 := by
  have ha := h.pos (k := 2 * n) (by omega)
  have hb := h.pos (k := 3 * n) (by omega)
  unfold blocks
  split_ifs with h1 h2
  · exact le_rfl
  · exact h.mul_inv_le_one (by omega) (by omega)
  · have hi := h.inv_pos (k := k) (by omega)
    calc w (2 * n) * w (3 * n) * i k ^ 2 = (w (2 * n) * i k) * (w (3 * n) * i k) := by ring
      _ ≤ 1 * 1 := mul_le_mul (h.mul_inv_le_one (by omega) (by omega))
          (h.mul_inv_le_one (by omega) (by omega)) (by positivity) zero_le_one
      _ = 1 := one_mul 1

theorem grad_blocks_le {n : ℕ} (hn : 1 ≤ n) (k : ℕ) : w k * blocks w i n k ≤ w (2 * n) := by
  have ha := h.pos (k := 2 * n) (by omega)
  unfold blocks
  split_ifs with h1 h2
  · rw [mul_one]; exact h.mono h1.le
  · rw [mul_left_comm, h.inv k (by omega), mul_one]
  · calc w k * (w (2 * n) * w (3 * n) * i k ^ 2)
        = w (2 * n) * (w (3 * n) * i k) * (w k * i k) := by ring
      _ = w (2 * n) * (w (3 * n) * i k) := by rw [h.inv k (by omega), mul_one]
      _ ≤ _ := mul_le_of_le_one_right ha.le (h.mul_inv_le_one (by omega) (by omega))

theorem lap_blocks_le {n : ℕ} (hn : 1 ≤ n) (k : ℕ) :
    w k ^ 2 * blocks w i n k ≤ w (2 * n) * w (3 * n) := by
  have hb := h.pos (k := 3 * n) (by omega)
  by_cases h1 : k < 3 * n
  · calc w k ^ 2 * blocks w i n k = w k * (w k * blocks w i n k) := by ring
      _ ≤ w (3 * n) * w (2 * n) :=
        mul_le_mul (h.mono h1.le) (h.grad_blocks_le hn k)
          (mul_nonneg (h.nonneg k) (h.blocks_nonneg hn k)) hb.le
      _ = _ := mul_comm _ _
  · unfold blocks
    rw [ite_eq_right (by omega), ite_eq_right h1]
    calc w k ^ 2 * (w (2 * n) * w (3 * n) * i k ^ 2)
        = w (2 * n) * w (3 * n) * (w k * i k) ^ 2 := by ring
      _ ≤ _ := by rw [h.inv k (by omega), one_pow, mul_one]

/-- On the top block each advection mode receives `n` equal contributions. -/
theorem adv_blocks_ge {n m : ℕ} (hn : 1 ≤ n) (hm : 3 * n ≤ m) (hm' : m < 4 * n) :
    (n : K) * w (2 * n) ≤ adv w (blocks w i n) m := by
  have hsub : (Ico (2 * n) (3 * n)).image (fun k => (k, m - k)) ⊆ antidiagonal m := by
    intro p hp
    obtain ⟨k, hk, rfl⟩ := mem_image.1 hp
    rw [mem_Ico] at hk
    exact mem_antidiagonal.2 (by simp only; omega)
  refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg hsub fun p _ _ =>
    mul_nonneg (mul_nonneg (h.nonneg _) (h.blocks_nonneg hn _)) (h.blocks_nonneg hn _))
  rw [sum_image (fun a _ b _ h => (Prod.mk.inj h).1)]
  have : ∀ k ∈ Ico (2 * n) (3 * n),
      w k * blocks w i n k * blocks w i n (m - k) = w (2 * n) := by
    intro k hk
    rw [mem_Ico] at hk
    have e1 : blocks w i n k = w (2 * n) * i k := by
      unfold blocks; rw [ite_eq_right (by omega), ite_eq_left hk.2]
    have e2 : blocks w i n (m - k) = 1 := by unfold blocks; rw [ite_eq_left (by omega)]
    rw [e1, e2, mul_one, mul_left_comm, h.inv k (by omega), mul_one]
  rw [sum_congr rfl this, sum_const, Nat.card_Ico, nsmul_eq_mul,
    show 3 * n - 2 * n = n by omega]

theorem stretching_blocks_ge {n : ℕ} (hn : 1 ≤ n) :
    (n : K) ^ 2 * (w (2 * n) * (w (2 * n) * w (3 * n)))
      ≤ stretching w (blocks w i n) (4 * n) := by
  have hnn : ∀ m, 0 ≤ w m ^ 2 * blocks w i n m * adv w (blocks w i n) m := fun m =>
    mul_nonneg (mul_nonneg (sq_nonneg _) (h.blocks_nonneg hn _))
      (sum_nonneg fun p _ => mul_nonneg
        (mul_nonneg (h.nonneg _) (h.blocks_nonneg hn _)) (h.blocks_nonneg hn _))
  have hsub : Ico (3 * n) (4 * n) ⊆ range (4 * n) := by
    intro k hk; rw [mem_Ico] at hk; exact mem_range.2 hk.2
  refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg hsub fun m _ _ => hnn m)
  have ha := h.pos (k := 2 * n) (by omega)
  have hb := h.pos (k := 3 * n) (by omega)
  have : ∀ m ∈ Ico (3 * n) (4 * n),
      w (2 * n) * w (3 * n) * ((n : K) * w (2 * n))
        ≤ w m ^ 2 * blocks w i n m * adv w (blocks w i n) m := by
    intro m hm
    rw [mem_Ico] at hm
    have e : w m ^ 2 * blocks w i n m = w (2 * n) * w (3 * n) := by
      unfold blocks
      rw [ite_eq_right (by omega), ite_eq_right (by omega)]
      calc w m ^ 2 * (w (2 * n) * w (3 * n) * i m ^ 2)
          = w (2 * n) * w (3 * n) * (w m * i m) ^ 2 := by ring
        _ = _ := by rw [h.inv m (by omega), one_pow, mul_one]
    rw [e]
    exact mul_le_mul_of_nonneg_left (h.adv_blocks_ge hn hm.1 hm.2) (by positivity)
  refine le_trans (le_of_eq ?_) (sum_le_sum this)
  rw [sum_const, Nat.card_Ico, nsmul_eq_mul, show 4 * n - 3 * n = n by omega]
  ring

omit h in
theorem sum_sq_le {f : ℕ → K} {c : K} (hf : ∀ k, 0 ≤ f k) (hc : ∀ k, f k ≤ c) (R : ℕ) :
    ∑ k ∈ range R, f k ^ 2 ≤ R * c ^ 2 := by
  calc ∑ k ∈ range R, f k ^ 2 ≤ ∑ _k ∈ range R, c ^ 2 :=
        sum_le_sum fun k _ => pow_le_pow_left₀ (hf k) (hc k) 2
    _ = _ := by rw [sum_const, card_range, nsmul_eq_mul]

theorem energy_blocks_le {n : ℕ} (hn : 1 ≤ n) : energy (blocks w i n) (4 * n) ≤ 4 * n := by
  have := sum_sq_le (h.blocks_nonneg hn) (h.blocks_le_one hn) (4 * n)
  push_cast at this; rwa [one_pow, mul_one] at this

theorem enstrophy_blocks_le {n : ℕ} (hn : 1 ≤ n) :
    enstrophy w (blocks w i n) (4 * n) ≤ 4 * n * w (2 * n) ^ 2 := by
  have := sum_sq_le (fun k => mul_nonneg (h.nonneg k) (h.blocks_nonneg hn k))
    (h.grad_blocks_le hn) (4 * n)
  push_cast at this; exact this

theorem palinstrophy_blocks_le {n : ℕ} (hn : 1 ≤ n) :
    palinstrophy w (blocks w i n) (4 * n) ≤ 4 * n * (w (2 * n) * w (3 * n)) ^ 2 := by
  have := sum_sq_le (fun k => mul_nonneg (sq_nonneg (w k)) (h.blocks_nonneg hn k))
    (h.lap_blocks_le hn) (4 * n)
  push_cast at this; exact this

end Weights

theorem energy_nonneg (v : ℕ → K) (R : ℕ) : 0 ≤ energy v R := sum_nonneg fun _ _ => sq_nonneg _

theorem enstrophy_nonneg (w v : ℕ → K) (R : ℕ) : 0 ≤ enstrophy w v R :=
  sum_nonneg fun _ _ => sq_nonneg _

/-- **The bound `‖B(v)‖ ≤ C ‖v‖ ‖Dv‖` fails for every `C`.** -/
theorem ladyzhenskaya_fails (h : Weights w i) (C : ℕ) :
    ∃ (R : ℕ) (v : ℕ → K), (C : K) * (energy v R * enstrophy w v R) < advSq w v R := by
  set n := 64 * C + 1 with hn'
  have hn : 1 ≤ n := by omega
  have ha := h.pos (k := 2 * n) (by omega)
  have hb := h.pos (k := 3 * n) (by omega)
  have hnK : (0 : K) < n := by exact_mod_cast hn
  have hS := h.stretching_blocks_ge hn
  have hE := h.energy_blocks_le hn
  have hO := h.enstrophy_blocks_le hn
  have hD := h.palinstrophy_blocks_le hn
  refine ⟨4 * n, blocks w i n, ?_⟩
  set P := palinstrophy w (blocks w i n) (4 * n)
  have hP : 0 ≤ P := sum_nonneg fun _ _ => sq_nonneg _
  have hE0 := energy_nonneg (blocks w i n) (4 * n)
  have hO0 := enstrophy_nonneg w (blocks w i n) (4 * n)
  have cs : stretching w (blocks w i n) (4 * n) ^ 2 ≤ P * advSq w (blocks w i n) (4 * n) := by
    simpa [stretching, P, palinstrophy, advSq] using
      sum_mul_sq_le_sq_mul_sq (range (4 * n)) (fun m => w m ^ 2 * blocks w i n m)
        (adv w (blocks w i n))
  refine lt_of_mul_lt_mul_left (a := P) ?_ hP
  calc P * (C * (energy (blocks w i n) (4 * n) * enstrophy w (blocks w i n) (4 * n)))
      ≤ 4 * n * (w (2 * n) * w (3 * n)) ^ 2 * (C * (4 * n * (4 * n * w (2 * n) ^ 2))) := by
        gcongr
    _ = (64 * C : K) * (n ^ 3 * (w (2 * n) * (w (2 * n) * w (3 * n))) ^ 2) := by ring
    _ < n * (n ^ 3 * (w (2 * n) * (w (2 * n) * w (3 * n))) ^ 2) := by
        refine mul_lt_mul_of_pos_right ?_ (by positivity)
        rw [hn']; push_cast; linarith
    _ = ((n : K) ^ 2 * (w (2 * n) * (w (2 * n) * w (3 * n)))) ^ 2 := by ring
    _ ≤ stretching w (blocks w i n) (4 * n) ^ 2 := pow_le_pow_left₀ (by positivity) hS 2
    _ ≤ _ := cs

/-- **The enstrophy bound fails.** Let `ν > 0` have the inverse `μ`, and let `κ` be the
inverse of `16 (C + 1)`. There is a velocity with finitely many modes at which
`dΩ/dt > (C ‖v‖² μ - ν) Ω`. -/
theorem enstrophy_rate_bound_fails (h : Weights w i) {ν μ : K} (hν : 0 < ν) (hμ : ν * μ = 1)
    (C : ℕ) {κ : K} (hκ : 16 * ((C : K) + 1) * κ = 1) :
    ∃ (R : ℕ) (v : ℕ → K),
      ((C : K) * energy v R * μ - ν) * enstrophy w v R < enstrophyRate w v ν R := by
  set n := 128 * (C + 1) + 1 with hn'
  have hn : 1 ≤ n := by omega
  have ha := h.pos (k := 2 * n) (by omega)
  have hb := h.pos (k := 3 * n) (by omega)
  have hnK : (0 : K) < n := by exact_mod_cast hn
  have hC : (0 : K) ≤ C := Nat.cast_nonneg C
  have hμ0 : 0 < μ := pos_of_mul_pos_right (by rw [hμ]; exact one_pos) hν.le
  have hκ0 : 0 < κ := pos_of_mul_pos_right (by rw [hκ]; exact one_pos) (by positivity)
  have hS := h.stretching_blocks_ge hn
  have hE := h.energy_blocks_le hn
  have hO := h.enstrophy_blocks_le hn
  have hD := h.palinstrophy_blocks_le hn
  have hE0 := energy_nonneg (blocks w i n) (4 * n)
  have hO0 := enstrophy_nonneg w (blocks w i n) (4 * n)
  set a := w (2 * n)
  set b := w (3 * n)
  set c : K := κ * ν * b with hc
  have hc0 : 0 < c := by positivity
  refine ⟨4 * n, fun k => -c * blocks w i n k, ?_⟩
  rw [enstrophyRate_eq, energy_smul, enstrophy_smul, palinstrophy_smul, stretching_smul]
  set E := energy (blocks w i n) (4 * n)
  set O := enstrophy w (blocks w i n) (4 * n)
  set D := palinstrophy w (blocks w i n) (4 * n)
  set S := stretching w (blocks w i n) (4 * n)
  have t1 : (C : K) * (c ^ 2 * E) * μ * O ≤ C * (c ^ 2 * (4 * n)) * μ * (4 * n * a ^ 2) := by
    gcongr
  have t2 : c * (n ^ 2 * (a * (a * b))) ≤ c * S := by gcongr
  have t3 : ν * D ≤ ν * (4 * n * (a * b) ^ 2) := by gcongr
  have e1 : C * (c ^ 2 * (4 * n)) * μ * (4 * n * a ^ 2)
      = (16 * C * κ) * (κ * n) * (n * ν * (a * b) ^ 2) := by
    rw [hc]; linear_combination (16 * C * κ ^ 2 * ν * b ^ 2 * n ^ 2 * a ^ 2) * hμ
  have e2 : c * (n ^ 2 * (a * (a * b))) = (κ * n) * (n * ν * (a * b) ^ 2) := by rw [hc]; ring
  have k1 : 16 * C * κ ≤ 1 := by
    have e : 16 * (C : K) * κ = 1 - 16 * κ := by linear_combination hκ
    rw [e]; linarith
  have k2 : 8 < κ * n := by
    have : κ * n = 8 + κ := by rw [hn']; push_cast; linear_combination 8 * hκ
    linarith
  have hX : 0 < n * ν * (a * b) ^ 2 := by positivity
  have f1 : (16 * C * κ) * (κ * n) * (n * ν * (a * b) ^ 2)
      ≤ (κ * n) * (n * ν * (a * b) ^ 2) := by
    have h0 : 0 ≤ (κ * n) * (n * ν * (a * b) ^ 2) := by positivity
    calc _ = (16 * C * κ) * ((κ * n) * (n * ν * (a * b) ^ 2)) := mul_assoc _ _ _
      _ ≤ 1 * ((κ * n) * (n * ν * (a * b) ^ 2)) := mul_le_mul_of_nonneg_right k1 h0
      _ = _ := one_mul _
  have f2 : 8 * (n * ν * (a * b) ^ 2) < (κ * n) * (n * ν * (a * b) ^ 2) :=
    mul_lt_mul_of_pos_right k2 hX
  have f3 : 0 ≤ ν * O := by positivity
  have key : 0 < 2 * (c * S) - 2 * (ν * D) - (C * (c ^ 2 * E) * μ * O - ν * O) := by
    have e3 : ν * (4 * n * (a * b) ^ 2) = 4 * (n * ν * (a * b) ^ 2) := by ring
    linarith
  have := mul_pos (pow_pos hc0 2) key
  linear_combination this

end Ordered

end QOU.FluidDynamics.ModalAdvection
