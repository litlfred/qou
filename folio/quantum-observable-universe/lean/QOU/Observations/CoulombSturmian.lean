import QOU.Observations.CoulombContact
import QOU.Observations.CoulombFineStructure

/-!
# QOU.Observations.CoulombSturmian — Laguerre functions as explicit Coulomb states

`lagA a c n = Σ_k (−c)^k C(n,k) ∏_{k ≤ j < n} (a + j) X^k` is `n! L_n^{(a−1)}(cX)`, without a division;
`lag ν p n = lagA (2ν) (2p) n`. All statements are over a commutative ring, for a functional `G` that
integrates by parts (`IsRadialIntegral`).

* `lagA_succ`: `lagA a (n+1) = X·lagA (a+1) n ′ + (a − cX)·lagA (a+1) n` (Rodrigues' formula, one step);
* `rodrigues`: `G (lagA a n · Q) = (−1)^n G (X^n Q⁽ⁿ⁾)` for `G` of weight `a − 1`;
* `orthogonal`: so `lagA a n` is orthogonal to every polynomial of degree below `n`;
* `norm_sq`: `G (lagA a n ²) = n! ∏_{j<n}(a + j) · G 1`;
* `lower_weight`: `G (lagA a n) = ∏_{j<n}(e + j) · G 1` for `G` of weight `a − 1 − e`.

These are the Coulomb Sturmian functions `r^ν e^{−pr} lag ν p n`: they solve the radial Coulomb
equation at one fixed energy `−p²`, with the coupling `p(n + ν)` in place of the energy as eigenvalue
(`CoulombRadialLadder.radialCoulomb_lag`). They are discrete although the Coulomb problem has a
continuum. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombRadialLadder

open Polynomial Finset

variable {R : Type*} [CommRing R]

/-- Coefficients of `lagA`. -/
def lagACoeff (a c : R) (n k : ℕ) : R := (-c) ^ k * (n.choose k : R) * ∏ j ∈ Ico k n, (a + j)

/-- `n! L_n^{(a−1)}(cX)`, without a division. -/
noncomputable def lagA (a c : R) (n : ℕ) : R[X] :=
  ∑ k ∈ range (n + 1), monomial k (lagACoeff a c n k)

theorem lag_eq_lagA (ν p : R) (n : ℕ) : lag ν p n = lagA (2 * ν) (2 * p) n := rfl

theorem lagACoeff_eq_zero (a c : R) {n k : ℕ} (h : n < k) : lagACoeff a c n k = 0 := by
  simp [lagACoeff, Nat.choose_eq_zero_of_lt h]

theorem coeff_lagA (a c : R) (n k : ℕ) : (lagA a c n).coeff k = lagACoeff a c n k := by
  simp only [lagA, finset_sum_coeff, coeff_monomial]
  rw [Finset.sum_ite_eq' (range (n + 1)) k]
  split_ifs with h
  · rfl
  · rw [lagACoeff_eq_zero]; simpa [Nat.lt_succ_iff] using h

theorem lagA_zero (a c : R) : lagA a c 0 = 1 := by simp [lagA, lagACoeff]

theorem natDegree_lagA_le (a c : R) (n : ℕ) : (lagA a c n).natDegree ≤ n := by
  rw [natDegree_le_iff_coeff_eq_zero]
  intro k hk; rw [coeff_lagA, lagACoeff_eq_zero a c hk]

theorem coeff_zero_lagA (a c : R) (n : ℕ) : (lagA a c n).coeff 0 = ∏ j ∈ range n, (a + j) := by
  rw [coeff_lagA, lagACoeff, Finset.range_eq_Ico]; simp

theorem prod_shift (a : R) (k n : ℕ) :
    ∏ j ∈ Ico k n, (a + 1 + (j : R)) = ∏ j ∈ Ico (k + 1) (n + 1), (a + (j : R)) := by
  rw [← Finset.prod_Ico_add' (fun j : ℕ => a + (j : R)) k n 1]
  exact prod_congr rfl fun j _ => by push_cast; ring

/-- **Rodrigues' formula, one step.** -/
theorem lagA_succ (a c : R) (n : ℕ) :
    lagA a c (n + 1) = X * derivative (lagA (a + 1) c n) + (C a - C c * X) * lagA (a + 1) c n := by
  have e : X * derivative (lagA (a + 1) c n) + (C a - C c * X) * lagA (a + 1) c n
      = X * derivative (lagA (a + 1) c n) + C a * lagA (a + 1) c n
        - C c * (X * lagA (a + 1) c n) := by ring
  rw [e]
  ext k
  rcases k with _ | k
  · simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_mul_zero, coeff_zero_lagA]
    rw [prod_range_succ', Nat.cast_zero, add_zero]
    have : ∏ j ∈ range n, (a + ((j + 1 : ℕ) : R)) = ∏ j ∈ range n, (a + 1 + (j : R)) :=
      prod_congr rfl fun j _ => by push_cast; ring
    rw [this]; ring
  · simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_mul, coeff_derivative, coeff_lagA,
      lagACoeff, prod_shift]
    rcases lt_or_ge n k with hk | hk
    · simp [Nat.choose_eq_zero_of_lt hk, Nat.choose_eq_zero_of_lt (Nat.lt_succ_of_lt hk),
        Nat.choose_eq_zero_of_lt (Nat.succ_lt_succ hk)]
    · rw [Nat.choose_succ_succ n k]
      rcases hk.eq_or_lt with rfl | hk
      · simp; ring
      · rw [Finset.prod_eq_prod_Ico_succ_bot (show k + 1 < n + 1 by omega)]
        push_cast; ring

variable {a c : R} {G : R[X] →+ R}

theorem IsRadialIntegral.comp_X_pow {w : R} (hG : IsRadialIntegral w c G) (m : ℕ) :
    IsRadialIntegral (w + m) c (G.comp (AddMonoidHom.mulLeft (X ^ m))) := by
  induction m with
  | zero =>
    have : G.comp (AddMonoidHom.mulLeft (X ^ 0 : R[X])) = G := by ext Q; simp
    rw [this]; simpa using hG
  | succ m ih =>
    have h := ih.comp_X
    have e : (G.comp (AddMonoidHom.mulLeft (X ^ m : R[X]))).comp (AddMonoidHom.mulLeft X)
        = G.comp (AddMonoidHom.mulLeft (X ^ (m + 1))) := by
      ext Q; simp [pow_succ, mul_assoc]
    rw [e] at h
    convert h using 1; push_cast; ring

theorem IsRadialIntegral.congr {w w' : R} (hG : IsRadialIntegral w c G) (h : w = w') :
    IsRadialIntegral w' c G := h ▸ hG

/-- **Rodrigues' formula under the integral.** -/
theorem rodrigues (n : ℕ) : ∀ {a : R} {G : R[X] →+ R}, IsRadialIntegral (a - 1) c G → ∀ Q : R[X],
    G (lagA a c n * Q) = (-1) ^ n * G (X ^ n * derivative^[n] Q) := by
  induction n with
  | zero => intro a G _ Q; simp [lagA_zero]
  | succ n ih =>
    intro a G hG Q
    have h1 := hG.rule (lagA (a + 1) c n * Q)
    have e : lagA a c (n + 1) * Q
        = (X * derivative (lagA (a + 1) c n * Q)
            + (C (a - 1 + 1) - C c * X) * (lagA (a + 1) c n * Q))
          - X * (lagA (a + 1) c n * derivative Q) := by
      rw [lagA_succ, sub_add_cancel, derivative_mul]; ring
    have h2 := ih (hG.comp_X.congr (show a - 1 + 1 = a + 1 - 1 by ring)) (derivative Q)
    simp only [AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft] at h2
    rw [e, map_sub, h1, h2, Function.iterate_succ_apply, ← mul_assoc X, ← pow_succ', pow_succ]
    ring

/-- **Orthogonality** to every polynomial of lower degree. -/
theorem orthogonal (hG : IsRadialIntegral (a - 1) c G) {n : ℕ} {Q : R[X]} (hQ : Q.natDegree < n) :
    G (lagA a c n * Q) = 0 := by
  rw [rodrigues n hG, iterate_derivative_eq_zero hQ, mul_zero, map_zero, mul_zero]

theorem iterate_derivative_top {Q : R[X]} {n : ℕ} (hQ : Q.natDegree ≤ n) :
    derivative^[n] Q = C ((n.factorial : R) * Q.coeff n) := by
  ext k
  rw [coeff_iterate_derivative, coeff_C]
  split_ifs with h
  · subst h; simp [Nat.descFactorial_self, nsmul_eq_mul]
  · rw [coeff_eq_zero_of_natDegree_lt (by omega), smul_zero]

theorem moment_pow (hG : IsRadialIntegral (a - 1) c G) (n : ℕ) :
    c ^ n * G (X ^ n) = (∏ j ∈ range n, (a + j)) * G 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [prod_range_succ]
    linear_combination c ^ n * hG.moment n + (a + n) * ih

/-- **The norm**: `G (lagA a n ²) = n! ∏_{j<n}(a + j) · G 1`. -/
theorem norm_sq (hG : IsRadialIntegral (a - 1) c G) (n : ℕ) :
    G (lagA a c n * lagA a c n) = n.factorial * (∏ j ∈ range n, (a + j)) * G 1 := by
  have h1 : (lagA a c n).coeff n = (-c) ^ n := by rw [coeff_lagA, lagACoeff]; simp
  rw [rodrigues n hG, iterate_derivative_top (natDegree_lagA_le a c n), h1, mul_comm (X ^ n),
    hG.map_C_mul, neg_pow c]
  have h2 : ((-1 : R) ^ n) * (-1) ^ n = 1 := by rw [← mul_pow]; simp
  linear_combination (n.factorial * c ^ n * G (X ^ n)) * h2 + (n.factorial : R) * moment_pow hG n

/-- **Lower weights**: `G (lagA a n) = ∏_{j<n}(e + j) · G 1` for weight `a − 1 − e`. -/
theorem lower_weight (n : ℕ) : ∀ {a e : R}, IsRadialIntegral (a - 1 - e) c G →
    G (lagA a c n) = (∏ j ∈ range n, (e + j)) * G 1 := by
  induction n with
  | zero => intro a e _; simp [lagA_zero]
  | succ n ih =>
    intro a e hG
    have h1 := hG.rule (lagA (a + 1) c n)
    have d : lagA a c (n + 1)
        = (X * derivative (lagA (a + 1) c n)
            + (C (a - 1 - e + 1) - C c * X) * lagA (a + 1) c n) + C e * lagA (a + 1) c n := by
      rw [lagA_succ, show a - 1 - e + 1 = a - e by ring, C_sub]; ring
    have h2 := ih (hG.congr (show a - 1 - e = a + 1 - 1 - (e + 1) by ring))
    rw [d, map_add, h1, hG.map_C_mul, h2, prod_range_succ', Nat.cast_zero, add_zero]
    have : ∏ j ∈ range n, (e + ((j + 1 : ℕ) : R)) = ∏ j ∈ range n, (e + 1 + (j : R)) :=
      prod_congr rfl fun j _ => by push_cast; ring
    rw [this]; ring

end QOU.Observations.CoulombRadialLadder
