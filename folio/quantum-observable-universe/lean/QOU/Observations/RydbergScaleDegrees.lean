import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Field.Basic

/-!
# QOU.Observations.RydbergScaleDegrees — the two degree inputs are one ratio

Research file for bean `qou-ezhl`.  `RydbergContentLadder.rydberg_of_scale_balance` takes
two inputs about the scale functional `K / s² − κ / s`: the degree `−2` of the `K` term and
the degree `−1` of the `κ` term.  This file proves that only their **ratio** matters, and that
the ratio is forced by Pauli's reciprocal law.

Work with the general two-term functional `𝓔_{a,b}(K, s) = K / s^a − κ / s^b`, `a = b + d`.

1. *Scale covariance* (`genEnergy_scale`): `𝓔(μ^d K, μ s) = 𝓔(K, s) / μ^b`.  Hence the
   minimum value for the coefficient `μ^d K` is the minimum for `K` divided by `μ^b`
   (`isMinValue_scale`).
2. *Pauli's reciprocal law forces the doubled degree* (`reciprocal_forces_doubled_degree`):
   if the minimum is also reciprocal in the coefficient, i.e. the minimum for `μ^d K` is the
   minimum for `K` divided by `μ^d`, for one `μ > 1` and a nonzero minimum, then `b = d`,
   i.e. `a = 2b`.
3. *The doubled degree gives the Rydberg ladder for every `b`* (`rydberg_doubled_degree`):
   for `a = 2b`, `b ≥ 1`, the minimum of `τ n² / s^{2b} − κ / s^b` over `s > 0` is
   `−κ² / (4 τ n²)`.  The absolute degree `b` drops out.
4. *Virial balance* (`virial_at_min`): at the minimiser, `2 · (K / s²) = κ / s`.

**What this does NOT derive.**  It does not derive the ratio `2` from the Hecke algebra.  It
shows the ratio is *equivalent* to Pauli's reciprocal law (given scale covariance), so the
two inputs `−2, −1` of `rydberg_of_scale_balance` collapse to one input, which is the
reciprocal law itself.  Nor does it derive `K = τ (4C + 1)`.  No empirical value enters.
-/

namespace QOU.Observations.RydbergScaleDegrees

/-- The general two-term scale functional `K / s^a − κ / s^b` (`/` is `* Ring.inverse`). -/
noncomputable def genEnergy {F : Type*} [CommRing F] (a b : ℕ) (K κ s : F) : F :=
  K * Ring.inverse (s ^ a) - κ * Ring.inverse (s ^ b)

/-- **Scale covariance.**  `𝓔_{b+d,b}(μ^d K, μ s) = 𝓔_{b+d,b}(K, s) / μ^b`. -/
theorem genEnergy_scale {F : Type*} [CommRing F] (b d : ℕ) (K κ s μ : F) (hμ : IsUnit μ) :
    genEnergy (b + d) b (μ ^ d * K) κ (μ * s) =
      genEnergy (b + d) b K κ s * Ring.inverse (μ ^ b) := by
  unfold genEnergy
  have e := Ring.mul_inverse_cancel _ (hμ.pow d)
  rw [mul_pow, mul_pow, Ring.mul_inverse_rev, Ring.mul_inverse_rev, pow_add μ b d,
    Ring.mul_inverse_rev (μ ^ b) (μ ^ d)]
  linear_combination (K * Ring.inverse (s ^ (b + d)) * Ring.inverse (μ ^ b)) * e

/-- `m` is the minimum value of `s ↦ 𝓔_{a,b}(K, s)` over `s > 0`. -/
def IsMinValue {F : Type*} [CommRing F] [LinearOrder F] (a b : ℕ) (K κ m : F) : Prop :=
  (∃ s, 0 < s ∧ genEnergy a b K κ s = m) ∧ ∀ s, 0 < s → m ≤ genEnergy a b K κ s

theorem isMinValue_unique {F : Type*} [CommRing F] [LinearOrder F] (a b : ℕ) (K κ m m' : F)
    (h : IsMinValue a b K κ m) (h' : IsMinValue a b K κ m') : m = m' := by
  obtain ⟨⟨s, hs, hsm⟩, hle⟩ := h
  obtain ⟨⟨s', hs', hsm'⟩, hle'⟩ := h'
  exact le_antisymm (hsm' ▸ hle s' hs') (hsm ▸ hle' s hs)

private theorem inverse_eq_of_mul_eq_one {F : Type*} [CommRing F] {a b : F} (h : a * b = 1) :
    Ring.inverse a = b :=
  Ring.inverse_unit (⟨a, b, h, by rw [mul_comm]; exact h⟩ : Fˣ)

private theorem inverse_pos_of_pos {F : Type*} [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] {x : F} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x :=
  (pos_iff_pos_of_mul_pos (by rw [Ring.mul_inverse_cancel _ hu]; exact one_pos)).mp hx

private theorem inverse_nonneg_of_pos {F : Type*} [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] {x : F} (hx : 0 < x) : 0 ≤ Ring.inverse x := by
  by_cases hu : IsUnit x
  · exact (inverse_pos_of_pos hx hu).le
  · rw [Ring.inverse_non_unit _ hu]

/-- **Minimum values scale by `μ^{-b}`** when the coefficient scales by `μ^d`. -/
theorem isMinValue_scale {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (b d : ℕ) (K κ m μ : F) (hμ : 0 < μ) (hμu : IsUnit μ) (h : IsMinValue (b + d) b K κ m) :
    IsMinValue (b + d) b (μ ^ d * K) κ (m * Ring.inverse (μ ^ b)) := by
  obtain ⟨⟨s, hs, hsm⟩, hle⟩ := h
  refine ⟨⟨μ * s, mul_pos hμ hs, ?_⟩, ?_⟩
  · rw [genEnergy_scale b d K κ s μ hμu, hsm]
  · intro t ht
    have ht' : 0 < t * Ring.inverse μ := mul_pos ht (inverse_pos_of_pos hμ hμu)
    have key := genEnergy_scale b d K κ (t * Ring.inverse μ) μ hμu
    have hmt : μ * (t * Ring.inverse μ) = t := by
      linear_combination t * Ring.mul_inverse_cancel _ hμu
    rw [hmt] at key
    rw [key]
    exact mul_le_mul_of_nonneg_right (hle _ ht') (inverse_nonneg_of_pos (pow_pos hμ b))

/-- **Pauli's reciprocal law forces the doubled degree.**  If the minimum value is both
covariant (always, `isMinValue_scale`) and reciprocal in the coefficient — the minimum for
`μ^d K` is the minimum for `K` divided by `μ^d` — for one `μ > 1` and a nonzero minimum, then
`b = d`: the degree of the `K` term is twice the degree of the `κ` term. -/
theorem reciprocal_forces_doubled_degree {F : Type*} [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] (b d : ℕ) (K κ m μ : F) (hμ : 1 < μ) (hμu : IsUnit μ) (hm : m ≠ 0)
    (h : IsMinValue (b + d) b K κ m)
    (hrec : IsMinValue (b + d) b (μ ^ d * K) κ (m * Ring.inverse (μ ^ d))) : b = d := by
  have hμ0 : 0 < μ := lt_trans zero_lt_one hμ
  have hcov := isMinValue_scale b d K κ m μ hμ0 hμu h
  have heq := isMinValue_unique _ _ _ _ _ _ hcov hrec
  have hinv : Ring.inverse (μ ^ b) = Ring.inverse (μ ^ d) := mul_left_cancel₀ hm heq
  have hpow : μ ^ b = μ ^ d := by
    have eb := Ring.inverse_mul_cancel _ (hμu.pow b)
    have ed := Ring.mul_inverse_cancel _ (hμu.pow d)
    rw [hinv] at eb
    linear_combination μ ^ d * eb - μ ^ b * ed
  rcases lt_trichotomy b d with hlt | heq' | hgt
  · exact absurd hpow (pow_lt_pow_right₀ hμ hlt).ne
  · exact heq'
  · exact absurd hpow.symm (pow_lt_pow_right₀ hμ hgt).ne

/-- At the doubled degree the functional is the `b = 1` functional in the variable `s^b`. -/
theorem genEnergy_doubled {F : Type*} [CommRing F] (b : ℕ) (K κ s : F) :
    genEnergy (2 * b) b K κ s = genEnergy 2 1 K κ (s ^ b) := by
  unfold genEnergy
  rw [pow_one, ← pow_mul, mul_comm b 2]

theorem genEnergy_two_one_ge {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (K κ t : F) (h2 : IsUnit (2 : F)) (hK : 0 < K) (hKu : IsUnit K) :
    -κ ^ 2 * Ring.inverse (4 * K) ≤ genEnergy 2 1 K κ t := by
  have h4K : IsUnit (4 * K) := by
    rw [show (4 : F) = 2 ^ 2 by norm_num]; exact (h2.pow 2).mul hKu
  have i4K : 0 < Ring.inverse (4 * K) := inverse_pos_of_pos (by positivity) h4K
  unfold genEnergy
  by_cases htu : IsUnit t
  · have et := Ring.mul_inverse_cancel _ htu
    have e4 := Ring.mul_inverse_cancel _ h4K
    have key : K * Ring.inverse (t ^ 2) - κ * Ring.inverse (t ^ 1) +
        κ ^ 2 * Ring.inverse (4 * K) =
          (2 * K - κ * t) ^ 2 * Ring.inverse (4 * K) * Ring.inverse t ^ 2 := by
      rw [← Ring.inverse_pow, pow_one]
      generalize Ring.inverse (4 * K) = j at e4 ⊢
      generalize Ring.inverse t = it at et ⊢
      linear_combination (-K * it ^ 2 + κ * it) * e4 +
        (4 * K * j * κ * it - κ ^ 2 * j * (t * it + 1)) * et
    have hnn : 0 ≤ (2 * K - κ * t) ^ 2 * Ring.inverse (4 * K) * Ring.inverse t ^ 2 := by
      positivity
    linarith
  · have h0 : Ring.inverse t = 0 := Ring.inverse_non_unit _ htu
    have h0' : Ring.inverse (t ^ 2) = 0 :=
      Ring.inverse_non_unit _ (fun h => htu (isUnit_pow_iff two_ne_zero |>.mp h))
    rw [pow_one, h0, h0']
    have : 0 ≤ κ ^ 2 * Ring.inverse (4 * K) := by positivity
    linarith

/-- **Rydberg ladder at every doubled degree (generic ordered ring).** Over any strictly
ordered commutative ring `F` in which `2`, `τ`, `n` and `κ` are units (automatic over an ordered
field), for `b ≥ 1`, whenever `2 τ n² / κ` admits a positive `b`-th root `s₀`
(`s₀ ^ b = 2 τ n² / κ`), the minimum of `τ n² / s^{2b} − κ / s^b` over `s > 0` is
`−κ² / (4 τ n²)`: the absolute degree drops out. -/
theorem rydberg_doubled_degree {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (b n : ℕ) (hn : 1 ≤ n) (τ κ : F) (hτ : 0 < τ) (h2 : IsUnit (2 : F))
    (hτu : IsUnit τ) (hnu : IsUnit (n : F)) (hκu : IsUnit κ)
    (hroot : ∃ s₀ : F, 0 < s₀ ∧ s₀ ^ b = 2 * (τ * (n : F) ^ 2) * Ring.inverse κ) :
    IsMinValue (2 * b) b (τ * (n : F) ^ 2) κ (-κ ^ 2 * Ring.inverse (4 * τ * (n : F) ^ 2)) := by
  have hn0 : (0 : F) < (n : F) ^ 2 := by
    have : (0 : F) < n := by exact_mod_cast hn
    positivity
  set K := τ * (n : F) ^ 2 with hKdef
  have hK : 0 < K := mul_pos hτ hn0
  have hKu : IsUnit K := hτu.mul (hnu.pow 2)
  have hval : -κ ^ 2 * Ring.inverse (4 * τ * (n : F) ^ 2) = -κ ^ 2 * Ring.inverse (4 * K) := by
    rw [hKdef, mul_assoc]
  rw [hval]
  clear_value K
  obtain ⟨s₀, hs₀, hs₀_pow⟩ := hroot
  refine ⟨⟨s₀, hs₀, ?_⟩, ?_⟩
  · rw [genEnergy_doubled, hs₀_pow]
    unfold genEnergy
    have eK := Ring.mul_inverse_cancel _ hKu
    have eκ := Ring.mul_inverse_cancel _ hκu
    have e2 := Ring.mul_inverse_cancel _ h2
    have hi : Ring.inverse (2 * K * Ring.inverse κ) =
        κ * (Ring.inverse 2 * Ring.inverse K) := inverse_eq_of_mul_eq_one (by
      linear_combination (K * Ring.inverse K * (κ * Ring.inverse κ)) * e2 +
        (κ * Ring.inverse κ) * eK + eκ)
    rw [pow_one, ← Ring.inverse_pow, hi,
      show (4 : F) * K = (2 * 2) * K by norm_num, Ring.mul_inverse_rev, Ring.mul_inverse_rev]
    generalize Ring.inverse K = iK at eK ⊢
    generalize Ring.inverse (2 : F) = i2 at e2 ⊢
    linear_combination κ ^ 2 * i2 ^ 2 * iK * eK + κ ^ 2 * i2 * iK * e2
  · intro s hs
    rw [genEnergy_doubled]
    exact genEnergy_two_one_ge K κ (s ^ b) h2 hK hKu

/-- At `b = 1`, `s₀ = 2 τ n² / κ` requires no root extraction, so `rydberg_doubled_degree`
holds unconditionally over every such ordered ring `F`. -/
theorem rydberg_doubled_degree_one {F : Type*} [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] (n : ℕ) (hn : 1 ≤ n) (τ κ : F) (hτ : 0 < τ) (hκ : 0 < κ)
    (h2 : IsUnit (2 : F)) (hτu : IsUnit τ) (hnu : IsUnit (n : F)) (hκu : IsUnit κ) :
    IsMinValue 2 1 (τ * (n : F) ^ 2) κ (-κ ^ 2 * Ring.inverse (4 * τ * (n : F) ^ 2)) := by
  have hn0 : (0 : F) < (n : F) ^ 2 := by
    have : (0 : F) < n := by exact_mod_cast hn
    positivity
  exact rydberg_doubled_degree 1 n hn τ κ hτ h2 hτu hnu hκu
    ⟨2 * (τ * (n : F) ^ 2) * Ring.inverse κ,
      mul_pos (mul_pos zero_lt_two (mul_pos hτ hn0)) (inverse_pos_of_pos hκ hκu), pow_one _⟩

/-- **Virial balance.**  At the minimiser `s = 2K/κ`, the degree `−2` term is half the
degree `−1` term: `2 (K / s²) = κ / s`. -/
theorem virial_at_min {F : Type*} [CommRing F] (K κ : F) (hK : IsUnit K) (hκ : IsUnit κ)
    (h2 : IsUnit (2 : F)) :
    2 * (K * Ring.inverse ((2 * K * Ring.inverse κ) ^ 2)) =
      κ * Ring.inverse (2 * K * Ring.inverse κ) := by
  have eK := Ring.mul_inverse_cancel _ hK
  have eκ := Ring.mul_inverse_cancel _ hκ
  have e2 := Ring.mul_inverse_cancel _ h2
  have hi : Ring.inverse (2 * K * Ring.inverse κ) = κ * (Ring.inverse 2 * Ring.inverse K) :=
    inverse_eq_of_mul_eq_one (by
      linear_combination (K * Ring.inverse K * (κ * Ring.inverse κ)) * e2 +
        (κ * Ring.inverse κ) * eK + eκ)
  rw [← Ring.inverse_pow, hi]
  generalize Ring.inverse K = iK at eK ⊢
  generalize Ring.inverse (2 : F) = i2 at e2 ⊢
  linear_combination κ ^ 2 * i2 * iK * (2 * i2) * eK + κ ^ 2 * i2 * iK * e2

/-! ## Round 2: what the Hecke side does and does not force

**The ratio 2 is forced for an element and its square, and only there.**  If the full twist
`Δ² = half * half` (definitional, `MurphyProductTwist.fullTwist`) acts on a block by
`q ^ (2c)` (`murphyProd_twoRow_pauli`), then every eigenvalue of the half twist on that block
is `± q ^ c` (`halfTwist_eigen_of_fullTwist`).  The `q`-exponent of the half twist is exactly
half that of the full twist, on every block, even where the half twist is not a scalar
(on `V_(2,1)` it has eigenvalues `+1` and `-1`: `ElectronHalfTwistBlock.trace_halfTwist`,
`det_halfTwist`).  So the degree ratio `a = 2b` follows once the kinetic term is assigned to
an element and the Coulomb term to its square root, and the `s`-degree is read as the
`q`-exponent (`doubled_degree_of_square`).  That assignment is NOT derived here: it is the
remaining input.

**The `+1` in `K = τ (4C + 1)` is a normalisation at the Weyl dot-fixed point.**  As a function
of the highest weight `m = a - b`, any affine function of the content sum at fixed `k` has the
form `α (m² + 2m) + β` (by `four_contentSum_two_row`).  It is a constant multiple of
`(m + 1)²` exactly when `β = α` (`affine_casimir_eq_sq_iff`), i.e. when it vanishes at the
fixed point `m = -1` of the dot action `m ↦ -m - 2`.  So input (2) reduces to: the kinetic
coefficient is affine in the full-twist exponent and vanishes at the singular weight. -/

/-- Integer power over a commutative ring, negative exponents through `Ring.inverse`. Over a
field it is the `zpow` `q ^ e`, also at `q = 0`, since `(q ^ m)⁻¹ = q⁻¹ ^ m`. -/
noncomputable def zpowR {R : Type*} [CommRing R] (q : R) (e : ℤ) : R :=
  if 0 ≤ e then q ^ e.toNat else Ring.inverse q ^ (-e).toNat

theorem zpowR_two_mul {R : Type*} [CommRing R] (q : R) (c : ℤ) :
    zpowR q (2 * c) = zpowR q c ^ 2 := by
  unfold zpowR
  by_cases hc : 0 ≤ c
  · rw [if_pos (by omega), if_pos hc, ← pow_mul, show (2 * c).toNat = c.toNat * 2 by omega]
  · rw [if_neg (by omega), if_neg hc, ← pow_mul, show (-(2 * c)).toNat = (-c).toNat * 2 by omega]

/-- On a block where the full twist acts by `q ^ (2c)`, every half-twist eigenvalue is
`± q ^ c`.  Any integral domain (`q ^ e` is `zpowR q e`, the field `zpow` over a field). -/
theorem halfTwist_eigen_of_fullTwist {R : Type*} [CommRing R] [IsDomain R] (q μ : R) (c : ℤ)
    (h : μ ^ 2 = zpowR q (2 * c)) : μ = zpowR q c ∨ μ = -zpowR q c := by
  rw [zpowR_two_mul] at h
  exact sq_eq_sq_iff_eq_or_eq_neg.mp h

/-- An additive degree on a monoid sends a square to twice the degree: if the kinetic term
carries the degree of `y = x * x` and the Coulomb term that of `x`, then `a = 2 b`. -/
theorem doubled_degree_of_square {M : Type*} [Monoid M] (deg : M →* Multiplicative ℕ)
    (x y : M) (hy : y = x * x) (a b : ℕ)
    (ha : a = Multiplicative.toAdd (deg y)) (hb : b = Multiplicative.toAdd (deg x)) :
    a = 2 * b := by
  subst hy; rw [ha, hb, map_mul, toAdd_mul]; ring

/-- An affine function `α (m² + 2m) + β` of the highest weight is `α (m + 1)²` for every `m`
iff `β = α`, i.e. iff it vanishes at the dot-fixed point `m = -1`. -/
theorem affine_casimir_eq_sq_iff {F : Type*} [CommRing F] (α β : F) :
    (∀ m : F, α * (m ^ 2 + 2 * m) + β = α * (m + 1) ^ 2) ↔ β = α := by
  constructor
  · intro h
    have hm := h (-1)
    have h1 : α * ((-1 : F) ^ 2 + 2 * (-1)) + β = β - α := by ring
    have h2 : α * ((-1 : F) + 1) ^ 2 = 0 := by ring
    rw [h1, h2] at hm
    exact sub_eq_zero.mp hm
  · intro h m; rw [h]; ring

/-- Equivalently: it is `α (m+1)²` iff its value at the singular weight `m = -1` is zero. -/
theorem affine_casimir_vanishes_iff {F : Type*} [CommRing F] (α β : F) :
    α * ((-1 : F) ^ 2 + 2 * (-1)) + β = 0 ↔ β = α := by
  have h1 : α * ((-1 : F) ^ 2 + 2 * (-1)) + β = β - α := by ring
  rw [h1, sub_eq_zero]

end QOU.Observations.RydbergScaleDegrees
