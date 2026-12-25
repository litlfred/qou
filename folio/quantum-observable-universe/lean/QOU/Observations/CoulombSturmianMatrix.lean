import QOU.Observations.CoulombSturmian

/-!
# QOU.Observations.CoulombSturmianMatrix — H − E is tridiagonal on the Sturmian states

The Coulomb Sturmian states `S_n = r^ν e^{−pr} lag ν p n`, with the scale `p` and the orbital number
`ν` left as symbols of a commutative ring. `J` is a functional of weight `2ν − 2` and rate `2p`, so
`J (P Q)`, `J (X P Q)`, `J (X² P Q)` are `∫ uv/r²`, `∫ uv/r`, `∫ uv`, and

  `energy ν p J P Q = J (θP θQ + ν(ν − 1) P Q)`

is the kinetic form `∫ u′v′ + ν(ν − 1) uv/r²`.

* `lagA_recurrence`: `cX L_n + L_{n+1} + n(a + n − 1) L_{n−1} = (a + 2n) L_n`;
* `weak_form`: a solution `P` of the radial equation with coupling `b` satisfies
  `energy P Q + p² ∫ uv = 2b ∫ uv/r` for **every** polynomial `Q`;
* `coulomb_diag`, `coulomb_offdiag`: `∫ S_n S_m / r` is diagonal;
* `mass_diag`, `mass_succ`, `mass_far`: `2p ∫ S_n S_m` is tridiagonal, with symbolic entries;
* `hamiltonian_apply`: `(H − E)` on `S_n`, for the coupling `b` and the energy `E = −ε`, is
  `2(p(n + ν) − b) ∫ S_n v / r + (ε − p²) ∫ S_n v`, so it is tridiagonal too.

At `ε = p²` the second term is absent and `H − E` is diagonal. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombRadialLadder

open Polynomial Finset

variable {R : Type*} [CommRing R]

/-- **The three-term recurrence**, at `n + 1`. -/
theorem lagA_recurrence (a c : R) (n : ℕ) :
    C c * X * lagA a c (n + 1) + lagA a c (n + 2) + C ((n + 1) * (a + n)) * lagA a c n
      = C (a + 2 * (n + 1)) * lagA a c (n + 1) := by
  have e : C c * X * lagA a c (n + 1) = C c * (X * lagA a c (n + 1)) := by ring
  rw [e]
  ext k
  rcases k with _ | k
  · simp only [coeff_add, coeff_C_mul, coeff_X_mul_zero, coeff_zero_lagA, prod_range_succ]
    push_cast; ring
  · simp only [coeff_add, coeff_C_mul, coeff_X_mul, coeff_lagA]
    rcases lt_or_ge n k with hk | hk
    · have h1 : lagACoeff a c n (k + 1) = 0 := lagACoeff_eq_zero a c (by omega)
      have h2 : lagACoeff a c (n + 1) (k + 1) = 0 := lagACoeff_eq_zero a c (by omega)
      rw [h1, h2]
      rcases (Nat.succ_le_of_lt hk).eq_or_lt with rfl | hk'
      · simp [lagACoeff]; ring
      · rw [lagACoeff_eq_zero a c hk', lagACoeff_eq_zero a c (show n + 2 < k + 1 by omega)]; ring
    · have c1 : (((n + 1).choose (k + 1) : ℕ) : R) = (n.choose k : R) + (n.choose (k + 1) : R) := by
        rw [Nat.choose_succ_succ]; push_cast; ring
      have c2 : (((n + 2).choose (k + 1) : ℕ) : R)
          = ((n + 1).choose k : R) + ((n + 1).choose (k + 1) : R) := by
        rw [Nat.choose_succ_succ]; push_cast; ring
      have c4 : (((n + 1).choose k : ℕ) : R) * ((n : R) + 1 - k) = ((n : R) + 1) * n.choose k := by
        have h := congrArg (Nat.cast : ℕ → R) (Nat.add_one_mul_choose_eq n k)
        have h2 := congrArg (Nat.cast : ℕ → R) (Nat.choose_succ_right_eq (n + 1) k)
        simp only [Nat.succ_eq_add_one] at h
        rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_sub (by omega)] at h2
        push_cast at h h2
        linear_combination -h2 - h
      have hB : (n.choose (k + 1) : R) * ∏ j ∈ Ico (k + 1) (n + 1), (a + (j : R))
          = (n.choose (k + 1) : R) * ((∏ j ∈ Ico (k + 1) n, (a + (j : R))) * (a + n)) := by
        rcases hk.eq_or_lt with rfl | hk
        · simp
        · rw [Finset.prod_Ico_succ_top (by omega)]
      simp only [lagACoeff, c2, c1]
      rw [Finset.prod_eq_prod_Ico_succ_bot (show k < n + 1 by omega),
        Finset.prod_Ico_succ_top (show k + 1 ≤ n + 1 by omega)]
      push_cast
      linear_combination (-c) ^ (k + 1) * (∏ j ∈ Ico (k + 1) (n + 1), (a + (j : R))) * c4
        - (-c) ^ (k + 1) * (n + 1) * hB

variable {ν p b : R}

/-- The kinetic form `∫ u′v′ + ν(ν − 1) uv/r²` on `u = r^ν e^{−pr} P`, `v = r^ν e^{−pr} Q`. -/
noncomputable def energy (ν p : R) (J : R[X] →+ R) (P Q : R[X]) : R :=
  J (theta ν p P * theta ν p Q + C (ν * (ν - 1)) * (P * Q))

/-- **The weak form of the radial equation**, against every polynomial. -/
theorem weak_form {P : R[X]} (h : RadialCoulomb ν p b P) {J : R[X] →+ R}
    (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) (Q : R[X]) :
    energy ν p J P Q + p ^ 2 * J (X ^ 2 * (P * Q)) = 2 * b * J (X * (P * Q)) := by
  have key := hJ.rule (theta ν p P * Q)
  have hT := X_mul_derivative ν p (theta ν p P)
  have hQ := X_mul_derivative ν p Q
  rw [RadialCoulomb] at h
  have e : X * derivative (theta ν p P * Q) + (C (2 * ν - 2 + 1) - C (2 * p) * X) * (theta ν p P * Q)
      = (theta ν p P * theta ν p Q + C (ν * (ν - 1)) * (P * Q)) + C (p ^ 2) * (X ^ 2 * (P * Q))
        - C (2 * b) * (X * (P * Q)) := by
    simp only [derivative_mul, C_mul, C_sub, C_add, C_1, C_two, C_pow] at h ⊢
    linear_combination Q * hT + theta ν p P * hQ + Q * h
  rw [e, map_sub, map_add, hJ.map_C_mul, hJ.map_C_mul, sub_eq_zero] at key
  exact key

theorem energy_comm (J : R[X] →+ R) (P Q : R[X]) : energy ν p J P Q = energy ν p J Q P := by
  rw [energy, energy, mul_comm (theta ν p P), mul_comm P Q]

section MatrixElements

variable {J : R[X] →+ R}

/-- The weight of `∫ uv/r` is `a − 1` with `a = 2ν`. -/
theorem coulombWeight (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) :
    IsRadialIntegral (2 * ν - 1) (2 * p) (J.comp (AddMonoidHom.mulLeft X)) :=
  hJ.comp_X.congr (by ring)

/-- `∫ S_n² / r = n! ∏_{j<n}(2ν + j) · J X`. -/
theorem coulomb_diag (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) (n : ℕ) :
    J (X * (lag ν p n * lag ν p n)) = n.factorial * (∏ j ∈ range n, (2 * ν + j)) * J X := by
  have := norm_sq (coulombWeight hJ) n
  simpa [lag_eq_lagA] using this

/-- `∫ S_n S_m / r = 0` for `m < n`. -/
theorem coulomb_offdiag (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) {m n : ℕ} (h : m < n) :
    J (X * (lag ν p n * lag ν p m)) = 0 := by
  have := orthogonal (coulombWeight hJ) (lt_of_le_of_lt (natDegree_lagA_le (2 * ν) (2 * p) m) h)
  simpa [lag_eq_lagA] using this

theorem coulomb_ne (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) {m n : ℕ} (h : m ≠ n) :
    J (X * (lag ν p n * lag ν p m)) = 0 := by
  rcases lt_or_gt_of_ne h with h | h
  · exact coulomb_offdiag hJ h
  · rw [mul_comm (lag ν p n)]; exact coulomb_offdiag hJ h

/-- The recurrence under the integral: `∫ S_{n+1} v` in terms of `∫ S_k v / r`. -/
theorem mass_recurrence (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) (n : ℕ) (Q : R[X]) :
    2 * p * J (X ^ 2 * (lag ν p (n + 1) * Q))
      = 2 * (n + 1 + ν) * J (X * (lag ν p (n + 1) * Q)) - J (X * (lag ν p (n + 2) * Q))
        - (n + 1) * (2 * ν + n) * J (X * (lag ν p n * Q)) := by
  have h := lagA_recurrence (2 * ν) (2 * p) n
  simp only [← lag_eq_lagA] at h
  have e : C (2 * p) * (X ^ 2 * (lag ν p (n + 1) * Q))
      = C (2 * (n + 1 + ν)) * (X * (lag ν p (n + 1) * Q)) - X * (lag ν p (n + 2) * Q)
        - C ((n + 1) * (2 * ν + n)) * (X * (lag ν p n * Q)) := by
    have : (2 * (n + 1 + ν) : R) = 2 * ν + 2 * (n + 1) := by ring
    rw [this]
    linear_combination X * Q * h
  rw [← hJ.map_C_mul, e, map_sub, map_sub, hJ.map_C_mul, hJ.map_C_mul]

theorem mass_recurrence_zero (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) (Q : R[X]) :
    2 * p * J (X ^ 2 * (lag ν p 0 * Q))
      = 2 * ν * J (X * (lag ν p 0 * Q)) - J (X * (lag ν p 1 * Q)) := by
  have h0 : lag ν p 0 = 1 := by rw [lag_eq_lagA, lagA_zero]
  have h1 : lag ν p 1 = C (2 * ν) - C (2 * p) * X := by
    ext k
    rw [coeff_lag]
    rcases k with _ | _ | k
    · simp [lagCoeff]
    · simp [lagCoeff, coeff_C]
    · simp [lagCoeff_eq_zero]
  have e : C (2 * p) * (X ^ 2 * (lag ν p 0 * Q))
      = C (2 * ν) * (X * (lag ν p 0 * Q)) - X * (lag ν p 1 * Q) := by rw [h0, h1]; ring
  rw [← hJ.map_C_mul, e, map_sub, hJ.map_C_mul]

/-- **Diagonal entry**: `2p ∫ S_n² = 2(n + ν) ∫ S_n²/r`. -/
theorem mass_diag (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) (n : ℕ) :
    2 * p * J (X ^ 2 * (lag ν p n * lag ν p n))
      = 2 * (n + ν) * J (X * (lag ν p n * lag ν p n)) := by
  rcases n with _ | n
  · rw [mass_recurrence_zero hJ, coulomb_offdiag hJ zero_lt_one]; push_cast; ring
  · rw [mass_recurrence hJ, coulomb_offdiag hJ (Nat.lt_succ_self (n + 1)),
      coulomb_ne hJ (Nat.succ_ne_self n)]
    push_cast; ring

/-- **Off-diagonal entry**: `2p ∫ S_n S_{n+1} = −∫ S_{n+1}²/r`. -/
theorem mass_succ (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) (n : ℕ) :
    2 * p * J (X ^ 2 * (lag ν p n * lag ν p (n + 1)))
      = -J (X * (lag ν p (n + 1) * lag ν p (n + 1))) := by
  rcases n with _ | n
  · rw [mass_recurrence_zero hJ, coulomb_ne hJ (by omega)]; ring
  · rw [mass_recurrence hJ, coulomb_ne hJ (show n + 1 + 1 ≠ n + 1 by omega),
      coulomb_ne hJ (show n + 1 + 1 ≠ n by omega)]; ring

/-- **All other entries vanish.** -/
theorem mass_far (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) {m n : ℕ} (h : n + 1 < m) :
    2 * p * J (X ^ 2 * (lag ν p n * lag ν p m)) = 0 := by
  rcases n with _ | n
  · rw [mass_recurrence_zero hJ, coulomb_ne hJ (by omega), coulomb_ne hJ (by omega)]; ring
  · rw [mass_recurrence hJ, coulomb_ne hJ (by omega), coulomb_ne hJ (by omega),
      coulomb_ne hJ (by omega)]; ring

/-- The form of `H − E`, `E = −ε`, with the coupling `b`:
`∫ u′v′ + ν(ν − 1)uv/r² − 2b uv/r + ε uv`. -/
noncomputable def hamiltonian (ν p b ε : R) (J : R[X] →+ R) (P Q : R[X]) : R :=
  energy ν p J P Q - 2 * b * J (X * (P * Q)) + ε * J (X ^ 2 * (P * Q))

/-- **`H − E` on a Sturmian state**, against every `v`: with `mass_*` it is tridiagonal. -/
theorem hamiltonian_apply (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) (ε : R) (n : ℕ)
    (Q : R[X]) :
    hamiltonian ν p b ε J (lag ν p n) Q
      = 2 * (p * (n + ν) - b) * J (X * (lag ν p n * Q))
        + (ε - p ^ 2) * J (X ^ 2 * (lag ν p n * Q)) := by
  have h := weak_form (radialCoulomb_lag ν p n) hJ Q
  rw [hamiltonian]; linear_combination h

/-- **At the energy `−p²` it is diagonal**, with entries `2(p(n + ν) − b) ∫ S_n²/r`. -/
theorem hamiltonian_ne (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) {m n : ℕ} (h : m ≠ n) :
    hamiltonian ν p b (p ^ 2) J (lag ν p n) (lag ν p m) = 0 := by
  rw [hamiltonian_apply hJ, coulomb_ne hJ h]; ring

end MatrixElements

end QOU.Observations.CoulombRadialLadder
