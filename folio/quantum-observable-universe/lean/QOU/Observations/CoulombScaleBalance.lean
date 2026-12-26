import QOU.Observations.CoulombRadialIntegral

/-!
# QOU.Observations.CoulombScaleBalance — the Bohr scale balance from the radial equation

`conj:bohr-model-closure`, items 1 and 2, assumes that the energy of level `n` at scale `s` is
`K/s² − κ/s` with `K = τ n²`. Both are proved here for the bound states of the radial Coulomb equation,
when the scale is read as `1/s = ⟨1/r⟩`.

For a trial state `u = r^ν e^{−pr} P` and a radial integral `J`, let `norm = ∫ u²`,
`inv = ∫ u²/r`, `kin = ∫ (u′² + ν(ν − 1) u²/r²)`. The energy is `(τ kin − κ inv)/norm`.

* `kin_eq`: `kin = 2b inv − p² norm` for every solution, by integration by parts;
* `dilate_kin`, `dilate_inv`, `dilate_norm`: on the state dilated by `c` the three are, up to one
  common functional, `kin`, `inv / c`, `norm / c²`, stated without a division;
* `kin_mul_norm`: `kin · norm = n² inv²`, `n = n_r + ν`, on the state `lag ν p n_r`;
* `balance`: hence on **every** dilate, normalised by `norm = 1` and with `w = inv = ⟨1/r⟩`,
  the energy is `τ n² w² − κ w`. The coefficient `n²` is the same for every `ℓ`;
* `balance_square`: `4 τ n² (τ n² w² − κ w) = (2 τ n² w − κ)² − κ²`, so the level is
  `−κ²/(4 τ n²)`, attained at `w = κ/(2 τ n²)`;
* `kin_inverse_square`: read by `⟨1/r²⟩` instead, the coefficient is `n(2ν − 1)/2`, which depends on
  `ℓ`. So `n²` belongs to the mean inverse radius and not to every notion of size.

The input is the Coulomb potential. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombRadialLadder

open Polynomial

variable {R : Type*} [CommRing R]

/-- `∫ u²`. -/
noncomputable def normJ (J : R[X] →+ R) (P : R[X]) : R := J (X ^ 2 * P ^ 2)

/-- `∫ u²/r`. -/
noncomputable def invJ (J : R[X] →+ R) (P : R[X]) : R := J (X * P ^ 2)

/-- `∫ (u′² + ν(ν − 1) u²/r²)`. -/
noncomputable def kinJ (J : R[X] →+ R) (ν p : R) (P : R[X]) : R :=
  J (theta ν p P ^ 2 + C (ν * (ν - 1)) * P ^ 2)

/-- **The kinetic average of a solution**, by integration by parts. -/
theorem kin_eq {ν p b : R} {P : R[X]} (h : RadialCoulomb ν p b P) {J : R[X] →+ R}
    (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) :
    kinJ J ν p P = 2 * b * invJ J P - p ^ 2 * normJ J P := by
  have key := hJ.rule (P * theta ν p P)
  have h2 : theta (ν + ν) (p + p) (P * theta ν p P)
      = theta ν p P * theta ν p P + P * theta ν p (theta ν p P) := theta_mul ν ν p p _ _
  have e : X * derivative (P * theta ν p P) + (C (2 * ν - 2 + 1) - C (2 * p) * X) * (P * theta ν p P)
      = (theta ν p P ^ 2 + C (ν * (ν - 1)) * P ^ 2) - C (2 * b) * (X * P ^ 2)
        + C (p ^ 2) * (X ^ 2 * P ^ 2) := by
    rw [theta] at h2
    simp only [RadialCoulomb] at h
    simp only [C_add, C_sub, C_mul, C_pow, C_1, C_two] at h h2 ⊢
    linear_combination h2 + P * h
  rw [e, map_add, map_sub, hJ.map_C_mul, hJ.map_C_mul] at key
  rw [kinJ, invJ, normJ]; linear_combination key

/-! ### Dilations -/

/-- Dilation of the polynomial factor: `P(cX)`. -/
noncomputable def dil (c : R) : R[X] →+* R[X] := compRingHom (C c * X)

theorem dil_apply (c : R) (P : R[X]) : dil c P = P.comp (C c * X) := rfl
theorem dil_C (c s : R) : dil c (C s) = C s := by simp [dil_apply]
theorem dil_X (c : R) : dil c X = C c * X := by simp [dil_apply]

theorem X_mul_derivative_dil (c : R) (P : R[X]) :
    X * derivative (dil c P) = dil c (X * derivative P) := by
  rw [dil_apply, dil_apply, derivative_comp]; simp; ring

/-- `r d/dr` commutes with dilation. -/
theorem theta_dil (ν p c : R) (P : R[X]) : theta ν (c * p) (dil c P) = dil c (theta ν p P) := by
  rw [theta, theta, X_mul_derivative_dil, map_add, map_mul (dil c) (C ν - C p * X), map_sub,
    map_mul (dil c) (C p), dil_C, dil_C, dil_X, C_mul]
  ring

/-- A radial integral at rate `c·e` read on dilated polynomials is one at rate `e`. -/
theorem IsRadialIntegral.dilate {a c e : R} {J : R[X] →+ R} (hJ : IsRadialIntegral a (c * e) J) :
    IsRadialIntegral a e (J.comp (dil c).toAddMonoidHom) := by
  refine ⟨fun s Q => ?_, fun Q => ?_⟩
  · change J (dil c (C s * Q)) = s * J (dil c Q)
    rw [map_mul, dil_C, hJ.map_C_mul]
  · change J (dil c _) = 0
    rw [← hJ.rule (dil c Q), X_mul_derivative_dil, map_add, map_mul (dil c) (C (a + 1) - C e * X),
      map_sub, map_mul (dil c) (C e), dil_C, dil_C, dil_X, C_mul]
    congr 1; ring

variable {J : R[X] →+ R}

theorem dilate_kin (ν p c : R) (P : R[X]) :
    kinJ J ν (c * p) (dil c P) = kinJ (J.comp (dil c).toAddMonoidHom) ν p P := by
  change _ = J (dil c _)
  rw [kinJ, theta_dil, map_add (dil c), map_mul (dil c), map_pow (dil c), map_pow (dil c), dil_C]

theorem dilate_inv (hs : ∀ (s : R) (Q : R[X]), J (C s * Q) = s * J Q) (c : R) (P : R[X]) :
    c * invJ J (dil c P) = invJ (J.comp (dil c).toAddMonoidHom) P := by
  change _ = J (dil c _)
  rw [invJ, ← hs, map_mul (dil c), map_pow (dil c), dil_X, mul_assoc]

theorem dilate_norm (hs : ∀ (s : R) (Q : R[X]), J (C s * Q) = s * J Q) (c : R) (P : R[X]) :
    c ^ 2 * normJ J (dil c P) = normJ (J.comp (dil c).toAddMonoidHom) P := by
  change _ = J (dil c _)
  rw [normJ, ← hs, map_mul (dil c), map_pow (dil c), map_pow (dil c), dil_X, mul_pow, C_pow, mul_assoc]

/-! ### The balance -/

/-- On the ladder: `kin = p² norm` and `n inv = p norm`. -/
theorem kin_inv_lag {ν p : R} (n : ℕ) (hp : 2 * p ∈ nonZeroDivisors R)
    (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) :
    kinJ J ν p (lag ν p n) = p ^ 2 * normJ J (lag ν p n)
      ∧ (n + ν) * invJ J (lag ν p n) = p * normJ J (lag ν p n) := by
  have hv := virial (radialCoulomb_lag ν p n) hJ
  have hk := kin_eq (radialCoulomb_lag ν p n) hJ
  have h2 : (n + ν) * invJ J (lag ν p n) = p * normJ J (lag ν p n) := by
    have : (2 * p) * ((n + ν) * invJ J (lag ν p n) - p * normJ J (lag ν p n)) = 0 := by
      rw [invJ, normJ]; linear_combination hv
    exact sub_eq_zero.1 ((mul_left_mem_nonZeroDivisors_eq_zero_iff hp).1 this)
  exact ⟨by linear_combination hk + 2 * p * h2, h2⟩

/-- **`kin · norm = n² inv²`**, with `n = n_r + ν`. -/
theorem kin_mul_norm {ν p : R} (n : ℕ) (hp : 2 * p ∈ nonZeroDivisors R)
    (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) :
    kinJ J ν p (lag ν p n) * normJ J (lag ν p n) = (n + ν) ^ 2 * invJ J (lag ν p n) ^ 2 := by
  obtain ⟨h1, h2⟩ := kin_inv_lag n hp hJ
  rw [h1]
  linear_combination (-((n + ν) * invJ J (lag ν p n) + p * normJ J (lag ν p n))) * h2

/-- **The scale balance.** On every dilate of the state, normalised, the energy is `τ n² w² − κ w`,
where `w = ⟨1/r⟩` is the inverse scale. -/
theorem balance {ν p c τ κ : R} (n : ℕ) (hp : 2 * p ∈ nonZeroDivisors R)
    (hc : c ∈ nonZeroDivisors R) (hJ : IsRadialIntegral (2 * ν - 2) (c * (2 * p)) J)
    (h1 : normJ J (dil c (lag ν p n)) = 1) :
    τ * kinJ J ν (c * p) (dil c (lag ν p n)) - κ * invJ J (dil c (lag ν p n))
      = τ * (n + ν) ^ 2 * invJ J (dil c (lag ν p n)) ^ 2 - κ * invJ J (dil c (lag ν p n)) := by
  have h := kin_mul_norm n hp hJ.dilate
  rw [← dilate_kin, ← dilate_norm hJ.map_C_mul, ← dilate_inv hJ.map_C_mul, h1] at h
  have h0 : c ^ 2 * (kinJ J ν (c * p) (dil c (lag ν p n))
      - (n + ν) ^ 2 * invJ J (dil c (lag ν p n)) ^ 2) = 0 := by linear_combination h
  have h3 := (mul_left_mem_nonZeroDivisors_eq_zero_iff (pow_mem hc 2)).1 h0
  linear_combination τ * h3

/-- The square completed: the level is `−κ²/(4τn²)`, at `2τn² w = κ`. -/
theorem balance_square (τ κ n w : R) :
    4 * (τ * n ^ 2) * (τ * n ^ 2 * w ^ 2 - κ * w) = (2 * (τ * n ^ 2) * w - κ) ^ 2 - κ ^ 2 := by ring

/-- **Another notion of size gives another coefficient**: `2 kin = n(2ν − 1) ⟨1/r²⟩`. -/
theorem kin_inverse_square {ν p : R} (n : ℕ) (hp : 2 * p ∈ nonZeroDivisors R)
    (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) :
    2 * kinJ J ν p (lag ν p n) = (n + ν) * (2 * ν - 1) * J (lag ν p n ^ 2) := by
  obtain ⟨h1, h2⟩ := kin_inv_lag n hp hJ
  have hs := inverse_square n hp hJ
  rw [invJ] at h2
  linear_combination 2 * h1 - 2 * p * h2 - (n + ν) * hs

end QOU.Observations.CoulombRadialLadder
