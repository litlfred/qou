import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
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

/-- The general two-term scale functional `K / s^a − κ / s^b`. -/
def genEnergy {F : Type*} [Field F] (a b : ℕ) (K κ s : F) : F := K / s ^ a - κ / s ^ b

/-- **Scale covariance.**  `𝓔_{b+d,b}(μ^d K, μ s) = 𝓔_{b+d,b}(K, s) / μ^b`. -/
theorem genEnergy_scale {F : Type*} [Field F] (b d : ℕ) (K κ s μ : F) (hs : s ≠ 0)
    (hμ : μ ≠ 0) :
    genEnergy (b + d) b (μ ^ d * K) κ (μ * s) = genEnergy (b + d) b K κ s / μ ^ b := by
  unfold genEnergy
  field_simp
  ring

/-- `m` is the minimum value of `s ↦ 𝓔_{a,b}(K, s)` over `s > 0`. -/
def IsMinValue {F : Type*} [Field F] [LinearOrder F] (a b : ℕ) (K κ m : F) : Prop :=
  (∃ s, 0 < s ∧ genEnergy a b K κ s = m) ∧ ∀ s, 0 < s → m ≤ genEnergy a b K κ s

theorem isMinValue_unique {F : Type*} [Field F] [LinearOrder F] (a b : ℕ) (K κ m m' : F)
    (h : IsMinValue a b K κ m) (h' : IsMinValue a b K κ m') : m = m' := by
  obtain ⟨⟨s, hs, hsm⟩, hle⟩ := h
  obtain ⟨⟨s', hs', hsm'⟩, hle'⟩ := h'
  exact le_antisymm (hsm' ▸ hle s' hs') (hsm ▸ hle' s hs)

/-- **Minimum values scale by `μ^{-b}`** when the coefficient scales by `μ^d`. -/
theorem isMinValue_scale {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (b d : ℕ) (K κ m μ : F) (hμ : 0 < μ) (h : IsMinValue (b + d) b K κ m) :
    IsMinValue (b + d) b (μ ^ d * K) κ (m / μ ^ b) := by
  obtain ⟨⟨s, hs, hsm⟩, hle⟩ := h
  refine ⟨⟨μ * s, mul_pos hμ hs, ?_⟩, ?_⟩
  · rw [genEnergy_scale b d K κ s μ hs.ne' hμ.ne', hsm]
  · intro t ht
    have ht' : 0 < t / μ := div_pos ht hμ
    have key := genEnergy_scale b d K κ (t / μ) μ ht'.ne' hμ.ne'
    have hmt : μ * (t / μ) = t := by field_simp
    rw [hmt] at key
    rw [key]
    exact div_le_div_of_nonneg_right (hle _ ht') (by positivity)

/-- **Pauli's reciprocal law forces the doubled degree.**  If the minimum value is both
covariant (always, `isMinValue_scale`) and reciprocal in the coefficient — the minimum for
`μ^d K` is the minimum for `K` divided by `μ^d` — for one `μ > 1` and a nonzero minimum, then
`b = d`: the degree of the `K` term is twice the degree of the `κ` term. -/
theorem reciprocal_forces_doubled_degree {F : Type*} [Field F] [LinearOrder F]
    [IsStrictOrderedRing F] (b d : ℕ) (K κ m μ : F) (hμ : 1 < μ) (hm : m ≠ 0)
    (h : IsMinValue (b + d) b K κ m)
    (hrec : IsMinValue (b + d) b (μ ^ d * K) κ (m / μ ^ d)) : b = d := by
  have hμ0 : 0 < μ := lt_trans zero_lt_one hμ
  have hcov := isMinValue_scale b d K κ m μ hμ0 h
  have heq := isMinValue_unique _ _ _ _ _ _ hcov hrec
  have hpow : μ ^ b = μ ^ d := by
    have hb : μ ^ b ≠ 0 := by positivity
    have hd : μ ^ d ≠ 0 := by positivity
    field_simp at heq
    exact heq.symm
  rcases lt_trichotomy b d with hlt | heq' | hgt
  · exact absurd hpow (pow_lt_pow_right₀ hμ hlt).ne
  · exact heq'
  · exact absurd hpow.symm (pow_lt_pow_right₀ hμ hgt).ne

/-- At the doubled degree the functional is the `b = 1` functional in the variable `s^b`. -/
theorem genEnergy_doubled {F : Type*} [Field F] (b : ℕ) (K κ s : F) :
    genEnergy (2 * b) b K κ s = genEnergy 2 1 K κ (s ^ b) := by
  unfold genEnergy
  rw [pow_one, ← pow_mul, mul_comm b 2]

theorem genEnergy_two_one_ge {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (K κ t : F) (hK : 0 < K) (ht : 0 < t) : -κ ^ 2 / (4 * K) ≤ genEnergy 2 1 K κ t := by
  unfold genEnergy
  have key : K / t ^ 2 - κ / t ^ 1 + κ ^ 2 / (4 * K) = (2 * K - κ * t) ^ 2 / (4 * K * t ^ 2) := by
    field_simp; ring
  have hnn : 0 ≤ (2 * K - κ * t) ^ 2 / (4 * K * t ^ 2) := by positivity
  have : -κ ^ 2 / (4 * K) = -(κ ^ 2 / (4 * K)) := by ring
  linarith

/-- **Rydberg ladder at every doubled degree (generic ordered field).** Over any ordered field `F`,
for `b ≥ 1`, whenever `2 τ n² / κ` admits a positive `b`-th root `s₀` (`s₀ ^ b = 2 τ n² / κ`),
the minimum of `τ n² / s^{2b} − κ / s^b` over `s > 0` is `−κ² / (4 τ n²)`: the absolute degree
drops out. -/
theorem rydberg_doubled_degree {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (b n : ℕ) (hn : 1 ≤ n) (τ κ : F) (hτ : 0 < τ) (hκ : 0 < κ)
    (hroot : ∃ s₀ : F, 0 < s₀ ∧ s₀ ^ b = 2 * (τ * (n : F) ^ 2) / κ) :
    IsMinValue (2 * b) b (τ * (n : F) ^ 2) κ (-κ ^ 2 / (4 * τ * (n : F) ^ 2)) := by
  have hn0 : (0 : F) < (n : F) ^ 2 := by
    have : (0 : F) < n := by exact_mod_cast hn
    positivity
  set K := τ * (n : F) ^ 2 with hKdef
  have hK : 0 < K := mul_pos hτ hn0
  have hval : -κ ^ 2 / (4 * τ * (n : F) ^ 2) = -κ ^ 2 / (4 * K) := by rw [hKdef]; ring
  rw [hval]
  obtain ⟨s₀, hs₀, hs₀_pow⟩ := hroot
  refine ⟨⟨s₀, hs₀, ?_⟩, ?_⟩
  · rw [genEnergy_doubled, hs₀_pow]
    unfold genEnergy
    field_simp
    norm_num
  · intro s hs
    rw [genEnergy_doubled]
    exact genEnergy_two_one_ge K κ (s ^ b) hK (pow_pos hs b)

/-- At `b = 1`, `s₀ = 2 τ n² / κ` requires no root extraction, so `rydberg_doubled_degree`
holds unconditionally over every ordered field `F`. -/
theorem rydberg_doubled_degree_one {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (n : ℕ) (hn : 1 ≤ n) (τ κ : F) (hτ : 0 < τ) (hκ : 0 < κ) :
    IsMinValue 2 1 (τ * (n : F) ^ 2) κ (-κ ^ 2 / (4 * τ * (n : F) ^ 2)) := by
  have hn0 : (0 : F) < (n : F) ^ 2 := by
    have : (0 : F) < n := by exact_mod_cast hn
    positivity
  exact rydberg_doubled_degree 1 n hn τ κ hτ hκ
    ⟨2 * (τ * (n : F) ^ 2) / κ, div_pos (mul_pos zero_lt_two (mul_pos hτ hn0)) hκ, pow_one _⟩

/-- **Virial balance.**  At the minimiser `s = 2K/κ`, the degree `−2` term is half the
degree `−1` term: `2 (K / s²) = κ / s`. -/
theorem virial_at_min {F : Type*} [Field F] (K κ : F) (hK : K ≠ 0) (hκ : κ ≠ 0)
    (h2 : (2 : F) ≠ 0) :
    2 * (K / (2 * K / κ) ^ 2) = κ / (2 * K / κ) := by
  field_simp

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

/-- On a block where the full twist acts by `q ^ (2c)`, every half-twist eigenvalue is
`± q ^ c`.  Generic field. -/
theorem halfTwist_eigen_of_fullTwist {R : Type*} [Field R] (q μ : R) (c : ℤ)
    (h : μ ^ 2 = q ^ (2 * c)) : μ = q ^ c ∨ μ = -q ^ c := by
  have hsq : q ^ (2 * c) = (q ^ c) ^ 2 := by
    rw [mul_comm, zpow_mul]; norm_cast
  rw [hsq] at h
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
