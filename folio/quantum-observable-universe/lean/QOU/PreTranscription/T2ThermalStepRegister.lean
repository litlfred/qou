import QOU.Core.ReebStepReadings
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.Polynomial.Content

/-!
# QOU.PreTranscription.T2ThermalStepRegister — the `q²` gaps of the named-choice register are thermal steps

Stage `T2`: a commutative ring (or an ordered one where an inequality is stated), no ground
field, no fraction, no measured value.

The Coulomb round trip of `cor:bohr-kinetic-scale-from-dirac` returns either by the Reeb
conjugation, which fixes a real `q`, or by the bar (Wick) map; the two differ by one thermal step
`σ_q = φ_{q⁻²}` of `def:reeb-thermal-circle` on Reeb weight `−1`, which multiplies by `q²`
(`QOU.Observations.CoulombReebReturn`).  The same factor `q²`, or a power of it, separates the
two readings left open in three rows of the register.  This file proves the algebra of each:

1. `thermalStep_weight_neg`: on Reeb weight `−n` the thermal step multiplies by `q^{2n}`.  So a
   pair of readings that differ by `q^{2n}` is `n` thermal steps apart.
2. **N43 clause (b).** The kinetic radial normalisation `q − 1` is `q²` times the raw one
   `q⁻²(q − 1)` (`n43_kinetic_eq_thermal_raw`), the raw one is the first step down the tower
   `q⁻¹ − q⁻²` (`n43_raw_eq_down_step`), and at `q > 1` the raw step is below the Planck step
   `ħ_q = 1 − q⁻¹` and the kinetic one above it (`n43_raw_lt_planck_lt_kinetic`).  With the
   radial coupling of Reeb weight `−1`, the kinetic reading is the thermal step of the raw one
   (`n43_kinetic_is_thermal_step`): clause (b) is the Reeb-versus-Wick bit of the Coulomb
   round trip, not a second bit.
3. **N44 endpoints.** The open lone-edge share `z₂ = q³/(q² + 1)` is `q²` times the closed bulk
   share `τ(e) = 1/[2]_q` (`n44_open_eq_thermal_closed`): the crossover spans one thermal step.
   In the aether ring `k_s = k[s]` with `k = ℤ[δ]`, which is the Laurent ring `ℤ[s, s⁻¹]`, a cell
   factor that divides a monomial is `± s^m` (`n44_aether_factor_monomial`), so two tetrahedral and two
   octahedral factors in the aether ring that close the link with ratio `s⁻⁴ = q⁻²`, each positive
   and strictly lowering at a real `s > 1`, are one half-step `s̄ = s⁻¹` each
   (`n44_aether_split_forced`).
4. **Markov deck.** The ribbon-trace parameter `z_N = q^N/[N]_q` and its bar image
   `z̄_N = q^{-N}/[N]_q` differ by `q^{2N}`, `N` thermal steps (`markov_deck_thermal`); `N = 2` is
   the Jones parameter of N5 and N32, `N = 3` the colour parameter of N34.

What stays a premise: that each named exchange element has the stated Reeb weight, and, for N44,
that the cell factors lie in the aether ring.  No row is retired.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2ThermalStepRegister

open QOU.Core.ReebWeightGrading QOU.Core.ReebStepReadings

/-! ### 1. Thermal steps on negative Reeb weight -/

section Graded

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜]

/-- On Reeb weight `−n` the thermal step `σ_q = φ_{q⁻²}` multiplies by `q^{2n}`. -/
theorem thermalStep_weight_neg (qU : Rˣ) (n : ℕ) {a : A} (ha : a ∈ 𝒜 (-(n : ℤ))) :
    thermalStep 𝒜 qU a = ((qU : R) ^ (2 * n)) • a := by
  rw [thermalStep_of_mem 𝒜 qU ha]
  congr 1
  rw [zpow_neg, zpow_natCast, inv_pow, inv_inv, ← pow_mul, Units.val_pow_eq_pow_val]

/-- `n` thermal steps on Reeb weight `−1` multiply by `q^{2n}`: the same as one thermal step on
weight `−n`. -/
theorem thermalStep_iterate_weight_neg_one (qU : Rˣ) (n : ℕ) {a : A} (ha : a ∈ 𝒜 (-1)) :
    (⇑(thermalStep 𝒜 qU))^[n] a = ((qU : R) ^ (2 * n)) • a := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, map_smul,
      thermalStep_weight_neg 𝒜 qU 1 (by simpa using ha), smul_smul]
    congr 1
    ring

/-- **N43 (b) as a thermal step.** If the radial coupling `ρ` has Reeb weight `−1`, its thermal
step is `q² ρ`; so whatever coefficient the raw reading gives `ρ`, the Wick-return reading gives
`q²` times it, which is the kinetic normalisation (`n43_kinetic_eq_thermal_raw`). -/
theorem n43_kinetic_is_thermal_step (qU : Rˣ) {ρ : A} (hρ : ρ ∈ 𝒜 (-1)) :
    thermalStep 𝒜 qU ρ = ((qU : R) ^ 2) • ρ := by
  simpa using thermalStep_weight_neg 𝒜 qU 1 (by simpa using hρ)

end Graded

/-! ### 2. N43 clause (b): raw and kinetic radial normalisations

Ring-first: `q` and `q̄` with `q q̄ = 1` in a commutative ring; `ħ = 1 − q̄` is the backward
(Planck) step of `def:q-step`. -/

section N43

variable {k : Type*} [CommRing k] (q qb : k)

/-- The raw radial normalisation `q⁻²(q − 1)`. -/
def raw : k := qb ^ 2 * (q - 1)

/-- The kinetic radial normalisation `q − 1`. -/
def kinetic : k := q - 1

/-- The Planck step `ħ_q = 1 − q⁻¹`. -/
def planck : k := 1 - qb

/-- Kinetic is `q²` times raw: one thermal step. -/
theorem n43_kinetic_eq_thermal_raw (h : q * qb = 1) : kinetic q = q ^ 2 * raw q qb := by
  unfold kinetic raw
  linear_combination (-(q - 1) * (q * qb + 1)) * h

/-- Raw is the first step down the tower, `q⁻¹ − q⁻²`, which is `q⁻¹ ħ_q`. -/
theorem n43_raw_eq_down_step (h : q * qb = 1) :
    raw q qb = qb - qb ^ 2 ∧ raw q qb = qb * planck qb := by
  unfold raw planck
  constructor <;> linear_combination qb * h

/-- Kinetic is the forward step `Δ₊ = q ħ_q`. -/
theorem n43_kinetic_eq_forward_step (h : q * qb = 1) : kinetic q = q * planck qb := by
  unfold kinetic planck; linear_combination h

/-- At `q > 1` the raw step is below the Planck step and the kinetic one above it. -/
theorem n43_raw_lt_planck_lt_kinetic {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (q qb : K) (h : q * qb = 1) (hq : 1 < q) :
    raw q qb < planck qb ∧ planck qb < kinetic q := by
  have hqb0 : 0 < qb := by
    by_contra hneg
    push_neg at hneg
    nlinarith
  have hqb1 : qb < 1 := by nlinarith
  have hp : 0 < planck qb := by unfold planck; linarith
  obtain ⟨_, hr⟩ := n43_raw_eq_down_step q qb h
  constructor
  · rw [hr]; nlinarith
  · rw [n43_kinetic_eq_forward_step q qb h]; nlinarith

end N43

/-! ### 3. N44: the crossover between open and closed edge shares -/

section N44

variable {k : Type*} [CommRing k]

/-- The open lone-edge share `z₂`, `z₂ (q² + 1) = q³`, is `q²` times the closed bulk share
`τ(e)`, `τ(e) (q + q̄) = 1`, when `q² + 1` is a non-zero-divisor. -/
theorem n44_open_eq_thermal_closed (q qb z t : k) (h : q * qb = 1)
    (hreg : ∀ x : k, x * (q ^ 2 + 1) = 0 → x = 0)
    (hz : z * (q ^ 2 + 1) = q ^ 3) (ht : t * (q + qb) = 1) : z = q ^ 2 * t := by
  have : (z - q ^ 2 * t) * (q ^ 2 + 1) = 0 := by
    linear_combination hz - q ^ 3 * ht + q ^ 2 * t * h
  exact sub_eq_zero.mp (hreg _ this)

open Polynomial LaurentPolynomial in
/-- In the Laurent ring `ℤ[s, s⁻¹]` (the aether ring over `ℤ[δ]`), a factor of a monomial
`s^m` is a signed monomial `± s^a`. -/
theorem n44_aether_factor_monomial (f g : LaurentPolynomial ℤ) (m : ℤ) (h : f * g = T m) :
    ∃ a : ℤ, f = T a ∨ f = -T a := by
  obtain ⟨n1, p, hp⟩ := exists_T_pow f
  obtain ⟨n2, r, hr⟩ := exists_T_pow g
  set N : ℕ := m.natAbs
  set e : ℕ := (m + n1 + n2 + N).toNat
  have he : ((e : ℕ) : ℤ) = m + n1 + n2 + N := by
    simp only [e]; rw [Int.toNat_of_nonneg]; have := Int.le_natAbs (a := -m); simp [N] at *; omega
  have key : toLaurent (X ^ N * p * r) = toLaurent (X ^ e : ℤ[X]) := by
    rw [map_mul, map_mul, hp, hr, toLaurent_X_pow, toLaurent_X_pow, he]
    calc (T (N : ℤ) : LaurentPolynomial ℤ) * (f * T n1) * (g * T n2)
        = (f * g) * (T (N : ℤ) * T n1 * T n2) := by ring
      _ = T (m + n1 + n2 + N) := by rw [h, ← T_add, ← T_add, ← T_add]; congr 1; ring
  have hpoly := toLaurent_injective key
  have hdvd : p ∣ X ^ e := ⟨X ^ N * r, by rw [← hpoly]; ring⟩
  obtain ⟨i, -, u, hu⟩ := (dvd_prime_pow (prime_X (R := ℤ)) e).mp hdvd
  obtain ⟨c, hc, hcu⟩ := Polynomial.isUnit_iff.mp (Units.isUnit (u⁻¹))
  have hp' : p = X ^ i * Polynomial.C c := by
    rw [hcu, ← hu, mul_assoc, Units.mul_inv, mul_one]
  refine ⟨(i : ℤ) - n1, ?_⟩
  have hf : f = toLaurent p * T (-(n1 : ℤ)) := by
    rw [hp, mul_assoc, ← T_add, add_neg_cancel, T_zero, mul_one]
  rw [hf, hp', map_mul, toLaurent_X_pow, toLaurent_C, sub_eq_add_neg, T_add]
  rcases Int.isUnit_iff.mp hc with rfl | rfl
  · left; rw [map_one, mul_one]
  · right; rw [map_neg, map_one]; ring

/-- **N44 split from the aether ring.** In an ordered commutative ring with `s > 1`, let the
tetrahedral and octahedral cell factors be signed whole powers of the half-step, positive and
strictly lowering, and let two of each close the link with ratio `q⁻² = s⁻⁴`.  Then each is
`s⁻¹`.  (A factor in the aether ring is a signed whole power of `s` by
`n44_aether_factor_monomial`, since the four factors multiply to the monomial `s⁻⁴`.) -/
theorem n44_aether_split_forced {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {s wT wO : K} {m n : ℕ} (hs : 1 < s) (hT : wT * s ^ m = 1 ∨ wT * s ^ m = -1)
    (hO : wO * s ^ n = 1 ∨ wO * s ^ n = -1) (hTpos : 0 < wT) (hOpos : 0 < wO)
    (hTlt : wT < 1) (hOlt : wO < 1) (hclose : wT ^ 2 * wO ^ 2 * s ^ 4 = 1) :
    m = 1 ∧ n = 1 := by
  have hs0 : 0 < s := by linarith
  have hT' : wT * s ^ m = 1 := by
    rcases hT with h | h
    · exact h
    · exfalso; have := mul_pos hTpos (pow_pos hs0 m); linarith
  have hO' : wO * s ^ n = 1 := by
    rcases hO with h | h
    · exact h
    · exfalso; have := mul_pos hOpos (pow_pos hs0 n); linarith
  have hpow : s ^ (2 * m + 2 * n) = s ^ 4 := by
    calc s ^ (2 * m + 2 * n) = s ^ (2 * m + 2 * n) * (wT ^ 2 * wO ^ 2 * s ^ 4) := by
          rw [hclose, mul_one]
      _ = (wT * s ^ m) ^ 2 * (wO * s ^ n) ^ 2 * s ^ 4 := by ring
      _ = s ^ 4 := by rw [hT', hO']; ring
  have hexp : 2 * m + 2 * n = 4 := by
    rcases lt_trichotomy (2 * m + 2 * n) 4 with hl | he | hg
    · exact absurd hpow (ne_of_lt (pow_lt_pow_right₀ hs hl))
    · exact he
    · exact absurd hpow (ne_of_gt (pow_lt_pow_right₀ hs hg))
  have hm : m ≠ 0 := by
    rintro rfl; rw [pow_zero, mul_one] at hT'; rw [hT'] at hTlt; exact lt_irrefl _ hTlt
  have hn : n ≠ 0 := by
    rintro rfl; rw [pow_zero, mul_one] at hO'; rw [hO'] at hOlt; exact lt_irrefl _ hOlt
  omega

end N44

/-! ### 4. The Markov deck is `N` thermal steps -/

/-- `z_N [N] = q^N` and `z̄_N [N] = q̄^N` give `z_N = q^{2N} z̄_N` when `[N]` is a
non-zero-divisor. -/
theorem markov_deck_thermal {k : Type*} [CommRing k] (q qb qN z zb : k) (N : ℕ) (h : q * qb = 1)
    (hreg : ∀ x : k, x * qN = 0 → x = 0) (hz : z * qN = q ^ N) (hzb : zb * qN = qb ^ N) :
    z = q ^ (2 * N) * zb := by
  have hN : q ^ N * qb ^ N = 1 := by rw [← mul_pow, h, one_pow]
  have : (z - q ^ (2 * N) * zb) * qN = 0 := by
    calc (z - q ^ (2 * N) * zb) * qN = z * qN - q ^ (2 * N) * (zb * qN) := by ring
      _ = q ^ N - q ^ N * (q ^ N * qb ^ N) := by rw [hz, hzb, pow_mul']; ring
      _ = 0 := by rw [hN]; ring
  exact sub_eq_zero.mp (hreg _ this)

end QOU.PreTranscription.T2ThermalStepRegister

#print axioms QOU.PreTranscription.T2ThermalStepRegister.thermalStep_weight_neg
#print axioms QOU.PreTranscription.T2ThermalStepRegister.thermalStep_iterate_weight_neg_one
#print axioms QOU.PreTranscription.T2ThermalStepRegister.n43_kinetic_is_thermal_step
#print axioms QOU.PreTranscription.T2ThermalStepRegister.n43_kinetic_eq_thermal_raw
#print axioms QOU.PreTranscription.T2ThermalStepRegister.n43_raw_eq_down_step
#print axioms QOU.PreTranscription.T2ThermalStepRegister.n43_kinetic_eq_forward_step
#print axioms QOU.PreTranscription.T2ThermalStepRegister.n43_raw_lt_planck_lt_kinetic
#print axioms QOU.PreTranscription.T2ThermalStepRegister.n44_open_eq_thermal_closed
#print axioms QOU.PreTranscription.T2ThermalStepRegister.n44_aether_factor_monomial
#print axioms QOU.PreTranscription.T2ThermalStepRegister.n44_aether_split_forced
#print axioms QOU.PreTranscription.T2ThermalStepRegister.markov_deck_thermal
