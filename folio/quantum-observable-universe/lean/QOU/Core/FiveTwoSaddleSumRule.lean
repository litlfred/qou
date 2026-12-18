import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin
import QOU.Core.RingInverse

/-!
# The 5₂ saddle sum rule: the algebraic skeleton

Algebraic half of `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` (per-theorem strangler,
shard S1-nuclear). Same namespace, so every old name still resolves. Everything here holds over
any commutative ring: the saddle cubic is the branch equation `y² = (1−y)³`; the cube-root
parameter `u³ + u² = 1` presents the saddle root `y = u³` and its reflection `1 − y = u²` at
once; the composed polynomials `X⁹ − 2X⁶ + 3X³ − 1` and `X⁶ − X⁴ + 2X² − 1` factor; and the
distribution relations, for an abstract `Li` carrying only the triplication / duplication
identity, sum over the orbit.

The logarithm branches, the flattened Rogers dilogarithm and the pentagon stay in the
transcendental file.
-/

namespace FiveTwo

/-- The 5₂ saddle cubic **is** the branch equation `y² = (1−y)³`.

Both forms appear in the sources — GGM eq (233) at `x = 1` writes
`y² = (1−y)³`, GGMW eq (184) writes `(1−ξ)³ = ξ²`, and the corpus carries
`y³ − 2y² + 3y − 1`. They are the same equation, over any commutative ring:
no positivity, ordering, or archimedean structure is used. -/
theorem cubic_iff_sq_eq_cube {R : Type*} [CommRing R] (y : R) :
    y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0 ↔ y ^ 2 = (1 - y) ^ 3 := by
  constructor <;> intro h <;> linear_combination h

/-- `u³ + u² = 1` gives `1 − u³ = u²`: the cube-root parameter presents the
saddle root `y = u³` and its reflection `1 − y` at once. -/
theorem one_sub_cube_of_cubeRoot {R : Type*} [CommRing R] {u : R}
    (hu : u ^ 3 + u ^ 2 - 1 = 0) : 1 - u ^ 3 = u ^ 2 := by
  linear_combination -hu

/-- **`y = u³` solves the saddle cubic.** The cofactor is the sextic factor of
`saddle_comp_cube_factor`, which is not a coincidence: it is the same
factorization seen from the other side. -/
theorem saddle_cubic_of_cubeRoot {R : Type*} [CommRing R] {u : R}
    (hu : u ^ 3 + u ^ 2 - 1 = 0) :
    (u ^ 3) ^ 3 - 2 * (u ^ 3) ^ 2 + 3 * u ^ 3 - 1 = 0 := by
  linear_combination (u ^ 6 - u ^ 5 + u ^ 4 - 2 * u ^ 3 + u ^ 2 + 1) * hu

/-- **`w = u²` solves `w³ − w² + 2w − 1`**, the minimal polynomial of `1 − y`. -/
theorem reflected_cubic_of_cubeRoot {R : Type*} [CommRing R] {u : R}
    (hu : u ^ 3 + u ^ 2 - 1 = 0) :
    (u ^ 2) ^ 3 - (u ^ 2) ^ 2 + 2 * u ^ 2 - 1 = 0 := by
  linear_combination (u ^ 3 - u ^ 2 + 1) * hu

/-- **`u⁵ = 1 − u`.** The reflection of the cube-root parameter is again a
power of it — the plastic-number identity `ρ⁻¹ + ρ⁻⁵ = 1`, where `u = ρ⁻¹`. -/
theorem pow_five_of_cubeRoot {R : Type*} [CommRing R] {u : R}
    (hu : u ^ 3 + u ^ 2 - 1 = 0) : u ^ 5 = 1 - u := by
  linear_combination (u ^ 2 - u + 1) * hu

/-- **The branch equation is trivial in the cube-root parameter.**

`y² = (1−y)³` — the content of `cubic_iff_sq_eq_cube`, and the source of every
branch subtlety in this file — collapses to `u⁶ = u⁶` once `y = u³`. -/
theorem branch_trivial_in_cubeRoot {R : Type*} [CommRing R] {u : R}
    (hu : u ^ 3 + u ^ 2 - 1 = 0) : (u ^ 3) ^ 2 = (1 - u ^ 3) ^ 3 := by
  rw [one_sub_cube_of_cubeRoot hu]; ring

/-- **`X⁹ − 2X⁶ + 3X³ − 1` is reducible.** The nine cube roots of the saddle
orbit are not a single new Galois orbit: they split as a cubic and a sextic.
This is what makes the distribution relation informative rather than vacuous. -/
theorem saddle_comp_cube_factor {R : Type*} [CommRing R] (X : R) :
    X ^ 9 - 2 * X ^ 6 + 3 * X ^ 3 - 1
      = (X ^ 3 + X ^ 2 - 1) * (X ^ 6 - X ^ 5 + X ^ 4 - 2 * X ^ 3 + X ^ 2 + 1) := by
  ring

/-- **`X⁶ − X⁴ + 2X² − 1` is reducible**, into *two* cubics — both of
discriminant `−23`, i.e. both generating the same field as `y`. -/
theorem reflected_comp_sq_factor {R : Type*} [CommRing R] (X : R) :
    X ^ 6 - X ^ 4 + 2 * X ^ 2 - 1 = (X ^ 3 - X ^ 2 + 1) * (X ^ 3 + X ^ 2 - 1) := by
  ring

/-- The two cubic factors of `reflected_comp_sq_factor` are exchanged by
`X ↦ −X`, so the second orbit is the negation of the first. -/
theorem cubeRoot_factor_neg {R : Type*} [CommRing R] (X : R) :
    X ^ 3 - X ^ 2 + 1 = -((-X) ^ 3 + (-X) ^ 2 - 1) := by ring

/-- Generating-polynomial form of `saddle_comp_cube_factor`. -/
theorem genPoly_saddle_comp_cube {R : Type*} [CommRing R] (z : R) :
    1 - 2 * z ^ 3 + 3 * z ^ 6 - z ^ 9
      = (1 + z - z ^ 3) * (1 - z + z ^ 2 - 2 * z ^ 3 + z ^ 4 + z ^ 6) := by
  ring

/-- Generating-polynomial form of `reflected_comp_sq_factor`. -/
theorem genPoly_reflected_comp_sq {R : Type*} [CommRing R] (z : R) :
    1 - z ^ 2 + 2 * z ^ 4 - z ^ 6 = (1 - z + z ^ 3) * (1 + z - z ^ 3) := by
  ring

/-- **The distribution relation, summed over the orbit.**

With `Li` abstract and carrying only the triplication identity
`Li (z³) = 3·(Li z + Li (ωz) + Li (ω²z))`, summing over the three cube-root
parameters gives `Σⱼ Li(yⱼ) = 3·S₉`, with `S₉` the `Li`-sum over the nine
numbers `ω^k uⱼ`.

On its own this is one equation in one new unknown, and that is all this
theorem says — it is deliberately as weak as its hypothesis. Its value is that
`saddle_comp_cube_factor` then splits `S₉` along a cubic and a sextic, so the
new unknown is not irreducibly new. Turning that split into a relation between
`Li₂` sums needs the analytic input this file does not have. -/
theorem sum_distribution_of_triplication
    {R : Type*} [CommRing R] (Li : R → R) (ω : R) (u : Fin 3 → R)
    (htrip : ∀ z : R, Li (z ^ 3) = 3 * (Li z + Li (ω * z) + Li (ω ^ 2 * z))) :
    (∑ j, Li ((u j) ^ 3))
      = 3 * ∑ j, (Li (u j) + Li (ω * u j) + Li (ω ^ 2 * u j)) := by
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => htrip (u j)

/-- The same for duplication on `w = u²`, giving `Σⱼ Li(1 − yⱼ) = 2·S₆`. -/
theorem sum_distribution_of_duplication
    {R : Type*} [CommRing R] (Li : R → R) (u : Fin 3 → R)
    (hdup : ∀ z : R, Li (z ^ 2) = 2 * (Li z + Li (-z))) :
    (∑ j, Li ((u j) ^ 2)) = 2 * ∑ j, (Li (u j) + Li (-(u j))) := by
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => hdup (u j)

/-! ### Bookkeeping consequences of the sum rule

Easy algebra, recorded because they are the two claims the prose makes. The sum rule is
`Σⱼ Vⱼ = −3·H` with `H = π²/2`; nothing about `H` is used beyond its being an element. -/

/-- **`H = π²/2` is the *unique* shift that centers the saddle values.**

Given `Σⱼ Vⱼ = −3·H`, `Σⱼ (Vⱼ + c) = 0` holds for exactly one `c`, namely `H`. So the
corpus's "extraction convention", long treated as an unexplained fudge absorbed by a fit, is
forced, not chosen. Over any ordered commutative ring (the real case is `K = ℝ`,
`H = π²/2`); the order is used only to cancel the factor `3`. -/
theorem centering_constant_unique {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (V : Fin 3 → K) (c H : K)
    (hsum : ∑ j, V j = -3 * H) :
    (∑ j, (V j + c)) = 0 ↔ c = H := by
  simp only [Fin.sum_univ_three] at hsum ⊢
  constructor
  · intro h
    have h3 : (3 : K) * (c - H) = 0 := by linear_combination h - hsum
    rcases mul_eq_zero.mp h3 with h' | h'
    · exact absurd h' three_ne_zero
    · exact sub_eq_zero.mp h'
  · intro h; subst h; linear_combination hsum

/-- **`V₃` is determined by `V₁`.**

With `V₂ = V₁` (the real parts of a conjugate pair), the sum rule `Σⱼ Vⱼ = −3·H` forces
`V₃ = −2·V₁ − 3·H`. So `V₃` never needs to be carried as an independent numerical literal,
which is what let the corpus keep a wrong one (`−2.7580990292`) unnoticed for months. -/
theorem V_two_of_sum_rule {R : Type*} [CommRing R] (V : Fin 3 → R) (H : R)
    (hsum : ∑ j, V j = -3 * H) (hconj : V 1 = V 0) :
    V 2 = -2 * V 0 - 3 * H := by
  simp only [Fin.sum_univ_three] at hsum
  linear_combination hsum - hconj

/-! ### The flattened Rogers dilogarithm, as ring algebra

The flattening bookkeeping uses nothing about the logarithm but its values. Below, `lg` is any
function standing for the logarithm, `w` stands for `πi` and `P` for `π²` with the single relation
`w² = −P`, and `h` is a half (`2·h = 1`). The complex reading is `R = ℂ`, `lg = Complex.log`,
`w = π·i`, `P = π²`, `h = 1/2`; the dilogarithm `Li` stays abstract throughout. -/

/-- **The flattened Rogers dilogarithm**, with `Li` and the logarithm abstract.

`p` multiplies `log(1−z)` and `q` multiplies `log z`, matching Neumann's convention and the
probes: `R̂(z; p, q) = Li z + ½·log z·log(1−z) − (πi/2)·(p·log(1−z) + q·log z)`. -/
def flattenedRogers {R : Type*} [CommRing R] (Li lg : R → R) (w h z p q : R) : R :=
  Li z + lg z * lg (1 - z) * h - w * h * (p * lg (1 - z) + q * lg z)

/-- **The V-form and the flattened form differ by an elementary term.**

For each root, given only the branch relation `2·log y − 3·log(1−y) = 2πi·ε`,

    3·Li(y) + (log y + b·πi)²
      = 3·R̂(y; ε, 0) + (3πi/2)·ε·log(1−y) + πi·(ε + 2b)·log y − π²·b².

The dilogarithm cancels identically; the content is the `log²` bookkeeping that the branch
relation controls, and the correction is built from logs and the branch integers alone. -/
theorem V_eq_three_flattenedRogers_add_elementary {R : Type*} [CommRing R]
    (Li lg : R → R) {w P h y ε b : R} (hw : w ^ 2 = -P) (hh : 2 * h = 1)
    (hbranch : 2 * lg y - 3 * lg (1 - y) = 2 * w * ε) :
    3 * Li y + (lg y + b * w) ^ 2
      = 3 * flattenedRogers Li lg w h y ε 0
        + (3 * (w * h) * ε * lg (1 - y) + w * (ε + 2 * b) * lg y - P * b ^ 2) := by
  unfold flattenedRogers
  linear_combination (lg y * h) * hbranch + b ^ 2 * hw
    + (lg y * w * ε - lg y ^ 2) * hh

/-- **The sum rule is equivalent to the flattened statement**, summed over the three roots:
`Σ V(yⱼ) = 3·Σ R̂(yⱼ; εⱼ, 0) + (elementary)`. The correction contains no `Li`, so proving
either side's value proves the other's. The 5₂ sum rule itself is proved in
`QOU.QBeta.FiveTwoComplexPentagon`; the flattened side is `FiveTwoFlattenedPentagon`. -/
theorem sum_V_eq_three_sum_flattenedRogers {R : Type*} [CommRing R]
    (Li lg : R → R) {w P h : R} (hw : w ^ 2 = -P) (hh : 2 * h = 1) (y ε b : Fin 3 → R)
    (hbranch : ∀ j, 2 * lg (y j) - 3 * lg (1 - y j) = 2 * w * ε j) :
    (∑ j, (3 * Li (y j) + (lg (y j) + b j * w) ^ 2))
      = 3 * (∑ j, flattenedRogers Li lg w h (y j) (ε j) 0)
        + ∑ j, (3 * (w * h) * ε j * lg (1 - y j) + w * (ε j + 2 * b j) * lg (y j)
          - P * (b j) ^ 2) := by
  have per := fun j =>
    V_eq_three_flattenedRogers_add_elementary Li lg (b := b j) hw hh (hbranch j)
  simp only [Fin.sum_univ_three]
  linear_combination per 0 + per 1 + per 2

/-! ### The pentagon collapses on the diagonal

On the diagonal `x = y = z` two pairs of the five pentagon arguments coincide, so the five-term
relation is a three-term one. Division is `Ring.inverse`; the complex reading has
`Ring.inverse = (·)⁻¹`. -/

/-- On the diagonal, `(1−z)/(1−z²) = 1/(1+z)`: the collapse that makes two pairs of pentagon
arguments coincide. -/
theorem pentagon_diagonal_arg {R : Type*} [CommRing R] {z : R}
    (h1 : IsUnit (1 + z)) (h2 : IsUnit (1 - z)) :
    (1 - z) * Ring.inverse (1 - z * z) = Ring.inverse (1 + z) := by
  have hfac : (1 : R) - z * z = (1 - z) * (1 + z) := by ring
  rw [hfac, QOU.Core.RingInverse.inverse_mul_of_isUnit h2 h1, ← mul_assoc,
    Ring.mul_inverse_cancel _ h2, one_mul]

/-- **The pentagon collapses to three terms on the diagonal.**

With `L` abstract and carrying the five-term relation with right-hand side `C` (`= π²/2`),
at `x = y = z`: `2·L(z) + 2·L(1/(1+z)) + L(1−z²) = C`. Exactly as strong as the pentagon
hypothesis and no stronger. -/
theorem pentagon_diagonal {R : Type*} [CommRing R] (L : R → R) (C : R)
    (hpent : ∀ x y : R, L x + L y + L ((1 - x) * Ring.inverse (1 - x * y)) + L (1 - x * y)
      + L ((1 - y) * Ring.inverse (1 - x * y)) = C)
    {z : R} (h1 : IsUnit (1 + z)) (h2 : IsUnit (1 - z)) :
    2 * L z + 2 * L (Ring.inverse (1 + z)) + L (1 - z ^ 2) = C := by
  have h := hpent z z
  rw [pentagon_diagonal_arg h1 h2, show (1 : R) - z * z = 1 - z ^ 2 by ring] at h
  linear_combination h

/-- The same, summed over the three roots: a relation between **three** Galois sums rather
than five. The pentagon for *all* arguments is false on the cuts, which is why it is a
hypothesis; the true statements are `FiveTwoComplexPentagon.pentagonSum_eq_pi_sq_div_two` and
`FiveTwoFlattenedPentagon`'s flattened pentagon. -/
theorem sum_pentagon_diagonal {R : Type*} [CommRing R] (L : R → R) (C : R)
    (hpent : ∀ x y : R, L x + L y + L ((1 - x) * Ring.inverse (1 - x * y)) + L (1 - x * y)
      + L ((1 - y) * Ring.inverse (1 - x * y)) = C)
    (y : Fin 3 → R) (h1 : ∀ j, IsUnit (1 + y j)) (h2 : ∀ j, IsUnit (1 - y j)) :
    2 * (∑ j, L (y j)) + 2 * (∑ j, L (Ring.inverse (1 + y j))) + (∑ j, L (1 - (y j) ^ 2))
      = 3 * C := by
  have per := fun j => pentagon_diagonal L C hpent (h1 j) (h2 j)
  simp only [Fin.sum_univ_three]
  linear_combination per 0 + per 1 + per 2

/-! ### Neumann's kernel condition

Neumann (*Extended Bloch group and the Cheeger–Chern–Simons class*, Geom. Topol. 8, 2004):
`R(z;p,q) = R(z) + (πi/2)·(p·log(1−z) + q·log z) − π²/6` in `ℂ/π²ℤ`, and `ℬ̂(ℂ) = ker ν`.
Membership forces `3q + 2p = 0` at each root. Both facts are algebra over the branch relation. -/

/-- **The admissible flattening correction is an integer multiple of `π²`.**

For a flattening `(p, q) = (3k, −2k)` the correction term is exactly `k·π²·ε`, so in
`ℂ/π²ℤ` it vanishes whenever `k·ε` is an integer: `R` does not see the choice of admissible
flattening. -/
theorem admissible_correction {R : Type*} [CommRing R] {w P h lz l1z ε : R} (k : R)
    (hw : w ^ 2 = -P) (hh : 2 * h = 1)
    (hbranch : 2 * lz - 3 * l1z = 2 * w * ε) :
    (w * h) * (3 * k * l1z + (-2 * k) * lz) = k * P * ε := by
  linear_combination (-(k * w * h)) * hbranch - (k * ε) * hw - (k * w ^ 2 * ε) * hh

/-- **`ν = 0` forces `3q + 2p = 0`**, at a root where the branch integer is `0`.

There the branch relation reads `2·log y = 3·log(1−y)`, and `ν`'s `πi`-part is
`q·log y + p·log(1−y)`. Requiring it to vanish pins the flattening to the line `3q + 2p = 0`.
Over a domain in which `3 ≠ 0`. -/
theorem nu_pi_part_eq_zero_iff {R : Type*} [CommRing R] [IsDomain R] {lz l1z p q : R}
    (h3 : (3 : R) ≠ 0) (hlog : lz ≠ 0) (hbranch : 2 * lz - 3 * l1z = 0) :
    q * lz + p * l1z = 0 ↔ 3 * q + 2 * p = 0 := by
  have key : 3 * (q * lz + p * l1z) = (3 * q + 2 * p) * lz := by
    linear_combination (-p) * hbranch
  constructor
  · intro h
    have : (3 * q + 2 * p) * lz = 0 := by rw [← key, h, mul_zero]
    exact (mul_eq_zero.mp this).resolve_right hlog
  · intro h
    have : 3 * (q * lz + p * l1z) = 0 := by rw [key, h, zero_mul]
    exact (mul_eq_zero.mp this).resolve_left h3

end FiveTwo
