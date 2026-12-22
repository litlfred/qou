import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.BigOperators.Fin

/-!
# Dirac-Coulomb level formula as an algebraic reduction to the Coulomb ladder

Conditional route, scope (a), bean qou-zf1b. Nothing here derives the Dirac equation. It shows that
two stated hypotheses give the Dirac fine-structure level formula by ring identities alone:

* (H1) the squared radial Dirac-Coulomb equation for the channel `kappa = +-(j + 1/2)` has the
  Coulomb form with inverse-square coefficient `nu (nu - 1)` where `nu^2 = kappa^2 - alpha^2`
  (Dirac's own reduction; imported);
* (H2) the Coulomb radial ladder for that form: with `p^2 = 1 - E^2` (units `m c^2 = 1`),
  the quantisation reads `E * alpha = p * N` with `N = n_r + nu` (the same degree -2 against degree -1
  balance as `prop:rydberg-scale-balance`, with the integer `n` replaced by the shifted `N`).

The conclusion `E^2 (N^2 + alpha^2) = N^2` is `E = (1 + alpha^2/N^2)^(-1/2)`, the Dirac formula, written
division-free. No measured value enters.
-/

namespace QOU.Core.DiracCoulombLevelReduction

variable {R : Type*} [CommRing R]

/-- From `E^2 + p^2 = 1` and the ladder `E alpha = p N`, the Dirac level relation. -/
theorem dirac_level (E p alpha N : R) (hp : E ^ 2 + p ^ 2 = 1) (hl : E * alpha = p * N) :
    E ^ 2 * (N ^ 2 + alpha ^ 2) = N ^ 2 := by
  linear_combination (N ^ 2) * hp + (E * alpha + p * N) * hl

/-- The shift `delta = kappa - nu` satisfies `delta (kappa + nu) = alpha^2` when `nu^2 = kappa^2 - alpha^2`. -/
theorem shift_relation (kappa nu alpha : R) (h : nu ^ 2 = kappa ^ 2 - alpha ^ 2) :
    (kappa - nu) * (kappa + nu) = alpha ^ 2 := by
  linear_combination (-1 : R) * h

/-- The j-dependence: `N = n - delta` where `n = n_r + kappa`, so `N = n_r + nu`. -/
theorem effective_number (n_r kappa nu : R) : (n_r + kappa) - (kappa - nu) = n_r + nu := by ring


/-- Squared form of the ladder, which is what the balance law supplies (no sign needed). -/
theorem dirac_level_of_sq (E p alpha N : R) (hp : E ^ 2 + p ^ 2 = 1)
    (hl : (E * alpha) ^ 2 = (p * N) ^ 2) : E ^ 2 * (N ^ 2 + alpha ^ 2) = N ^ 2 := by
  linear_combination (N ^ 2) * hp + hl

/-- The balance-law completion of the square (`prop:rydberg-scale-balance`), division-free:
`4 K (K - c s + ...)`: `(2K - c s)^2 = 4K (K - c s) + c^2 s^2`, so the minimum of `K/s^2 - c/s`
is `-c^2/(4K)`. Written as an identity in `K, c, s`. -/
theorem balance_square (K c s : R) :
    (2 * K - c * s) ^ 2 = 4 * K * (K - c * s) + (c * s) ^ 2 := by ring

/-- Ladder from the balance law. Hydrogen units: degree -2 coefficient `K` with `2 K = N^2`
(hypothesis H2': the Casimir value gives `4 C_eff + 1 = N^2`, as in `prop:rydberg-scale-balance`,
with `N = n_r + nu` in place of the integer `n`), coupling `c = E alpha`. If the level is the
balance minimum, `p^2 (2 K) = c^2` (that is `-p^2/2 = -c^2/(4 K)` cleared of denominators), then
`(p N)^2 = (E alpha)^2`, the squared ladder used by `dirac_level_of_sq`. -/
theorem ladder_from_balance (p c K N : R) (hK : 2 * K = N ^ 2) (hlev : p ^ 2 * (2 * K) = c ^ 2) :
    (p * N) ^ 2 = c ^ 2 := by
  linear_combination hlev - p ^ 2 * hK

/-! ### The odd radial pair gives both orbital channels from one `kappa`

The corpus odd Dirac operator (`odd-dirac-operator`, with `D o D = Delta_0 + Delta_1`) on the radial
pair `x_+ = d + a`, `x_- = -d + a` over a ring with a derivation `d`. The two Laplacian blocks are
`-d^2 + (a^2 - d a)` and `-d^2 + (a^2 + d a)`. With the Coulomb superpotential `a = kappa t - beta`
(`t = 1/r`, so `d t = -t^2`; `kappa`, `beta` constants) the inverse-square coefficients are
`kappa (kappa + 1)` and `kappa (kappa - 1)`: the orbital values `l(l+1)` of the two channels
`l = kappa` and `l = kappa - 1`, that is `j = l -+ 1/2` from one `kappa`. -/

theorem minus_plus (d : Derivation ℤ R R) (a f : R) :
    -(d (d f + a * f)) + a * (d f + a * f) = -(d (d f)) + (a ^ 2 - d a) * f := by
  rw [map_add, d.leibniz]; simp only [smul_eq_mul]; ring

theorem plus_minus (d : Derivation ℤ R R) (a f : R) :
    d (-(d f) + a * f) + a * (-(d f) + a * f) = -(d (d f)) + (a ^ 2 + d a) * f := by
  rw [map_add, map_neg, d.leibniz]; simp only [smul_eq_mul]; ring

/-- Channel coefficients for `a = kappa t - beta`: `a^2 - d a = kappa(kappa+1) t^2 - 2 kappa beta t + beta^2`. -/
theorem channel_upper (d : Derivation ℤ R R) (kappa beta t : R) (ht : d t = -(t ^ 2))
    (hk : d kappa = 0) (hb : d beta = 0) :
    (kappa * t - beta) ^ 2 - d (kappa * t - beta)
      = kappa * (kappa + 1) * t ^ 2 - 2 * kappa * beta * t + beta ^ 2 := by
  rw [map_sub, d.leibniz, hb, ht, hk]; simp only [smul_eq_mul]; ring

/-- `a^2 + d a = kappa(kappa-1) t^2 - 2 kappa beta t + beta^2`. -/
theorem channel_lower (d : Derivation ℤ R R) (kappa beta t : R) (ht : d t = -(t ^ 2))
    (hk : d kappa = 0) (hb : d beta = 0) :
    (kappa * t - beta) ^ 2 + d (kappa * t - beta)
      = kappa * (kappa - 1) * t ^ 2 - 2 * kappa * beta * t + beta ^ 2 := by
  rw [map_sub, d.leibniz, hb, ht, hk]; simp only [smul_eq_mul]; ring

/-! ### The coupling term: the `1/r` matrix of the first-order Dirac-Coulomb system

Write the radial Dirac-Coulomb pair `y = (f, g)` as `d y = (t N + C) y` with `t = 1/r`,
`N = [[-kappa, alpha], [-alpha, kappa]]` and `C = [[0, E + 1], [-(E - 1), 0]]` constant. Differentiating
once more, with `d t = -t^2`, the `t^2` coefficient of the squared system is the matrix `nu^2 - N`
(`y'' = [t^2 (N^2 - N) + t (N C + C N) + C^2] y`, and `N^2 = nu^2` below). Its eigenvalues are
`nu (nu - 1)` and `nu (nu + 1)`: the entry identities below say `N^2 = nu^2 I` and
`(X - nu(nu-1)) (X - nu(nu+1)) = 0` for `X = nu^2 I - N`. So the inverse-square coefficient of the
coupled system is `nu (nu +- 1)` with `nu^2 = kappa^2 - alpha^2`, exactly the shifted form of H1,
derived here from the first-order system, which is itself imported from Dirac. The matrix `C` and the differentiation step
are stated, not formalised. -/

-- N = [[-k, a],[-a, k]]; entries of N*N
theorem N_sq_11 (k a v : R) (h : v ^ 2 = k ^ 2 - a ^ 2) : (-k) * (-k) + a * (-a) = v ^ 2 := by linear_combination (-1 : R) * h
theorem N_sq_12 (k a : R) : (-k) * a + a * k = 0 := by ring
theorem N_sq_21 (k a : R) : (-a) * (-k) + k * (-a) = 0 := by ring
theorem N_sq_22 (k a v : R) (h : v ^ 2 = k ^ 2 - a ^ 2) : (-a) * a + k * k = v ^ 2 := by linear_combination (-1 : R) * h
-- X = v^2 I - N = [[v^2+k, -a],[a, v^2-k]]; (X - p I)(X - m I) with p = v(v-1), m = v(v+1)
theorem X_11 (k a v : R) (h : v ^ 2 = k ^ 2 - a ^ 2) :
    (v ^ 2 + k - v * (v - 1)) * (v ^ 2 + k - v * (v + 1)) + (-a) * a = 0 := by linear_combination (-1 : R) * h
theorem X_12 (k a v : R) :
    (v ^ 2 + k - v * (v - 1)) * (-a) + (-a) * (v ^ 2 - k - v * (v + 1)) = 0 := by ring
theorem X_21 (k a v : R) :
    a * (v ^ 2 + k - v * (v + 1)) + (v ^ 2 - k - v * (v - 1)) * a = 0 := by ring
theorem X_22 (k a v : R) (h : v ^ 2 = k ^ 2 - a ^ 2) :
    a * (-a) + (v ^ 2 - k - v * (v - 1)) * (v ^ 2 - k - v * (v + 1)) = 0 := by linear_combination (-1 : R) * h

/-! ### The squared radial system, derived from the first-order pair

The differentiation step of Addendum 3. Let `d` be a derivation of `R`, `t` an element with
`d t = -t^2` (the reading `t = 1/r`), and `M` a constant matrix pencil. If a column `y` satisfies the
first-order pair `d y = (t N + C) y`, then `d (d y) = (t^2 (N^2 - N) + t (N C + C N) + C^2) y`. For the
Dirac-Coulomb pencil `N = [[-kappa, alpha], [-alpha, kappa]]`, `C = [[0, E + 1], [-(E - 1), 0]]` the last
two coefficients are scalars: `N C + C N = -2 alpha E` and `C^2 = 1 - E^2`. So only the inverse-square
coefficient `N^2 - N` is a matrix, and its eigenvalues are `nu (nu -+ 1)` by `X_11` to `X_22`. -/

section Squared

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- Entrywise derivative of a column. -/
def dv (d : Derivation ℤ R R) (y : n → R) : n → R := fun i => d (y i)

omit [DecidableEq n] in
/-- Leibniz for a matrix times a column, when the matrix entries are constants scaled by `s`. -/
theorem dv_smul_mulVec (d : Derivation ℤ R R) (s : R) (M : Matrix n n R)
    (hM : ∀ i j, d (M i j) = 0) (y : n → R) :
    dv d ((s • M) *ᵥ y) = (d s • M) *ᵥ y + (s • M) *ᵥ dv d y := by
  funext i
  simp only [dv, mulVec, dotProduct, Matrix.smul_apply, smul_eq_mul, Pi.add_apply, map_sum,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Derivation.leibniz, Derivation.leibniz, hM i j]
  simp only [smul_eq_mul]; ring

omit [DecidableEq n] in
theorem dv_mulVec (d : Derivation ℤ R R) (M : Matrix n n R)
    (hM : ∀ i j, d (M i j) = 0) (y : n → R) :
    dv d (M *ᵥ y) = M *ᵥ dv d y := by
  have := dv_smul_mulVec d 1 M hM y
  simpa [one_smul, Derivation.map_one_eq_zero, zero_smul, zero_mulVec] using this

omit [Fintype n] [DecidableEq n] in
theorem dv_add (d : Derivation ℤ R R) (y z : n → R) : dv d (y + z) = dv d y + dv d z := by
  funext i; simp [dv]

omit [DecidableEq n] in
/-- **The squared first-order system.** If `d t = -t^2`, `N`, `C` are constant and
`d y = (t N + C) y`, then `d (d y) = (t^2 (N^2 - N) + t (N C + C N) + C^2) y`. -/
theorem squared_system (d : Derivation ℤ R R) (t : R) (ht : d t = -(t ^ 2))
    (N C : Matrix n n R) (hN : ∀ i j, d (N i j) = 0) (hC : ∀ i j, d (C i j) = 0)
    (y : n → R) (hy : dv d y = (t • N + C) *ᵥ y) :
    dv d (dv d y) = (t ^ 2 • (N * N - N) + t • (N * C + C * N) + C * C) *ᵥ y := by
  rw [hy, add_mulVec, dv_add, dv_smul_mulVec d t N hN, dv_mulVec d C hC, hy, ht]
  simp only [mulVec_mulVec, ← add_mulVec]
  congr 1
  simp only [mul_add, smul_mul_assoc, mul_smul_comm, smul_smul, smul_add, sub_eq_add_neg,
    neg_smul, smul_neg]
  rw [show t * t = t ^ 2 by ring]
  abel

/-- The Dirac-Coulomb pencil: the `1/r` part. -/
def pencilN (kappa alpha : R) : Matrix (Fin 2) (Fin 2) R := !![-kappa, alpha; (-alpha), kappa]

/-- The Dirac-Coulomb pencil: the constant part (units `m c^2 = 1`). -/
def pencilC (E : R) : Matrix (Fin 2) (Fin 2) R := !![0, E + 1; (-(E - 1)), 0]

/-- The cross term is the scalar Coulomb coupling `-2 alpha E`. -/
theorem pencil_cross (kappa alpha E : R) :
    pencilN kappa alpha * pencilC E + pencilC E * pencilN kappa alpha
      = (-2 * alpha * E) • (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [pencilN, pencilC] <;> ring

/-- The constant term is the scalar `1 - E^2`. -/
theorem pencil_const (E : R) :
    pencilC E * pencilC E = (1 - E ^ 2) • (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [pencilC, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- **H1 from the first-order pair.** For the Dirac-Coulomb pencil the squared system is
`d (d y) = (t^2 (N^2 - N) - 2 alpha E t + (1 - E^2)) y`: a Coulomb equation whose only matrix
coefficient is the inverse-square one. -/
theorem dirac_coulomb_squared (d : Derivation ℤ R R) (t kappa alpha E : R) (ht : d t = -(t ^ 2))
    (hk : d kappa = 0) (ha : d alpha = 0) (hE : d E = 0)
    (y : Fin 2 → R) (hy : dv d y = (t • pencilN kappa alpha + pencilC E) *ᵥ y) :
    dv d (dv d y) = (t ^ 2 • (pencilN kappa alpha * pencilN kappa alpha - pencilN kappa alpha)
      + (-2 * alpha * E * t + (1 - E ^ 2)) • (1 : Matrix (Fin 2) (Fin 2) R)) *ᵥ y := by
  have hN : ∀ i j, d (pencilN kappa alpha i j) = 0 := by
    intro i j; fin_cases i <;> fin_cases j <;> simp [pencilN, hk, ha]
  have hC : ∀ i j, d (pencilC E i j) = 0 := by
    have h1 : d (1 : R) = 0 := Derivation.map_one_eq_zero d
    intro i j; fin_cases i <;> fin_cases j <;> simp [pencilC, hE, h1]
  rw [squared_system d t ht _ _ hN hC y hy, pencil_cross, pencil_const, smul_smul, add_assoc,
    ← add_smul]
  congr 3; ring

/-! ### The Johnson-Lippmann rotation

With `nu^2 = kappa^2 - alpha^2`, the constant matrix `P = [[alpha, alpha], [kappa + nu, kappa - nu]]`
diagonalises the pencil: `N P = P diag(nu, -nu)`, and `det P = -2 alpha nu`. So with `y = P z` the
squared system becomes two scalar Coulomb equations with inverse-square coefficients `nu (nu - 1)` and
`nu (nu + 1)`, written below without dividing by `det P`. -/

/-- The rotation matrix. -/
def rotP (kappa alpha nu : R) : Matrix (Fin 2) (Fin 2) R := !![alpha, alpha; kappa + nu, kappa - nu]

theorem rotP_det (kappa alpha nu : R) : (rotP kappa alpha nu).det = -2 * alpha * nu := by
  simp [rotP, Matrix.det_fin_two]; ring

/-- `N P = P diag(nu, -nu)`. -/
theorem pencilN_mul_rotP (kappa alpha nu : R) (h : nu ^ 2 = kappa ^ 2 - alpha ^ 2) :
    pencilN kappa alpha * rotP kappa alpha nu
      = rotP kappa alpha nu * Matrix.diagonal ![nu, -nu] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [pencilN, rotP, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first | ring1 | linear_combination h | linear_combination (-1 : R) * h

/-- `(N^2 - N) P = P diag(nu (nu - 1), nu (nu + 1))`. -/
theorem inverseSquare_mul_rotP (kappa alpha nu : R) (h : nu ^ 2 = kappa ^ 2 - alpha ^ 2) :
    (pencilN kappa alpha * pencilN kappa alpha - pencilN kappa alpha) * rotP kappa alpha nu
      = rotP kappa alpha nu * Matrix.diagonal ![nu * (nu - 1), nu * (nu + 1)] := by
  have h1 := pencilN_mul_rotP kappa alpha nu h
  rw [sub_mul, mul_assoc, h1, ← mul_assoc, h1, mul_assoc, Matrix.diagonal_mul_diagonal, ← mul_sub]
  congr 1
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.diagonal] <;> ring

/-- **The decoupled radial equations.** If `y = P z` with `z` a column and `y` solves the first-order
Dirac-Coulomb pair, then `P (d (d z)) = P ((t^2 diag(nu (nu - 1), nu (nu + 1)) - 2 alpha E t + 1 - E^2) z)`.
When `-2 alpha nu` is not a zero divisor, the two components are separate Coulomb equations. -/
theorem dirac_coulomb_decoupled (d : Derivation ℤ R R) (t kappa alpha E nu : R)
    (ht : d t = -(t ^ 2)) (hk : d kappa = 0) (ha : d alpha = 0) (hE : d E = 0) (hnu : d nu = 0)
    (h : nu ^ 2 = kappa ^ 2 - alpha ^ 2) (z : Fin 2 → R)
    (hy : dv d (rotP kappa alpha nu *ᵥ z)
      = (t • pencilN kappa alpha + pencilC E) *ᵥ (rotP kappa alpha nu *ᵥ z)) :
    rotP kappa alpha nu *ᵥ dv d (dv d z)
      = rotP kappa alpha nu *ᵥ ((t ^ 2 • Matrix.diagonal ![nu * (nu - 1), nu * (nu + 1)]
          + (-2 * alpha * E * t + (1 - E ^ 2)) • (1 : Matrix (Fin 2) (Fin 2) R)) *ᵥ z) := by
  have hP : ∀ i j, d (rotP kappa alpha nu i j) = 0 := by
    intro i j; fin_cases i <;> fin_cases j <;> simp [rotP, hk, ha, hnu]
  have h2 := dirac_coulomb_squared d t kappa alpha E ht hk ha hE _ hy
  rw [dv_mulVec d _ hP, dv_mulVec d _ hP] at h2
  rw [h2, mulVec_mulVec, mulVec_mulVec, add_mul, mul_add, smul_mul_assoc, smul_mul_assoc,
    mul_smul_comm, mul_smul_comm, inverseSquare_mul_rotP kappa alpha nu h, Matrix.one_mul,
    Matrix.mul_one]

end Squared

end QOU.Core.DiracCoulombLevelReduction
