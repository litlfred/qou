import QOU.FluidDynamics.q_ns_qlegendre_norm

/-!
# QOU.FluidDynamics.q_ns_qlegendre_recurrence — the three-term recurrence and the `m = 1` row

Bean `qou-q3dc` (q-NS Part A, `conj:regularity-breakdown`). Audit
`docs/audits/2026-12-04-qns-triple-product-positivity.md`.

On the Cartan block `K[ζ]` of `O_q(SU(2))`, `ζ = βγ`, the monic little q-Legendre polynomials
`P_n = mp q n` (`q_ns_qlegendre_norm`) are the monic eigenpolynomials of the q-Casimir. This file
proves their three-term recurrence in `ζ`, with both coefficients in closed form, and the first
row of the triple-product positivity.

## Results (over a field `K`, `q : Kˣ`, `P = q²` not a root of unity)

* `haar_nondegenerate`: a polynomial of degree `< n` that is Haar-orthogonal to every polynomial
  of degree `< n` is zero.
* `X_mul_mp_zero`, `X_mul_mp_succ`: **the three-term recurrence**
  `ζ P_0 = P_1 + b_0 P_0` and `ζ P_{n+1} = P_{n+2} + b_{n+1} P_{n+1} + c_n P_n`, where
  `b_n = tb n − tb (n+1)`, `tb n` is the coefficient of `ζ^{n−1}` in `P_n` (`tb 0 = 0`), and
  `c_n = nf(P, P^n) = H_{n+1}/H_n` is the norm ratio of `q_ns_qlegendre_norm`.
* `tb_eq`: `tb n = q (Pⁿ − 1)/((P − 1)(Pⁿ + 1))`, hence
  `b_n = −2 q Pⁿ / ((Pⁿ + 1)(P^{n+1} + 1))` (`bco_eq`, when `Pⁿ + 1, P^{n+1} + 1 ≠ 0`).
* `mp_one_mul`: the `m = 1` linearisation
  `P_1 P_{n+1} = P_{n+2} + (b_{n+1} − b_0) P_{n+1} + c_n P_n`.

Over an ordered field with `0 < q` and `q² ≠ 1`:

* `bco_sub_bco_zero_nonneg`: `b_n − b_0 = q (Pⁿ − 1)(P^{n+1} − 1)/((P + 1)(Pⁿ + 1)(P^{n+1} + 1)) ≥ 0`.
* `haar_triple_one_nonneg`: **the `m = 1` row**, `h(P_k · P_1 · P_n) ≥ 0` for all `k, n`.

## Literature

Koekoek–Swarttouw §3.12.4 (little q-Jacobi recurrence, here at `a = b = 1` in base `q⁻²`,
variable `−qζ`). Askey's linearisation criterion needs non-decreasing diagonal and off-diagonal
coefficients of the orthonormal recurrence. Here the diagonal `b_n` increases, but the
off-diagonal `√c_n` decreases like `q^{−2n}`, so Askey's criterion does not apply beyond `m = 1`.
The sign of `b_n` plays no role (a shift of `ζ` does not change the linearisation coefficients).
The general row is `q_ns_triple_product_positivity`.

No empirical value enters any proof. Sorry-free.
-/

namespace QOU.FluidDynamics.QLegendreRecurrence

open Polynomial Finset
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.QLegendreNorm

variable {K : Type*} [Field K] (q : Kˣ)

local notation "PP" => ((q : K) * q)

/-- The coefficient of `ζ^{n−1}` in the monic `P_n` (zero for `n = 0`). -/
noncomputable def tb : ℕ → K
  | 0 => 0
  | n + 1 => (mp q (n + 1)).coeff n

/-- The diagonal coefficient `b_n = tb n − tb (n + 1)` of the monic recurrence. -/
noncomputable def bco (n : ℕ) : K := tb q n - tb q (n + 1)

variable (hp : ∀ m : ℕ, ((q : K) * q) ^ (m + 1) ≠ 1)
include hp

/-! ## Nondegeneracy -/

theorem nf_ne_zero (k : ℕ) : nf PP (PP ^ k) ≠ 0 := by
  have hP := P_ne_zero q
  have hz : PP ^ k ≠ 0 := pow_ne_zero _ hP
  have a1 : PP * PP ^ k - 1 ≠ 0 := by
    have := pw_ne q hp k 1 1 (by omega); rwa [pow_one, pow_one] at this
  have a2 : PP * (PP ^ k) ^ 2 - 1 ≠ 0 := by
    have := pw_ne q hp k 1 2 (by omega); rwa [pow_one] at this
  have a3 := pw_ne q hp k 2 2 (by omega)
  have a4 := pw_ne q hp k 3 2 (by omega)
  unfold nf
  exact div_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hP) (pow_ne_zero _ hz))
    (pow_ne_zero _ a1)) (mul_ne_zero (mul_ne_zero a2 (pow_ne_zero _ a3)) a4)

theorem H_ne_zero (n : ℕ) : H q n ≠ 0 := by
  rw [H_eq_prod q hp]
  exact prod_ne_zero_iff.mpr fun k _ => nf_ne_zero q hp k

/-- **Nondegeneracy of the Haar pairing on `K[ζ]`.** -/
theorem haar_nondegenerate (n : ℕ) {S : K[X]} (hS : S ∈ degreeLT K n)
    (h : ∀ Q ∈ degreeLT K n, haarState q (ev q S * ev q Q) = 0) : S = 0 := by
  induction n with
  | zero => exact eq_zero_of_mem_degreeLT_zero hS
  | succ n ih =>
    have e := haar_mp_mul_top q hp hS
    rw [haar_comm, h _ (mp_mem q n)] at e
    have hc : S.coeff n = 0 := by
      rcases mul_eq_zero.mp e.symm with h0 | h0
      · exact h0
      · exact absurd h0 (H_ne_zero q hp n)
    have hS' : S ∈ degreeLT K n := by
      rw [mem_degreeLT, degree_lt_iff_coeff_zero]
      intro m hm
      have hm' : n ≤ m := by exact_mod_cast hm
      rcases Nat.lt_or_ge n m with h1 | h1
      · exact coeff_eq_zero_of_mem hS h1
      · rw [show m = n by omega]; exact hc
    exact ih hS' fun Q hQ => h Q (mem_of_le hQ (Nat.le_succ n))

/-! ## The recurrence -/

omit hp in
theorem X_mul_mem {n : ℕ} {P : K[X]} (hP : P ∈ degreeLT K n) : X * P ∈ degreeLT K (n + 1) := by
  rw [mem_degreeLT, degree_lt_iff_coeff_zero]
  intro m hm
  have hm' : n + 1 ≤ m := by exact_mod_cast hm
  obtain ⟨t, rfl⟩ : ∃ t, m = t + 1 := ⟨m - 1, by omega⟩
  rw [coeff_X_mul]; exact coeff_eq_zero_of_mem hP (by omega)

/-- `ζ P_0 = P_1 + b_0 P_0`. -/
theorem X_mul_mp_zero : X * mp q 0 = mp q 1 + C (bco q 0) * mp q 0 := by
  rw [H_zero_aux, mul_one, mul_one, bco, tb, tb, zero_sub]
  ext i
  rcases i with _ | _ | i
  · simp
  · simp [mp_coeff_self q hp 1]
  · simp only [coeff_X, coeff_add, coeff_C]
    rw [coeff_eq_zero_of_mem (mp_mem q 1) (by omega)]
    simp

/-- **The three-term recurrence.**
`ζ P_{n+1} = P_{n+2} + b_{n+1} P_{n+1} + c_n P_n`, with `c_n = nf(P, Pⁿ) = H_{n+1}/H_n`. -/
theorem X_mul_mp_succ (n : ℕ) :
    X * mp q (n + 1) =
      mp q (n + 2) + C (bco q (n + 1)) * mp q (n + 1) + C (nf PP (PP ^ n)) * mp q n := by
  set b := bco q (n + 1)
  have hb : b = (mp q (n + 1)).coeff n - (mp q (n + 2)).coeff (n + 1) := rfl
  -- the bracket of `H_succ` equals `nf`
  have hbr : (X * mp q (n + 1)).coeff n - (mp q (n + 2)).coeff n -
      ((mp q (n + 1)).coeff n - (mp q (n + 2)).coeff (n + 1)) * (mp q (n + 1)).coeff n =
      nf PP (PP ^ n) := by
    have e1 := H_succ q hp n
    rw [step_factor q hp n] at e1
    exact (mul_right_cancel₀ (H_ne_zero q hp n) e1).symm
  set R := X * mp q (n + 1) - mp q (n + 2) - b • mp q (n + 1) - nf PP (PP ^ n) • mp q n
  suffices hR : R = 0 by
    simp only [R, smul_eq_C_mul] at hR
    linear_combination hR
  have hRmem : R ∈ degreeLT K n := by
    rw [mem_degreeLT, degree_lt_iff_coeff_zero]
    intro m hm
    have hm' : n ≤ m := by exact_mod_cast hm
    simp only [R, coeff_sub, coeff_smul, smul_eq_mul]
    rcases Nat.lt_or_ge (n + 2) m with h | h
    · obtain ⟨t, rfl⟩ : ∃ t, m = t + 1 := ⟨m - 1, by omega⟩
      rw [coeff_X_mul, coeff_eq_zero_of_mem (mp_mem q _) (by omega : n + 1 + 1 ≤ t),
        coeff_eq_zero_of_mem (mp_mem q _) (by omega : n + 2 + 1 ≤ t + 1),
        coeff_eq_zero_of_mem (mp_mem q _) (by omega : n + 1 + 1 ≤ t + 1),
        coeff_eq_zero_of_mem (mp_mem q n) (by omega : n + 1 ≤ t + 1)]
      ring
    · rcases (show m = n ∨ m = n + 1 ∨ m = n + 2 by omega) with rfl | rfl | rfl
      · rw [mp_coeff_self q hp, ← hbr, ← hb]; ring
      · rw [coeff_X_mul, mp_coeff_self q hp, coeff_eq_zero_of_mem (mp_mem q n) le_rfl, hb]
        ring
      · rw [show n + 2 = (n + 1) + 1 by rfl, coeff_X_mul, mp_coeff_self q hp,
          mp_coeff_self q hp, coeff_eq_zero_of_mem (mp_mem q _) (le_refl (n + 1 + 1)),
          coeff_eq_zero_of_mem (mp_mem q n) (by omega : n + 1 ≤ n + 1 + 1)]
        ring
  refine haar_nondegenerate q hp n hRmem fun Q hQ => ?_
  have t1 : haarState q (ev q (X * mp q (n + 1)) * ev q Q) = 0 := by
    rw [← map_mul, show X * mp q (n + 1) * Q = mp q (n + 1) * (X * Q) by ring, map_mul]
    exact haar_mp_mul_eq_zero q hp (X_mul_mem hQ)
  have t2 : haarState q (ev q (mp q (n + 2)) * ev q Q) = 0 :=
    haar_mp_mul_eq_zero q hp (mem_of_le hQ (by omega))
  have t3 : haarState q (ev q (mp q (n + 1)) * ev q Q) = 0 :=
    haar_mp_mul_eq_zero q hp (mem_of_le hQ (by omega))
  have t4 : haarState q (ev q (mp q n) * ev q Q) = 0 := haar_mp_mul_eq_zero q hp hQ
  simp only [R, map_sub, map_smul, sub_mul, smul_mul_assoc, t1, t2, t3, t4, smul_zero,
    sub_zero]

/-! ## Closed forms -/

/-- `tb n = q (Pⁿ − 1)/((P − 1)(Pⁿ + 1))`. -/
theorem tb_eq (n : ℕ) : tb q n = q * ((PP ^ n - 1) / ((PP - 1) * (PP ^ n + 1))) := by
  rcases n with _ | n
  · simp [tb]
  · rw [tb, D_eq q hp n, dx]
    congr 1
    have h1 := hp1 q hp
    have a1 : PP * PP ^ n - 1 ≠ 0 := by
      have := pw_ne q hp n 1 1 (by omega); rwa [pow_one, pow_one] at this
    have a2 := pw_ne q hp n 2 2 (by omega)
    have hs : PP ^ 2 * (PP ^ n) ^ 2 - 1 = (PP * PP ^ n - 1) * (PP * PP ^ n + 1) := by ring
    have a3 : PP * PP ^ n + 1 ≠ 0 := by
      intro h0; apply a2; rw [hs, h0, mul_zero]
    rw [show PP ^ (n + 1) = PP * PP ^ n from pow_succ' _ _,
      div_eq_div_iff (mul_ne_zero h1 a2) (mul_ne_zero h1 a3)]
    ring

/-- `b_n = −2 q Pⁿ / ((Pⁿ + 1)(P^{n+1} + 1))`. -/
theorem bco_eq (n : ℕ) (h1 : PP ^ n + 1 ≠ 0) (h2 : PP ^ (n + 1) + 1 ≠ 0) :
    bco q n = -(2 * q * PP ^ n) / ((PP ^ n + 1) * (PP ^ (n + 1) + 1)) := by
  have hP1 := hp1 q hp
  rw [bco, tb_eq q hp, tb_eq q hp, pow_succ]
  rw [pow_succ] at h2
  generalize PP ^ n = z at h1 h2 ⊢
  generalize (q : K) * q = P at hP1 h1 h2 ⊢
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination ((q : K)*(z^2*P*(z + 1)⁻¹*(P - 1)⁻¹*(z * P + 1)⁻¹ + z*P*(z
      + 1)⁻¹*(P - 1)⁻¹*(z * P + 1)⁻¹ + z*P*(P - 1)⁻¹*(z * P + 1)⁻¹ - z*(z + 1)⁻¹*(P - 1)⁻¹*(z * P
      + 1)⁻¹ - z*(z + 1)⁻¹*(P - 1)⁻¹ - 2*z*(z + 1)⁻¹*(z * P + 1)⁻¹ - (z + 1)⁻¹*(P - 1)⁻¹*(z * P
      + 1)⁻¹ + (z + 1)⁻¹*(P - 1)⁻¹ - (P - 1)⁻¹*(z * P + 1)⁻¹)) * (mul_inv_cancel₀ h1)
      + ((q : K)*(z + 1)⁻¹^2*(z + 1)*(z^2*P*(P - 1)⁻¹*(z * P + 1)⁻¹ - z*P*(P - 1)⁻¹*(z * P + 1)⁻¹
      + z*(P - 1)⁻¹*(z * P + 1)⁻¹ - z*(P - 1)⁻¹ - 2*z*(z * P + 1)⁻¹ - (P - 1)⁻¹*(z * P + 1)⁻¹
      + (P - 1)⁻¹)) * (mul_inv_cancel₀ hP1) + (-(q : K)*(z + 1)⁻¹^2*(P - 1)⁻¹^2*(z - 1)*(z
      + 1)*(P - 1)) * (mul_inv_cancel₀ h2)

/-! ## The `m = 1` row -/

theorem mp_one_eq : mp q 1 = X - C (bco q 0) := by
  have h := X_mul_mp_zero q hp
  rw [H_zero_aux, mul_one, mul_one] at h
  rw [h]; ring

/-- **The `m = 1` linearisation.**
`P_1 P_{n+1} = P_{n+2} + (b_{n+1} − b_0) P_{n+1} + c_n P_n`. -/
theorem mp_one_mul (n : ℕ) :
    mp q 1 * mp q (n + 1) =
      mp q (n + 2) + (bco q (n + 1) - bco q 0) • mp q (n + 1) + nf PP (PP ^ n) • mp q n := by
  rw [mp_one_eq q hp, sub_mul, X_mul_mp_succ q hp, smul_eq_C_mul, smul_eq_C_mul, C_sub]
  ring

/-! ## Positivity over an ordered field -/

section Positivity

variable [LinearOrder K] [IsStrictOrderedRing K]
omit hp

theorem pow_sub_one_mul_nonneg {P : K} (hP : 0 < P) (a b : ℕ) :
    0 ≤ (P ^ a - 1) * (P ^ b - 1) := by
  rcases le_total 1 P with h | h
  · exact mul_nonneg (sub_nonneg.mpr (one_le_pow₀ h)) (sub_nonneg.mpr (one_le_pow₀ h))
  · exact mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr (pow_le_one₀ hP.le h))
      (sub_nonpos.mpr (pow_le_one₀ hP.le h))

theorem hp_of_pos_ne_one (hq0 : 0 < (q : K)) (hq1 : (q : K) * q ≠ 1) :
    ∀ m : ℕ, ((q : K) * q) ^ (m + 1) ≠ 1 := by
  rcases lt_or_gt_of_ne hq1 with h | h
  · exact hp_of_lt_one q (mul_pos hq0 hq0) h
  · exact hp_of_one_lt q h

theorem nf_pos_of_pos_ne_one (hq0 : 0 < (q : K)) (hq1 : (q : K) * q ≠ 1) (n : ℕ) :
    0 < nf PP (PP ^ n) := by
  have hP0 : 0 < PP := mul_pos hq0 hq0
  rcases lt_or_gt_of_ne hq1 with h | h
  · exact nf_pos_of_lt_one hP0 h (pow_pos hP0 n) (pow_le_one₀ hP0.le h.le)
  · exact nf_pos_of_one_lt h (one_le_pow₀ h.le)

theorem H_pos_of_pos_ne_one (hq0 : 0 < (q : K)) (hq1 : (q : K) * q ≠ 1) (n : ℕ) :
    0 < H q n := by
  rcases lt_or_gt_of_ne hq1 with h | h
  · exact H_pos_of_lt_one q (mul_pos hq0 hq0) h n
  · exact H_pos_of_one_lt q h n

/-- `b_n − b_0 = q (Pⁿ − 1)(P^{n+1} − 1)/((P + 1)(Pⁿ + 1)(P^{n+1} + 1))`. -/
theorem bco_sub_bco_zero (hq0 : 0 < (q : K)) (hq1 : (q : K) * q ≠ 1) (n : ℕ) :
    bco q n - bco q 0 =
      q * ((PP ^ n - 1) * (PP ^ (n + 1) - 1)) / ((PP + 1) * (PP ^ n + 1) * (PP ^ (n + 1) + 1)) := by
  have hp := hp_of_pos_ne_one q hq0 hq1
  have hP0 : 0 < PP := mul_pos hq0 hq0
  have h1 : PP - 1 ≠ 0 := sub_ne_zero.mpr hq1
  have d0 : PP + 1 ≠ 0 := by positivity
  have d1 : PP ^ n + 1 ≠ 0 := by positivity
  have d2 : PP ^ (n + 1) + 1 ≠ 0 := by positivity
  rw [bco, bco, tb_eq q hp, tb_eq q hp, tb_eq q hp, tb_eq q hp, pow_zero, sub_self, zero_div,
    mul_zero, zero_sub, pow_one, pow_succ]
  rw [pow_succ] at d2
  generalize PP ^ n = z at d1 d2 ⊢
  generalize (q : K) * q = P at h1 d0 d1 d2 ⊢
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination ((q : K)*(2*z^2*P*(z + 1)⁻¹*(P - 1)⁻¹*(P + 1)⁻¹*(z * P + 1)⁻¹ + z^2*P*(z
      + 1)⁻¹*(P + 1)⁻¹*(z * P + 1)⁻¹ - z*P*(z + 1)⁻¹*(P + 1)⁻¹*(z * P + 1)⁻¹
      + z*P*(P - 1)⁻¹*(z * P + 1)⁻¹ - z*(z + 1)⁻¹*(P - 1)⁻¹ - z*(z + 1)⁻¹*(P + 1)⁻¹*(z * P
      + 1)⁻¹ - 2*P*(z + 1)⁻¹*(P - 1)⁻¹*(P + 1)⁻¹*(z * P + 1)⁻¹ - P*(P - 1)⁻¹*(P + 1)⁻¹ + (z
      + 1)⁻¹*(P - 1)⁻¹ + (z + 1)⁻¹*(P + 1)⁻¹*(z * P + 1)⁻¹ + (P - 1)⁻¹*(P
      + 1)⁻¹ - (P - 1)⁻¹*(z * P + 1)⁻¹)) * (mul_inv_cancel₀ d1) + ((q : K)*(z + 1)⁻¹*(z
      + 1)*(z^2*P^2*(z + 1)⁻¹*(P - 1)⁻¹*(P + 1)⁻¹*(z * P + 1)⁻¹ + z^2*P*(z + 1)⁻¹*(P - 1)⁻¹*(P
      + 1)⁻¹*(z * P + 1)⁻¹ + z^2*P*(z + 1)⁻¹*(P + 1)⁻¹*(z * P + 1)⁻¹ - z*P^2*(z
      + 1)⁻¹*(P - 1)⁻¹*(P + 1)⁻¹*(z * P + 1)⁻¹ - z*P*(z + 1)⁻¹*(P + 1)⁻¹*(z * P
      + 1)⁻¹ - 2*z*P*(P - 1)⁻¹*(P + 1)⁻¹*(z * P + 1)⁻¹ + z*P*(P - 1)⁻¹*(z * P + 1)⁻¹ + z*(z
      + 1)⁻¹*(P - 1)⁻¹*(P + 1)⁻¹*(z * P + 1)⁻¹ - z*(z + 1)⁻¹*(P - 1)⁻¹ - z*(z + 1)⁻¹*(P
      + 1)⁻¹*(z * P + 1)⁻¹ - P*(z + 1)⁻¹*(P - 1)⁻¹*(P + 1)⁻¹*(z * P + 1)⁻¹ + 2*P*(P - 1)⁻¹*(P
      + 1)⁻¹*(z * P + 1)⁻¹ - P*(P - 1)⁻¹*(P + 1)⁻¹ - (z + 1)⁻¹*(P - 1)⁻¹*(P + 1)⁻¹*(z * P + 1)⁻¹
      + (z + 1)⁻¹*(P - 1)⁻¹ + (z + 1)⁻¹*(P + 1)⁻¹*(z * P + 1)⁻¹ + (P - 1)⁻¹*(P
      + 1)⁻¹ - (P - 1)⁻¹*(z * P + 1)⁻¹)) * (mul_inv_cancel₀ h1) + ((q : K)*(z
      + 1)⁻¹*(P - 1)⁻¹^2*(z + 1)*(P - 1)*(z*P^2*(P + 1)⁻¹*(z * P + 1)⁻¹ - z*P*(P + 1)⁻¹*(z * P
      + 1)⁻¹ + z*P*(z * P + 1)⁻¹ - z*(z + 1)⁻¹ + P*(P + 1)⁻¹*(z * P + 1)⁻¹ - P*(P + 1)⁻¹ + (z
      + 1)⁻¹ - (P + 1)⁻¹*(z * P + 1)⁻¹ + (P + 1)⁻¹ - (z * P + 1)⁻¹)) * (mul_inv_cancel₀ d0)
      + (-(q : K)*(z + 1)⁻¹*(P - 1)⁻¹^2*(P + 1)⁻¹*(z + 1)*(P - 1)*(P + 1)*(z*(z + 1)⁻¹ + P*(P
      + 1)⁻¹ - (z + 1)⁻¹ - (P + 1)⁻¹)) * (mul_inv_cancel₀ d2)

theorem bco_sub_bco_zero_nonneg (hq0 : 0 < (q : K)) (hq1 : (q : K) * q ≠ 1) (n : ℕ) :
    0 ≤ bco q n - bco q 0 := by
  have hP0 : 0 < PP := mul_pos hq0 hq0
  rw [bco_sub_bco_zero q hq0 hq1]
  exact div_nonneg (mul_nonneg hq0.le (pow_sub_one_mul_nonneg hP0 _ _)) (by positivity)

/-- `h(P_k P_j) ≥ 0`: it is `H_k > 0` on the diagonal and `0` off it. -/
theorem haar_mp_mp_nonneg (hq0 : 0 < (q : K)) (hq1 : (q : K) * q ≠ 1) (k j : ℕ) :
    0 ≤ haarState q (ev q (mp q k) * ev q (mp q j)) := by
  have hp := hp_of_pos_ne_one q hq0 hq1
  rcases lt_trichotomy j k with h | rfl | h
  · rw [haar_mp_mul_eq_zero q hp (mem_of_le (mp_mem q j) h)]
  · exact (H_pos_of_pos_ne_one q hq0 hq1 j).le
  · rw [haar_comm, haar_mp_mul_eq_zero q hp (mem_of_le (mp_mem q k) h)]

/-- **The `m = 1` row of the triple-product positivity.** For `0 < q`, `q² ≠ 1`,
`h(P_k · P_1 P_n) ≥ 0` for all `k, n`. -/
theorem haar_triple_one_nonneg (hq0 : 0 < (q : K)) (hq1 : (q : K) * q ≠ 1) (k n : ℕ) :
    0 ≤ haarState q (ev q (mp q k) * ev q (mp q 1 * mp q n)) := by
  have hp := hp_of_pos_ne_one q hq0 hq1
  rcases n with _ | n
  · rw [H_zero_aux, mul_one]; exact haar_mp_mp_nonneg q hq0 hq1 k 1
  · rw [mp_one_mul q hp, map_add, map_add, map_smul, map_smul, mul_add, mul_add,
      mul_smul_comm, mul_smul_comm, map_add, map_add, map_smul, map_smul, smul_eq_mul,
      smul_eq_mul]
    exact add_nonneg (add_nonneg (haar_mp_mp_nonneg q hq0 hq1 k _)
      (mul_nonneg (bco_sub_bco_zero_nonneg q hq0 hq1 _) (haar_mp_mp_nonneg q hq0 hq1 k _)))
      (mul_nonneg (nf_pos_of_pos_ne_one q hq0 hq1 n).le (haar_mp_mp_nonneg q hq0 hq1 k _))

end Positivity

end QOU.FluidDynamics.QLegendreRecurrence
