import QCalculus.HabiroTailStar
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Nat.Choose.Cast
import QCalculus.GaussBinomSymm
import QCalculus.HabiroDoubleTwist
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Coeff

/-!
# QCalculus.MasbaumTwistCoefficient — Masbaum's twist-knot coefficient as a chain sum

Bean `qou-28qh`, step P6.2b. Masbaum's twist-knot coefficient (Masbaum 2003, eq. (35)),
cleared of denominators, is
`M_p(n) = Σ_{k≤n} (-1)^k q^{k(k-1)/2 + p(k²+k)} (1 - q^{2k+1}) [2n+1; n-k]`.
Over any commutative ring we prove, with no fractions:

* `M_succ` — the Bailey step `M_{p+1}(n) = Σ_{j≤n} w(n,j) M_p(j)`, from the inner identity `innerId`
  (a `q`-Chu–Vandermonde sum `F_eq_one` and a factorial identity `gaussId`);
* `H_eq` — Cauchy's `q`-binomial theorem in homogeneous form,
  `Σ_j (-1)^j q^{C(j,2)} [N;j] x^j y^{N-j} = ∏_{i<N} (y - x q^i)`;
* `M_zero` — the base case `M_0(n) = δ_{n0} (1 - q)`, from `H_eq` at `x = 1`, `y = q^{n-1}`
  in `ℤ[X]` and transport along `ℤ[X] → R`;
* `M_succ_eq_chain'` — **`M_{p+1}(n) = C_p(n) · (q^{n+1}; q)_{n+1}`**, where `C_p` is the positive
  chain sum, equal to `chainPos` of `HabiroDoubleTwist` at the Habiro `q` (`chain_eq_chainPos`).
-/

namespace QCalculus.MasbaumTwist

open Finset QOU.QBeta.HabiroTailStar

variable {R : Type*} [CommRing R] (q : R)

/-- `(q^{a+1}; q)_j = ∏_{t<j} (1 - q^{a+t+1})`. -/
def P (a j : ℕ) : R := ∏ t ∈ range j, (1 - q ^ (a + t + 1))

theorem P_zero (a : ℕ) : P q a 0 = 1 := by simp [P]

theorem P_succ (a j : ℕ) : P q a (j + 1) = (1 - q ^ (a + 1)) * P q (a + 1) j := by
  rw [P, prod_range_succ', P]
  simp only [add_zero, mul_comm]
  congr 1
  refine prod_congr rfl fun t _ => ?_
  ring_nf

/-- The summand of `F(m, c) = Σ_{i+j=m} q^{i²+ci} [i+j; i] (q^{c+i+1}; q)_j`. -/
def T (c : ℕ) (p : ℕ × ℕ) : R :=
  q ^ (p.1 ^ 2 + c * p.1) * gaussBinom q (p.1 + p.2) p.1 * P q (c + p.1) p.2

/-- `F(m, c)`. -/
def F (m c : ℕ) : R := ∑ p ∈ antidiagonal m, T q c p

/-- The `[m; i-1]` half of the Pascal split. -/
def Y1 (c : ℕ) : ℕ × ℕ → R
  | (0, _) => 0
  | (i + 1, j) => q ^ ((i + 1) ^ 2 + c * (i + 1)) * gaussBinom q (i + j) i * P q (c + i + 1) j

/-- The `q^i [m; i]` half of the Pascal split. -/
def Y2 (c : ℕ) : ℕ × ℕ → R
  | (_, 0) => 0
  | (i, j + 1) => q ^ (i ^ 2 + c * i + i) * gaussBinom q (i + j) i * P q (c + i) (j + 1)

theorem T_split (c : ℕ) : ∀ p : ℕ × ℕ, p ≠ (0, 0) → T q c p = Y1 q c p + Y2 q c p
  | (0, 0), h => absurd rfl h
  | (0, j + 1), _ => by simp [T, Y1, Y2]
  | (i + 1, 0), _ => by
      simp only [T, Y1, Y2, add_zero, gaussBinom_self, P_zero]
  | (i + 1, j + 1), _ => by
      simp only [T, Y1, Y2]
      rw [show i + 1 + (j + 1) = (i + j + 1) + 1 by ring, gaussBinom_succ_succ,
        show i + 1 + j = i + j + 1 by ring, show c + (i + 1) = c + i + 1 by ring]
      ring

theorem sum_Y1 (c m : ℕ) :
    ∑ p ∈ antidiagonal (m + 1), Y1 q c p =
      ∑ p ∈ antidiagonal m,
        q ^ ((p.1 + 1) ^ 2 + c * (p.1 + 1)) * gaussBinom q (p.1 + p.2) p.1 *
          P q (c + p.1 + 1) p.2 := by
  rw [Finset.Nat.sum_antidiagonal_succ]
  simp [Y1]

theorem sum_Y2 (c m : ℕ) :
    ∑ p ∈ antidiagonal (m + 1), Y2 q c p =
      ∑ p ∈ antidiagonal m,
        q ^ (p.1 ^ 2 + c * p.1 + p.1) * gaussBinom q (p.1 + p.2) p.1 * P q (c + p.1) (p.2 + 1) := by
  rw [Finset.Nat.sum_antidiagonal_succ']
  simp [Y2]

/-- **`F(m+1, c) = F(m, c+1)`**: the two cross terms of the Pascal split cancel. -/
theorem F_succ (m c : ℕ) : F q (m + 1) c = F q m (c + 1) := by
  rw [F, sum_congr rfl fun p hp => T_split q c p (by
    rintro rfl; simp at hp), sum_add_distrib, sum_Y1, sum_Y2, ← sum_add_distrib, F]
  refine sum_congr rfl fun p _ => ?_
  rw [T, P_succ, show c + 1 + p.1 = c + p.1 + 1 by ring]
  ring

/-- **The q-Chu–Vandermonde lemma:** `Σ_{i+j=m} q^{i²+ci} [i+j; i] (q^{c+i+1}; q)_j = 1`. -/
theorem F_eq_one : ∀ m c : ℕ, F q m c = 1
  | 0, c => by simp [F, T, P_zero]
  | m + 1, c => by rw [F_succ, F_eq_one m (c + 1)]

/-! ### q-factorials -/

/-- `P q a (b+c) = P q a b * P q (a+b) c`. -/
theorem P_add (a b c : ℕ) : P q a (b + c) = P q a b * P q (a + b) c := by
  rw [P, prod_range_add, P, P]
  congr 1
  refine prod_congr rfl fun t _ => ?_
  ring_nf

/-- `(q;q)_{a+b} = (q;q)_a (q^{a+1};q)_b`. -/
theorem P0_add (a b : ℕ) : P q 0 (a + b) = P q 0 a * P q a b := by
  rw [P_add, zero_add]

/-- **`[a+b; a] (q;q)_a (q;q)_b = (q;q)_{a+b}`.** -/
theorem gaussBinom_mul_P0 : ∀ a b : ℕ,
    gaussBinom q (a + b) a * P q 0 a * P q 0 b = P q 0 (a + b)
  | 0, b => by simp [P_zero]
  | a + 1, 0 => by simp [gaussBinom_self, P_zero]
  | a + 1, b + 1 => by
      have h1 := gaussBinom_mul_P0 a (b + 1)
      have h2 := gaussBinom_mul_P0 (a + 1) b
      rw [show a + 1 + (b + 1) = (a + b + 1) + 1 by ring, gaussBinom_succ_succ]
      rw [show a + (b + 1) = a + b + 1 by ring] at h1
      rw [show a + 1 + b = a + b + 1 by ring] at h2
      have e1 : P q 0 (a + 1) = P q 0 a * (1 - q ^ (a + 1)) := by
        rw [P0_add]; simp [P]
      have e2 : P q 0 (b + 1) = P q 0 b * (1 - q ^ (b + 1)) := by
        rw [P0_add]; simp [P]
      have e3 : P q 0 (a + b + 1 + 1) = P q 0 (a + b + 1) * (1 - q ^ (a + b + 2)) := by
        rw [P0_add]; simp [P]
      have hq : q ^ (a + b + 2) = q ^ (a + 1) * q ^ (b + 1) := by rw [← pow_add]; ring_nf
      rw [e2] at h1
      rw [e1] at h2
      rw [e3, e1, e2, hq]
      linear_combination (1 - q ^ (a + 1)) * h1 + q ^ (a + 1) * (1 - q ^ (b + 1)) * h2

/-! ### The termwise factorial identity of the Bailey step -/

/-- Both sides times `(q;q)_i (q;q)_l (q;q)_{2k+1+i}` equal `(q;q)_{2n+1}`, `n = k+i+l`. -/
theorem gaussId_mul (k i l : ℕ) :
    gaussBinom q (2 * (k + i) + 1 + 2 * l) (2 * (k + i) + 1) * P q l l *
        gaussBinom q (2 * (k + i) + 1) i * (P q 0 i * P q 0 l * P q 0 (2 * k + 1 + i)) =
      gaussBinom q (2 * (k + i + l) + 1) (i + l) * gaussBinom q (i + l) i *
        P q (2 * k + 1 + i) l * (P q 0 i * P q 0 l * P q 0 (2 * k + 1 + i)) := by
  have hL1 := gaussBinom_mul_P0 q i (2 * k + 1 + i)
  have hL2 := P0_add q l l
  have hL3 := gaussBinom_mul_P0 q (2 * (k + i) + 1) (l + l)
  have hR1 := gaussBinom_mul_P0 q i l
  have hR2 := P0_add q (2 * k + 1 + i) l
  have hR3 := gaussBinom_mul_P0 q (i + l) (2 * k + 1 + i + l)
  rw [show i + (2 * k + 1 + i) = 2 * (k + i) + 1 by ring] at hL1
  rw [show 2 * (k + i) + 1 + (l + l) = 2 * (k + i) + 1 + 2 * l by ring] at hL3
  rw [show i + l + (2 * k + 1 + i + l) = 2 * (k + i + l) + 1 by ring] at hR3
  have hL : gaussBinom q (2 * (k + i) + 1 + 2 * l) (2 * (k + i) + 1) * P q l l *
        gaussBinom q (2 * (k + i) + 1) i * (P q 0 i * P q 0 l * P q 0 (2 * k + 1 + i)) =
      P q 0 (2 * (k + i) + 1 + 2 * l) := by
    rw [← hL3, ← hL1, hL2]; ring
  have hR : gaussBinom q (2 * (k + i + l) + 1) (i + l) * gaussBinom q (i + l) i *
        P q (2 * k + 1 + i) l * (P q 0 i * P q 0 l * P q 0 (2 * k + 1 + i)) =
      P q 0 (2 * (k + i + l) + 1) := by
    rw [← hR3, ← hR1, hR2]; ring
  rw [hL, hR, show 2 * (k + i) + 1 + 2 * l = 2 * (k + i + l) + 1 by ring]

theorem one_sub_X_pow_ne_zero (t : ℕ) : (1 - Polynomial.X ^ (t + 1) : Polynomial ℤ) ≠ 0 := by
  intro h
  have := congrArg (fun f => Polynomial.coeff f 0) h
  simp [Polynomial.coeff_one, Polynomial.coeff_X_pow] at this

theorem P_X_ne_zero (a b : ℕ) : P (Polynomial.X : Polynomial ℤ) a b ≠ 0 := by
  rw [P, prod_ne_zero_iff]
  intro t _
  rw [show a + t + 1 = (a + t) + 1 by ring]
  exact one_sub_X_pow_ne_zero (a + t)

theorem map_gaussBinom' {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (x : A) :
    ∀ n k : ℕ, f (gaussBinom x n k) = gaussBinom (f x) n k
  | 0, 0 => by simp
  | 0, k + 1 => by simp
  | n + 1, 0 => by simp [gaussBinom]
  | n + 1, k + 1 => by
    simp only [gaussBinom, map_add, map_mul, map_pow, map_gaussBinom' f x n k,
      map_gaussBinom' f x n (k + 1)]

theorem map_P {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (x : A) (a b : ℕ) :
    f (P x a b) = P (f x) a b := by
  simp [P, map_prod]

/-- **The termwise identity**, in every commutative ring (proved in `ℤ[X]`, then evaluated). -/
theorem gaussId (k i l : ℕ) :
    gaussBinom q (2 * (k + i) + 1 + 2 * l) (2 * (k + i) + 1) * P q l l *
        gaussBinom q (2 * (k + i) + 1) i =
      gaussBinom q (2 * (k + i + l) + 1) (i + l) * gaussBinom q (i + l) i *
        P q (2 * k + 1 + i) l := by
  have hX := mul_right_cancel₀
    (mul_ne_zero (mul_ne_zero (P_X_ne_zero 0 i) (P_X_ne_zero 0 l)) (P_X_ne_zero 0 (2 * k + 1 + i)))
    (gaussId_mul (Polynomial.X : Polynomial ℤ) k i l)
  have := congrArg (Polynomial.eval₂RingHom (Int.castRingHom R) q) hX
  simpa only [map_mul, map_gaussBinom', map_P, Polynomial.coe_eval₂RingHom,
    Polynomial.eval₂_X] using this

/-! ### The Bailey step, fraction-free -/

/-- Bailey weight `w(n, j) = q^{j²+j} [2n+1; 2j+1] (q^{n-j+1}; q)_{n-j}`. -/
def w (n j : ℕ) : R := q ^ (j ^ 2 + j) * gaussBinom q (2 * n + 1) (2 * j + 1) * P q (n - j) (n - j)

/-- The inner coefficient identity: `Σ_{j=k}^{k+m} w(k+m, j) [2j+1; j-k] = q^{k²+k} [2(k+m)+1; m]`. -/
theorem innerId (k m : ℕ) :
    ∑ i ∈ range (m + 1), w q (k + m) (k + i) * gaussBinom q (2 * (k + i) + 1) i =
      q ^ (k ^ 2 + k) * gaussBinom q (2 * (k + m) + 1) m := by
  have hF := F_eq_one q m (2 * k + 1)
  rw [F, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk] at hF
  calc ∑ i ∈ range (m + 1), w q (k + m) (k + i) * gaussBinom q (2 * (k + i) + 1) i
      = ∑ i ∈ range (m + 1), q ^ (k ^ 2 + k) * gaussBinom q (2 * (k + m) + 1) m *
          T q (2 * k + 1) (i, m - i) := by
        refine sum_congr rfl fun i hi => ?_
        have him : i ≤ m := Nat.lt_succ_iff.mp (mem_range.mp hi)
        obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le him
        have hg := gaussId q k i l
        rw [show 2 * (k + i) + 1 + 2 * l = 2 * (k + i + l) + 1 by ring] at hg
        simp only [w, T, show i + l - i = l by omega, show k + (i + l) = k + i + l by ring]
        rw [show k + i + l - (k + i) = l by omega,
          show (k + i) ^ 2 + (k + i) = (k ^ 2 + k) + (i ^ 2 + (2 * k + 1) * i) by ring, pow_add]
        linear_combination q ^ (k ^ 2 + k) * q ^ (i ^ 2 + (2 * k + 1) * i) * hg
    _ = q ^ (k ^ 2 + k) * gaussBinom q (2 * (k + m) + 1) m := by
        rw [← mul_sum, hF, mul_one]

/-- Masbaum's summand, cleared of denominators:
`α_p(k) = (-1)^k q^{k(k-1)/2 + p(k²+k)} (1 - q^{2k+1})`. -/
def alpha (p k : ℕ) : R := (-1) ^ k * q ^ (k * (k - 1) / 2 + p * (k ^ 2 + k)) * (1 - q ^ (2 * k + 1))

theorem alpha_succ (p k : ℕ) : alpha q (p + 1) k = q ^ (k ^ 2 + k) * alpha q p k := by
  rw [alpha, alpha, show k * (k - 1) / 2 + (p + 1) * (k ^ 2 + k)
      = (k ^ 2 + k) + (k * (k - 1) / 2 + p * (k ^ 2 + k)) by ring, pow_add]
  ring

/-- **Masbaum's sum** `M_p(n) = Σ_{k≤n} α_p(k) [2n+1; n-k]` (his (35) times `(q;q)_{2n+1}/(q;q)_n`,
up to the normalisation recorded in the audit). -/
def M (p n : ℕ) : R := ∑ k ∈ range (n + 1), alpha q p k * gaussBinom q (2 * n + 1) (n - k)

/-- **The Bailey step, fraction-free:** `M_{p+1}(n) = Σ_{j≤n} w(n,j) M_p(j)`. -/
theorem M_succ (p n : ℕ) : M q (p + 1) n = ∑ j ∈ range (n + 1), w q n j * M q p j := by
  simp only [M, mul_sum, range_eq_Ico]
  rw [← sum_Ico_Ico_comm (f := fun k j => w q n j * (alpha q p k *
    gaussBinom q (2 * j + 1) (j - k)))]
  refine sum_congr rfl fun k hk => ?_
  have hkn : k ≤ n := Nat.lt_succ_iff.mp (mem_Ico.mp hk).2
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hkn
  rw [sum_Ico_eq_sum_range, show k + m + 1 - k = m + 1 by omega, alpha_succ]
  have hI := innerId q k m
  simp only [show ∀ i, k + i - k = i from fun i => by omega]
  calc q ^ (k ^ 2 + k) * alpha q p k * gaussBinom q (2 * (k + m) + 1) m
      = alpha q p k * (q ^ (k ^ 2 + k) * gaussBinom q (2 * (k + m) + 1) m) := by ring
    _ = alpha q p k * ∑ i ∈ range (m + 1), w q (k + m) (k + i) *
          gaussBinom q (2 * (k + i) + 1) i := by rw [hI]
    _ = _ := by rw [mul_sum]; refine sum_congr rfl fun i _ => ?_; ring

/-! ### From the Bailey step to the chain sum -/

theorem gaussId2_mul (j l : ℕ) :
    gaussBinom q (2 * (j + l) + 1) (2 * j + 1) * P q l l * P q j (j + 1) * (P q 0 j * P q 0 l) =
      gaussBinom q (j + l) j * P q (j + l) (j + l + 1) * (P q 0 j * P q 0 l) := by
  have h1 := P0_add q l l
  have h2 := P0_add q j (j + 1)
  have h3 := gaussBinom_mul_P0 q (2 * j + 1) (l + l)
  have h4 := gaussBinom_mul_P0 q j l
  have h5 := P0_add q (j + l) (j + l + 1)
  rw [show 2 * j + 1 + (l + l) = 2 * (j + l) + 1 by ring] at h3
  rw [show j + (j + 1) = 2 * j + 1 by ring] at h2
  rw [show j + l + (j + l + 1) = 2 * (j + l) + 1 by ring] at h5
  have hL : gaussBinom q (2 * (j + l) + 1) (2 * j + 1) * P q l l * P q j (j + 1) *
      (P q 0 j * P q 0 l) = P q 0 (2 * (j + l) + 1) := by
    rw [← h3, h1, h2]; ring
  have hR : gaussBinom q (j + l) j * P q (j + l) (j + l + 1) * (P q 0 j * P q 0 l) =
      P q 0 (2 * (j + l) + 1) := by
    rw [h5, ← h4]; ring
  rw [hL, hR]

theorem gaussId2 (j l : ℕ) :
    gaussBinom q (2 * (j + l) + 1) (2 * j + 1) * P q l l * P q j (j + 1) =
      gaussBinom q (j + l) j * P q (j + l) (j + l + 1) := by
  have hX := mul_right_cancel₀ (mul_ne_zero (P_X_ne_zero 0 j) (P_X_ne_zero 0 l))
    (gaussId2_mul (Polynomial.X : Polynomial ℤ) j l)
  have := congrArg (Polynomial.eval₂RingHom (Int.castRingHom R) q) hX
  simpa only [map_mul, map_gaussBinom', map_P, Polynomial.coe_eval₂RingHom,
    Polynomial.eval₂_X] using this

/-- The positive chain sum `C_{p+1}(n)` over any ring (as `chainPos` of `HabiroDoubleTwist`). -/
def chain : ℕ → ℕ → R
  | 0, _ => 1
  | p + 1, n => ∑ j ∈ range (n + 1), q ^ (j ^ 2 + j) * gaussBinom q n j * chain p j

theorem gaussBinom_one_mul (N : ℕ) : gaussBinom q N 1 * (1 - q) = 1 - q ^ N := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [show (1 : ℕ) = 0 + 1 from rfl, gaussBinom_succ_succ, gaussBinom_zero]
    rw [show (0 + 1 : ℕ) = 1 from rfl] at *
    linear_combination q * ih

/-- **Masbaum's coefficient is the chain sum**, given the base case `M_0(n) = δ_{n0} (1 - q)`. -/
theorem M_succ_eq_chain (h0 : ∀ n, M q 0 n = if n = 0 then 1 - q else 0) :
    ∀ p n, M q (p + 1) n = chain q p n * P q n (n + 1)
  | 0, n => by
      rw [M_succ, sum_eq_single 0 (fun j _ hj => by rw [h0, if_neg hj, mul_zero])
        (fun h => absurd (mem_range.mpr (Nat.succ_pos n)) h), h0, if_pos rfl, chain, one_mul, w]
      have hP : P q n (n + 1) = P q n n * (1 - q ^ (2 * n + 1)) := by
        rw [P, prod_range_succ, ← P, show n + n + 1 = 2 * n + 1 by ring]
      have hg := gaussBinom_one_mul q (2 * n + 1)
      rw [hP, Nat.sub_zero]
      linear_combination P q n n * hg
  | p + 1, n => by
      rw [M_succ, chain, sum_mul]
      refine sum_congr rfl fun j hj => ?_
      rw [M_succ_eq_chain h0 p j]
      have hjn : j ≤ n := Nat.lt_succ_iff.mp (mem_range.mp hj)
      obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le hjn
      have hg := gaussId2 q j l
      rw [w, show j + l - j = l by omega]
      linear_combination q ^ (j ^ 2 + j) * chain q p j * hg

/-! ### The base case: the homogeneous Cauchy `q`-binomial theorem -/

/-- `H_N(x,y) = Σ_j (-1)^j q^{C(j,2)} [N;j] x^j y^{N-j}`. -/
def H (N : ℕ) (x y : R) : R :=
  ∑ j ∈ range (N + 1), (-1) ^ j * q ^ (j.choose 2) * gaussBinom q N j * x ^ j * y ^ (N - j)

theorem choose_two_succ (j : ℕ) : (j + 1).choose 2 = j.choose 2 + j := by
  rw [Nat.choose_succ_succ, Nat.choose_one_right, add_comm]

/-- **Cauchy's `q`-binomial theorem, homogeneous form:**
`H_N(x,y) = ∏_{i<N} (y - x q^i)`. -/
theorem H_eq : ∀ (N : ℕ) (x y : R), H q N x y = ∏ i ∈ range N, (y - x * q ^ i)
  | 0, x, y => by simp [H]
  | N + 1, x, y => by
      have ih := H_eq N (x * q) y
      simp only [mul_assoc, ← pow_succ'] at ih
      rw [prod_range_succ', ← ih]
      simp only [H, pow_zero, mul_one]
      rw [sum_range_succ' _ (N + 1)]
      simp only [gaussBinom_succ_succ, mul_add, add_mul, sum_add_distrib]
      rw [sum_range_succ (fun j => (-1) ^ (j + 1) * q ^ (j + 1).choose 2 *
        (q ^ (j + 1) * gaussBinom q N (j + 1)) * x ^ (j + 1) * y ^ (N + 1 - (j + 1))) N,
        gaussBinom_eq_zero_of_lt q (Nat.lt_succ_self N)]
      rw [sum_range_succ' (fun j => (-1) ^ j * q ^ j.choose 2 * gaussBinom q N j *
        (x * q) ^ j * y ^ (N - j)) N]
      have hA : ∀ j ∈ range (N + 1), (-1) ^ (j + 1) * q ^ (j + 1).choose 2 * gaussBinom q N j *
          x ^ (j + 1) * y ^ (N + 1 - (j + 1)) =
          -((-1) ^ j * q ^ j.choose 2 * gaussBinom q N j * (x * q) ^ j * y ^ (N - j) * x) := by
        intro j _
        rw [choose_two_succ, Nat.add_sub_add_right]; ring
      have hB : ∀ j ∈ range N, (-1) ^ (j + 1) * q ^ (j + 1).choose 2 *
          (q ^ (j + 1) * gaussBinom q N (j + 1)) * x ^ (j + 1) * y ^ (N + 1 - (j + 1)) =
          (-1) ^ (j + 1) * q ^ (j + 1).choose 2 * gaussBinom q N (j + 1) * (x * q) ^ (j + 1) *
            y ^ (N - (j + 1)) * y := by
        intro j hj
        have : N + 1 - (j + 1) = N - (j + 1) + 1 := by have := mem_range.mp hj; omega
        rw [this]; ring
      rw [sum_congr rfl hA, sum_congr rfl hB, sum_neg_distrib]
      rw [← sum_mul, ← sum_mul, sum_range_succ' (fun j => (-1) ^ j * q ^ j.choose 2 *
        gaussBinom q N j * (x * q) ^ j * y ^ (N - j))]
      simp only [mul_zero, zero_mul, add_zero, pow_zero, one_mul, mul_one, gaussBinom_zero,
        Nat.sub_zero, Nat.sub_self, show Nat.choose 0 2 = 0 from rfl]
      rw [pow_succ y N]
      ring

/-- Natural-number exponent bookkeeping, done over `ℚ`. -/
theorem expo1 (n k : ℕ) (hn : 1 ≤ n) (hk : k ≤ n) :
    n.choose 2 + (n - 1) * (n + 1) + k.choose 2 =
      (n - k).choose 2 + (n - 1) * (2 * n + 1 - (n - k)) := by
  have h : ((n.choose 2 + (n - 1) * (n + 1) + k.choose 2 : ℕ) : ℚ) =
      (((n - k).choose 2 + (n - 1) * (2 * n + 1 - (n - k)) : ℕ) : ℚ) := by
    have h2 : n - k ≤ 2 * n + 1 := by omega
    push_cast [Nat.cast_choose_two, Nat.cast_sub hn, Nat.cast_sub hk, Nat.cast_sub h2]
    ring
  exact_mod_cast h

theorem expo2 (n k : ℕ) (hn : 1 ≤ n) (hk : k ≤ n) :
    n.choose 2 + (n - 1) * (n + 1) + (k.choose 2 + (2 * k + 1)) =
      (n + 1 + k).choose 2 + (n - 1) * (2 * n + 1 - (n + 1 + k)) := by
  have h : ((n.choose 2 + (n - 1) * (n + 1) + (k.choose 2 + (2 * k + 1)) : ℕ) : ℚ) =
      (((n + 1 + k).choose 2 + (n - 1) * (2 * n + 1 - (n + 1 + k)) : ℕ) : ℚ) := by
    have h2 : n + 1 + k ≤ 2 * n + 1 := by omega
    push_cast [Nat.cast_choose_two, Nat.cast_sub hn, Nat.cast_sub hk, Nat.cast_sub h2]
    ring
  exact_mod_cast h

/-- `q^C · (-1)^n · M_0(n) = H_{2n+1}(1, q^{n-1})` for `n ≥ 1`. -/
theorem M0_eq_H (n : ℕ) (hn : 1 ≤ n) :
    q ^ (n.choose 2 + (n - 1) * (n + 1)) * ((-1) ^ n * M q 0 n) =
      H q (2 * n + 1) 1 (q ^ (n - 1)) := by
  rw [H, show 2 * n + 1 + 1 = (n + 1) + (n + 1) by ring, sum_range_add,
    ← sum_range_reflect _ (n + 1), ← sum_add_distrib, M, mul_sum, mul_sum]
  refine sum_congr rfl fun k hk => ?_
  have hkn : k ≤ n := Nat.lt_succ_iff.mp (mem_range.mp hk)
  rw [show n + 1 - 1 - k = n - k by omega]
  have hs : gaussBinom q (2 * n + 1) (n + 1 + k) = gaussBinom q (2 * n + 1) (n - k) := by
    have := QOU.MathlibExt.GaussBinomSymm.gaussBinom_symm q (n - k) (n + 1 + k)
    rwa [show n - k + (n + 1 + k) = 2 * n + 1 by omega, eq_comm] at this
  rw [hs, alpha, zero_mul, add_zero, ← Nat.choose_two_right]
  have hsign : ((-1 : R) ^ n) * (-1) ^ k = (-1) ^ (n - k) := by
    conv_lhs => rw [show n = (n - k) + k by omega]
    rw [pow_add, mul_assoc, ← pow_add, ← two_mul, pow_mul]; simp
  have hsign2 : ((-1 : R) ^ n) * (-1) ^ k = -(-1) ^ (n + 1 + k) := by
    rw [← pow_add, show n + 1 + k = (n + k) + 1 by ring, pow_succ]; ring
  have e1 := expo1 n k hn hkn
  have e2 := expo2 n k hn hkn
  rw [one_pow, one_pow, mul_one, mul_one, ← pow_mul, ← pow_mul]
  have l1 : q ^ (n.choose 2 + (n - 1) * (n + 1)) * q ^ k.choose 2 =
      q ^ ((n - k).choose 2) * q ^ ((n - 1) * (2 * n + 1 - (n - k))) := by
    rw [← pow_add, ← pow_add, e1]
  have l2 : q ^ (n.choose 2 + (n - 1) * (n + 1)) * (q ^ k.choose 2 * q ^ (2 * k + 1)) =
      q ^ ((n + 1 + k).choose 2) * q ^ ((n - 1) * (2 * n + 1 - (n + 1 + k))) := by
    rw [← pow_add, ← pow_add, ← pow_add, e2]
  rw [← hsign, mul_comm (n - 1) (2 * n + 1 - (n - k)), mul_comm (n - 1) (2 * n + 1 - (n + 1 + k)),
    pow_mul, pow_mul] at *
  linear_combination ((-1 : R) ^ n * (-1) ^ k * gaussBinom q (2 * n + 1) (n - k)) * l1 -
    ((-1 : R) ^ n * (-1) ^ k * gaussBinom q (2 * n + 1) (n - k)) * l2

theorem M0_X (n : ℕ) (hn : 1 ≤ n) : M (Polynomial.X : Polynomial ℤ) 0 n = 0 := by
  have h := M0_eq_H (Polynomial.X : Polynomial ℤ) n hn
  rw [H_eq, prod_eq_zero (i := n - 1) (mem_range.mpr (by omega)) (by simp)] at h
  rcases mul_eq_zero.mp h with h | h
  · exact absurd h (pow_ne_zero _ Polynomial.X_ne_zero)
  · exact (mul_eq_zero.mp h).resolve_left (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero))

theorem map_M {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (x : A) (p n : ℕ) :
    f (M x p n) = M (f x) p n := by
  simp only [M, alpha, map_sum, map_mul, map_pow, map_neg, map_one, map_sub, map_gaussBinom']

/-- **The base case** `M_0(n) = δ_{n0} (1 - q)`. -/
theorem M_zero (n : ℕ) : M q 0 n = if n = 0 then 1 - q else 0 := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [M, alpha]
  · rw [if_neg hn.ne', ← show Polynomial.eval₂RingHom (Int.castRingHom R) q Polynomial.X = q by
      simp, ← map_M, M0_X n hn, map_zero]

/-- **Masbaum's twist-knot coefficient is the positive chain sum** (qou-28qh, P6.2b):
`M_{p+1}(n) = C_p(n) · (q^{n+1}; q)_{n+1}`, over any commutative ring. -/
theorem M_succ_eq_chain' (p n : ℕ) : M q (p + 1) n = chain q p n * P q n (n + 1) :=
  M_succ_eq_chain q (M_zero q) p n

/-- `chain` at the Habiro `q` is `chainPos` of `HabiroDoubleTwist`. -/
theorem chain_eq_chainPos {S : Type*} [CommRing S] :
    ∀ p n, chain (QCalculus.HabiroSeries.q : QCalculus.HabiroSeries.Habiro S) p n =
      QCalculus.HabiroSeries.chainPos p n
  | 0, _ => rfl
  | p + 1, n => by
      simp only [chain, QCalculus.HabiroSeries.chainPos]
      exact sum_congr rfl fun j _ => by rw [chain_eq_chainPos p j]

end QCalculus.MasbaumTwist
