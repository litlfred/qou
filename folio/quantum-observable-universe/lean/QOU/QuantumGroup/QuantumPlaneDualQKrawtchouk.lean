import QOU.QuantumGroup.QuantumPlaneCoactionSpectrum

/-!
# Dual q-Krawtchouk polynomials from a twisted primitive on the quantum plane

On the degree-`N` part of the quantum plane, take the monomial basis `e_a = vᵃ u^{N−a}`,
`a = 0, …, N`. There `U_q(sl₂)` acts by `E e_a = [N−a] e_{a+1}`, `F e_a = [a] e_{a−1}` and
`K e_a = q^{2a−N} e_a` (the monomial formulas `E_mono`, `F_mono`, `Kp_mono` of the covariant
plane representation). For a parameter `c` take the twisted primitive

  `T = (q − q⁻¹) E − c q⁻¹ (q − q⁻¹) F K + (1 + c) K`

(Koornwinder's `X_σ A` up to the units `i`, `q^{1/2}`; Koelink, *Askey–Wilson polynomials and
the quantum SU(2) group: survey and applications*, Acta Appl. Math. 44 (1996), arXiv:math/9407214,
§5, Prop. 5.2; Koornwinder, Indag. Math. 51 (1989) 97–117).

This file is ring-first: `R` is any commutative ring, `q : Rˣ`, `c : R`, and no division occurs.

* `T` is written on coefficient vectors `w : ℕ → R` (`Tw`).
* `U λ a` is the monic three-term recurrence of `T` (`U 0 = 1`, `U 1 = λ − d₀`,
  `U (a+2) = (λ − d_{a+1}) U (a+1) − (q − q⁻¹)[N−a] τ_a U a`); its values are the monic dual
  q-Krawtchouk polynomials in base `q²` (KLS §14.17; checked against the `₃φ₂` for `N ≤ 3`
  symbolically, not claimed in Lean).
* `Tw_eigenRow`, `Tw_lastRow`, `eigen_iff`: the vector `w_a = (∏_{a ≤ j < N} τ_j) · U λ a`
  satisfies `(T w)_a = λ w_a` for every row `a < N`, for every `N`, and
  `(T w)_N = λ w_N − U λ (N+1)`. So `w` is an eigenvector exactly when `U λ (N+1) = 0`.
* `charPoly_N0` … `charPoly_N3`: the brief's `N ≤ 3` cases, by explicit certificates.
* `U_newton`, `charPoly` (every `N`): `U_a(λ) = Σ_i b(a,i) ∏_{j<i} (λ − λ_j)` with explicit
  Newton coefficients `b(a,i)` (a `₃φ₂` in Newton form), and
  `U λ (N+1) = ∏_{x=0}^{N} (λ − (q^{N−2x} + c q^{2x−N}))`.
* `eigen_lamN`: every `q^{N−2x} + c q^{2x−N}`, `x = 0, …, N`, is an eigenvalue of `T`, with the
  dual q-Krawtchouk eigenvector `w`.
* `lamN_sub`, `isUnit_lamN_sub_iff`: `λ_x − λ_y = (q^{N−2x} − q^{N−2y})(1 − c q^{2x+2y−2N})`, so the
  eigenvalues are distinct (unit gaps) exactly when both factors are units.
* `christoffelDarboux`, `orthogonality`: the ring-form Christoffel–Darboux identity for every `n`,
  and orthogonality `Σ_a U_a(λ_x) U_a(λ_y) w_a = 0` for `x ≠ y` with a unit gap, the weight
  `w_a = ∏_{a ≤ j < N} (q − q⁻¹)[N−j] τ_j`.
* `norm_eq`: the norm `Σ_a U_a(λ_x)² w_a = U_N(λ_x) ∏_{y ≠ x} (λ_x − λ_y)` (proved in `R[X]` by
  cancelling the monic `X − λ_x`).
* `eigvec_independent`: with unit gaps and unit norms the `N + 1` eigenvectors are linearly
  independent. Not established here: a closed form of `U_N(λ_x)` (symbolically `c^x` times a
  power of `q` times `∏_{m ≤ N} (q^m − q^{−m})` for `N ≤ 4`), and spanning over a ring.
-/

namespace QOU.QuantumGroup.QuantumPlaneDualQKrawtchouk

open QOU.QuantumGroup.QuantumPlaneCoactionSpectrum Finset

variable {R : Type*} [CommRing R] (q : Rˣ) (c : R) (N : ℕ)

local notation "qi" => (((q⁻¹ : Rˣ)) : R)

/-- Diagonal of `T`: `(1 + c) q^{2a−N}`. -/
def dg (a : ℕ) : R := (1 + c) * (q : R) ^ (2 * a) * qi ^ N

/-- `F K` coefficient of `T` from row `j+1` to row `j`: `−c (q − q⁻¹) q^{2j+1−N} [j+1]`. -/
def tau (j : ℕ) : R :=
  -(c * ((q : R) - qi)) * (q : R) ^ (2 * j + 1) * qi ^ N * sym (q : R) qi (j + 1)

/-- The twisted primitive `T` on a coefficient vector `w` (rows `0..N`). -/
def Tw (w : ℕ → R) : ℕ → R
  | 0 => (if 0 < N then tau q c N 0 * w 1 else 0) + dg q c N 0 * w 0
  | a + 1 => ((q : R) - qi) * sym (q : R) qi (N - a) * w a +
      (if a + 1 < N then tau q c N (a + 1) * w (a + 2) else 0) + dg q c N (a + 1) * w (a + 1)

/-- The monic three-term recurrence of `T` (monic dual q-Krawtchouk). -/
def U (lam : R) : ℕ → R
  | 0 => 1
  | 1 => lam - dg q c N 0
  | a + 2 => (lam - dg q c N (a + 1)) * U lam (a + 1) -
      ((q : R) - qi) * sym (q : R) qi (N - a) * tau q c N a * U lam a

/-- Weights `∏_{a ≤ j < N} τ_j`. -/
def P (a : ℕ) : R := ∏ j ∈ Ico a N, tau q c N j

/-- The candidate eigenvector. -/
def w (lam : R) (a : ℕ) : R := P q c N a * U q c N lam a

theorem P_step {a : ℕ} (h : a < N) : P q c N a = tau q c N a * P q c N (a + 1) := by
  unfold P
  rw [Finset.prod_eq_prod_Ico_succ_bot h]

theorem P_top : P q c N N = 1 := by simp [P]

/-- **Rows `a < N`.** `(T w)_a = λ w_a`. -/
theorem Tw_eigenRow (lam : R) {a : ℕ} (ha : a < N) :
    Tw q c N (w q c N lam) a = lam * w q c N lam a := by
  rcases a with _ | a
  · simp only [Tw, if_pos ha, w, U]
    rw [P_step q c N ha]
    ring
  · simp only [Tw, if_pos ha, w]
    rw [P_step q c N (by omega : a < N), P_step q c N ha]
    simp only [U]
    ring

/-- **Last row.** `(T w)_N = λ w_N − U λ (N+1)`. -/
theorem Tw_lastRow (lam : R) :
    Tw q c N (w q c N lam) N = lam * w q c N lam N - U q c N lam (N + 1) := by
  rcases N with _ | N
  · simp [Tw, w, U, P_top]
  · simp only [Tw, lt_irrefl, if_false, add_zero, w]
    rw [P_step q c (N + 1) (Nat.lt_succ_self N), P_top]
    simp only [U, Nat.add_sub_cancel_left]
    ring

/-- `w` is an eigenvector with eigenvalue `λ` iff `U λ (N+1) = 0`. -/
theorem eigen_iff (lam : R) :
    (∀ a ≤ N, Tw q c N (w q c N lam) a = lam * w q c N lam a) ↔ U q c N lam (N + 1) = 0 := by
  constructor
  · intro h
    have := h N le_rfl
    rw [Tw_lastRow] at this
    linear_combination -this
  · intro h a ha
    rcases Nat.lt_or_eq_of_le ha with ha | rfl
    · exact Tw_eigenRow q c N lam ha
    · rw [Tw_lastRow, h, sub_zero]

theorem qq1 : (q : R) * qi = 1 := by simp

/-- Spectrum for `N = 0`. -/
theorem charPoly_N0 (lam : R) :
    U q c 0 lam 1 = (lam - ((q:R) ^ 0 * qi ^ 0 + c * (q:R) ^ 0 * qi ^ 0)) := by
  have hq := qq1 q
  simp only [U, dg, tau, sym, Nat.reduceSub, Nat.reduceAdd, Nat.reduceMul]
  linear_combination (0) * hq

/-- Spectrum for `N = 1`. -/
theorem charPoly_N1 (lam : R) :
    U q c 1 lam 2 = (lam - ((q:R) ^ 1 * qi ^ 0 + c * (q:R) ^ 0 * qi ^ 1)) * (lam - ((q:R) ^ 1 * qi ^ 2 + c * (q:R) ^ 2 * qi ^ 1)) := by
  have hq := qq1 q
  simp only [U, dg, tau, sym, Nat.reduceSub, Nat.reduceAdd, Nat.reduceMul]
  linear_combination (-lam*(q:R) + lam*qi) * hq

/-- Spectrum for `N = 2`. -/
theorem charPoly_N2 (lam : R) :
    U q c 2 lam 3 = (lam - ((q:R) ^ 2 * qi ^ 0 + c * (q:R) ^ 0 * qi ^ 2)) * (lam - ((q:R) ^ 2 * qi ^ 2 + c * (q:R) ^ 2 * qi ^ 2)) * (lam - ((q:R) ^ 2 * qi ^ 4 + c * (q:R) ^ 4 * qi ^ 2)) := by
  have hq := qq1 q
  simp only [U, dg, tau, sym, Nat.reduceSub, Nat.reduceAdd, Nat.reduceMul]
  linear_combination (-lam^2*(q:R)^3*qi - lam^2*(q:R)^2 + lam^2*(q:R)*qi^3 + lam^2*qi^2 + lam*c*(q:R)^5*qi^3 - lam*c*(q:R)^3*qi^5 + lam*c*(q:R)^3*qi^3 - lam*c*(q:R)*qi^5 + lam*(q:R)^5*qi^3 + lam*(q:R)^4*qi^2 - lam*(q:R)^3*qi^5 - lam*(q:R)^2*qi^4 + c^2*(q:R)^6*qi^4 - c^2*(q:R)^5*qi^5 - c^2*(q:R)^4*qi^6 + c^2*(q:R)^3*qi^7 + c*(q:R)^6*qi^4 - c*(q:R)^5*qi^5 - c*(q:R)^4*qi^6 + c*(q:R)^3*qi^7) * hq

/-- Spectrum for `N = 3`. -/
theorem charPoly_N3 (lam : R) :
    U q c 3 lam 4 = (lam - ((q:R) ^ 3 * qi ^ 0 + c * (q:R) ^ 0 * qi ^ 3)) * (lam - ((q:R) ^ 3 * qi ^ 2 + c * (q:R) ^ 2 * qi ^ 3)) * (lam - ((q:R) ^ 3 * qi ^ 4 + c * (q:R) ^ 4 * qi ^ 3)) * (lam - ((q:R) ^ 3 * qi ^ 6 + c * (q:R) ^ 6 * qi ^ 3)) := by
  have hq := qq1 q
  simp only [U, dg, tau, sym, Nat.reduceSub, Nat.reduceAdd, Nat.reduceMul]
  linear_combination (-lam^3*(q:R)^5*qi^2 - lam^3*(q:R)^4*qi - lam^3*(q:R)^3*qi^2 - lam^3*(q:R)^3 + lam^3*(q:R)^2*qi^5 + lam^3*(q:R)^2*qi^3 + lam^3*(q:R)*qi^4 + lam^3*qi^3 + 2*lam^2*c*(q:R)^9*qi^5 - lam^2*c*(q:R)^8*qi^6 + lam^2*c*(q:R)^8*qi^4 + lam^2*c*(q:R)^7*qi^5 - lam^2*c*(q:R)^6*qi^8 - lam^2*c*(q:R)^5*qi^7 + 3*lam^2*c*(q:R)^5*qi^5 - lam^2*c*(q:R)^4*qi^8 - lam^2*c*(q:R)^4*qi^6 + lam^2*c*(q:R)^4*qi^4 - lam^2*c*(q:R)^3*qi^7 + lam^2*c*(q:R)^3*qi^5 - lam^2*c*(q:R)^2*qi^8 - lam^2*c*(q:R)^2*qi^6 - lam^2*c*(q:R)*qi^7 + lam^2*(q:R)^9*qi^5 + lam^2*(q:R)^8*qi^4 + lam^2*(q:R)^7*qi^5 + lam^2*(q:R)^7*qi^3 + lam^2*(q:R)^6*qi^4 + lam^2*(q:R)^6*qi^2 - lam^2*(q:R)^5*qi^9 - lam^2*(q:R)^5*qi^7 - lam^2*(q:R)^4*qi^8 - lam^2*(q:R)^4*qi^6 - lam^2*(q:R)^3*qi^7 - lam^2*(q:R)^2*qi^6 + lam*c^2*(q:R)^12*qi^7 - 3*lam*c^2*(q:R)^11*qi^8 + lam*c^2*(q:R)^11*qi^6 + lam*c^2*(q:R)^10*qi^9 - lam*c^2*(q:R)^10*qi^7 - 2*lam*c^2*(q:R)^9*qi^8 + lam*c^2*(q:R)^9*qi^6 + lam*c^2*(q:R)^8*qi^11 - lam*c^2*(q:R)^8*qi^7 + lam*c^2*(q:R)^7*qi^10 - lam*c^2*(q:R)^7*qi^8 + lam*c^2*(q:R)^7*qi^6 + lam*c^2*(q:R)^6*qi^11 - lam*c^2*(q:R)^6*qi^9 + lam*c^2*(q:R)^5*qi^10 - 2*lam*c^2*(q:R)^5*qi^8 + lam*c^2*(q:R)^4*qi^11 + lam*c^2*(q:R)^3*qi^10 - lam*c*(q:R)^12*qi^5 - 2*lam*c*(q:R)^11*qi^8 + lam*c*(q:R)^11*qi^6 - lam*c*(q:R)^10*qi^5 + lam*c*(q:R)^9*qi^10 - 2*lam*c*(q:R)^9*qi^8 + 2*lam*c*(q:R)^9*qi^6 - 2*lam*c*(q:R)^8*qi^7 + lam*c*(q:R)^7*qi^12 + lam*c*(q:R)^7*qi^6 + lam*c*(q:R)^6*qi^11 - 2*lam*c*(q:R)^6*qi^9 + lam*c*(q:R)^5*qi^12 + 2*lam*c*(q:R)^5*qi^10 - 2*lam*c*(q:R)^5*qi^8 + lam*c*(q:R)^4*qi^11 + lam*c*(q:R)^3*qi^10 - lam*(q:R)^11*qi^8 - lam*(q:R)^10*qi^7 - lam*(q:R)^9*qi^8 - lam*(q:R)^9*qi^6 + lam*(q:R)^8*qi^11 + lam*(q:R)^8*qi^9 + lam*(q:R)^7*qi^10 + lam*(q:R)^6*qi^9 - c^3*(q:R)^13*qi^9 - c^3*(q:R)^12*qi^10 + 3*c^3*(q:R)^11*qi^11 - c^3*(q:R)^11*qi^9 + c^3*(q:R)^10*qi^10 - c^3*(q:R)^8*qi^14 + c^3*(q:R)^8*qi^12 - c^3*(q:R)^7*qi^13 - c^2*(q:R)^15*qi^7 + 2*c^2*(q:R)^14*qi^8 - c^2*(q:R)^14*qi^6 - 3*c^2*(q:R)^13*qi^9 + 2*c^2*(q:R)^13*qi^7 - c^2*(q:R)^12*qi^8 + 2*c^2*(q:R)^11*qi^11 + 2*c^2*(q:R)^10*qi^12 - 2*c^2*(q:R)^10*qi^10 - c^2*(q:R)^9*qi^13 + 2*c^2*(q:R)^9*qi^11 + c^2*(q:R)^8*qi^12 - c^2*(q:R)^7*qi^15 - c^2*(q:R)^6*qi^14 - c*(q:R)^13*qi^9 - c*(q:R)^12*qi^10 + 3*c*(q:R)^11*qi^11 - c*(q:R)^11*qi^9 + c*(q:R)^10*qi^10 - c*(q:R)^8*qi^14 + c*(q:R)^8*qi^12 - c*(q:R)^7*qi^13) * hq

/-! ## The spectrum for every `N`

Expand `U_a` in the Newton basis `∏_{j<i} (λ − λ_j)` at the nodes `λ_j = q^{N−2j} + c q^{2j−N}`.
The coefficients are `b(a,i) = q^{(a−i)(a−i−1)/2} [a choose i] ∏_{i ≤ m < a} (q^{N−m} − q^{m−N})`
(`bc`, with the symmetric Gaussian binomial `gb`); they do not depend on `c`. For `a = N + 1`
the factor `m = N` vanishes for every `i ≤ N`, so only the top term survives. -/

/-- The symmetric Gaussian binomial `gb r s = [r+s choose s]`. -/
def gb : ℕ → ℕ → R
  | _, 0 => 1
  | 0, _ + 1 => 1
  | r + 1, s + 1 => (q : R) ^ (s + 1) * gb r (s + 1) + qi ^ (r + 1) * gb (r + 1) s

@[simp] theorem gb_zero_right (r : ℕ) : gb q r 0 = 1 := by cases r <;> simp [gb]
@[simp] theorem gb_zero_left (s : ℕ) : gb q 0 s = 1 := by cases s <;> simp [gb]
theorem gb_succ (r s : ℕ) :
    gb q (r + 1) (s + 1) = (q : R) ^ (s + 1) * gb q r (s + 1) + qi ^ (r + 1) * gb q (r + 1) s := by simp [gb]

theorem gb_one_left (s : ℕ) : ((q : R) - qi) * gb q 1 s = (q : R) ^ (s + 1) - qi ^ (s + 1) := by
  have hq : (q : R) * qi = 1 := by simp
  induction s with
  | zero => simp
  | succ s ih =>
    rw [gb_succ, gb_zero_left]
    linear_combination qi * ih + ((q:R) ^ (s+1)) * hq - (q:R)^(s+1) * hq

theorem gb_one_right (r : ℕ) : ((q : R) - qi) * gb q r 1 = (q : R) ^ (r + 1) - qi ^ (r + 1) := by
  have hq : (q : R) * qi = 1 := by simp
  induction r with
  | zero => simp
  | succ r ih =>
    rw [gb_succ, gb_zero_right]
    linear_combination (q:R) * ih - qi^(r+1) * hq + qi ^ (r+1) * hq

/-- Absorption, multiplied by `q − q⁻¹`. -/
theorem gb_absorb (r s : ℕ) :
    ((q : R) ^ (s + 1) - qi ^ (s + 1)) * gb q r (s + 1) =
      ((q : R) ^ (r + 1) - qi ^ (r + 1)) * gb q (r + 1) s := by
  induction r generalizing s with
  | zero =>
    simp only [zero_add, pow_one, gb_zero_left, mul_one]
    rw [gb_one_left]
  | succ r ihr =>
    induction s with
    | zero =>
      simp only [zero_add, pow_one, gb_zero_right, mul_one]
      rw [gb_one_right]
    | succ s ihs =>
      rw [gb_succ q r (s + 1), gb_succ q (r + 1) s]
      linear_combination (q:R) ^ (s + 2) * ihr (s + 1) + qi ^ (r + 2) * ihs

/-- Absorption across the top index. -/
theorem gb_absorb_top (r i : ℕ) :
    ((q : R) ^ (r + 1) - qi ^ (r + 1)) * gb q (r + 1) i =
      ((q : R) ^ (r + 1 + i) - qi ^ (r + 1 + i)) * gb q r i := by
  rcases i with _ | s
  · simp
  · rw [gb_succ]
    linear_combination (-qi ^ (r + 1)) * gb_absorb q r s


/-- The nodes `λ_x = q^{N−2x} + c q^{2x−N}`. -/
def lamN (x : ℕ) : R := (q : R) ^ N * qi ^ (2 * x) + c * (q : R) ^ (2 * x) * qi ^ N

/-- `f_m = q^{N−m} − q^{m−N}`. -/
def fN (m : ℕ) : R := (q : R) ^ N * qi ^ m - (q : R) ^ m * qi ^ N

/-- `q^{k(k−1)/2}`. -/
def pw : ℕ → R
  | 0 => 1
  | k + 1 => pw k * (q : R) ^ k

theorem generic_scalar (s k : ℕ) (A0 B0 K0 : R)
    (h1 : ((q : R) ^ (s + 1) - qi ^ (s + 1)) * A0 = ((q : R) ^ (k + 2) - qi ^ (k + 2)) * B0)
    (h2 : ((q : R) ^ (k + 1) - qi ^ (k + 1)) * A0 =
      ((q : R) ^ (k + 1 + (s + 1)) - qi ^ (k + 1 + (s + 1))) * K0) :
    (q : R) ^ k * (q : R) ^ (k + 1) * ((q : R) ^ (s + 1) * A0 + qi ^ (k + 2) * B0) *
        fN q N (s + 1 + k + 1) =
      (q : R) ^ k * (q : R) ^ (k + 1) * B0 * fN q N s +
        (lamN q c N (s + 1) - dg q c N (s + 1 + k + 1)) * ((q : R) ^ k * A0) -
        tau q c N (s + 1 + k) * K0 := by
  have hq : (q : R) * qi = 1 := by simp
  have hs : (q : R) ^ s * qi ^ s = 1 := by rw [← mul_pow, hq, one_pow]
  have hk : (q : R) ^ k * qi ^ k = 1 := by rw [← mul_pow, hq, one_pow]
  have hN : (q : R) ^ N * qi ^ N = 1 := by rw [← mul_pow, hq, one_pow]
  have hsym : ((q : R) - qi) * sym (q : R) qi (s + 1 + k + 1) =
      (q : R) ^ (s + 1 + k + 1) - qi ^ (s + 1 + k + 1) := sub_mul_sym _
  simp only [fN, lamN, dg, tau]
  linear_combination (((q:R)^k)*qi*(qi^s)*((q:R)^N)) * h1 + (((q:R)^k)^2*(q:R)^3*((q:R)^s)^2*(qi^N)*c) * h2 + (A0*((q:R)^k)^2*(qi^k)*(q:R)^2*((q:R)^s)^2*(qi^N)*c + A0*((q:R)^k)^2*(qi^k)*(q:R)*qi*((q:R)^s)*(qi^s)*((q:R)^N) + A0*((q:R)^k)^2*(qi^k)*((q:R)^s)*(qi^s)*((q:R)^N) - A0*((q:R)^k)*((q:R)^s)*(qi^s)*((q:R)^N) - B0*((q:R)^k)^3*(qi^k)*(q:R)^2*qi*((q:R)^s)*(qi^N) - B0*((q:R)^k)^3*(qi^k)*(q:R)*((q:R)^s)*(qi^N) + B0*((q:R)^k)^2*(qi^k)^2*qi^3*(qi^s)*((q:R)^N) + B0*((q:R)^k)^2*(q:R)*(qi^s)*((q:R)^N)) * hq + (A0*((q:R)^k)^2*(qi^k)*((q:R)^N) - A0*((q:R)^k)*((q:R)^N)) * hs + (A0*((q:R)^k)*(q:R)^2*((q:R)^s)^2*(qi^N)*c + A0*((q:R)^k)*((q:R)^N) - B0*((q:R)^k)^2*(q:R)*((q:R)^s)*(qi^N) + B0*((q:R)^k)*(qi^k)*qi^3*(qi^s)*((q:R)^N)) * hk + (0) * hN + (-(c * (q:R) ^ (2 * (s + 1 + k) + 1) * qi ^ N * K0)) * hsym

theorem zero_scalar (k : ℕ) :
    (q : R) ^ k * (q : R) ^ (k + 1) * fN q N (k + 1) =
      (lamN q c N 0 - dg q c N (k + 1)) * (q : R) ^ k - tau q c N k := by
  have hq : (q : R) * qi = 1 := by simp
  have hs : (1 : R) = 1 := rfl
  have hk : (q : R) ^ k * qi ^ k = 1 := by rw [← mul_pow, hq, one_pow]
  have hN : (q : R) ^ N * qi ^ N = 1 := by rw [← mul_pow, hq, one_pow]
  have hsym : ((q : R) - qi) * sym (q : R) qi (k + 1) = (q : R) ^ (k + 1) - qi ^ (k + 1) :=
    sub_mul_sym _
  simp only [fN, lamN, dg, tau]
  linear_combination (((q:R)^k)^2*(qi^k)*((q:R)^N) + ((q:R)^k)^2*(qi^k)*(qi^N)*c) * hq +
    (((q:R)^k)*((q:R)^N) + ((q:R)^k)*(qi^N)*c) * hk + (-(c * (q:R) ^ (2 * k + 1) * qi ^ N)) * hsym

theorem top_scalar (k : ℕ) :
    gb q 1 (k + 1) * fN q N (k + 1) =
      gb q 1 k * fN q N k + (lamN q c N (k + 1) - dg q c N (k + 1)) := by
  have hq : (q : R) * qi = 1 := by simp
  have hg := gb_one_left q k
  set g := gb q 1 k
  rw [gb_succ, gb_zero_left]
  simp only [fN, lamN, dg]
  linear_combination (-(qi^k)*qi*((q:R)^N)) * hg + (-((q:R)^k)*(qi^N)*g + (qi^k)*((q:R)^N)*g) * hq

/-- Newton coefficients. -/
def bc (a i : ℕ) : R :=
  if i ≤ a then pw q (a - i) * gb q (a - i) i * ∏ m ∈ Ico i a, fN q N m else 0

theorem bc_eq (i k : ℕ) :
    bc q N (i + k) i = pw q k * gb q k i * ∏ m ∈ Ico i (i + k), fN q N m := by
  simp [bc]

theorem bc_gt {a i : ℕ} (h : a < i) : bc q N a i = 0 := by
  simp [bc, Nat.not_le.mpr h]

theorem bc_self (a : ℕ) : bc q N a a = 1 := by simp [bc, pw]

theorem eE_eq {a : ℕ} (ha : a ≤ N) :
    ((q : R) - qi) * sym (q : R) qi (N - a) = fN q N a := by
  have hq : (q : R) * qi = 1 := by simp
  have ha' : (q : R) ^ a * qi ^ a = 1 := by rw [← mul_pow, hq, one_pow]
  rw [sub_mul_sym, fN]
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le ha
  rw [Nat.add_sub_cancel_left, pow_add, pow_add]
  linear_combination (-((q:R) ^ d) + qi ^ d) * ha'

theorem prod_top {i b : ℕ} (h : i ≤ b) :
    ∏ m ∈ Ico i (b + 1), fN q N m = (∏ m ∈ Ico i b, fN q N m) * fN q N b :=
  Finset.prod_Ico_succ_top h _

/-- **Coefficient recurrence.** -/
theorem bc_rec {a : ℕ} (ha : a + 1 ≤ N) (i : ℕ) :
    bc q N (a + 2) i = (if i = 0 then 0 else bc q N (a + 1) (i - 1)) +
      (lamN q c N i - dg q c N (a + 1)) * bc q N (a + 1) i -
      ((q : R) - qi) * sym (q : R) qi (N - a) * tau q c N a * bc q N a i := by
  rw [eE_eq q N (by omega : a ≤ N)]
  rcases Nat.lt_or_ge a i with hai | hia
  · -- `i > a`
    rw [bc_gt q N hai]
    rcases Nat.lt_or_ge (a + 1) i with hai' | hai'
    · rw [bc_gt q N hai']
      rcases Nat.lt_or_ge (a + 2) i with hai'' | hai''
      · rw [bc_gt q N hai'', if_neg (by omega), bc_gt q N (by omega : a + 1 < i - 1)]; ring
      · obtain rfl : i = a + 2 := by omega
        rw [if_neg (by omega), show a + 2 - 1 = a + 1 by omega, bc_self, bc_self]; ring
    · obtain rfl : i = a + 1 := by omega
      rw [if_neg (by omega), Nat.add_sub_cancel, bc_self]
      have e1 : bc q N (a + 2) (a + 1) = gb q 1 (a + 1) * fN q N (a + 1) := by
        rw [show a + 2 = (a + 1) + 1 by omega, bc_eq, prod_top q N le_rfl]; simp [pw]
      have e2 : bc q N (a + 1) a = gb q 1 a * fN q N a := by
        rw [bc_eq, prod_top q N le_rfl]; simp [pw]
      rw [e1, e2]
      linear_combination top_scalar q c N a
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hia
    rcases i with _ | s
    · simp only [if_pos, zero_add] at *
      have e1 : bc q N (k + 2) 0 = pw q k * (q : R) ^ k * (q : R) ^ (k + 1) *
          ((∏ m ∈ Ico 0 k, fN q N m) * fN q N k * fN q N (k + 1)) := by
        rw [show k + 2 = 0 + ((k + 1) + 1) by omega, bc_eq, zero_add, prod_top q N (by omega),
          prod_top q N (by omega)]
        simp [pw, mul_assoc]
      have e2 : bc q N (k + 1) 0 = pw q k * (q : R) ^ k *
          ((∏ m ∈ Ico 0 k, fN q N m) * fN q N k) := by
        rw [show k + 1 = 0 + (k + 1) by omega, bc_eq, zero_add, prod_top q N (by omega)]
        simp [pw]
      have e3 : bc q N k 0 = pw q k * (∏ m ∈ Ico 0 k, fN q N m) := by
        rw [show k = 0 + k by omega, bc_eq]; simp
      rw [e1, e2, e3]
      linear_combination (pw q k * (∏ m ∈ Ico 0 k, fN q N m) * fN q N k) * zero_scalar q c N k
    · rw [if_neg (Nat.succ_ne_zero s), Nat.add_sub_cancel]
      set P0 := ∏ m ∈ Ico (s + 1) (s + 1 + k), fN q N m
      have e1 : bc q N (s + 1 + k + 2) (s + 1) = pw q k * (q : R) ^ k * (q : R) ^ (k + 1) *
          gb q (k + 2) (s + 1) * (P0 * fN q N (s + 1 + k) * fN q N (s + 1 + k + 1)) := by
        rw [show s + 1 + k + 2 = (s + 1) + (k + 2) by omega, bc_eq,
          show s + 1 + (k + 2) = (s + 1 + k + 1) + 1 by omega, prod_top q N (by omega),
          prod_top q N (by omega)]
        simp only [pw]; ring
      have e2 : bc q N (s + 1 + k + 1) s = pw q k * (q : R) ^ k * (q : R) ^ (k + 1) *
          gb q (k + 2) s * (fN q N s * (P0 * fN q N (s + 1 + k))) := by
        rw [show s + 1 + k + 1 = s + (k + 2) by omega, bc_eq,
          Finset.prod_eq_prod_Ico_succ_bot (by omega : s < s + (k + 2)),
          show s + (k + 2) = (s + 1 + k) + 1 by omega, prod_top q N (by omega)]
        simp only [pw]; ring
      have e3 : bc q N (s + 1 + k + 1) (s + 1) = pw q k * (q : R) ^ k *
          gb q (k + 1) (s + 1) * (P0 * fN q N (s + 1 + k)) := by
        rw [show s + 1 + k + 1 = (s + 1) + (k + 1) by omega, bc_eq,
          show s + 1 + (k + 1) = (s + 1 + k) + 1 by omega, prod_top q N (by omega)]
        simp only [pw]; ring
      have e4 : bc q N (s + 1 + k) (s + 1) = pw q k * gb q k (s + 1) * P0 := bc_eq q N _ _
      rw [e1, e2, e3, e4, gb_succ q (k + 1) s]
      linear_combination (pw q k * P0 * fN q N (s + 1 + k)) *
        generic_scalar q c N s k (gb q (k + 1) (s + 1)) (gb q (k + 2) s) (gb q k (s + 1))
          (gb_absorb q (k + 1) s) (gb_absorb_top q k (s + 1))

/-- The Newton basis `∏_{j<i} (λ − λ_j)`. -/
def nb (lam : R) (i : ℕ) : R := ∏ j ∈ range i, (lam - lamN q c N j)

/-- **Newton expansion.** For `a ≤ N + 1`, `U_a(λ) = Σ_{i ≤ N+1} b(a,i) ∏_{j<i} (λ − λ_j)`. -/
theorem U_newton (lam : R) : ∀ a, a ≤ N + 1 →
    U q c N lam a = ∑ i ∈ range (N + 2), bc q N a i * nb q c N lam i
  | 0, _ => by
    rw [Finset.sum_eq_single 0 (fun i _ hi => by rw [bc_gt q N (by omega), zero_mul])
      (fun h => absurd (mem_range.mpr (by omega)) h)]
    simp [U, bc_self, nb]
  | 1, _ => by
    have e : bc q N 1 0 = fN q N 0 := by
      rw [show (1 : ℕ) = 0 + 1 by rfl, bc_eq, prod_top q N le_rfl]; simp [pw]
    rw [← Finset.sum_range_add_sum_Ico _ (show 2 ≤ N + 2 by omega),
      Finset.sum_eq_zero (s := Ico 2 (N + 2)) (fun i hi => by
        rw [mem_Ico] at hi; rw [bc_gt q N (by omega), zero_mul])]
    simp only [sum_range_succ, range_zero, sum_empty, zero_add, add_zero, e, bc_self, nb,
      prod_range_one, U]
    simp only [fN, lamN, dg]; simp; ring
  | a + 2, ha => by
    have hM : bc q N (a + 1) (N + 2 - 1) = 0 := bc_gt q N (by omega)
    rw [U, U_newton lam (a + 1) (by omega), U_newton lam a (by omega)]
    have hstep : ∀ i, (lam - dg q c N (a + 1)) * (bc q N (a + 1) i * nb q c N lam i) =
        bc q N (a + 1) i * nb q c N lam (i + 1) +
          (lamN q c N i - dg q c N (a + 1)) * bc q N (a + 1) i * nb q c N lam i := by
      intro i; simp only [nb, prod_range_succ]; ring
    rw [mul_sum, sum_congr rfl (fun i _ => hstep i), sum_add_distrib, mul_sum]
    have hshift : ∑ i ∈ range (N + 2), bc q N (a + 1) i * nb q c N lam (i + 1) =
        ∑ i ∈ range (N + 2), (if i = 0 then 0 else bc q N (a + 1) (i - 1)) * nb q c N lam i := by
      rw [sum_range_succ' (fun i => (if i = 0 then 0 else bc q N (a + 1) (i - 1)) *
        nb q c N lam i), sum_range_succ (fun i => bc q N (a + 1) i * nb q c N lam (i + 1))]
      simp only [if_pos, zero_mul, add_zero, Nat.succ_ne_zero, if_false, Nat.add_sub_cancel]
      rw [bc_gt q N (by omega : a + 1 < N + 1), zero_mul, add_zero]
    rw [hshift, ← sum_add_distrib, ← sum_sub_distrib]
    refine sum_congr rfl (fun i _ => ?_)
    rw [bc_rec q c N (a := a) (by omega) i]
    ring

theorem fN_self : fN q N N = 0 := by simp [fN]

/-- **The spectrum for every `N`.** `U_{N+1}(λ) = ∏_{x=0}^{N} (λ − (q^{N−2x} + c q^{2x−N}))`. -/
theorem charPoly (lam : R) :
    U q c N lam (N + 1) = ∏ x ∈ range (N + 1), (lam - lamN q c N x) := by
  rw [U_newton q c N lam (N + 1) le_rfl, Finset.sum_eq_single (N + 1)
    (fun i hi hne => by
      rw [mem_range] at hi
      obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le (show i ≤ N + 1 by omega)
      rw [hk, bc_eq, show i + k = N + 1 by omega, prod_top q N (by omega : i ≤ N), fN_self]
      ring)
    (fun h => absurd (mem_range.mpr (by omega)) h), bc_self, one_mul, nb]

/-- Every `λ_x`, `x ≤ N`, is an eigenvalue of `T`, with eigenvector `w(λ_x)` (dual q-Krawtchouk). -/
theorem eigen_lamN {x : ℕ} (hx : x ≤ N) :
    ∀ a ≤ N, Tw q c N (w q c N (lamN q c N x)) a = lamN q c N x * w q c N (lamN q c N x) a :=
  (eigen_iff q c N _).mpr (by
    rw [charPoly]
    exact Finset.prod_eq_zero (mem_range.mpr (by omega)) (sub_self _))

/-! ## Distinct eigenvalues, orthogonality, norms, independence -/

/-- **Eigenvalue gaps factor.** `λ_x − λ_y = (q^{N−2x} − q^{N−2y}) (1 − c q^{2x+2y−2N})`. -/
theorem lamN_sub (x y : ℕ) :
    lamN q c N x - lamN q c N y =
      ((q : R) ^ N * qi ^ (2 * x) - (q : R) ^ N * qi ^ (2 * y)) *
        (1 - c * (q : R) ^ (2 * x) * (q : R) ^ (2 * y) * (qi ^ N) ^ 2) := by
  have hq : (q : R) * qi = 1 := by simp
  have hx : (q : R) ^ (2 * x) * qi ^ (2 * x) = 1 := by rw [← mul_pow, hq, one_pow]
  have hy : (q : R) ^ (2 * y) * qi ^ (2 * y) = 1 := by rw [← mul_pow, hq, one_pow]
  have hN : (q : R) ^ N * qi ^ N = 1 := by rw [← mul_pow, hq, one_pow]
  simp only [lamN]
  linear_combination (((q:R)^(2*y))*((q:R)^N)*(qi^N)^2*c) * hx +
    (-((q:R)^(2*x))*((q:R)^N)*(qi^N)^2*c) * hy +
    (-((q:R)^(2*x))*(qi^N)*c + ((q:R)^(2*y))*(qi^N)*c) * hN

/-- **When the eigenvalues are distinct.** The gap `λ_x − λ_y` is a unit exactly when both
`q^{N−2x} − q^{N−2y}` and `1 − c q^{2x+2y−2N}` are units. -/
theorem isUnit_lamN_sub_iff (x y : ℕ) :
    IsUnit (lamN q c N x - lamN q c N y) ↔
      IsUnit ((q : R) ^ N * qi ^ (2 * x) - (q : R) ^ N * qi ^ (2 * y)) ∧
        IsUnit (1 - c * (q : R) ^ (2 * x) * (q : R) ^ (2 * y) * (qi ^ N) ^ 2) := by
  rw [lamN_sub, IsUnit.mul_iff]

/-- The orthogonality weight `∏_{a ≤ j < n} (q − q⁻¹)[N−j] τ_j`. -/
def ow (n a : ℕ) : R := ∏ j ∈ Ico a n, ((q : R) - qi) * sym (q : R) qi (N - j) * tau q c N j

/-- **Christoffel–Darboux, ring form.** For every `n`,
`(λ − μ) Σ_{a ≤ n} U_a(λ) U_a(μ) w_{n,a} = U_{n+1}(λ) U_n(μ) − U_n(λ) U_{n+1}(μ)`. -/
theorem christoffelDarboux (lam mu : R) (n : ℕ) :
    (lam - mu) * ∑ a ∈ range (n + 1), U q c N lam a * U q c N mu a * ow q c N n a =
      U q c N lam (n + 1) * U q c N mu n - U q c N lam n * U q c N mu (n + 1) := by
  induction n with
  | zero => simp [ow, U]
  | succ n ih =>
    rw [sum_range_succ]
    have hw : ∀ a ∈ range (n + 1), U q c N lam a * U q c N mu a * ow q c N (n + 1) a =
        (U q c N lam a * U q c N mu a * ow q c N n a) *
          (((q : R) - qi) * sym (q : R) qi (N - n) * tau q c N n) := by
      intro a ha
      rw [mem_range] at ha
      simp only [ow]
      rw [Finset.prod_Ico_succ_top (by omega)]; ring
    rw [sum_congr rfl hw, ← sum_mul]
    rw [show ow q c N (n + 1) (n + 1) = 1 by simp [ow], mul_one]
    show _ = ((lam - dg q c N (n + 1)) * U q c N lam (n + 1) -
        ((q : R) - qi) * sym (q : R) qi (N - n) * tau q c N n * U q c N lam n) *
          U q c N mu (n + 1) - U q c N lam (n + 1) * ((mu - dg q c N (n + 1)) *
          U q c N mu (n + 1) - ((q : R) - qi) * sym (q : R) qi (N - n) * tau q c N n *
          U q c N mu n)
    linear_combination (((q : R) - qi) * sym (q : R) qi (N - n) * tau q c N n) * ih

/-- **Orthogonality of the dual q-Krawtchouk polynomials, ring form.** For `x, y ≤ N`,
`(λ_x − λ_y) Σ_{a ≤ N} U_a(λ_x) U_a(λ_y) w_a = 0`. -/
theorem orthogonality_mul {x y : ℕ} (hx : x ≤ N) (hy : y ≤ N) :
    (lamN q c N x - lamN q c N y) *
      ∑ a ∈ range (N + 1), U q c N (lamN q c N x) a * U q c N (lamN q c N y) a * ow q c N N a
      = 0 := by
  rw [christoffelDarboux, charPoly, charPoly,
    Finset.prod_eq_zero (mem_range.mpr (by omega : x < N + 1)) (sub_self _),
    Finset.prod_eq_zero (mem_range.mpr (by omega : y < N + 1)) (sub_self _)]
  ring

/-- With a unit gap, distinct dual q-Krawtchouk eigenvectors are orthogonal. -/
theorem orthogonality {x y : ℕ} (hx : x ≤ N) (hy : y ≤ N)
    (h : IsUnit (lamN q c N x - lamN q c N y)) :
    ∑ a ∈ range (N + 1), U q c N (lamN q c N x) a * U q c N (lamN q c N y) a * ow q c N N a
      = 0 :=
  (h.mul_right_eq_zero).mp (orthogonality_mul q c N hx hy)


section Map

variable {S : Type*} [CommRing S] (f : R →+* S)

theorem sym_map (a b : R) (m : ℕ) : f (sym a b m) = sym (f a) (f b) m := by
  induction m with
  | zero => simp [sym]
  | succ m ih => simp [sym, ih]

theorem U_map (lam : R) (a : ℕ) :
    f (U q c N lam a) = U (Units.map (f : R →* S) q) (f c) N (f lam) a := by
  induction a using Nat.strong_induction_on with
  | _ a ih =>
    match a, ih with
    | 0, _ => simp [U]
    | 1, _ => simp [U, dg]
    | a + 2, ih =>
      simp only [U, map_sub, map_mul, ih a (by omega), ih (a + 1) (by omega), dg, tau, map_add,
        map_one, map_pow, map_neg, sym_map, Units.coe_map, MonoidHom.coe_coe]
      rfl

end Map

/-- **The norm.** `Σ_{a ≤ N} U_a(λ_x)² w_a = U_N(λ_x) ∏_{y ≠ x} (λ_x − λ_y)`. -/
theorem norm_eq {x : ℕ} (hx : x ≤ N) :
    ∑ a ∈ range (N + 1), U q c N (lamN q c N x) a * U q c N (lamN q c N x) a * ow q c N N a =
      U q c N (lamN q c N x) N * ∏ y ∈ (range (N + 1)).erase x, (lamN q c N x - lamN q c N y) := by
  open Polynomial in
  -- Work in `R[X]` with `μ = X`.
  set qP : (R[X])ˣ := Units.map (C : R →+* R[X]) q
  set cP : R[X] := C c
  have hCD := christoffelDarboux qP cP N (C (lamN q c N x)) X N
  have hlam : ∀ y, lamN qP cP N y = C (lamN q c N y) := by
    intro y; simp [lamN, qP, cP]
  have hUC : ∀ lam a, U qP cP N (C lam) a = C (U q c N lam a) := by
    intro lam a; rw [U_map q c N C]
  rw [charPoly, charPoly, hUC _ N] at hCD
  simp only [hlam] at hCD
  rw [Finset.prod_eq_zero (mem_range.mpr (by omega : x < N + 1)) (sub_self _), zero_mul,
    zero_sub, ← Finset.mul_prod_erase _ _ (mem_range.mpr (by omega : x < N + 1))] at hCD
  have hmon : (X - C (lamN q c N x)).Monic := monic_X_sub_C _
  have hz : (X - C (lamN q c N x)) *
      (∑ a ∈ range (N + 1), U qP cP N (C (lamN q c N x)) a * U qP cP N X a * ow qP cP N N a -
        C (U q c N (lamN q c N x) N) * ∏ y ∈ (range (N + 1)).erase x, (X - C (lamN q c N y))) = 0 := by
    linear_combination -hCD
  have h0 := (hmon.mul_right_eq_zero_iff).mp hz
  set f := Polynomial.evalRingHom (lamN q c N x)
  have hq' : Units.map (f : R[X] →* R) qP = q := by ext; simp [qP, f]
  have hE : ∀ (p : R[X]) a, f (U qP cP N p a) = U q c N (f p) a := by
    intro p a; rw [U_map qP cP N f, hq']; simp [cP, f]
  have hW : ∀ a, f (ow qP cP N N a) = ow q c N N a := by
    intro a
    simp only [ow, map_prod, map_mul, map_sub, tau, map_neg, map_pow, sym_map]
    simp [qP, cP, f]
  have := congrArg f h0
  simp only [map_sub, map_sum, map_mul, map_prod, hE, hW, map_zero] at this
  simpa [f, sub_eq_zero] using this

/-- The left weights `∏_{a ≤ j < N} (q − q⁻¹)[N−j]` (left eigenvectors are `Qe_a U_a`). -/
def Qe (a : ℕ) : R := ∏ j ∈ Ico a N, ((q : R) - qi) * sym (q : R) qi (N - j)

theorem Qe_mul_P (a : ℕ) : Qe q N a * P q c N a = ow q c N N a := by
  simp only [Qe, P, ow, ← prod_mul_distrib]

/-- **Linear independence of the eigenvectors.** If the gaps `λ_x − λ_y` (`x ≠ y`) and the norms
are units, a vanishing combination `Σ_x k_x w(λ_x)` of the dual q-Krawtchouk eigenvectors has
all coefficients zero. -/
theorem eigvec_independent (k : ℕ → R)
    (h : ∀ a ≤ N, ∑ x ∈ range (N + 1), k x * w q c N (lamN q c N x) a = 0)
    (hgap : ∀ x ≤ N, ∀ y ≤ N, x ≠ y → IsUnit (lamN q c N x - lamN q c N y))
    {y : ℕ} (hy : y ≤ N)
    (hnorm : IsUnit (U q c N (lamN q c N y) N *
      ∏ z ∈ (range (N + 1)).erase y, (lamN q c N y - lamN q c N z))) :
    k y = 0 := by
  have hsum : ∑ a ∈ range (N + 1), Qe q N a * U q c N (lamN q c N y) a *
      (∑ x ∈ range (N + 1), k x * w q c N (lamN q c N x) a) = 0 :=
    Finset.sum_eq_zero (fun a ha => by rw [h a (by rw [mem_range] at ha; omega), mul_zero])
  simp only [mul_sum] at hsum
  rw [Finset.sum_comm] at hsum
  have hterm : ∀ x ∈ range (N + 1), ∑ a ∈ range (N + 1),
      Qe q N a * U q c N (lamN q c N y) a * (k x * w q c N (lamN q c N x) a) =
      k x * ∑ a ∈ range (N + 1),
        U q c N (lamN q c N y) a * U q c N (lamN q c N x) a * ow q c N N a := by
    intro x _
    rw [mul_sum]
    refine sum_congr rfl (fun a _ => ?_)
    rw [← Qe_mul_P, w]; ring
  rw [sum_congr rfl hterm, Finset.sum_eq_single y
    (fun x hx hxy => by
      rw [mem_range] at hx
      rw [orthogonality q c N hy (by omega) (hgap y hy x (by omega) (Ne.symm hxy)), mul_zero])
    (fun h => absurd (mem_range.mpr (by omega)) h), norm_eq q c N hy] at hsum
  exact (hnorm.mul_left_eq_zero).mp hsum

end QOU.QuantumGroup.QuantumPlaneDualQKrawtchouk
