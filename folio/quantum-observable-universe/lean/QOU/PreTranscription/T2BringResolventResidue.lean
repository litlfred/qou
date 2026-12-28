import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.Polynomial.Taylor
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.PreTranscription.T2VacuumAetherHypothesisStrata

/-!
# The Bring resolvent `1/(1 - h qⁿ)`: algebra of the denominator, and formal residues

`k` is a commutative ring with an element `δ`, `k_q = AetherExt k δ = k[x]/(x² - δx + 1)`, `q` the
class of `x`, `h = q - q⁻¹`, and `d_n = 1 - h qⁿ`. The Bring resolvent `F_n` is an inverse of `d_n`.

* Section 1: the norm of `d_n` is `1 - (δ² - 4)(1 + u_n(δ))` and its trace is `2 - (δ² - 4) u_n(δ)`;
  `d_n` is a unit (a non-zero-divisor) of `k_q` exactly when its norm is one in `k`.
* Section 2: the geometric series, and the lack of deck invariance of `F_n`.
* Section 3: the residue at a simple pole, as the coefficient of `t⁻¹` in a formal
  expansion. `F_n` is the
  residue of `1/((z - qⁿ)(1 - h z))` at `z = qⁿ`; every ring element is a residue in the same way.
* Section 4: the shift `k(p - 1)`: it depends on the braid and not on the knot, distinct knots can
  share it, and a finite set of poles cannot carry all the resolvents.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2BringResolventResidue

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata.AetherExt

/-- The denominator `1 - (q - q⁻¹) qⁿ`; `qi` stands for `q⁻¹`. -/
def den {R : Type*} [CommRing R] (q qi : R) (n : ℕ) : R := 1 - (q - qi) * q ^ n

/-! ## Section 1: norm, trace, units and zero-divisors -/

section Norm

variable {K : Type*} [CommRing K]

/-- The norm of `d_n`, as an element of the vacuum ring. -/
def normD (δ : K) (n : ℕ) : K := 1 - hSq δ * (1 + chebU δ n)

/-- The trace of `d_n`, as an element of the vacuum ring. -/
def traceD (δ : K) (n : ℕ) : K := 2 - hSq δ * chebU δ n

/-- The denominator in the aether ring. -/
def denA (δ : K) (n : ℕ) : AetherExt K δ := den (qRoot δ) (qiRoot δ) n

theorem q_mul_qi (δ : K) : qRoot δ * qiRoot δ = 1 := by
  ext <;> simp [qRoot, qiRoot]

theorem q_add_qi (δ : K) : qRoot δ + qiRoot δ = ofBase K δ δ := by
  ext <;> simp [qRoot, qiRoot, ofBase]

/-- `h² = δ² - 4`. -/
theorem h_sq (δ : K) : (qRoot δ - qiRoot δ) ^ 2 = ofBase K δ (hSq δ) := by
  ext <;> simp [qRoot, qiRoot, ofBase, hSq, sq] <;> ring

/-- `qⁿ - q⁻ⁿ = h u_n(δ)`. -/
theorem pow_sub_pow_eq (δ : K) (n : ℕ) :
    qRoot δ ^ n - qiRoot δ ^ n = (qRoot δ - qiRoot δ) * ofBase K δ (chebU δ n) := by
  induction n using Nat.twoStepInduction with
  | zero => simp [chebU]
  | one => simp [chebU]
  | more n h0 h1 =>
    have hU : ofBase K δ (chebU δ (n + 2))
        = (qRoot δ + qiRoot δ) * ofBase K δ (chebU δ (n + 1)) - ofBase K δ (chebU δ n) := by
      rw [q_add_qi, ← map_mul, ← map_sub]; rfl
    rw [hU]
    linear_combination (qRoot δ + qiRoot δ) * h1 - h0
      - (qRoot δ ^ n - qiRoot δ ^ n) * q_mul_qi δ

/-- `qⁿ + q⁻ⁿ = s_n(δ)`. -/
theorem pow_add_pow_eq (δ : K) (n : ℕ) :
    qRoot δ ^ n + qiRoot δ ^ n = ofBase K δ (chebS δ n) := by
  induction n using Nat.twoStepInduction with
  | zero => simp [chebS, map_ofNat]; norm_num
  | one => simpa [chebS] using q_add_qi δ
  | more n h0 h1 =>
    have hS : ofBase K δ (chebS δ (n + 2))
        = (qRoot δ + qiRoot δ) * ofBase K δ (chebS δ (n + 1)) - ofBase K δ (chebS δ n) := by
      rw [q_add_qi, ← map_mul, ← map_sub]; rfl
    rw [hS]
    linear_combination (qRoot δ + qiRoot δ) * h1 - h0
      - (qRoot δ ^ n + qiRoot δ ^ n) * q_mul_qi δ

/-- The deck conjugate of `1 - h qⁿ` is `1 + h q⁻ⁿ`. -/
theorem deck_denA (δ : K) (n : ℕ) :
    deck K δ (denA δ n) = 1 + (qRoot δ - qiRoot δ) * qiRoot δ ^ n := by
  have h1 : deck K δ (qRoot δ) = qiRoot δ := by ext <;> simp [deck, qRoot, qiRoot]
  have h2 : deck K δ (qiRoot δ) = qRoot δ := by ext <;> simp [deck, qRoot, qiRoot]
  simp only [denA, den, map_sub, map_mul, map_pow, map_one, h1, h2]
  ring

/-- **Norm and trace of the denominator.**
`(1 - h qⁿ)(1 + h q⁻ⁿ) = 1 - (δ² - 4)(1 + u_n(δ))` and
`(1 - h qⁿ) + (1 + h q⁻ⁿ) = 2 - (δ² - 4) u_n(δ)`. -/
theorem norm_trace_denA (δ : K) (n : ℕ) :
    denA δ n * deck K δ (denA δ n) = ofBase K δ (normD δ n) ∧
      denA δ n + deck K δ (denA δ n) = ofBase K δ (traceD δ n) := by
  have hp : qRoot δ ^ n * qiRoot δ ^ n = 1 := by rw [← mul_pow, q_mul_qi, one_pow]
  have h2 := h_sq δ
  have h3 := pow_sub_pow_eq δ n
  rw [deck_denA]
  constructor
  · simp only [denA, den, normD, map_sub, map_mul, map_add, map_one, ← h2]
    linear_combination (-(qRoot δ - qiRoot δ)) * h3 - (qRoot δ - qiRoot δ) ^ 2 * hp
  · simp only [denA, den, traceD, map_sub, map_mul, map_ofNat, ← h2]
    linear_combination (-(qRoot δ - qiRoot δ)) * h3

theorem deck_deck (δ : K) (u : AetherExt K δ) : deck K δ (deck K δ u) = u := by
  ext <;> simp [deck]

/-- An element of `k_q` whose norm is `N ∈ k` is a unit exactly when `N` is a unit of `k`. -/
theorem isUnit_iff_of_norm {δ : K} {u : AetherExt K δ} {N : K}
    (hN : u * deck K δ u = ofBase K δ N) : IsUnit u ↔ IsUnit N := by
  constructor
  · intro hu
    have h : IsUnit (ofBase K δ N) := hN ▸ hu.mul (hu.map (deck K δ))
    obtain ⟨w, hw⟩ := h.exists_right_inv
    have := congrArg AetherExt.fst hw
    simp [ofBase] at this
    exact isUnit_of_mul_eq_one _ _ this
  · intro h
    exact isUnit_of_mul_isUnit_left (hN ▸ h.map (ofBase K δ))

/-- An element of `k_q` whose norm is `N ∈ k` is a non-zero-divisor exactly when `N` is one in
`k`. -/
theorem nonZeroDivisor_iff_of_norm {δ : K} {u : AetherExt K δ} {N : K}
    (hN : u * deck K δ u = ofBase K δ N) :
    (∀ x, u * x = 0 → x = 0) ↔ (∀ c : K, N * c = 0 → c = 0) := by
  constructor
  · intro hu c hc
    have h1 : u * (deck K δ u * ofBase K δ c) = 0 := by
      rw [← mul_assoc, hN, ← map_mul, hc, map_zero]
    have h2 := congrArg (deck K δ) (hu _ h1)
    have h3 : deck K δ (ofBase K δ c) = ofBase K δ c := by ext <;> simp [deck, ofBase]
    rw [map_mul, deck_deck, h3, map_zero] at h2
    simpa [ofBase] using congrArg AetherExt.fst (hu _ h2)
  · intro h x hx
    have h1 : ofBase K δ N * x = 0 := by
      rw [← hN]; linear_combination deck K δ u * hx
    have ha := congrArg AetherExt.fst h1
    have hb := congrArg AetherExt.snd h1
    simp [ofBase] at ha hb
    ext
    · exact h _ ha
    · exact h _ hb

/-- **When the Bring resolvent exists.** `1 - h qⁿ` is a unit of `k_q` iff
`1 - (δ² - 4)(1 + u_n(δ))` is a unit of `k`, and likewise for non-zero-divisors. If `v` is an
inverse of the norm, the resolvent is `v (1 + h q⁻ⁿ)`. -/
theorem denA_unit_nzd (δ : K) (n : ℕ) :
    (IsUnit (denA δ n) ↔ IsUnit (normD δ n)) ∧
    ((∀ x, denA δ n * x = 0 → x = 0) ↔ (∀ c : K, normD δ n * c = 0 → c = 0)) ∧
    (∀ v : K, normD δ n * v = 1 →
      denA δ n * (ofBase K δ v * (1 + (qRoot δ - qiRoot δ) * qiRoot δ ^ n)) = 1) := by
  have hN := (norm_trace_denA δ n).1
  refine ⟨isUnit_iff_of_norm hN, nonZeroDivisor_iff_of_norm hN, fun v hv => ?_⟩
  have h1 : ofBase K δ (normD δ n) * ofBase K δ v = 1 := by rw [← map_mul, hv, map_one]
  rw [← deck_denA]
  linear_combination ofBase K δ v * hN + h1

/-- `u_n` commutes with ring homomorphisms. -/
theorem map_chebU {L : Type*} [CommRing L] (f : K →+* L) (δ : K) (n : ℕ) :
    f (chebU δ n) = chebU (f δ) n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [chebU]
  | one => simp [chebU]
  | more n h0 h1 => simp [chebU, h0, h1]

theorem map_normD {L : Type*} [CommRing L] (f : K →+* L) (δ : K) (n : ℕ) :
    f (normD δ n) = normD (f δ) n := by
  simp [normD, hSq, map_chebU, map_ofNat]

end Norm

/-- At `δ = 3` over the integers, `0 ≤ u_n < u_{n+1}`. -/
theorem chebU_three (n : ℕ) :
    0 ≤ chebU (3 : ℤ) n ∧ chebU (3 : ℤ) n < chebU (3 : ℤ) (n + 1) := by
  induction n with
  | zero => simp [chebU]
  | succ n ih =>
    have h : chebU (3 : ℤ) (n + 2) = 3 * chebU 3 (n + 1) - chebU 3 n := rfl
    constructor
    · omega
    · show chebU (3 : ℤ) (n + 1) < chebU 3 (n + 2)
      omega

theorem normD_three_le (n : ℕ) : normD (3 : ℤ) n ≤ -4 := by
  have h := (chebU_three n).1
  have : normD (3 : ℤ) n = 1 - 5 * (1 + chebU 3 n) := by simp [normD, hSq]
  omega

open Polynomial in
/-- **The universal case.** Over `k = ℤ[δ]` with `δ` a variable, and for every `n ≥ 0`, the element
`1 - h qⁿ` is a non-zero-divisor of `k_q` and not a unit: the resolvent `F_n` lies in a
localisation of `k_q` and never in `k_q` itself. -/
theorem denA_universal (n : ℕ) :
    (∀ x, denA (X : ℤ[X]) n * x = 0 → x = 0) ∧ ¬ IsUnit (denA (X : ℤ[X]) n) := by
  have he : (evalRingHom (3 : ℤ)) (normD (X : ℤ[X]) n) = normD (3 : ℤ) n := by
    rw [map_normD]; simp
  have hle := normD_three_le n
  constructor
  · rw [(denA_unit_nzd _ n).2.1]
    intro c hc
    rcases mul_eq_zero.mp hc with h | h
    · rw [h, map_zero] at he; omega
    · exact h
  · rw [(denA_unit_nzd _ n).1]
    intro hu
    have h := hu.map (evalRingHom (3 : ℤ))
    rw [he, Int.isUnit_iff] at h
    omega

/-- **The denominator can vanish.** For `k = ℤ/2`, `δ = 1` and `n = 3`, `1 - h q³ = 0` in `k_q`, a
nonzero ring; no element is a resolvent there. -/
theorem denA_vanishes : denA (1 : ZMod 2) 3 = 0 ∧ (1 : AetherExt (ZMod 2) 1) ≠ 0 := by
  constructor <;> decide

/-! ## Section 2: the geometric series and the deck involution -/

section Series

variable {R : Type*} [CommRing R]

/-- **Geometric series.** `(1 - h qⁿ) Σ_{j<M} h^j q^{nj} = 1 - h^M q^{nM}`; if `h^M = 0` the finite
sum is the resolvent. -/
theorem den_mul_geom (q qi : R) (n M : ℕ) :
    den q qi n * ∑ j ∈ Finset.range M, (q - qi) ^ j * q ^ (n * j)
        = 1 - (q - qi) ^ M * q ^ (n * M) ∧
      ((q - qi) ^ M = 0 →
        den q qi n * ∑ j ∈ Finset.range M, (q - qi) ^ j * q ^ (n * j) = 1) := by
  have h : den q qi n * ∑ j ∈ Finset.range M, (q - qi) ^ j * q ^ (n * j)
      = 1 - (q - qi) ^ M * q ^ (n * M) := by
    have h1 := mul_neg_geom_sum ((q - qi) * q ^ n) M
    simp only [mul_pow, ← pow_mul] at h1
    exact h1
  exact ⟨h, fun h0 => by rw [h, h0]; ring⟩

/-- Two resolvents `F_a`, `F_b` agree exactly when `h (q^a - q^b) = 0`. -/
theorem resolvent_eq_iff (q qi : R) {a b : ℕ} {Fa Fb : R}
    (ha : den q qi a * Fa = 1) (hb : den q qi b * Fb = 1) :
    Fa = Fb ↔ (q - qi) * (q ^ a - q ^ b) = 0 := by
  have key : Fa - Fb = Fa * Fb * ((q - qi) * (q ^ a - q ^ b)) := by
    unfold den at ha hb
    linear_combination Fb * ha - Fa * hb
  have key2 : (q - qi) * (q ^ a - q ^ b) = den q qi a * den q qi b * (Fa - Fb) := by
    unfold den at *
    linear_combination (-(1 - (q - qi) * q ^ b)) * ha + (1 - (q - qi) * q ^ a) * hb
  constructor
  · intro h; rw [key2, h]; ring
  · intro h; exact sub_eq_zero.mp (by rw [key, h]; ring)

end Series

/-- **`F_n` is not a scalar of the vacuum ring.** If `F (1 - h qⁿ) = 1`, then `F` is fixed by the
deck involution iff `h (qⁿ + q⁻ⁿ) = 0`. If `F` comes from `k`, then `2 s_n(δ) = 0` and
`δ s_n(δ) = 0` in `k`. -/
theorem resolvent_deck {K : Type*} [CommRing K] (δ : K) (n : ℕ) {F : AetherExt K δ}
    (hF : denA δ n * F = 1) :
    (deck K δ F = F ↔ (qRoot δ - qiRoot δ) * (qRoot δ ^ n + qiRoot δ ^ n) = 0) ∧
    (∀ c : K, F = ofBase K δ c → 2 * chebS δ n = 0 ∧ δ * chebS δ n = 0) := by
  have hF' : (1 + (qRoot δ - qiRoot δ) * qiRoot δ ^ n) * deck K δ F = 1 := by
    rw [← deck_denA, ← map_mul, hF, map_one]
  have hF1 : (1 - (qRoot δ - qiRoot δ) * qRoot δ ^ n) * F = 1 := hF
  have h1 : deck K δ F = F ↔ (qRoot δ - qiRoot δ) * (qRoot δ ^ n + qiRoot δ ^ n) = 0 := by
    constructor
    · intro h
      rw [h] at hF'
      linear_combination
        (1 - (qRoot δ - qiRoot δ) * qRoot δ ^ n) * hF'
          - (1 + (qRoot δ - qiRoot δ) * qiRoot δ ^ n) * hF1
    · intro h
      linear_combination F * hF' - deck K δ F * hF1 - F * deck K δ F * h
  refine ⟨h1, fun c hc => ?_⟩
  have hd : deck K δ F = F := by rw [hc]; ext <;> simp [deck, ofBase]
  have h := h1.mp hd
  rw [pow_add_pow_eq] at h
  have ha := congrArg AetherExt.fst h
  have hb := congrArg AetherExt.snd h
  simp [qRoot, qiRoot, ofBase] at ha hb
  exact ⟨by linear_combination hb, by linear_combination ha⟩

/-! ## Section 3: residues at a simple pole -/

section Residue

open PowerSeries

variable {R : Type*} [CommRing R]

/-- A formal Laurent series with at most a simple pole is `t⁻¹ G` with `G` a power series in the
local parameter `t`; it is stored as `G`. Its residue, the coefficient of `t⁻¹`, is `G(0)`. -/
def res (G : R⟦X⟧) : R := constantCoeff G

/-- `t⁻¹ G` is the expansion of `A / (t C)`, with `A`, `C` power series in `t`: `G C = A`. -/
def IsExpansion (A C G : R⟦X⟧) : Prop := G * C = A

/-- **Residue at a simple pole.** If the constant term of `C` has inverse `v`, then `A/(t C)` has
exactly one expansion `t⁻¹ G`, and its residue is `A(0) v`. -/
theorem simple_pole (A C : R⟦X⟧) (v : R) (hv : constantCoeff C * v = 1) :
    ∃ G, IsExpansion A C G ∧ res G = constantCoeff A * v ∧ ∀ G', IsExpansion A C G' → G' = G := by
  have hC : IsUnit C := isUnit_iff_constantCoeff.mpr (isUnit_of_mul_eq_one _ _ hv)
  obtain ⟨D, hD⟩ := hC.exists_right_inv
  have hc : constantCoeff D = v := by
    have h := congrArg (constantCoeff (R := R)) hD
    rw [map_mul, map_one] at h
    linear_combination v * h - constantCoeff D * hv
  refine ⟨A * D, ?_, ?_, ?_⟩
  · unfold IsExpansion
    linear_combination A * hD
  · unfold res
    rw [map_mul, hc]
  · intro G hG
    unfold IsExpansion at hG
    linear_combination D * hG - G * hD

/-- `r` is the residue at `z = z₀` of the rational function `A(z) / ((z - z₀) C(z))`: some formal
expansion in `t = z - z₀` exists, and every one has residue `r`. -/
def IsResidueAt (A C : Polynomial R) (z₀ r : R) : Prop :=
  (∃ f, IsExpansion (Polynomial.taylor z₀ A : R⟦X⟧) (Polynomial.taylor z₀ C : R⟦X⟧) f) ∧
    ∀ f, IsExpansion (Polynomial.taylor z₀ A : R⟦X⟧) (Polynomial.taylor z₀ C : R⟦X⟧) f → res f = r

/-- The residue of `A / ((z - z₀) C)` at `z₀` is `A(z₀) / C(z₀)` when `C(z₀)` is a unit. -/
theorem isResidueAt (A C : Polynomial R) (z₀ v : R) (hv : C.eval z₀ * v = 1) :
    IsResidueAt A C z₀ (A.eval z₀ * v) := by
  have hv' : constantCoeff (Polynomial.taylor z₀ C : R⟦X⟧) * v = 1 := by
    rw [Polynomial.constantCoeff_coe, Polynomial.taylor_coeff_zero, hv]
  obtain ⟨f, hf, hr, hu⟩ := simple_pole (Polynomial.taylor z₀ A : R⟦X⟧) _ v hv'
  refine ⟨⟨f, hf⟩, fun g hg => ?_⟩
  rw [hu g hg, hr, Polynomial.constantCoeff_coe, Polynomial.taylor_coeff_zero]

/-- **The Bring resolvent as a residue on the line.** Let `F (1 - h qⁿ) = 1`.
1. `F` is the residue of `1 / ((z - qⁿ)(1 - h z))` at `z = qⁿ`.
2. If `h` has an inverse `hi`, the residue of the same function at its other pole `z = hi`,
   written `1 / ((z - hi)(-h)(z - qⁿ))`, is `-F`.
3. `F` is also the residue of a different function, `1 / ((z - q)(1 - h zⁿ))`, at `z = q`. -/
theorem resolvent_is_residue (q qi : R) (n : ℕ) {F : R} (hF : den q qi n * F = 1) :
    IsResidueAt 1 (1 - Polynomial.C (q - qi) * Polynomial.X) (q ^ n) F ∧
    (∀ hi : R, (q - qi) * hi = 1 →
      IsResidueAt 1 (Polynomial.C (-(q - qi)) * (Polynomial.X - Polynomial.C (q ^ n))) hi (-F)) ∧
    IsResidueAt 1 (1 - Polynomial.C (q - qi) * Polynomial.X ^ n) q F := by
  unfold den at hF
  refine ⟨?_, fun hi hh => ?_, ?_⟩
  · simpa using isResidueAt 1 (1 - Polynomial.C (q - qi) * Polynomial.X) (q ^ n) F
      (by simpa using hF)
  · simpa using isResidueAt 1
      (Polynomial.C (-(q - qi)) * (Polynomial.X - Polynomial.C (q ^ n))) hi (-F)
      (by simp; linear_combination hF + F * hh)
  · simpa using isResidueAt 1 (1 - Polynomial.C (q - qi) * Polynomial.X ^ n) q F
      (by simpa using hF)

/-- **Any value is a residue.** For all `r` and `z₀`, `r` is the residue of `r/(z - z₀)` at `z₀`.
If `z₀ - z₁` is a unit, `r (z₀ - z₁) / ((z - z₀)(z - z₁))` has residues `r` at `z₀` and `-r` at
`z₁`, which add up to zero. -/
theorem any_value_is_residue (r z₀ : R) :
    IsResidueAt (Polynomial.C r) 1 z₀ r ∧
    (∀ z₁ w : R, (z₀ - z₁) * w = 1 →
      IsResidueAt (Polynomial.C (r * (z₀ - z₁))) (Polynomial.X - Polynomial.C z₁) z₀ r ∧
      IsResidueAt (Polynomial.C (r * (z₀ - z₁))) (Polynomial.X - Polynomial.C z₀) z₁ (-r)) := by
  refine ⟨?_, fun z₁ w hw => ⟨?_, ?_⟩⟩
  · simpa using isResidueAt (Polynomial.C r) 1 z₀ 1 (by simp)
  · have h := isResidueAt (Polynomial.C (r * (z₀ - z₁))) (Polynomial.X - Polynomial.C z₁) z₀ w
      (by simpa using hw)
    have e : (Polynomial.C (r * (z₀ - z₁))).eval z₀ * w = r := by
      rw [Polynomial.eval_C]; linear_combination r * hw
    rwa [e] at h
  · have h := isResidueAt (Polynomial.C (r * (z₀ - z₁))) (Polynomial.X - Polynomial.C z₀) z₁ (-w)
      (by simp; linear_combination hw)
    have e : (Polynomial.C (r * (z₀ - z₁))).eval z₁ * (-w) = -r := by
      rw [Polynomial.eval_C]; linear_combination -r * hw
    rwa [e] at h

/-- The formal derivative `ds/dt` of a power series `s`. -/
noncomputable def dt (s : R⟦X⟧) : R⟦X⟧ := PowerSeries.mk fun n => ((n : R) + 1) * coeff (n + 1) s

/-- **Any value is a residue at any smooth point.** Let `s = t G` be a function with a simple zero
in a local parameter `t` (`G(0)` a unit). The differential `r ds/s = r s'/(t G) dt` has residue
`r`. This is the local statement at a smooth point of any curve, for any function `s` that
vanishes to first order there. -/
theorem any_value_dlog (r : R) (G : R⟦X⟧) (v : R) (hv : constantCoeff G * v = 1) :
    ∃ f, IsExpansion (C r * dt (X * G)) G f ∧ res f = r ∧
      ∀ g, IsExpansion (C r * dt (X * G)) G g → g = f := by
  obtain ⟨f, hf, hr, hu⟩ := simple_pole (C r * dt (X * G)) G v hv
  refine ⟨f, hf, ?_, hu⟩
  have h1 : constantCoeff (dt (X * G)) = constantCoeff G := by
    rw [← coeff_zero_eq_constantCoeff_apply, dt, coeff_mk, coeff_succ_X_mul]
    simp
  rw [hr, map_mul, h1, constantCoeff_C]
  linear_combination r * hv

end Residue

/-! ## Section 4: the shift `k (p - 1)` as a label of poles -/

/-- The shift exponent `k (p - 1)` of the braid `(σ₁ ⋯ σ_{p-1})^k` on `p` strands. -/
def shift (p k : ℕ) : ℕ := k * (p - 1)

/-- **Consistency of the label.**
1. The two braid forms of the trefoil have shifts `3` and `4`.
2. `T(2,9)` and `T(4,3)`, both with coprime parameters, have the same shift `9`.
3. For `p ≥ 2` and `k ≥ 1` the shift is `1` only for `(p, k) = (2, 1)`: a pole whose order is the
   shift is simple only there. -/
theorem shift_label :
    (shift 2 3 = 3 ∧ shift 3 2 = 4) ∧
    (shift 2 9 = shift 4 3 ∧ Nat.Coprime 2 9 ∧ Nat.Coprime 4 3) ∧
    (∀ p k : ℕ, 2 ≤ p → 1 ≤ k → (shift p k = 1 ↔ p = 2 ∧ k = 1)) := by
  refine ⟨by decide, by decide, fun p k hp hk => ?_⟩
  unfold shift
  constructor
  · intro h
    have h1 : k = 1 := Nat.dvd_one.mp ⟨_, h.symm⟩
    have h2 : p - 1 = 1 := Nat.dvd_one.mp ⟨k, by rw [mul_comm]; exact h.symm⟩
    omega
  · rintro ⟨rfl, rfl⟩; rfl

section Label

variable {R : Type*} [CommRing R]

/-- **`F` is not attached to the knot.** `T(k+d, k)` and `T(k, k+d)` are the same torus knot; their
resolvents agree iff `h (q^d - 1) = 0`. -/
theorem resolvent_swap_iff (q qi : R) (hq : q * qi = 1) (k d : ℕ) (hk : 1 ≤ k) {F F' : R}
    (hF : den q qi (shift (k + d) k) * F = 1) (hF' : den q qi (shift k (k + d)) * F' = 1) :
    F = F' ↔ (q - qi) * (q ^ d - 1) = 0 := by
  rw [resolvent_eq_iff q qi hF hF']
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  have e : shift (m + 1 + d) (m + 1) = shift (m + 1) (m + 1 + d) + d := by
    unfold shift
    have h1 : m + 1 + d - 1 = m + d := by omega
    have h2 : m + 1 - 1 = m := by omega
    rw [h1, h2]; ring
  rw [e]
  set s := shift (m + 1) (m + 1 + d)
  have hs : q ^ s * qi ^ s = 1 := by rw [← mul_pow, hq, one_pow]
  constructor
  · intro h
    linear_combination qi ^ s * h - (q - qi) * (q ^ d - 1) * hs
  · intro h
    linear_combination q ^ s * h

/-- **One differential on a compact curve cannot carry every torus knot.** Let `P` be a finite set
of poles with residues `res`, and let `pt p k` be the pole attached to the coprime pair `(p, k)`,
`p, k ≥ 2`. If `h (q^a - q^b) = 0` only for `a = b`, the residue at `pt p k` is not the resolvent
`F_{k(p-1)}` for all pairs. -/
theorem no_finite_pole_set {P : Type*} [Finite P] (q qi : R)
    (hinj : ∀ a b : ℕ, (q - qi) * (q ^ a - q ^ b) = 0 → a = b)
    (residue : P → R) (pt : ℕ → ℕ → P) :
    ¬ ∀ p k : ℕ, 2 ≤ p → 2 ≤ k → Nat.Coprime p k →
        den q qi (shift p k) * residue (pt p k) = 1 := by
  intro h
  obtain ⟨a, b, hab, he⟩ :=
    Finite.exists_ne_map_eq_of_infinite (fun m : ℕ => pt 2 (2 * m + 3))
  have hco : ∀ m : ℕ, Nat.Coprime 2 (2 * m + 3) := fun m => by
    rw [Nat.coprime_two_left]; exact ⟨m + 1, by ring⟩
  have ha := h 2 (2 * a + 3) le_rfl (by omega) (hco a)
  have hb := h 2 (2 * b + 3) le_rfl (by omega) (hco b)
  have he' : pt 2 (2 * a + 3) = pt 2 (2 * b + 3) := he
  rw [he'] at ha
  have := hinj _ _ ((resolvent_eq_iff q qi ha hb).mp rfl)
  unfold shift at this
  omega

end Label

/-- The injectivity hypothesis of `no_finite_pole_set` holds in the aether ring over `ℤ` at
`δ = 3`. -/
theorem injective_hypothesis_holds (a b : ℕ)
    (h : (qRoot (3 : ℤ) - qiRoot 3) * (qRoot 3 ^ a - qRoot 3 ^ b) = 0) : a = b := by
  have hmono : StrictMono (chebU (3 : ℤ)) := strictMono_nat_of_lt_succ fun n => (chebU_three n).2
  have hs := h_sq (3 : ℤ)
  have h5 : ofBase ℤ 3 (hSq (3 : ℤ)) * (qRoot 3 ^ a - qRoot 3 ^ b) = 0 := by
    rw [← hs]; linear_combination (qRoot (3 : ℤ) - qiRoot 3) * h
  have hsnd : ∀ n : ℕ, (qRoot (3 : ℤ) ^ n).snd = chebU 3 n ∧
      (qRoot (3 : ℤ) ^ (n + 1)).snd = chebU 3 (n + 1) := by
    intro n
    induction n with
    | zero => exact ⟨by simp [chebU], by simp [chebU, qRoot]⟩
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      have e : qRoot (3 : ℤ) ^ (n + 2) = ofBase ℤ 3 3 * qRoot 3 ^ (n + 1) - qRoot 3 ^ n := by
        rw [← q_add_qi]; linear_combination (-(qRoot (3 : ℤ) ^ n)) * q_mul_qi (3 : ℤ)
      have e2 := congrArg AetherExt.snd e
      simp only [sub_snd, mul_snd, ofBase, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk] at e2
      rw [ih.1, ih.2] at e2
      show (qRoot (3 : ℤ) ^ (n + 2)).snd = 3 * chebU 3 (n + 1) - chebU 3 n
      rw [e2]; ring
  have h6 := congrArg AetherExt.snd h5
  simp only [mul_snd, sub_snd, ofBase, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk,
    (hsnd a).1, (hsnd b).1, hSq, zero_snd] at h6
  exact hmono.injective (by linarith)

end QOU.PreTranscription.T2BringResolventResidue

