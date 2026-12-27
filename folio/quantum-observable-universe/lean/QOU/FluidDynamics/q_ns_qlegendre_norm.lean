import QOU.FluidDynamics.q_ns_triad_raising_coupling
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# QOU.FluidDynamics.q_ns_qlegendre_norm — the Haar norm of the little q-Legendre polynomials

Bean `qou-9obv` (GAP from `q_ns_triad_raising_coupling`). On the Cartan block `K[ζ]` of
`O_q(SU(2))`, `ζ = βγ`, the eigenpolynomials `p_n` of the q-Casimir are Haar-orthogonal
(`OqSU2LittleQJacobiBasis`). This file computes their norms in closed form.

## Result (over a commutative ring `K`, `q : Kˣ`, `P = q²`, every `[n]_P`, `n ≥ 1`, a unit)

Over a field the hypothesis holds when `P` is not a root of unity, and also at `P = 1` in
characteristic `0`.

* `H_eq_prod`: for the monic polynomial `P_n = c_n⁻¹ p_n`, `h(P_n²) = Π_{k<n} nfc P k` with
  `nfc P k = P^{2k+2} [k+1]⁴ / ([2k+1] [2k+2]² [2k+3])`.
* `H_isUnit`: these norms are units.
* `haarState_jacobiPoly_sq_eq`: `h(p_n²) = c_n² · (the same product)`.
* `coupling_raise_sq`: the squared raising coupling of `q_ns_triad_raising_coupling`, divided by
  the two norms, is `q⁻² κ_s² · H_{s+2} / H_{s+1}`.
* `H_pos`: over a linearly ordered ring with `0 < q` the norms are positive.

With `p = q⁻²` the `k`-th factor is `p^{2n}(1 − p^n)⁴ / ((1 − p^{2n−1})(1 − p^{2n})²(1 − p^{2n+1}))`
at `n = k + 1`, so the product is the q-Pochhammer form
`q^{−2n} p^{n²} (p;p)_n⁴ (1 − p) / ((p;p)_{2n} (p;p)_{2n+1})` checked in exact arithmetic by
`computations/qns_little_qlegendre_norm_probe.py`. That last rearrangement is bookkeeping and is
not restated in Lean.

## Method (all algebraic)

1. `coeff_Lp`: the q-Casimir is lower bidiagonal on `K[X]`, so the eigen-equation gives the
   coefficient recursion `(lam n − lam j) a_j = subd j · a_{j+1}` (`mp_coeff_rel`).
2. `D_mul`, `E_mul`: the two coefficients below the top of `P_{m+1}` and `P_{m+2}`, each times
   its denominator.
3. `H_succ`: the three-term recurrence. `ζ P_{k+1} − P_{k+2} − b P_{k+1}` has degree `≤ k`, and
   Haar orthogonality gives `h(P_{k+1}²) = A_k · h(P_k²)`, with `A_k` read off those coefficients.
4. `bracket_eq`: `A_k = nfc P k`. After multiplication by the unit
   `[2][2k+1][2k+2]²[2k+3][2k+4]` this is a polynomial identity in `P` and `[k]_P`.

No empirical value enters any proof. Sorry-free.

## Not established

* The factor `1/‖βδ‖²` of the normalised coupling `C̃(r)²`. Everything else is
  `coupling_raise_sq` below: `C_s² / (‖p_{s+2}‖²‖p_{s+1}‖²) = q⁻²κ_s² · H_{s+2}/H_{s+1}`. At fixed
  `q > 1` this decays like `q^{−4s}` (amplitude `q^{−2s}`), and the decay is not uniform in `q`.
  The asymptotics are read off the closed form, not proved as a limit in Lean.
* Part A of `conj:regularity-breakdown`.
-/

namespace QOU.FluidDynamics.QLegendreNorm

open Polynomial Finset
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.TriadRaising

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "qi" => (((q⁻¹ : Kˣ) : K))

/-! ## Coefficients of `L` -/

theorem coeff_Lp (P : K[X]) (j : ℕ) :
    (Lp q P).coeff j = subd q j * P.coeff (j + 1) + lam q j * P.coeff j := by
  induction P using Polynomial.induction_on' with
  | add P Q hP hQ => rw [map_add, coeff_add, hP, hQ, coeff_add, coeff_add]; ring
  | monomial n c =>
    rw [Lp_monomial, coeff_smul, smul_eq_mul]
    rcases n with _ | k
    · rcases j with _ | j <;> simp [lapX, lam_zero]
    · simp only [lapX, coeff_add, coeff_C_mul, coeff_X_pow, coeff_monomial]
      by_cases h1 : j = k
      · subst h1; simp [mul_comm]
      · by_cases h2 : j = k + 1
        · subst h2; simp [mul_comm]
        · have h5 : k ≠ j := fun h => h1 h.symm
          have h4 : k + 1 ≠ j := by omega
          simp [h1, h2, h4, h5]

/-! ## Monic little q-Legendre polynomials -/

/-- The monic polynomial `P_n = c_n⁻¹ p_n`. -/
noncomputable def mp (n : ℕ) : K[X] := Ring.inverse ((jacobiPoly q n).coeff n) • jacobiPoly q n

/-- The Haar norm of the monic polynomial. -/
noncomputable def H (n : ℕ) : K := haarState q (ev q (mp q n) * ev q (mp q n))

theorem mp_mem (n : ℕ) : mp q n ∈ degreeLT K (n + 1) :=
  Submodule.smul_mem _ _ (jacobiPoly_mem q n)

theorem Lp_mp (n : ℕ) : Lp q (mp q n) = lam q n • mp q n := by
  rw [mp, map_smul, Lp_jacobiPoly, smul_comm]

theorem coeff_eq_zero_of_mem {P : K[X]} {n m : ℕ} (hP : P ∈ degreeLT K n) (h : n ≤ m) :
    P.coeff m = 0 :=
  (degree_lt_iff_coeff_zero _ _).mp (mem_degreeLT.mp hP) m (by exact_mod_cast h)

theorem mem_of_le {P : K[X]} {n m : ℕ} (hP : P ∈ degreeLT K n) (h : n ≤ m) :
    P ∈ degreeLT K m :=
  mem_degreeLT.mpr ((mem_degreeLT.mp hP).trans_le (by exact_mod_cast h))

/-- The eigen-equation, coefficient by coefficient. -/
theorem mp_coeff_rel (n j : ℕ) :
    (lam q n - lam q j) * (mp q n).coeff j = subd q j * (mp q n).coeff (j + 1) := by
  have h := congrArg (fun P => P.coeff j) (Lp_mp q n)
  simp only [coeff_Lp, coeff_smul, smul_eq_mul] at h
  linear_combination -h

variable (hu : ∀ n : ℕ, IsUnit (jk ((q : K) * q) (n + 1)))
include hu

theorem mp_coeff_self (n : ℕ) : (mp q n).coeff n = 1 := by
  rw [mp, coeff_smul, smul_eq_mul, Ring.inverse_mul_cancel _ (coeff_jacobiPoly_isUnit q hu n)]

/-- `h(P_n · Q) = 0` for `deg Q < n`. -/
theorem haar_mp_mul_eq_zero {n : ℕ} {Q : K[X]} (hQ : Q ∈ degreeLT K n) :
    haarState q (ev q (mp q n) * ev q Q) = 0 := by
  rw [mp, map_smul, smul_mul_assoc, map_smul,
    haarState_jacobiPoly_mul_eq_zero_of_mem q hu le_rfl hQ, smul_zero]

/-- `h(P_n · Q) = Q_n · H_n` for `deg Q ≤ n`. -/
theorem haar_mp_mul_top {n : ℕ} {Q : K[X]} (hQ : Q ∈ degreeLT K (n + 1)) :
    haarState q (ev q (mp q n) * ev q Q) = Q.coeff n * H q n := by
  have hR : Q - Q.coeff n • mp q n ∈ degreeLT K n := by
    rw [mem_degreeLT, degree_lt_iff_coeff_zero]
    intro m hm
    have hm' : n ≤ m := by exact_mod_cast hm
    rcases Nat.lt_or_ge n m with h | h
    · rw [coeff_sub, coeff_smul, coeff_eq_zero_of_mem hQ h, coeff_eq_zero_of_mem (mp_mem q n) h,
        smul_zero, sub_zero]
    · have : m = n := by omega
      subst this
      rw [coeff_sub, coeff_smul, mp_coeff_self q hu, smul_eq_mul, mul_one, sub_self]
  have hQeq : Q = Q.coeff n • mp q n + (Q - Q.coeff n • mp q n) := by abel
  conv_lhs => rw [hQeq]
  rw [map_add, map_smul, mul_add, mul_smul_comm, map_add, map_smul,
    haar_mp_mul_eq_zero q hu hR, add_zero, smul_eq_mul, H]

omit hu in
theorem haar_comm (A B : K[X]) :
    haarState q (ev q A * ev q B) = haarState q (ev q B * ev q A) := by
  rw [← map_mul, ← map_mul, mul_comm]

omit hu in
theorem H_zero_aux : mp q 0 = 1 := by
  simp [mp, jacobiPoly]

omit hu in
theorem H_zero : H q 0 = 1 := by
  rw [H, H_zero_aux, map_one, one_mul, haarState_one]

/-- **The three-term step.** `H_{k+1} = A_k · H_k`, with `A_k` read off the top coefficients. -/
theorem H_succ (k : ℕ) :
    H q (k + 1) = ((X * mp q (k + 1)).coeff k - (mp q (k + 2)).coeff k -
      ((mp q (k + 1)).coeff k - (mp q (k + 2)).coeff (k + 1)) * (mp q (k + 1)).coeff k) *
        H q k := by
  set b := (mp q (k + 1)).coeff k - (mp q (k + 2)).coeff (k + 1)
  set Q := X * mp q (k + 1) - mp q (k + 2) - b • mp q (k + 1)
  have hX : ∀ {n : ℕ} {P : K[X]}, P ∈ degreeLT K n → X * P ∈ degreeLT K (n + 1) := by
    intro n P hP
    rw [mem_degreeLT, degree_lt_iff_coeff_zero]
    intro m hm
    have hm' : n + 1 ≤ m := by exact_mod_cast hm
    obtain ⟨t, rfl⟩ : ∃ t, m = t + 1 := ⟨m - 1, by omega⟩
    rw [coeff_X_mul]; exact coeff_eq_zero_of_mem hP (by omega)
  have hQ : Q ∈ degreeLT K (k + 1) := by
    rw [mem_degreeLT, degree_lt_iff_coeff_zero]
    intro m hm
    have hm' : k + 1 ≤ m := by exact_mod_cast hm
    simp only [Q, coeff_sub, coeff_smul, smul_eq_mul]
    rcases Nat.lt_or_ge (k + 2) m with h | h
    · obtain ⟨t, rfl⟩ : ∃ t, m = t + 1 := ⟨m - 1, by omega⟩
      rw [coeff_X_mul, coeff_eq_zero_of_mem (mp_mem q _) (by omega : k + 1 + 1 ≤ t),
        coeff_eq_zero_of_mem (mp_mem q _) (by omega : k + 2 + 1 ≤ t + 1),
        coeff_eq_zero_of_mem (mp_mem q _) (by omega : k + 1 + 1 ≤ t + 1)]
      ring
    · rcases (show m = k + 1 ∨ m = k + 2 by omega) with rfl | rfl
      · rw [coeff_X_mul, mp_coeff_self q hu]; simp only [b]; ring
      · rw [show k + 2 = (k + 1) + 1 by rfl, coeff_X_mul, mp_coeff_self q hu, mp_coeff_self q hu,
          coeff_eq_zero_of_mem (mp_mem q _) (le_refl (k + 1 + 1))]
        ring
  have hXk : X * mp q k ∈ degreeLT K (k + 1 + 1) := hX (mp_mem q k)
  have hXcoeff : (X * mp q k).coeff (k + 1) = 1 := by rw [coeff_X_mul, mp_coeff_self q hu]
  have e1 := haar_mp_mul_top q hu hXk
  rw [hXcoeff, one_mul] at e1
  rw [← e1, ← map_mul,
    show mp q (k + 1) * (X * mp q k) = mp q k * (Q + mp q (k + 2) + b • mp q (k + 1)) by
      simp only [Q]; ring,
    map_mul, map_add, map_add, map_smul, mul_add, mul_add, mul_smul_comm, map_add, map_add,
    map_smul, haar_mp_mul_top q hu hQ,
    haar_comm q (mp q k) (mp q (k + 2)),
    haar_mp_mul_eq_zero q hu (mem_of_le (mp_mem q k) (by omega : k + 1 ≤ k + 2)),
    haar_comm q (mp q k) (mp q (k + 1)),
    haar_mp_mul_eq_zero q hu (mp_mem q k)]
  simp only [Q, b, coeff_sub, coeff_smul, smul_eq_mul]
  ring

/-! ## The top coefficients in closed form -/

local notation "PP" => ((q : K) * q)

omit hu in
theorem PP_isUnit : IsUnit PP := q.isUnit.mul q.isUnit

omit hu in
/-- `P^{k+d} (lam (k+d) − lam k) = P [d] [2k+d+1]`. -/
theorem pow_mul_lam_sub (k d : ℕ) :
    PP ^ (k + d) * (lam q (k + d) - lam q k) = PP * (jk PP d * jk PP (2 * k + 1 + d)) := by
  have h := ComponentLap.cdiag_sub q 0 0 k d
  rw [← lam_eq_cdiag, ← lam_eq_cdiag] at h
  rwa [show 0 + k + d = k + d by ring, show 0 + k + (0 + k + 1) + d = 2 * k + 1 + d by ring] at h

omit hu in
/-- `P^m (λ_{m+1} − λ_m) = [2m+2]`. -/
theorem pow_mul_lam_succ_sub (m : ℕ) : PP ^ m * (lam q (m + 1) - lam q m) = jk PP (2 * m + 2) := by
  refine (PP_isUnit q).mul_left_cancel ?_
  have h := pow_mul_lam_sub q m 1
  rw [show jk PP 1 = 1 by simp [jk], one_mul, pow_succ] at h
  linear_combination h

omit hu in
/-- `P^{m+1} subd m = q P [m+1]²`. -/
theorem pow_mul_subd (m : ℕ) : PP ^ (m + 1) * subd q m = q * PP * jk PP (m + 1) ^ 2 := by
  have h := ComponentLap.pow_mul_jk_inv q (m + 1)
  rw [subd]
  linear_combination ((q : K) * jk PP (m + 1)) * h

/-- `[2m+2] · D_m = q [m+1]²`, for `D_m` the coefficient of `ζ^m` in `P_{m+1}`. -/
theorem D_mul (m : ℕ) : jk PP (2 * m + 2) * (mp q (m + 1)).coeff m = q * jk PP (m + 1) ^ 2 := by
  have r := mp_coeff_rel q (m + 1) m
  rw [mp_coeff_self q hu, mul_one] at r
  have h1 := pow_mul_lam_sub q m 1
  have h2 := pow_mul_subd q m
  rw [show 2 * m + 1 + 1 = 2 * m + 2 by ring, show jk PP 1 = 1 by simp [jk], one_mul] at h1
  refine (PP_isUnit q).mul_left_cancel ?_
  linear_combination (-(mp q (m + 1)).coeff m) * h1 + PP ^ (m + 1) * r + h2

/-- `[2] [2m+3] [2m+4] · E_m = q² P [m+1]² [m+2]²`, for `E_m` the coefficient of `ζ^m` in
`P_{m+2}`. -/
theorem E_mul (m : ℕ) :
    jk PP 2 * jk PP (2 * m + 3) * jk PP (2 * m + 4) * (mp q (m + 2)).coeff m =
      q * q * PP * jk PP (m + 1) ^ 2 * jk PP (m + 2) ^ 2 := by
  have r := mp_coeff_rel q (m + 2) m
  have h1 := pow_mul_lam_sub q m 2
  have h2 := pow_mul_subd q m
  have h3 := D_mul q hu (m + 1)
  rw [show 2 * m + 1 + 2 = 2 * m + 3 by ring] at h1
  rw [show 2 * (m + 1) + 2 = 2 * m + 4 by ring, show m + 1 + 1 = m + 2 by ring] at h3
  rw [show m + 2 = m + 1 + 1 by ring, pow_succ] at h1
  refine (PP_isUnit q).mul_left_cancel ?_
  linear_combination (-(jk PP (2 * m + 4) * (mp q (m + 2)).coeff m)) * h1 +
    PP ^ (m + 1) * PP * jk PP (2 * m + 4) * r +
    PP * jk PP (2 * m + 4) * (mp q (m + 2)).coeff (m + 1) * h2 +
    q * PP ^ 2 * jk PP (m + 1) ^ 2 * h3

/-! ## The norm ratio -/

omit hu in
/-- The norm ratio `H_{k+1} / H_k = P^{2k+2}[k+1]⁴ / ([2k+1][2k+2]²[2k+3])`. -/
noncomputable def nfc (P : K) (k : ℕ) : K :=
  P ^ (2 * k + 2) * jk P (k + 1) ^ 4 *
    Ring.inverse (jk P (2 * k + 1) * jk P (2 * k + 2) ^ 2 * jk P (2 * k + 3))

omit hu in
theorem nfc_den_isUnit {P : K} (hu : ∀ n : ℕ, IsUnit (jk P (n + 1))) (k : ℕ) :
    IsUnit (jk P (2 * k + 1) * jk P (2 * k + 2) ^ 2 * jk P (2 * k + 3)) :=
  ((hu _).mul ((hu _).pow 2)).mul (hu _)

omit hu in
theorem nfc_isUnit {P : K} (hP : IsUnit P) (hu : ∀ n : ℕ, IsUnit (jk P (n + 1))) (k : ℕ) :
    IsUnit (nfc P k) :=
  ((hP.pow _).mul ((hu _).pow 4)).mul (nfc_den_isUnit hu k).ringInverse

omit hu in
/-- The polynomial identity behind the norm ratio, in `P` and `u = [k]_P`, with `P^k = 1 + (P − 1)u`. -/
theorem alg_step (P u z : K) (hz : z = 1 + (P - 1) * u) :
    let v := u + z
    let w := v + z * P
    let b1 := u + z * u + z ^ 2
    let b2 := b1 + z ^ 2 * P
    let b3 := b2 + z ^ 2 * P ^ 2
    let b4 := b3 + z ^ 2 * P ^ 3
    P * v ^ 2 * (P * (b2 * b3 * b4) * u ^ 2 - P * (b1 * b2 ^ 2) * w ^ 2 -
        (1 + P) * b1 * b3 * (b4 * v ^ 2 - b2 * w ^ 2)) =
      (1 + P) * b4 * (P ^ 2 * z ^ 2 * v ^ 4) := by
  subst hz
  ring

/-- **The bracket of `H_succ` is the norm ratio.** -/
theorem bracket_eq (k : ℕ) :
    (X * mp q (k + 1)).coeff k - (mp q (k + 2)).coeff k -
      ((mp q (k + 1)).coeff k - (mp q (k + 2)).coeff (k + 1)) * (mp q (k + 1)).coeff k =
        nfc PP k := by
  have h1 : jk PP 2 * jk PP (2 * k + 1) * jk PP (2 * k + 2) * (X * mp q (k + 1)).coeff k =
      q * q * PP * jk PP k ^ 2 * jk PP (k + 1) ^ 2 := by
    rcases k with _ | n
    · simp [jk]
    · rw [coeff_X_mul]; exact E_mul q hu n
  have h2 := D_mul q hu k
  have h3 := D_mul q hu (k + 1)
  have h4 := E_mul q hu k
  rw [show 2 * (k + 1) + 2 = 2 * k + 4 by ring, show k + 1 + 1 = k + 2 by ring] at h3
  have hz : PP ^ k = 1 + (PP - 1) * jk PP k := by linear_combination -jk_mul_sub_one PP k
  have key := alg_step PP (jk PP k) (PP ^ k) hz
  have e0 : jk PP 2 = 1 + PP := by rw [jk_succ, jk_succ]; simp [jk]
  have ev' : jk PP (k + 1) = jk PP k + PP ^ k := jk_succ _ _
  have ew : jk PP (k + 2) = jk PP (k + 1) + PP ^ k * PP := by rw [← pow_succ]; exact jk_succ _ _
  have e2 : PP ^ (2 * k) = (PP ^ k) ^ 2 := by rw [mul_comm 2 k, pow_mul]
  have c1 : jk PP (2 * k + 1) = jk PP k + PP ^ k * jk PP k + (PP ^ k) ^ 2 := by
    rw [jk_succ, two_mul, jk_add, ← two_mul, e2]
  have c2 : jk PP (2 * k + 2) = jk PP (2 * k + 1) + (PP ^ k) ^ 2 * PP := by
    rw [← e2, ← pow_succ]; exact jk_succ _ _
  have c3 : jk PP (2 * k + 3) = jk PP (2 * k + 2) + (PP ^ k) ^ 2 * PP ^ 2 := by
    rw [← e2, ← pow_add]; exact jk_succ _ _
  have c4 : jk PP (2 * k + 4) = jk PP (2 * k + 3) + (PP ^ k) ^ 2 * PP ^ 3 := by
    rw [← e2, ← pow_add]; exact jk_succ _ _
  simp only [← c1, ← c2, ← c3, ← c4, ← ev', ← ew, ← e0] at key
  have hN : (jk PP (2 * k + 1) * jk PP (2 * k + 2) ^ 2 * jk PP (2 * k + 3)) * nfc PP k =
      PP ^ 2 * (PP ^ k) ^ 2 * jk PP (k + 1) ^ 4 := by
    rw [nfc, ← e2, ← pow_add, add_comm 2 (2 * k), mul_left_comm,
      Ring.mul_inverse_cancel _ (nfc_den_isUnit hu k), mul_one]
  refine ((nfc_den_isUnit hu k).mul ((hu 1).mul (hu (2 * k + 3)))).mul_left_cancel ?_
  change _ * (jk PP 2 * jk PP (2 * k + 4)) * _ = _ * (jk PP 2 * jk PP (2 * k + 4)) * _
  generalize (X * mp q (k + 1)).coeff k = e' at *
  generalize (mp q (k + 2)).coeff k = E at *
  generalize (mp q (k + 1)).coeff k = d at *
  generalize (mp q (k + 2)).coeff (k + 1) = d' at *
  generalize nfc PP k = N at *
  generalize jk PP (2 * k + 1) = b1 at *
  generalize jk PP (2 * k + 2) = b2 at *
  generalize jk PP (2 * k + 3) = b3 at *
  generalize jk PP (2 * k + 4) = b4 at *
  generalize jk PP (k + 1) = v at *
  generalize jk PP (k + 2) = w at *
  generalize jk PP 2 = t at *
  generalize jk PP k = u at *
  generalize PP ^ k = z at *
  linear_combination (b2 * b3 * b4) * h1 - (b1 * b2 ^ 2) * h4 -
    t * b1 * b3 * (b4 * (b2 * d + q * v ^ 2) - b2 * b4 * d') * h2 +
    t * b1 * b3 * b2 * q * v ^ 2 * h3 + key - t * b4 * hN

/-! ## The norm -/

theorem step_factor (k : ℕ) : H q (k + 1) = nfc PP k * H q k := by
  rw [H_succ q hu k, bracket_eq q hu k]

/-- **The little q-Legendre Haar norm (monic), in closed form.**
`h(P_n²) = Π_{k<n} P^{2k+2}[k+1]⁴ / ([2k+1][2k+2]²[2k+3])`, with `P = q²`. -/
theorem H_eq_prod (n : ℕ) : H q n = ∏ k ∈ range n, nfc PP k := by
  induction n with
  | zero => rw [H_zero, prod_range_zero]
  | succ n ih => rw [step_factor q hu n, ih, prod_range_succ, mul_comm]

/-- The norms are units. -/
theorem H_isUnit (n : ℕ) : IsUnit (H q n) := by
  rw [H_eq_prod q hu, IsUnit.prod_iff]
  exact fun k _ => nfc_isUnit (PP_isUnit q) hu k

/-- The same norm for the eigenpolynomial `p_n = c_n P_n` itself. -/
theorem haarState_jacobiPoly_sq_eq (n : ℕ) :
    haarState q (ev q (jacobiPoly q n) * ev q (jacobiPoly q n)) =
      ((jacobiPoly q n).coeff n) ^ 2 * ∏ k ∈ range n, nfc PP k := by
  rw [← H_eq_prod q hu, H, mp, map_smul, smul_mul_assoc, mul_smul_comm, map_smul, map_smul,
    smul_eq_mul, smul_eq_mul]
  have e := Ring.mul_inverse_cancel _ (coeff_jacobiPoly_isUnit q hu n)
  generalize Ring.inverse ((jacobiPoly q n).coeff n) = c' at e ⊢
  generalize (jacobiPoly q n).coeff n = c at e ⊢
  generalize haarState q (ev q (jacobiPoly q n) * ev q (jacobiPoly q n)) = h
  linear_combination (-h * (c * c' + 1)) * e

/-! ## The raising coupling, normalised -/

open QOU.FluidDynamics.HaarFieldInvariance in
/-- **The normalised raising coupling.** With `C_s` the raising coupling of
`q_ns_triad_raising_coupling` and `‖p‖² = h(p²)`,
`C_s² = (q⁻¹ κ_s)² · nfc(P, s+1) · ‖p_{s+2}‖² ‖p_{s+1}‖²`.
So `C_s² / (‖p_{s+2}‖² ‖p_{s+1}‖²) = q⁻² κ_s² · H_{s+2} / H_{s+1}`. -/
theorem coupling_raise_sq (s : ℕ) :
    haarState q (ev q (jacobiPoly q (s + 2)) *
        ((β q * δ q) * fieldPlus q (ev q (jacobiPoly q (s + 1))))) ^ 2 =
      (kap q s * qi) ^ 2 * nfc PP (s + 1) *
        haarState q (ev q (jacobiPoly q (s + 2)) * ev q (jacobiPoly q (s + 2))) *
        haarState q (ev q (jacobiPoly q (s + 1)) * ev q (jacobiPoly q (s + 1))) := by
  have hn : ∀ n, haarState q (ev q (jacobiPoly q n) * ev q (jacobiPoly q n)) =
      ((jacobiPoly q n).coeff n) ^ 2 * H q n := fun n => by
    rw [haarState_jacobiPoly_sq_eq q hu, H_eq_prod q hu]
  have h2 : H q (s + 2) = nfc PP (s + 1) * H q (s + 1) := step_factor q hu (s + 1)
  rw [coupling_raise q hu, hn (s + 2), hn (s + 1), h2]
  have e := Ring.mul_inverse_cancel _ (coeff_jacobiPoly_isUnit q hu (s + 2))
  generalize Ring.inverse ((jacobiPoly q (s + 2)).coeff (s + 2)) = b' at e ⊢
  generalize (jacobiPoly q (s + 2)).coeff (s + 2) = b at e ⊢
  generalize (jacobiPoly q (s + 1)).coeff (s + 1) = a
  generalize kap q s * (Units.val (q⁻¹)) = k
  generalize nfc ((q : K) * q) (s + 1) = N
  generalize H q (s + 1) = h
  linear_combination (k ^ 2 * a ^ 2 * b ^ 2 * N ^ 2 * h ^ 2 * (b * b' + 1)) * e

/-! ## Positivity over an ordered ring -/

section Positivity

variable [LinearOrder K] [IsStrictOrderedRing K]
omit hu

theorem jk_pos {P : K} (hP : 0 < P) (n : ℕ) : 0 < jk P (n + 1) := by
  rw [jk]
  exact sum_pos (fun i _ => pow_pos hP i) ⟨0, by simp⟩

theorem ringInverse_pos {x : K} (hx : IsUnit x) (h : 0 < x) : 0 < Ring.inverse x :=
  (mul_pos_iff_of_pos_left h).1 (by rw [Ring.mul_inverse_cancel _ hx]; exact one_pos)

theorem nfc_pos {P : K} (hP : 0 < P) (hu : ∀ n : ℕ, IsUnit (jk P (n + 1))) (k : ℕ) :
    0 < nfc P k :=
  mul_pos (mul_pos (pow_pos hP _) (pow_pos (jk_pos hP _) 4))
    (ringInverse_pos (nfc_den_isUnit hu k)
      (mul_pos (mul_pos (jk_pos hP _) (pow_pos (jk_pos hP _) 2)) (jk_pos hP _)))

include hu

/-- **The monic Haar norms are positive for `q > 0`**, at `q = 1` too. -/
theorem H_pos (hq : 0 < (q : K)) (n : ℕ) : 0 < H q n := by
  rw [H_eq_prod q hu]
  exact Finset.prod_pos fun k _ => nfc_pos (mul_pos hq hq) hu k

/-- **The Haar norm `‖p_n‖² = h(p_n²)` of the eigenpolynomial is positive for `q > 0`.** -/
theorem haarState_jacobiPoly_sq_pos (hq : 0 < (q : K)) (n : ℕ) :
    0 < haarState q (ev q (jacobiPoly q n) * ev q (jacobiPoly q n)) := by
  rw [haarState_jacobiPoly_sq_eq q hu, ← H_eq_prod q hu]
  exact mul_pos (Even.pow_pos (by decide) (coeff_jacobiPoly_isUnit q hu n).ne_zero) (H_pos q hu hq n)

end Positivity


end QOU.FluidDynamics.QLegendreNorm
