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
* `charPoly_N0` … `charPoly_N3`: for `N ≤ 3`,
  `U λ (N+1) = ∏_{x=0}^{N} (λ − (q^{N−2x} + c q^{2x−N}))`. So the spectrum of `T` is
  `q^{N−2x} + c q^{2x−N}`, `x = 0, …, N`, with dual q-Krawtchouk eigenvectors.

Not established here: the factorisation of `U λ (N+1)` for all `N`.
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

end QOU.QuantumGroup.QuantumPlaneDualQKrawtchouk
