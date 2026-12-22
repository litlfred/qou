import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.Derivation.Basic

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

The differentiation step of Addendum 3, written on the two components (no matrices). Let `d` be a
derivation of `R`, `t` an element with `d t = -t^2` (the reading `t = 1/r`), and `kappa`, `alpha`, `E`
constants. The first-order Dirac-Coulomb pair is
`d y0 = t (-kappa y0 + alpha y1) + (E + 1) y1`, `d y1 = t (-alpha y0 + kappa y1) - (E - 1) y0`,
i.e. `d y = (t N + C) y` with `N = [[-kappa, alpha], [-alpha, kappa]]`, `C = [[0, E + 1], [-(E - 1), 0]]`.
Differentiating once more gives `d (d y) = (t^2 (N^2 - N) - 2 alpha E t + (1 - E^2)) y`: the cross term
`N C + C N = -2 alpha E` and the constant term `C^2 = 1 - E^2` are scalars, so only the inverse-square
coefficient `N^2 - N` mixes the components. -/

section Squared

variable (d : Derivation ℤ R R) (t kappa alpha E y0 y1 : R)

/-- First component of the squared Dirac-Coulomb system. -/
theorem squared_fst (ht : d t = -(t ^ 2)) (hk : d kappa = 0) (ha : d alpha = 0) (hE : d E = 0)
    (h0 : d y0 = t * (-kappa * y0 + alpha * y1) + (E + 1) * y1)
    (h1 : d y1 = t * (-alpha * y0 + kappa * y1) - (E - 1) * y0) :
    d (d y0) = t ^ 2 * ((kappa ^ 2 - alpha ^ 2 + kappa) * y0 - alpha * y1)
      - 2 * alpha * E * t * y0 + (1 - E ^ 2) * y0 := by
  have h1' : d (1 : R) = 0 := Derivation.map_one_eq_zero d
  rw [h0]
  simp only [map_add, map_neg, Derivation.leibniz, smul_eq_mul, h0, h1, ht, hk, ha, hE, h1']
  ring

/-- Second component of the squared Dirac-Coulomb system. -/
theorem squared_snd (ht : d t = -(t ^ 2)) (hk : d kappa = 0) (ha : d alpha = 0) (hE : d E = 0)
    (h0 : d y0 = t * (-kappa * y0 + alpha * y1) + (E + 1) * y1)
    (h1 : d y1 = t * (-alpha * y0 + kappa * y1) - (E - 1) * y0) :
    d (d y1) = t ^ 2 * ((kappa ^ 2 - alpha ^ 2 - kappa) * y1 + alpha * y0)
      - 2 * alpha * E * t * y1 + (1 - E ^ 2) * y1 := by
  have h1' : d (1 : R) = 0 := Derivation.map_one_eq_zero d
  rw [h1]
  simp only [map_add, map_sub, map_neg, Derivation.leibniz, smul_eq_mul, h0, h1, ht, hk, ha, hE, h1']
  ring

/-! ### The Johnson-Lippmann rotation

With `nu^2 = kappa^2 - alpha^2`, the constant change of components
`y0 = alpha (z0 + z1)`, `y1 = (kappa + nu) z0 + (kappa - nu) z1` (determinant `-2 alpha nu`) diagonalises
`N`, with eigenvalues `nu` and `-nu`. The squared system then becomes two scalar Coulomb equations with
inverse-square coefficients `nu (nu - 1)` and `nu (nu + 1)`; they are stated below multiplied back by
the rotation, so nothing is divided by `-2 alpha nu`. -/

/-- **The decoupled radial equations.** With `D0 = d (d z0) - (t^2 nu (nu - 1) - 2 alpha E t + 1 - E^2) z0`
and `D1 = d (d z1) - (t^2 nu (nu + 1) - 2 alpha E t + 1 - E^2) z1`, the rotated pair satisfies
`alpha (D0 + D1) = 0` and `(kappa + nu) D0 + (kappa - nu) D1 = 0`. When `-2 alpha nu` is not a zero
divisor this forces `D0 = D1 = 0`. -/
theorem dirac_coulomb_decoupled (nu z0 z1 : R) (ht : d t = -(t ^ 2)) (hk : d kappa = 0)
    (ha : d alpha = 0) (hE : d E = 0) (hnu : d nu = 0) (h : nu ^ 2 = kappa ^ 2 - alpha ^ 2)
    (hy0 : y0 = alpha * (z0 + z1)) (hy1 : y1 = (kappa + nu) * z0 + (kappa - nu) * z1)
    (h0 : d y0 = t * (-kappa * y0 + alpha * y1) + (E + 1) * y1)
    (h1 : d y1 = t * (-alpha * y0 + kappa * y1) - (E - 1) * y0) :
    alpha * ((d (d z0) - (t ^ 2 * (nu * (nu - 1)) - 2 * alpha * E * t + (1 - E ^ 2)) * z0)
        + (d (d z1) - (t ^ 2 * (nu * (nu + 1)) - 2 * alpha * E * t + (1 - E ^ 2)) * z1)) = 0 ∧
    (kappa + nu) * (d (d z0) - (t ^ 2 * (nu * (nu - 1)) - 2 * alpha * E * t + (1 - E ^ 2)) * z0)
      + (kappa - nu) * (d (d z1) - (t ^ 2 * (nu * (nu + 1)) - 2 * alpha * E * t + (1 - E ^ 2)) * z1)
      = 0 := by
  have s0 := squared_fst d t kappa alpha E y0 y1 ht hk ha hE h0 h1
  have s1 := squared_snd d t kappa alpha E y0 y1 ht hk ha hE h0 h1
  have e0 : d (d y0) = alpha * (d (d z0) + d (d z1)) := by
    rw [hy0]; simp only [map_add, map_zero, Derivation.leibniz, smul_eq_mul, ha]; ring
  have e1 : d (d y1) = (kappa + nu) * d (d z0) + (kappa - nu) * d (d z1) := by
    rw [hy1]; simp only [map_add, map_sub, map_zero, Derivation.leibniz, smul_eq_mul, hk, hnu]; ring
  rw [e0, hy0, hy1] at s0
  rw [e1, hy0, hy1] at s1
  constructor
  · linear_combination s0 + (-alpha * t ^ 2 * (z0 + z1)) * h
  · linear_combination s1 + (-t ^ 2 * (kappa * z0 + kappa * z1 + nu * z0 - nu * z1 - z0 - z1)) * h

/-! ### Where the pencil comes from: the free radial pair with the Coulomb shift

The Dirac-Coulomb pencil is the free radial pair of the vacuum operator in channel `kappa`
(Addendum 2: superpotential `kappa t`, no coupling) with the energy shifted by the Coulomb term,
`E ↦ E + alpha t`, i.e. minimal coupling `E ↦ E - V` to `V = -alpha / r`. The two forms are the same
equations, component by component. -/

/-- The first component of the Coulomb pair is the free pair at energy `E + alpha t`. -/
theorem pencil_fst_eq_shift (y0 y1 dy0 : R) :
    (dy0 = t * (-kappa * y0 + alpha * y1) + (E + 1) * y1) ↔
      (dy0 = -kappa * t * y0 + ((E + alpha * t) + 1) * y1) := by
  constructor <;> intro h <;> rw [h] <;> ring

/-- The second component of the Coulomb pair is the free pair at energy `E + alpha t`. -/
theorem pencil_snd_eq_shift (y0 y1 dy1 : R) :
    (dy1 = t * (-alpha * y0 + kappa * y1) - (E - 1) * y0) ↔
      (dy1 = kappa * t * y1 - ((E + alpha * t) - 1) * y0) := by
  constructor <;> intro h <;> rw [h] <;> ring

end Squared

end QOU.Core.DiracCoulombLevelReduction
