/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# State-Keyed $H_2(q)$ Hecke Projectors & Mirror-Nucleus Isospin Charge Symmetry (Derivation D4)

Pure `[CommRing R]` formalization (zero `ℝ`, zero `ℂ`, zero `Field`, zero `Matrix`, zero `sorry`)
of the two-strand Hecke algebra $H_2(q)$ spectral projectors, Markov trace weights, and exact
strong-sector charge symmetry for the $A = 3$ mirror pair $({}^3\mathrm{H}, {}^3\mathrm{He})$:

1. **Cleared-Denominator $H_2(q)$ Algebra (§1):** Over any commutative ring `R` and `R`-algebra `A`,
   given `q, qi : R` with `q * qi = 1` and a generator `T : A` satisfying the Hecke quadratic
   `(T - q • 1) * (T + qi • 1) = 0`:
   - `hecke_sq_eq`: `T * T = (q - qi) • T + 1`.
   - `cleared_orthog_lr`, `cleared_orthog_rl`: `(T + qi • 1) * (q • 1 - T) = 0` and conversely.
   - `cleared_idem_plus`, `cleared_idem_minus`: `(T + qi • 1)² = (q + qi) • (T + qi • 1)` and
     `(q • 1 - T)² = (q + qi) • (q • 1 - T)`.

2. **Normalized Orthogonal Idempotents $\pi_\pm$ (§2):** Given `δi : R` with `(q + qi) * δi = 1`,
   `piPlus qi δi T = δi • (T + qi • 1)` and `piMinus q δi T = δi • (q • 1 - T)` satisfy:
   - `piPlus_add_piMinus`: `π₊ + π₋ = 1`;
   - `piPlus_mul_piMinus`, `piMinus_mul_piPlus`: `π₊ * π₋ = 0` and `π₋ * π₊ = 0`;
   - `piPlus_idem`, `piMinus_idem`: `π₊ * π₊ = π₊` and `π₋ * π₋ = π₋`;
   - `hecke_spectral_decomp`, `hecke_mul_piPlus`, `hecke_mul_piMinus`:
     `T = q • π₊ - qi • π₋`, `T * π₊ = q • π₊`, `T * π₋ = (-qi) • π₋`.

3. **Markov Trace Weights $(\mu_-, \mu_+)$ (§3):** For any additive, `R`-homogeneous functional `τ : A → R`
   with `τ 1 = 1` and `τ T = z`, the channel weights `μ₊ = τ π₊` and `μ₋ = τ π₋` satisfy
   `μ₊ + μ₋ = 1`, `μ₊ = δi * (z + qi)`, `μ₋ = δi * (q - z)`, and `z = q * μ₊ - qi * μ₋`.
   At the Ocneanu–Jones Markov parameter `z = q² * δi` (i.e. `z = q³/(q² + 1)`), cleared of
   denominators, `(q + qi)² * μ₊ = q² + 1 + qi²` (`[3]_q / [2]_q²`) and `(q + qi)² * μ₋ = 1`
   (`1 / [2]_q²`).

4. **Isospin Charge Symmetry for $({}^3\mathrm{H}, {}^3\mathrm{He})$ (§4):** Any state-keyed
   strong two-nucleon interaction assigning energy `eLike` to `T = 1` like-nucleon pairs (`nn`,
   `pp`) and `eUnlike` to unlike-nucleon pairs (`pn`) yields identical strong energies
   `E_strong(³H) = E_strong(³He) = eLike + 2 * eUnlike` (`triton_he3_strong_eq`), so the mirror
   binding-energy difference `B(³H) - B(³He) = eCoulPP` is purely Coulomb
   (`triton_he3_binding_diff_pure_coulomb`).
-/

set_option autoImplicit false

namespace QOU.Nuclear.StateKeyedHeckeProjectors

section HeckeProjectors

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The Hecke quadratic relation `(T - q • 1) * (T + qi • 1) = 0`. -/
def IsHeckeGen (q qi : R) (T : A) : Prop :=
  (T - q • (1 : A)) * (T + qi • (1 : A)) = 0

/-- The cleared symmetric ($+q$) eigenprojector `P₊ := T + q⁻¹ • 1`. -/
def clearedPlus (qi : R) (T : A) : A :=
  T + qi • (1 : A)

/-- The cleared antisymmetric ($-q^{-1}$) eigenprojector `P₋ := q • 1 - T`. -/
def clearedMinus (q : R) (T : A) : A :=
  q • (1 : A) - T

/-- Normalized symmetric projector `π₊ = (q + q⁻¹)⁻¹ • (T + q⁻¹ • 1)`. -/
def piPlus (qi δi : R) (T : A) : A :=
  δi • clearedPlus qi T

/-- Normalized antisymmetric projector `π₋ = (q + q⁻¹)⁻¹ • (q • 1 - T)`. -/
def piMinus (q δi : R) (T : A) : A :=
  δi • clearedMinus q T

/-- **Hecke quadratic expansion:** `(T - q)(T + q⁻¹) = 0` with `q * q⁻¹ = 1` implies
`T² = (q - q⁻¹) T + 1`. -/
theorem hecke_sq_eq {q qi : R} (hq : q * qi = 1) {T : A} (hT : IsHeckeGen q qi T) :
    T * T = (q - qi) • T + 1 := by
  have hexp :
      (T - q • (1 : A)) * (T + qi • (1 : A)) =
        T * T - (q - qi) • T - (q * qi) • (1 : A) := by
    simp only [sub_mul, mul_add, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, smul_sub,
      smul_smul, sub_smul]
    rw [mul_comm qi q]
    abel
  unfold IsHeckeGen at hT
  rw [hexp, hq, one_smul] at hT
  calc
    T * T = (T * T - (q - qi) • T - 1) + ((q - qi) • T + 1) := by abel
    _ = 0 + ((q - qi) • T + 1) := by rw [hT]
    _ = (q - qi) • T + 1 := zero_add _

/-- **Cleared sum:** `P₊ + P₋ = (q + q⁻¹) • 1`. -/
theorem cleared_add (q qi : R) (T : A) :
    clearedPlus qi T + clearedMinus q T = (q + qi) • (1 : A) := by
  unfold clearedPlus clearedMinus
  rw [add_smul]
  abel

/-- **Cleared right-left orthogonality:** `P₋ * P₊ = 0`. -/
theorem cleared_orthog_rl {q qi : R} {T : A} (hT : IsHeckeGen q qi T) :
    clearedMinus q T * clearedPlus qi T = 0 := by
  unfold clearedMinus clearedPlus
  have hneg : q • (1 : A) - T = -(T - q • (1 : A)) := by abel
  rw [hneg, neg_mul, hT, neg_zero]

/-- **Cleared left-right orthogonality:** `P₊ * P₋ = 0`. -/
theorem cleared_orthog_lr {q qi : R} (hq : q * qi = 1) {T : A} (hT : IsHeckeGen q qi T) :
    clearedPlus qi T * clearedMinus q T = 0 := by
  unfold clearedPlus clearedMinus
  have hsq := hecke_sq_eq hq hT
  calc
    (T + qi • (1 : A)) * (q • (1 : A) - T)
        = (q - qi) • T + (qi * q) • (1 : A) - T * T := by
          simp only [add_mul, mul_sub, mul_smul_comm, smul_mul_assoc, mul_one, one_mul,
            smul_add, smul_smul, sub_smul]
          rw [mul_comm qi q]
          abel
    _ = (q - qi) • T + 1 - ((q - qi) • T + 1) := by
          rw [mul_comm qi q, hq, one_smul, hsq]
    _ = 0 := sub_self _

/-- **Cleared idempotence of `P₊`:** `P₊² = (q + q⁻¹) • P₊`. -/
theorem cleared_idem_plus {q qi : R} (hq : q * qi = 1) {T : A} (hT : IsHeckeGen q qi T) :
    clearedPlus qi T * clearedPlus qi T = (q + qi) • clearedPlus qi T := by
  have hsum : clearedPlus qi T * (clearedPlus qi T + clearedMinus q T) =
      clearedPlus qi T * ((q + qi) • (1 : A)) := by
    rw [cleared_add]
  rw [mul_add, cleared_orthog_lr hq hT, add_zero, mul_smul_comm, mul_one] at hsum
  exact hsum

/-- **Cleared idempotence of `P₋`:** `P₋² = (q + q⁻¹) • P₋`. -/
theorem cleared_idem_minus {q qi : R} {T : A} (hT : IsHeckeGen q qi T) :
    clearedMinus q T * clearedMinus q T = (q + qi) • clearedMinus q T := by
  have hsum : clearedMinus q T * (clearedPlus qi T + clearedMinus q T) =
      clearedMinus q T * ((q + qi) • (1 : A)) := by
    rw [cleared_add]
  rw [mul_add, cleared_orthog_rl hT, zero_add, mul_smul_comm, mul_one] at hsum
  exact hsum

/-- **Completeness:** `π₊ + π₋ = 1`. -/
theorem piPlus_add_piMinus {q qi δi : R} (hδ : (q + qi) * δi = 1) (T : A) :
    piPlus qi δi T + piMinus q δi T = 1 := by
  unfold piPlus piMinus
  rw [← smul_add, cleared_add, smul_smul, mul_comm δi (q + qi), hδ, one_smul]

/-- **Orthogonality (`π₊ π₋ = 0`).** -/
theorem piPlus_mul_piMinus {q qi δi : R} (hq : q * qi = 1) {T : A} (hT : IsHeckeGen q qi T) :
    piPlus qi δi T * piMinus q δi T = 0 := by
  unfold piPlus piMinus
  rw [smul_mul_assoc, mul_smul_comm, cleared_orthog_lr hq hT, smul_zero, smul_zero]

/-- **Orthogonality (`π₋ π₊ = 0`).** -/
theorem piMinus_mul_piPlus {q qi δi : R} {T : A} (hT : IsHeckeGen q qi T) :
    piMinus q δi T * piPlus qi δi T = 0 := by
  unfold piPlus piMinus
  rw [smul_mul_assoc, mul_smul_comm, cleared_orthog_rl hT, smul_zero, smul_zero]

/-- **Idempotence of `π₊`:** `π₊ * π₊ = π₊`. -/
theorem piPlus_idem {q qi δi : R} (hq : q * qi = 1) (hδ : (q + qi) * δi = 1)
    {T : A} (hT : IsHeckeGen q qi T) :
    piPlus qi δi T * piPlus qi δi T = piPlus qi δi T := by
  unfold piPlus
  rw [smul_mul_assoc, mul_smul_comm, cleared_idem_plus hq hT, smul_smul, smul_smul]
  have hc : δi * δi * (q + qi) = δi := by
    linear_combination δi * hδ
  rw [hc]

/-- **Idempotence of `π₋`:** `π₋ * π₋ = π₋`. -/
theorem piMinus_idem {q qi δi : R} (hδ : (q + qi) * δi = 1)
    {T : A} (hT : IsHeckeGen q qi T) :
    piMinus q δi T * piMinus q δi T = piMinus q δi T := by
  unfold piMinus
  rw [smul_mul_assoc, mul_smul_comm, cleared_idem_minus hT, smul_smul, smul_smul]
  have hc : δi * δi * (q + qi) = δi := by
    linear_combination δi * hδ
  rw [hc]

/-- **Spectral decomposition of the Hecke generator:** `T = q • π₊ - q⁻¹ • π₋`. -/
theorem hecke_spectral_decomp {q qi δi : R} (hδ : (q + qi) * δi = 1) (T : A) :
    T = q • piPlus qi δi T - qi • piMinus q δi T := by
  unfold piPlus piMinus clearedPlus clearedMinus
  have h1 :
      q • (δi • (T + qi • (1 : A))) - qi • (δi • (q • (1 : A) - T)) =
        (q * δi + qi * δi) • T + (q * (δi * qi) - qi * (δi * q)) • (1 : A) := by
    simp only [smul_add, smul_sub, smul_smul, add_smul, sub_smul]
    abel
  have hsum : q * δi + qi * δi = 1 := by linear_combination hδ
  have hzero : q * (δi * qi) - qi * (δi * q) = 0 := by ring
  rw [h1, hsum, hzero, one_smul, zero_smul, add_zero]

/-- **Eigenvalue `+q` on `π₊`:** `T * π₊ = q • π₊`. -/
theorem hecke_mul_piPlus {q qi δi : R} (hq : q * qi = 1) (hδ : (q + qi) * δi = 1)
    {T : A} (hT : IsHeckeGen q qi T) :
    T * piPlus qi δi T = q • piPlus qi δi T := by
  conv_lhs => arg 1; rw [hecke_spectral_decomp hδ T]
  rw [sub_mul, smul_mul_assoc, smul_mul_assoc, piPlus_idem hq hδ hT, piMinus_mul_piPlus hT,
    smul_zero, sub_zero]

/-- **Eigenvalue `-q⁻¹` on `π₋`:** `T * π₋ = (-q⁻¹) • π₋`. -/
theorem hecke_mul_piMinus {q qi δi : R} (hq : q * qi = 1) (hδ : (q + qi) * δi = 1)
    {T : A} (hT : IsHeckeGen q qi T) :
    T * piMinus q δi T = (-qi) • piMinus q δi T := by
  conv_lhs => arg 1; rw [hecke_spectral_decomp hδ T]
  rw [sub_mul, smul_mul_assoc, smul_mul_assoc, piPlus_mul_piMinus hq hT, piMinus_idem hδ hT,
    smul_zero, zero_sub, neg_smul]

end HeckeProjectors

section MarkovWeights

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- An additive, `R`-homogeneous functional respects subtraction. -/
private theorem tau_sub (τ : A → R) (hadd : ∀ x y, τ (x + y) = τ x + τ y)
    (hsmul : ∀ (r : R) x, τ (r • x) = r * τ x) (x y : A) : τ (x - y) = τ x - τ y := by
  have hneg : τ (-y) = -τ y := by simpa using hsmul (-1) y
  rw [sub_eq_add_neg, hadd, hneg, sub_eq_add_neg]

/-- Channel weights `μ₊ = τ(π₊)` and `μ₋ = τ(π₋)` under any trace `τ : A → R` (additivity and
`R`-homogeneity are hypotheses of the theorems below). -/
def muPlus (τ : A → R) (qi δi : R) (T : A) : R :=
  τ (piPlus qi δi T)

def muMinus (τ : A → R) (q δi : R) (T : A) : R :=
  τ (piMinus q δi T)

/-- **Markov channel weights sum to `1`:** `μ₊ + μ₋ = 1`. -/
theorem markov_weights_sum (τ : A → R) (hadd : ∀ x y, τ (x + y) = τ x + τ y) (h1 : τ 1 = 1)
    {q qi δi : R} (hδ : (q + qi) * δi = 1) (T : A) :
    muPlus τ qi δi T + muMinus τ q δi T = 1 := by
  unfold muPlus muMinus
  rw [← hadd, piPlus_add_piMinus hδ T, h1]

/-- **Explicit Markov channel weights:** `μ₊ = δ⁻¹ (z + q⁻¹)` and `μ₋ = δ⁻¹ (q - z)`. -/
theorem markov_weights_explicit (τ : A → R) (hadd : ∀ x y, τ (x + y) = τ x + τ y)
    (hsmul : ∀ (r : R) x, τ (r • x) = r * τ x) (h1 : τ 1 = 1) {T : A} {z : R} (hz : τ T = z)
    (q qi δi : R) :
    muPlus τ qi δi T = δi * (z + qi) ∧ muMinus τ q δi T = δi * (q - z) := by
  have hsub := tau_sub τ hadd hsmul
  constructor
  · unfold muPlus piPlus clearedPlus
    simp only [hsmul, hadd, hz, h1, mul_one]
  · unfold muMinus piMinus clearedMinus
    simp only [hsmul, hsub, hz, h1, mul_one]

/-- **Spectral trace identity:** `z = q μ₊ - q⁻¹ μ₋`. -/
theorem markov_trace_from_weights (τ : A → R) (hadd : ∀ x y, τ (x + y) = τ x + τ y)
    (hsmul : ∀ (r : R) x, τ (r • x) = r * τ x) {T : A} {z : R} (hz : τ T = z)
    {q qi δi : R} (hδ : (q + qi) * δi = 1) :
    z = q * muPlus τ qi δi T - qi * muMinus τ q δi T := by
  unfold muPlus muMinus
  have h := congrArg τ (hecke_spectral_decomp hδ T)
  rw [hz, tau_sub τ hadd hsmul, hsmul, hsmul] at h
  exact h

/-- **Ocneanu–Jones Markov weights (`z = q² δ⁻¹ = q³ / (q² + 1)`):** cleared of denominators,
`(q + q⁻¹)² μ₊ = [3]_q = q² + 1 + q⁻²` and `(q + q⁻¹)² μ₋ = 1`. -/
theorem ocneanu_jones_weights_cleared (τ : A → R) (hadd : ∀ x y, τ (x + y) = τ x + τ y)
    (hsmul : ∀ (r : R) x, τ (r • x) = r * τ x) (h1 : τ 1 = 1)
    {q qi δi : R} (hq : q * qi = 1) (hδ : (q + qi) * δi = 1)
    {T : A} (hz : τ T = q ^ 2 * δi) :
    (q + qi) ^ 2 * muPlus τ qi δi T = q ^ 2 + 1 + qi ^ 2 ∧
      (q + qi) ^ 2 * muMinus τ q δi T = 1 := by
  obtain ⟨hp, hm⟩ := markov_weights_explicit τ hadd hsmul h1 hz q qi δi
  constructor
  · rw [hp]
    calc
      (q + qi) ^ 2 * (δi * (q ^ 2 * δi + qi))
          = ((q + qi) * δi) ^ 2 * q ^ 2 + ((q + qi) * δi) * (q * qi + qi ^ 2) := by ring
      _ = 1 ^ 2 * q ^ 2 + 1 * (1 + qi ^ 2) := by rw [hδ, hq]
      _ = q ^ 2 + 1 + qi ^ 2 := by ring
  · rw [hm]
    calc
      (q + qi) ^ 2 * (δi * (q - q ^ 2 * δi))
          = ((q + qi) * δi) * (q ^ 2 + q * qi) - ((q + qi) * δi) ^ 2 * q ^ 2 := by ring
      _ = 1 * (q ^ 2 + 1) - 1 ^ 2 * q ^ 2 := by rw [hδ, hq]
      _ = 1 := by ring

end MarkovWeights

section MirrorIsospinSymmetry

variable {R : Type*} [CommRing R]

/-- Strong binding energy of a 3-nucleon state with `nNN` `nn` pairs, `nPP` `pp` pairs, and
`nPN` `pn` pairs under state-keyed pair energies `(eNN, ePP, ePN)`. -/
def strongEnergy3 (nNN nPP nPN : ℕ) (eNN ePP ePN : R) : R :=
  (nNN : R) * eNN + (nPP : R) * ePP + (nPN : R) * ePN

/-- Total binding energy `B = E_strong - E_coul`. -/
def totalBinding (eStrong eCoul : R) : R :=
  eStrong - eCoul

/-- **Exact mirror-nucleus strong charge symmetry for $({}^3\mathrm{H}, {}^3\mathrm{He})$:**
`³H` (`pnn`: 1 `nn`, 0 `pp`, 2 `pn` pairs) and `³He` (`ppn`: 0 `nn`, 1 `pp`, 2 `pn` pairs) have
identical state-keyed strong energies whenever isospin charge symmetry equates the `T = 1`
like-nucleon pair energies (`eNN = ePP`). -/
theorem triton_he3_strong_eq (eNN ePP ePN : R) (hCS : eNN = ePP) :
    strongEnergy3 1 0 2 eNN ePP ePN = strongEnergy3 0 1 2 eNN ePP ePN := by
  unfold strongEnergy3
  rw [hCS]
  ring

/-- **Pure-Coulomb mirror binding difference:** with `E_coul(³H) = 0` (0 `pp` pairs) and
`E_coul(³He) = eCoulPP` (1 `pp` pair), under charge symmetry `eNN = ePP` we have
`B(³H) - B(³He) = eCoulPP` identically over any commutative ring `R`. -/
theorem triton_he3_binding_diff_pure_coulomb (eNN ePP ePN eCoulPP : R) (hCS : eNN = ePP) :
    totalBinding (strongEnergy3 1 0 2 eNN ePP ePN) 0 -
      totalBinding (strongEnergy3 0 1 2 eNN ePP ePN) eCoulPP = eCoulPP := by
  unfold totalBinding
  rw [triton_he3_strong_eq eNN ePP ePN hCS]
  ring

end MirrorIsospinSymmetry

end QOU.Nuclear.StateKeyedHeckeProjectors
