import QOU.FluidDynamics.q_ns_qlegendre_norm

/-!
# QOU.FluidDynamics.q_ns_qlegendre_recurrence — the three-term recurrence and the `m = 1` row

Bean `qou-q3dc` (q-NS Part A, `conj:regularity-breakdown`). Audit
`docs/audits/2026-12-04-qns-triple-product-positivity.md`.

On the Cartan block `K[ζ]` of `O_q(SU(2))`, `ζ = βγ`, the monic little q-Legendre polynomials
`P_n = mp q n` (`q_ns_qlegendre_norm`) are the monic eigenpolynomials of the q-Casimir. This file
proves their three-term recurrence in `ζ`, with both coefficients in closed form, and the first
row of the triple-product positivity.

## Results (over a commutative ring `K`, `q : Kˣ`, `P = q²`, every `[n]_P`, `n ≥ 1`, a unit)

* `haar_nondegenerate`: a polynomial of degree `< n` that is Haar-orthogonal to every polynomial
  of degree `< n` is zero.
* `X_mul_mp_zero`, `X_mul_mp_succ`: **the three-term recurrence**
  `ζ P_0 = P_1 + b_0 P_0` and `ζ P_{n+1} = P_{n+2} + b_{n+1} P_{n+1} + c_n P_n`, where
  `b_n = tb n − tb (n+1)`, `tb n` is the coefficient of `ζ^{n−1}` in `P_n` (`tb 0 = 0`), and
  `c_n = nfc(P, n) = H_{n+1}/H_n` is the norm ratio of `q_ns_qlegendre_norm`.
* `tb_mul`: `(Pⁿ + 1) tb n = q [n]`; `bco_mul`: `(Pⁿ + 1)(P^{n+1} + 1) b_n = −2 q Pⁿ`, hence
  `b_n = −2 q Pⁿ / ((Pⁿ + 1)(P^{n+1} + 1))` (`bco_eq`, when `Pⁿ + 1` is a unit).
* `mp_one_mul`: the `m = 1` linearisation
  `P_1 P_{n+1} = P_{n+2} + (b_{n+1} − b_0) P_{n+1} + c_n P_n`.

Over a linearly ordered ring with `0 < q`:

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
open QOU.FluidDynamics.TriadRaising QOU.FluidDynamics.QLegendreNorm

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "PP" => ((q : K) * q)

/-- The coefficient of `ζ^{n−1}` in the monic `P_n` (zero for `n = 0`). -/
noncomputable def tb : ℕ → K
  | 0 => 0
  | n + 1 => (mp q (n + 1)).coeff n

/-- The diagonal coefficient `b_n = tb n − tb (n + 1)` of the monic recurrence. -/
noncomputable def bco (n : ℕ) : K := tb q n - tb q (n + 1)

variable (hu : ∀ n : ℕ, IsUnit (jk ((q : K) * q) (n + 1)))
include hu

/-! ## Nondegeneracy -/

/-- **Nondegeneracy of the Haar pairing on `K[ζ]`.** -/
theorem haar_nondegenerate (n : ℕ) {S : K[X]} (hS : S ∈ degreeLT K n)
    (h : ∀ Q ∈ degreeLT K n, haarState q (ev q S * ev q Q) = 0) : S = 0 := by
  induction n with
  | zero => exact eq_zero_of_mem_degreeLT_zero hS
  | succ n ih =>
    have e := haar_mp_mul_top q hu hS
    rw [haar_comm, h _ (mp_mem q n)] at e
    have hc : S.coeff n = 0 := (H_isUnit q hu n).mul_left_eq_zero.1 e.symm
    have hS' : S ∈ degreeLT K n := by
      rw [mem_degreeLT, degree_lt_iff_coeff_zero]
      intro m hm
      have hm' : n ≤ m := by exact_mod_cast hm
      rcases Nat.lt_or_ge n m with h1 | h1
      · exact coeff_eq_zero_of_mem hS h1
      · rw [show m = n by omega]; exact hc
    exact ih hS' fun Q hQ => h Q (mem_of_le hQ (Nat.le_succ n))

/-! ## The recurrence -/

omit hu in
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
  · simp [mp_coeff_self q hu 1]
  · simp only [coeff_X, coeff_add, coeff_C]
    rw [coeff_eq_zero_of_mem (mp_mem q 1) (by omega)]
    simp

/-- **The three-term recurrence.**
`ζ P_{n+1} = P_{n+2} + b_{n+1} P_{n+1} + c_n P_n`, with `c_n = nfc(P, n) = H_{n+1}/H_n`. -/
theorem X_mul_mp_succ (n : ℕ) :
    X * mp q (n + 1) =
      mp q (n + 2) + C (bco q (n + 1)) * mp q (n + 1) + C (nfc PP n) * mp q n := by
  set b := bco q (n + 1)
  have hb : b = (mp q (n + 1)).coeff n - (mp q (n + 2)).coeff (n + 1) := rfl
  -- the bracket of `H_succ` equals `nfc`
  have hbr : (X * mp q (n + 1)).coeff n - (mp q (n + 2)).coeff n -
      ((mp q (n + 1)).coeff n - (mp q (n + 2)).coeff (n + 1)) * (mp q (n + 1)).coeff n =
      nfc PP n := bracket_eq q hu n
  set R := X * mp q (n + 1) - mp q (n + 2) - b • mp q (n + 1) - nfc PP n • mp q n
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
      · rw [mp_coeff_self q hu, ← hbr, ← hb]; ring
      · rw [coeff_X_mul, mp_coeff_self q hu, coeff_eq_zero_of_mem (mp_mem q n) le_rfl, hb]
        ring
      · rw [show n + 2 = (n + 1) + 1 by rfl, coeff_X_mul, mp_coeff_self q hu,
          mp_coeff_self q hu, coeff_eq_zero_of_mem (mp_mem q _) (le_refl (n + 1 + 1)),
          coeff_eq_zero_of_mem (mp_mem q n) (by omega : n + 1 ≤ n + 1 + 1)]
        ring
  refine haar_nondegenerate q hu n hRmem fun Q hQ => ?_
  have t1 : haarState q (ev q (X * mp q (n + 1)) * ev q Q) = 0 := by
    rw [← map_mul, show X * mp q (n + 1) * Q = mp q (n + 1) * (X * Q) by ring, map_mul]
    exact haar_mp_mul_eq_zero q hu (X_mul_mem hQ)
  have t2 : haarState q (ev q (mp q (n + 2)) * ev q Q) = 0 :=
    haar_mp_mul_eq_zero q hu (mem_of_le hQ (by omega))
  have t3 : haarState q (ev q (mp q (n + 1)) * ev q Q) = 0 :=
    haar_mp_mul_eq_zero q hu (mem_of_le hQ (by omega))
  have t4 : haarState q (ev q (mp q n) * ev q Q) = 0 := haar_mp_mul_eq_zero q hu hQ
  simp only [R, map_sub, map_smul, sub_mul, smul_mul_assoc, t1, t2, t3, t4, smul_zero,
    sub_zero]

/-! ## Closed forms -/

/-- `Pⁿ + 1` is a unit for `n ≥ 1`, because `[2n] = [n](Pⁿ + 1)`. -/
theorem pow_add_one_isUnit (n : ℕ) : IsUnit (PP ^ (n + 1) + 1) := by
  refine isUnit_of_mul_isUnit_right (x := jk PP (n + 1)) ?_
  have h := jk_add PP (n + 1) (n + 1)
  rw [show jk PP (n + 1) * (PP ^ (n + 1) + 1) = jk PP (2 * n + 1 + 1) by
    rw [show 2 * n + 1 + 1 = n + 1 + (n + 1) by ring, h]; ring]
  exact hu _

/-- `(Pⁿ + 1) tb n = q [n]`. -/
theorem tb_mul (n : ℕ) : (PP ^ n + 1) * tb q n = q * jk PP n := by
  rcases n with _ | n
  · simp [tb]
  · refine (hu n).mul_left_cancel ?_
    have h := D_mul q hu n
    have h2 := jk_add PP (n + 1) (n + 1)
    rw [show 2 * n + 2 = n + 1 + (n + 1) by ring, h2] at h
    rw [tb]
    linear_combination h

/-- `(Pⁿ + 1)(P^{n+1} + 1) b_n = −2 q Pⁿ`. -/
theorem bco_mul (n : ℕ) : (PP ^ n + 1) * (PP ^ (n + 1) + 1) * bco q n = -(2 * q * PP ^ n) := by
  have h1 := tb_mul q hu n
  have h2 := tb_mul q hu (n + 1)
  have h3 := jk_mul_sub_one PP n
  rw [jk_succ] at h2
  rw [bco]
  rw [pow_succ] at h2 ⊢
  linear_combination (PP ^ n * PP + 1) * h1 - (PP ^ n + 1) * h2 + q * PP ^ n * h3

/-- `b_n = −2 q Pⁿ / ((Pⁿ + 1)(P^{n+1} + 1))` when `Pⁿ + 1` is a unit, which is automatic for
`n ≥ 1` and says for `n = 0` that `2` is a unit. -/
theorem bco_eq (n : ℕ) (h1 : IsUnit (PP ^ n + 1)) :
    bco q n = -(2 * q * PP ^ n) * Ring.inverse ((PP ^ n + 1) * (PP ^ (n + 1) + 1)) := by
  have hd := h1.mul (pow_add_one_isUnit q hu n)
  rw [← bco_mul q hu n, mul_comm, ← mul_assoc, Ring.inverse_mul_cancel _ hd, one_mul]

/-- `(P + 1)(Pⁿ + 1)(P^{n+1} + 1)(b_n − b_0) = q (P − 1)² [n][n+1]`. -/
theorem bco_sub_bco_zero_mul (n : ℕ) :
    (PP + 1) * ((PP ^ n + 1) * (PP ^ (n + 1) + 1)) * (bco q n - bco q 0) =
      q * ((PP ^ n - 1) * (PP ^ (n + 1) - 1)) := by
  have h1 := bco_mul q hu n
  have h0 : (PP + 1) * bco q 0 = -q := by
    have h := tb_mul q hu 1
    rw [pow_one, jk_one, mul_one] at h
    rw [bco, show tb q 0 = 0 from rfl]
    linear_combination -h
  rw [pow_succ] at h1 ⊢
  linear_combination (PP + 1) * h1 - ((PP ^ n + 1) * (PP ^ n * PP + 1)) * h0

/-! ## The `m = 1` row -/

theorem mp_one_eq : mp q 1 = X - C (bco q 0) := by
  have h := X_mul_mp_zero q hu
  rw [H_zero_aux, mul_one, mul_one] at h
  rw [h]; ring

/-- **The `m = 1` linearisation.**
`P_1 P_{n+1} = P_{n+2} + (b_{n+1} − b_0) P_{n+1} + c_n P_n`. -/
theorem mp_one_mul (n : ℕ) :
    mp q 1 * mp q (n + 1) =
      mp q (n + 2) + (bco q (n + 1) - bco q 0) • mp q (n + 1) + nfc PP n • mp q n := by
  rw [mp_one_eq q hu, sub_mul, X_mul_mp_succ q hu, smul_eq_C_mul, smul_eq_C_mul, C_sub]
  ring

/-! ## Positivity over an ordered ring -/

section Positivity

variable [LinearOrder K] [IsStrictOrderedRing K]
omit hu

theorem pow_sub_one_mul_nonneg {P : K} (hP : 0 < P) (a b : ℕ) :
    0 ≤ (P ^ a - 1) * (P ^ b - 1) := by
  rcases le_total 1 P with h | h
  · exact mul_nonneg (sub_nonneg.mpr (one_le_pow₀ h)) (sub_nonneg.mpr (one_le_pow₀ h))
  · exact mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr (pow_le_one₀ hP.le h))
      (sub_nonpos.mpr (pow_le_one₀ hP.le h))

include hu

theorem bco_sub_bco_zero_nonneg (hq : 0 < (q : K)) (n : ℕ) : 0 ≤ bco q n - bco q 0 := by
  have hP : 0 < PP := mul_pos hq hq
  have hd : 0 < (PP + 1) * ((PP ^ n + 1) * (PP ^ (n + 1) + 1)) := by positivity
  refine nonneg_of_mul_nonneg_right ?_ hd
  rw [bco_sub_bco_zero_mul q hu]
  exact mul_nonneg hq.le (pow_sub_one_mul_nonneg hP _ _)

/-- `h(P_k P_j) ≥ 0`: it is `H_k > 0` on the diagonal and `0` off it. -/
theorem haar_mp_mp_nonneg (hq : 0 < (q : K)) (k j : ℕ) :
    0 ≤ haarState q (ev q (mp q k) * ev q (mp q j)) := by
  rcases lt_trichotomy j k with h | rfl | h
  · rw [haar_mp_mul_eq_zero q hu (mem_of_le (mp_mem q j) h)]
  · exact (H_pos q hu hq j).le
  · rw [haar_comm, haar_mp_mul_eq_zero q hu (mem_of_le (mp_mem q k) h)]

/-- **The `m = 1` row of the triple-product positivity.** For `0 < q`,
`h(P_k · P_1 P_n) ≥ 0` for all `k, n`. -/
theorem haar_triple_one_nonneg (hq : 0 < (q : K)) (k n : ℕ) :
    0 ≤ haarState q (ev q (mp q k) * ev q (mp q 1 * mp q n)) := by
  rcases n with _ | n
  · rw [H_zero_aux, mul_one]; exact haar_mp_mp_nonneg q hu hq k 1
  · rw [mp_one_mul q hu, map_add, map_add, map_smul, map_smul, mul_add, mul_add,
      mul_smul_comm, mul_smul_comm, map_add, map_add, map_smul, map_smul, smul_eq_mul,
      smul_eq_mul]
    exact add_nonneg (add_nonneg (haar_mp_mp_nonneg q hu hq k _)
      (mul_nonneg (bco_sub_bco_zero_nonneg q hu hq _) (haar_mp_mp_nonneg q hu hq k _)))
      (mul_nonneg (nfc_pos (mul_pos hq hq) hu n).le (haar_mp_mp_nonneg q hu hq k _))

end Positivity

section Statement

omit hu in
theorem ev_mp (n : ℕ) :
    ev q (mp q n) = Ring.inverse ((jacobiPoly q n).coeff n) • ev q (jacobiPoly q n) := by
  rw [mp, map_smul]

/-- The monic polynomial `P_n` is the only monic eigenvector of degree `n` for `λ_n`. -/
theorem mp_unique (n : ℕ) {Q : K[X]} (hQ : Q ∈ degreeLT K (n + 1)) (h1 : Q.coeff n = 1)
    (hL : lap q (ev q Q) = lam q n • ev q Q) : Q = mp q n := by
  have hD : Q - mp q n ∈ degreeLT K n := by
    have h2 : Q - mp q n ∈ degreeLT K (n + 1) := sub_mem hQ (mp_mem q n)
    rw [mem_degreeLT] at h2 ⊢
    refine (degree_lt_iff_coeff_zero _ _).2 fun m hm => ?_
    rcases Nat.lt_or_ge n m with h | h
    · exact coeff_eq_zero_of_degree_lt (h2.trans_le (by exact_mod_cast h))
    · obtain rfl : m = n := le_antisymm h hm
      rw [coeff_sub, h1, mp_coeff_self q hu, sub_self]
  have hE : lap q (ev q (Q - mp q n)) = lam q n • ev q (Q - mp q n) := by
    rw [map_sub, map_sub, hL, ← ev_Lp q (mp q n), Lp_mp, map_smul, smul_sub]
  have hE' : Lp q (Q - mp q n) = lam q n • (Q - mp q n) := by
    have hN : ∀ N : ℕ, ∀ S ∈ degreeLT K N, ev q S = 0 → S = 0 := fun N S hS h0 =>
      haar_nondegenerate q hu N hS fun T _ => by rw [h0, zero_mul, map_zero]
    set S := Lp q (Q - mp q n) - lam q n • (Q - mp q n)
    refine sub_eq_zero.1 (hN (S.natDegree + 1) S ?_ ?_)
    · rw [mem_degreeLT]
      exact degree_le_natDegree.trans_lt (by exact_mod_cast Nat.lt_succ_self _)
    · rw [map_sub, ev_Lp, hE, map_smul, sub_self]
  have key : ∀ d ≤ n, Q - mp q n ∈ degreeLT K (n - d) := by
    intro d
    induction d with
    | zero => intro _; simpa using hD
    | succ d ih =>
      intro hd
      have h3 := ih (by omega)
      obtain ⟨j, hj⟩ : ∃ j, n - d = j + 1 := ⟨n - d - 1, by omega⟩
      rw [show n - (d + 1) = j by omega]
      rw [hj] at h3
      have h4 := congrArg (fun P : K[X] => P.coeff j) hE'
      simp only [coeff_Lp, coeff_smul, smul_eq_mul] at h4
      rw [coeff_eq_zero_of_mem h3 le_rfl, mul_zero, zero_add] at h4
      have h5 : (Q - mp q n).coeff j = 0 := by
        have hu' := lam_sub_isUnit_of_jk q hu (show j < n by omega)
        refine (hu'.mul_right_eq_zero).1 ?_
        rw [sub_mul, h4, sub_self]
      rw [mem_degreeLT] at h3 ⊢
      refine (degree_lt_iff_coeff_zero _ _).2 fun m hm => ?_
      rcases Nat.lt_or_ge j m with h | h
      · exact coeff_eq_zero_of_degree_lt (h3.trans_le (by exact_mod_cast h))
      · obtain rfl : m = j := le_antisymm h hm
        exact h5
  have h6 := key n le_rfl
  rw [Nat.sub_self, mem_degreeLT] at h6
  refine sub_eq_zero.1 (Polynomial.ext fun m => ?_)
  rw [coeff_zero]
  exact (degree_lt_iff_coeff_zero _ _).1 h6 m (Nat.zero_le m)

omit hu in
/-- Two different monic modes are orthogonal, in either order. -/
theorem haar_mp_orthogonal (hu : ∀ n : ℕ, IsUnit (jk ((q : K) * q) (n + 1))) {m n : ℕ}
    (hmn : m ≠ n) : haarState q (ev q (mp q m) * ev q (mp q n)) = 0 := by
  rw [ev_mp, ev_mp, smul_mul_smul_comm, map_smul, haarState_jacobiPoly_orthogonal_of_jk q hu hmn,
    smul_zero]

open QOU.FluidDynamics.HaarFieldInvariance in
/-- The raising coupling between the monic modes vanishes for `n ≥ r + 2`. -/
theorem coupling_mp_eq_zero {n r : ℕ} (hn : r + 2 ≤ n) :
    haarState q (ev q (mp q n) * ((β q * δ q) * fieldPlus q (ev q (mp q r)))) = 0 := by
  rw [ev_mp, ev_mp, map_smul, mul_smul_comm, smul_mul_smul_comm, map_smul,
    coupling_eq_zero_of_lt q hu hn, smul_zero]

open QOU.FluidDynamics.HaarFieldInvariance in
/-- The square of the one raising coupling between the monic modes. -/
theorem coupling_mp_sq (s : ℕ) :
    haarState q (ev q (mp q (s + 2)) *
        ((β q * δ q) * fieldPlus q (ev q (mp q (s + 1))))) ^ 2 =
      (kap q s * ((q⁻¹ : Kˣ) : K)) ^ 2 * nfc PP (s + 1) * H q (s + 2) * H q (s + 1) := by
  have h := coupling_raise_sq q hu s
  rw [H, H, ev_mp, ev_mp, map_smul, mul_smul_comm, smul_mul_smul_comm, map_smul,
    smul_mul_smul_comm, smul_mul_smul_comm, map_smul, map_smul]
  simp only [smul_eq_mul]
  rw [mul_pow, h]; ring

/-- **Norms and recurrence of the little `q`-Legendre polynomials, all parts.** Over a
commutative ring in which every `[n]_x`, `n ≥ 1`, `x = q²`, is a unit, `mp q n` is the monic
polynomial `P_n` of degree `n` with `L P_n = λ_n P_n`, and it is the only one; `H q n = h(P_n²)`,
`nfc x k = N_k`, `tb q n = t_n` and `bco q n = b_n`.
(a) Different modes are orthogonal, `H_n = N_0 ⋯ N_{n-1}`, these are units, and they are
positive over an ordered ring with `q > 0`.
(b) The three-term recurrence, with `t_n = q [n]_x / (x^n + 1)` and the closed form of `b_n`.
(c) The raising coupling vanishes for `n ≥ r + 2`, and the square of the remaining one is
`q⁻² κ_s² N_{s+1} H_{s+2} H_{s+1}`. -/
theorem little_q_legendre_norm_recurrence :
    (∀ n : ℕ, mp q n ∈ degreeLT K (n + 1) ∧ (mp q n).coeff n = 1 ∧
      lap q (ev q (mp q n)) =
        (jk (((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K)) n * jk ((q : K) * q) (n + 1)) •
          ev q (mp q n) ∧
      ∀ Q ∈ degreeLT K (n + 1), Q.coeff n = 1 →
        lap q (ev q Q) =
          (jk (((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K)) n * jk ((q : K) * q) (n + 1)) • ev q Q →
        Q = mp q n) ∧
    ((∀ m n : ℕ, m ≠ n → haarState q (ev q (mp q m) * ev q (mp q n)) = 0) ∧
      (∀ n : ℕ, haarState q (ev q (mp q n) * ev q (mp q n)) = ∏ k ∈ range n, nfc PP k) ∧
      (∀ n : ℕ, IsUnit (haarState q (ev q (mp q n) * ev q (mp q n)))) ∧
      (∀ [LinearOrder K] [IsStrictOrderedRing K], 0 < (q : K) →
        ∀ n : ℕ, 0 < haarState q (ev q (mp q n) * ev q (mp q n)))) ∧
    (X * mp q 0 = mp q 1 + C (bco q 0) * mp q 0 ∧
      (∀ n : ℕ, X * mp q (n + 1) =
        mp q (n + 2) + C (bco q (n + 1)) * mp q (n + 1) + C (nfc PP n) * mp q n) ∧
      (tb q 0 = 0 ∧ ∀ n : ℕ, 1 ≤ n →
        tb q n = q * jk PP n * Ring.inverse (PP ^ n + 1)) ∧
      (∀ n : ℕ, bco q n = tb q n - tb q (n + 1)) ∧
      (∀ n : ℕ, (1 ≤ n ∨ IsUnit (2 : K)) →
        bco q n = -(2 * q * PP ^ n) * Ring.inverse ((PP ^ n + 1) * (PP ^ (n + 1) + 1)))) ∧
    ((∀ n r : ℕ, r + 2 ≤ n →
        haarState q (ev q (mp q n) * ((β q * δ q) * fieldPlus q (ev q (mp q r)))) = 0) ∧
      (∀ s : ℕ, haarState q (ev q (mp q (s + 2)) *
          ((β q * δ q) * fieldPlus q (ev q (mp q (s + 1))))) ^ 2 =
        ((q⁻¹ : Kˣ) : K) ^ 2 *
            (((q⁻¹ : Kˣ) : K) * (((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K)) ^ s *
              jk ((q : K) * q) (s + 1)) ^ 2 * nfc PP (s + 1) *
          haarState q (ev q (mp q (s + 2)) * ev q (mp q (s + 2))) *
          haarState q (ev q (mp q (s + 1)) * ev q (mp q (s + 1))))) := by
  refine ⟨fun n => ⟨mp_mem q n, mp_coeff_self q hu n, ?_,
      fun Q hQ h1 hL => mp_unique q hu n hQ h1 hL⟩,
    ⟨fun m n h => haar_mp_orthogonal q hu h, H_eq_prod q hu, H_isUnit q hu, ?_⟩,
    ⟨X_mul_mp_zero q hu, X_mul_mp_succ q hu, ⟨rfl, ?_⟩, fun n => rfl, ?_⟩,
    fun n r h => coupling_mp_eq_zero q hu h, fun s => ?_⟩
  · rw [← ev_Lp, Lp_mp, map_smul]; rfl
  · intro _ _ h n
    exact H_pos q hu h n
  · intro n hn
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
    refine (Ring.eq_mul_inverse_iff_mul_eq _ _ _ (pow_add_one_isUnit q hu m)).2 ?_
    rw [mul_comm]; exact tb_mul q hu (m + 1)
  · rintro n h
    refine bco_eq q hu n ?_
    cases n with
    | zero =>
      rcases h with h | h
      · omega
      · rw [pow_zero, one_add_one_eq_two]; exact h
    | succ m => exact pow_add_one_isUnit q hu m
  · have h := coupling_mp_sq q hu s
    rw [H, H] at h
    rw [h, kap]; ring

end Statement

end QOU.FluidDynamics.QLegendreRecurrence
