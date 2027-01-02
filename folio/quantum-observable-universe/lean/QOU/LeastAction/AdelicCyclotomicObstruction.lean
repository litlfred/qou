import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Monoid.WithTop
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# QOU.LeastAction.AdelicCyclotomicObstruction — exact algebraic refutation & cone classification for `conj:adelic-least-action` (`qou-0fgy`)

Pure `[CommRing R]` / `[Ring A]` algebraic characterization of `conj:adelic-least-action`
at the finite cyclotomic places `Φ_n(q)` (following `#21642`, `#21648`, `#21652`, bean `qou-0fgy`).
No `[Field K]`, no fractions, no floats, no `sorry`, standard axioms only.

## Main Results

1. **Positive-cone cyclotomic obstructions** (`Section 1`):
   - `PositiveCone.not_mem_of_geomSum_eq_zero`: no positive cone `C` (closed under `+`, `*`,
     with `0 ∉ C`) in any commutative ring contains a nontrivial root of unity `ζ` with
     `1 + ζ + … + ζ^(d-1) = 0`.
   - `PositiveCone.shifted_obstruction_opposite`, `PositiveCone.shifted_obstruction_quarter`,
     and `PositiveCone.phi4_mixed_parity_impossible`:
     in any commutative ring with `i² = -1` (the `Φ_4` residue ring `ℚ(i)`), two nonzero
     positive-integer multiples `r • i^p`, `s • i^q` CANNOT lie in a common shifted positive cone
     `u • C` (`u` regular) whenever `p ≢ q (mod 4)`. This algebraically explains why every
     separating set `S(n, c)` in `#21652` was cancelling at `Φ_4`.
   - `negNat_mem_neg_posCone`: conversely, every family of strictly negative integers
     lies in the single shifted cone `(-1) • C_pos` in every strictly ordered commutative ring
     (and hence in `ℚ(i)` and `ℚ(ζ_8)` via `ℚ ↪ ℚ(ζ_n)`).

2. **Exact 3-strand Hecke–Markov trace for `(T₁ T₂)^k`** (`Section 2`):
   - In ANY `R`-algebra `A` carrying `H₃(R, q)` generators `T₁, T₂` (`T_i² = (q - u) T_i + 1`,
     `T₁ T₂ T₁ = T₂ T₁ T₂`, `q * u = 1`) and ANY `R`-linear Markov trace `τ : A →ₗ[R] R` with
     `τ 1 = 1`, `τ T₁ = τ T₂ = z`, `τ (T₁ T₂) = τ (T₂ T₁) = z²`, `τ (T₁ T₂ T₁) = (q - u) z² + z`,
     and `(q² + 1) z = q³`:
     - `Hecke3Data.X_cubic_recurrence_eq_E111`: with `X = T₁ T₂` and the `(1,1,1)` antisymmetriser
       `E₁₁₁ = q³ - q² T₁ - q² T₂ + q T₁ T₂ + q T₂ T₁ - T₁ T₂ T₁`,
       `X³ - (q² - 1) X² - (q² - 1) X - q² = (u³ - u) • E₁₁₁` and `X^k * E₁₁₁ = u^(2k) • E₁₁₁`.
     - `MarkovTrace3Data.trace_E111_vanishes`: `(q² + 1)² * τ E₁₁₁ = 0`.
     - `MarkovTrace3Data.trace_X_pow`: for EVERY `k : ℕ`,
       `(q² + 1)² * τ ((T₁ T₂)^k) = q^(2k + 4) + q^(2k) + c_k * q²`,
       where `c_k = 2` if `3 ∣ k` and `-1` otherwise.

3. **Exact `Φ_4(q) = q² + 1` non-cancelling refutation on central pure positive 3-braids** (`Section 3`):
   - For the positive pure 3-braid full-twist family `Δ^(2r) = (σ₁ σ₂)^(3r)`:
     - Odd powers `r = 2j + 1` (`delta_odd_mod_phi4`):
       `(q² + 1)² * τ(Δ^(2(2j+1))) ≡ -4 (mod q² + 1)`, so `v_{Φ_4} = -2`, `a_{Φ_4} = +2`,
       initial coefficient `-4`.
     - Even powers `r = 2m` (`delta_even_mod_phi4_sq`):
       `(q² + 1)² * τ(Δ^(4m)) = (q² + 1) * (-(12m) + (q² + 1) * Q_m)`, so `v_{Φ_4} = -1`,
       `a_{Φ_4} = +1`, initial coefficient `-12m`.
   - `phi4_adelic_least_action_refuted` & `phi4_adelic_least_action_refuted_family`:
     for EVERY additive ring valuation `v : RingPlace R` normalised at `q² + 1` (`v(q² + 1) = 1`,
     `v(4) = 0`, `v(12m) = 0`, `0 ≤ v q`, `0 ≤ v n` for `n : ℤ`), `v(τ Δ²) = -2 < -1 = v(τ Δ^(4m))`,
     so `¬ (v(τ Δ^(4m)) ≤ v(τ Δ²))`, while ALL initial coefficients `-4, -12m` lie in the
     single shifted positive cone `(-1) • ℚ_{>0}`. Thus `conj:adelic-least-action` fails at `Φ_4`
     on the strictly non-cancelling positive pure 3-braid set `F_M = {Δ^(2r) | 1 ≤ r ≤ M}` (`M ≥ 2`).

4. **Exact `Φ_8(q) = q⁴ + 1` non-cancelling refutation & `Φ_1, Φ_2` universal triviality** (`Section 4`):
   - `MarkovTrace3Data.trace_T1_sq`: `(q² + 1) * τ(T₁²) = q⁴ + 1`.
   - `MarkovTrace3Data.trace_T1_pow_four`: `q² * (q² + 1) * (τ(T₁⁴) + 1) = (q⁴ + 1)²`.
   - `phi4_pow_four_mod_phi8`: `(q² + 1)⁴ = -4 + (q⁴ + 1) * (q⁴ + 4q² + 5)`.
   - `phi8_adelic_least_action_refuted`: on the pure positive 8-braid pair `{σ₁⁴, σ₁²σ₃²σ₅²σ₇²}`,
     `v_{Φ_8}(τ(σ₁⁴)) = 0 < 4 = v_{Φ_8}(τ(σ₁²)⁴)` with both initial coefficients (`-1` and `-1/4`)
     lying in `(-1) • ℚ_{>0}` — strictly non-cancelling and strictly refuting `conj:adelic-least-action` at `Φ_8`.
   - `phi1_hecke_specialization` & `phi2_hecke_specialization`: at `q = ±1` (`Φ_1, Φ_2`),
     `h = q - u = 0`, `T_i² = 1`, and `2 z = ±1`, so the Markov trace specialises to `(±1/2)^(n - c(π))`
     (a unit for every braid word, making `Φ_1` and `Φ_2` universally uninformative).
-/

set_option autoImplicit false

namespace QOU.LeastAction.AdelicCyclotomicObstruction

/-! ## Section 1: Positive cones and cyclotomic obstructions over `[CommRing R]` -/

/-- A positive cone in a commutative ring `R`: closed under `+` and `*`, and excluding `0`
(the exact hypothesis of `conj:adelic-least-action`). -/
structure PositiveCone (R : Type*) [CommRing R] where
  carrier : Set R
  add_mem : ∀ {a b}, a ∈ carrier → b ∈ carrier → a + b ∈ carrier
  mul_mem : ∀ {a b}, a ∈ carrier → b ∈ carrier → a * b ∈ carrier
  zero_not_mem : (0 : R) ∉ carrier

/-- Positive natural scalar multiplication preserves any positive cone. -/
theorem PositiveCone.nsmul_mem {R : Type*} [CommRing R] (C : PositiveCone R)
    {a : R} (ha : a ∈ C.carrier) : ∀ {n : ℕ}, 0 < n → (n : R) * a ∈ C.carrier
  | 0, h => absurd h (Nat.lt_irrefl 0)
  | 1, _ => by simpa using ha
  | n + 2, _ => by
      have ih : ((n + 1 : ℕ) : R) * a ∈ C.carrier := C.nsmul_mem ha (Nat.succ_pos n)
      have hsum : ((n + 2 : ℕ) : R) * a = ((n + 1 : ℕ) : R) * a + a := by
        push_cast; ring
      rw [hsum]
      exact C.add_mem ih ha

/-- Positive powers preserve any positive cone. -/
theorem PositiveCone.pow_mem {R : Type*} [CommRing R] (C : PositiveCone R)
    {a : R} (ha : a ∈ C.carrier) : ∀ {n : ℕ}, 0 < n → a ^ n ∈ C.carrier
  | 0, h => absurd h (Nat.lt_irrefl 0)
  | 1, _ => by simpa using ha
  | n + 2, _ => by
      rw [pow_succ]
      exact C.mul_mem (C.pow_mem ha (Nat.succ_pos n)) ha

/-- Recursive geometric sum `geomSum ζ d = 1 + ζ + … + ζ^(d-1)` (for `d ≥ 1`). -/
def geomSum {R : Type*} [CommRing R] (ζ : R) : ℕ → R
  | 0 => 0
  | d + 1 => geomSum ζ d + ζ ^ d

theorem PositiveCone.geomSum_shift_mem {R : Type*} [CommRing R] (C : PositiveCone R)
    {ζ : R} (hζ : ζ ∈ C.carrier) : ∀ {d : ℕ}, 0 < d → ζ * geomSum ζ d ∈ C.carrier
  | 0, h => absurd h (Nat.lt_irrefl 0)
  | 1, _ => by
      simpa [geomSum] using hζ
  | d + 2, _ => by
      have ih := C.geomSum_shift_mem hζ (Nat.succ_pos d)
      have hpow : ζ * ζ ^ (d + 1) ∈ C.carrier := by
        rw [← pow_succ']
        exact C.pow_mem hζ (Nat.succ_pos (d + 1))
      have heq : ζ * geomSum ζ (d + 2) = ζ * geomSum ζ (d + 1) + ζ * ζ ^ (d + 1) := by
        simp [geomSum, mul_add]
      rw [heq]
      exact C.add_mem ih hpow

/-- **No nontrivial root of unity lies in a positive cone.** If `1 + ζ + … + ζ^(d-1) = 0`
(`d ≥ 1`), then `ζ ∉ C` for every positive cone `C` in `R`. -/
theorem PositiveCone.not_mem_of_geomSum_eq_zero {R : Type*} [CommRing R]
    (C : PositiveCone R) {ζ : R} {d : ℕ} (hd : 0 < d) (hsum : geomSum ζ d = 0) :
    ζ ∉ C.carrier := by
  intro hζ
  have hmem := C.geomSum_shift_mem hζ hd
  rw [hsum, mul_zero] at hmem
  exact C.zero_not_mem hmem

/-- **Opposite-sign cone obstruction:** if `a = u * x` and `b = u * y` lie in a common shifted
cone `u • C` (`u` regular) and `s * a + r * b = 0` for positive naturals `r, s`, contradiction. -/
theorem PositiveCone.shifted_obstruction_opposite {R : Type*} [CommRing R]
    (C : PositiveCone R) {u a b x y : R}
    (hreg : ∀ t : R, u * t = 0 → t = 0)
    (hx : x ∈ C.carrier) (hy : y ∈ C.carrier)
    (ha : a = u * x) (hb : b = u * y)
    {r s : ℕ} (hr : 0 < r) (hs : 0 < s)
    (hzero : (s : R) * a + (r : R) * b = 0) : False := by
  have h1 : u * ((s : R) * x + (r : R) * y) = 0 := by
    calc u * ((s : R) * x + (r : R) * y)
        = (s : R) * (u * x) + (r : R) * (u * y) := by ring
      _ = (s : R) * a + (r : R) * b := by rw [← ha, ← hb]
      _ = 0 := hzero
  have h2 : (s : R) * x + (r : R) * y = 0 := hreg _ h1
  have hmem : (s : R) * x + (r : R) * y ∈ C.carrier :=
    C.add_mem (C.nsmul_mem hx hs) (C.nsmul_mem hy hr)
  rw [h2] at hmem
  exact C.zero_not_mem hmem

/-- **Quarter-turn (`i² = -1`) cone obstruction at `Φ_4`:** if `a = u * x` and `b = u * y`
lie in a common shifted cone `u • C` (`u` regular) and `s² * a² + r² * b² = 0` for positive
naturals `r, s`, contradiction. -/
theorem PositiveCone.shifted_obstruction_quarter {R : Type*} [CommRing R]
    (C : PositiveCone R) {u a b x y : R}
    (hreg : ∀ t : R, u * t = 0 → t = 0)
    (hx : x ∈ C.carrier) (hy : y ∈ C.carrier)
    (ha : a = u * x) (hb : b = u * y)
    {r s : ℕ} (hr : 0 < r) (hs : 0 < s)
    (hsq : (s : R) ^ 2 * a ^ 2 + (r : R) ^ 2 * b ^ 2 = 0) : False := by
  have h1 : u * (u * (((s * s : ℕ) : R) * (x * x) + ((r * r : ℕ) : R) * (y * y))) = 0 := by
    calc u * (u * (((s * s : ℕ) : R) * (x * x) + ((r * r : ℕ) : R) * (y * y)))
        = (s : R) ^ 2 * (u * x) ^ 2 + (r : R) ^ 2 * (u * y) ^ 2 := by push_cast; ring
      _ = (s : R) ^ 2 * a ^ 2 + (r : R) ^ 2 * b ^ 2 := by rw [← ha, ← hb]
      _ = 0 := hsq
  have h2 : ((s * s : ℕ) : R) * (x * x) + ((r * r : ℕ) : R) * (y * y) = 0 :=
    hreg _ (hreg _ h1)
  have hmem : ((s * s : ℕ) : R) * (x * x) + ((r * r : ℕ) : R) * (y * y) ∈ C.carrier :=
    C.add_mem (C.nsmul_mem (C.mul_mem hx hx) (Nat.mul_pos hs hs))
              (C.nsmul_mem (C.mul_mem hy hy) (Nat.mul_pos hr hr))
  rw [h2] at hmem
  exact C.zero_not_mem hmem

/-- Specialization to explicit `i² = -1` phases `a = r * i^(2p)`, `b = s * i^(2q + 1)`
(opposite phase parity): no common shifted positive cone `u • C` exists. -/
theorem PositiveCone.phi4_mixed_parity_impossible {R : Type*} [CommRing R]
    (C : PositiveCone R) {i u x y : R} (hi : i ^ 2 = -1)
    (hreg : ∀ t : R, u * t = 0 → t = 0)
    (hx : x ∈ C.carrier) (hy : y ∈ C.carrier)
    {r s p q : ℕ} (hr : 0 < r) (hs : 0 < s)
    (ha : (r : R) * i ^ (2 * p) = u * x)
    (hb : (s : R) * i ^ (2 * q + 1) = u * y) : False := by
  have hi4 : i ^ 4 = 1 := by
    calc i ^ 4 = (i ^ 2) ^ 2 := by ring
      _ = (-1) ^ 2 := by rw [hi]
      _ = 1 := by ring
  have hsq_a : ((r : R) * i ^ (2 * p)) ^ 2 = (r : R) ^ 2 := by
    calc ((r : R) * i ^ (2 * p)) ^ 2
        = (r : R) ^ 2 * (i ^ 4) ^ p := by ring
      _ = (r : R) ^ 2 * 1 ^ p := by rw [hi4]
      _ = (r : R) ^ 2 := by simp
  have hsq_b : ((s : R) * i ^ (2 * q + 1)) ^ 2 = -((s : R) ^ 2) := by
    calc ((s : R) * i ^ (2 * q + 1)) ^ 2
        = (s : R) ^ 2 * (i ^ 4) ^ q * i ^ 2 := by ring
      _ = (s : R) ^ 2 * 1 ^ q * (-1) := by rw [hi4, hi]
      _ = -((s : R) ^ 2) := by simp
  have hsq : (s : R) ^ 2 * ((r : R) * i ^ (2 * p)) ^ 2 +
      (r : R) ^ 2 * ((s : R) * i ^ (2 * q + 1)) ^ 2 = 0 := by
    rw [hsq_a, hsq_b]; ring
  exact C.shifted_obstruction_quarter hreg hx hy ha hb hr hs hsq

/-- Positive cone witness in any strictly ordered commutative ring: `{x | 0 < x}` is a
`PositiveCone`, and every strictly negative natural `-n` (`n > 0`) lies in `(-1) • C_pos`. -/
def posConeOfOrdered (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] :
    PositiveCone K where
  carrier := {x : K | 0 < x}
  add_mem := fun ha hb => add_pos ha hb
  mul_mem := fun ha hb => mul_pos ha hb
  zero_not_mem := lt_irrefl (0 : K)

theorem negNat_mem_neg_posCone {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {n : ℕ} (hn : 0 < n) :
    ∃ x ∈ (posConeOfOrdered K).carrier, -((n : K)) = (-1 : K) * x :=
  ⟨(n : K), Nat.cast_pos.mpr hn, by ring⟩

/-! ## Section 2: Exact 3-strand Hecke–Markov trace for `(T₁ T₂)^k` over `[CommRing R]` -/

section HeckeThreeStrand

variable {R : Type*} [CommRing R]
variable {A : Type*} [Ring A] [Algebra R A]

/-- Abstract 3-strand Hecke algebra relations over `[CommRing R]` with `q * u = 1`
and `h = q - u`: `T_i² = (q - u) T_i + 1` and `T₁ T₂ T₁ = T₂ T₁ T₂`. -/
structure Hecke3Data (R : Type*) [CommRing R] (A : Type*) [Ring A] [Algebra R A] where
  q : R
  u : R
  qu : q * u = 1
  T1 : A
  T2 : A
  T1_sq : T1 * T1 = (q - u) • T1 + 1
  T2_sq : T2 * T2 = (q - u) • T2 + 1
  braid : T1 * T2 * T1 = T2 * T1 * T2

namespace Hecke3Data

/-- The `(1,1,1)` antisymmetriser element
`E₁₁₁ = q³ - q² T₁ - q² T₂ + q T₁ T₂ + q T₂ T₁ - T₁ T₂ T₁`. -/
def E111 (H : Hecke3Data R A) : A :=
  H.q ^ 3 • (1 : A) - H.q ^ 2 • H.T1 - H.q ^ 2 • H.T2 +
  H.q • (H.T1 * H.T2) + H.q • (H.T2 * H.T1) - H.T1 * H.T2 * H.T1

/-- The Coxeter element `X = T₁ T₂` (whose cube `X³ = (T₁ T₂)³ = Δ²` is the full twist). -/
def X (H : Hecke3Data R A) : A := H.T1 * H.T2

/-- `T₁ * E₁₁₁ = (-u) • E₁₁₁` over any `[CommRing R]` and `R`-algebra `A`. -/
theorem T1_mul_E111 (H : Hecke3Data R A) : H.T1 * H.E111 = (-H.u) • H.E111 := by
  unfold E111
  have h1 : H.T1 * (H.T1 * H.T2) = (H.q - H.u) • (H.T1 * H.T2) + H.T2 := by
    calc H.T1 * (H.T1 * H.T2) = (H.T1 * H.T1) * H.T2 := by rw [mul_assoc]
      _ = ((H.q - H.u) • H.T1 + 1) * H.T2 := by rw [H.T1_sq]
      _ = (H.q - H.u) • (H.T1 * H.T2) + H.T2 := by
            rw [add_mul, Algebra.smul_mul_assoc, one_mul]
  have h2 : H.T1 * (H.T1 * H.T2 * H.T1) = (H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T2 * H.T1 := by
    calc H.T1 * (H.T1 * H.T2 * H.T1) = (H.T1 * H.T1) * (H.T2 * H.T1) := by noncomm_ring
      _ = ((H.q - H.u) • H.T1 + 1) * (H.T2 * H.T1) := by rw [H.T1_sq]
      _ = (H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T2 * H.T1 := by
            rw [add_mul, Algebra.smul_mul_assoc, one_mul, mul_assoc]
  calc H.T1 * (H.q ^ 3 • (1 : A) - H.q ^ 2 • H.T1 - H.q ^ 2 • H.T2 +
          H.q • (H.T1 * H.T2) + H.q • (H.T2 * H.T1) - H.T1 * H.T2 * H.T1)
      = H.q ^ 3 • H.T1 - H.q ^ 2 • (H.T1 * H.T1) - H.q ^ 2 • (H.T1 * H.T2) +
        H.q • (H.T1 * (H.T1 * H.T2)) + H.q • (H.T1 * H.T2 * H.T1) -
        H.T1 * (H.T1 * H.T2 * H.T1) := by
          simp only [mul_sub, mul_add, Algebra.mul_smul_comm, mul_one, mul_assoc]
    _ = H.q ^ 3 • H.T1 - H.q ^ 2 • ((H.q - H.u) • H.T1 + 1) - H.q ^ 2 • (H.T1 * H.T2) +
        H.q • ((H.q - H.u) • (H.T1 * H.T2) + H.T2) + H.q • (H.T1 * H.T2 * H.T1) -
        ((H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T2 * H.T1) := by
          rw [H.T1_sq, h1, h2]
    _ = (-H.q ^ 2) • (1 : A) +
        (H.q ^ 3 - H.q ^ 2 * (H.q - H.u)) • H.T1 +
        H.q • H.T2 +
        (H.q * (H.q - H.u) - H.q ^ 2) • (H.T1 * H.T2) +
        (-1 : R) • (H.T2 * H.T1) +
        (H.q - (H.q - H.u)) • (H.T1 * H.T2 * H.T1) := by
          simp only [smul_add, smul_sub, sub_smul, smul_smul, neg_smul, one_smul, mul_sub]
          abel
    _ = (-H.u * H.q ^ 3) • (1 : A) - (-H.u * H.q ^ 2) • H.T1 - (-H.u * H.q ^ 2) • H.T2 +
        (-H.u * H.q) • (H.T1 * H.T2) + (-H.u * H.q) • (H.T2 * H.T1) -
        (-H.u) • (H.T1 * H.T2 * H.T1) := by
          have c1 : -H.q ^ 2 = -H.u * H.q ^ 3 := by linear_combination H.q ^ 2 * H.qu
          have c2 : H.q ^ 3 - H.q ^ 2 * (H.q - H.u) = -(-H.u * H.q ^ 2) := by ring
          have c3 : H.q = -(-H.u * H.q ^ 2) := by linear_combination -H.q * H.qu
          have c4 : H.q * (H.q - H.u) - H.q ^ 2 = -H.u * H.q := by ring
          have c5 : (-1 : R) = -H.u * H.q := by linear_combination H.qu
          have c6 : H.q - (H.q - H.u) = -(-H.u) := by ring
          have hT2 : H.q • H.T2 = (-(-H.u * H.q ^ 2)) • H.T2 := congrArg (· • H.T2) c3
          rw [c2, c4, c6, c1, c5, hT2]
          simp only [neg_smul]
          abel
    _ = (-H.u) • (H.q ^ 3 • (1 : A) - H.q ^ 2 • H.T1 - H.q ^ 2 • H.T2 +
          H.q • (H.T1 * H.T2) + H.q • (H.T2 * H.T1) - H.T1 * H.T2 * H.T1) := by
          simp only [smul_sub, smul_add, smul_smul]

/-- `T₂ * E₁₁₁ = (-u) • E₁₁₁` over any `[CommRing R]` and `R`-algebra `A`. -/
theorem T2_mul_E111 (H : Hecke3Data R A) : H.T2 * H.E111 = (-H.u) • H.E111 := by
  unfold E111
  have h1 : H.T2 * (H.T2 * H.T1) = (H.q - H.u) • (H.T2 * H.T1) + H.T1 := by
    calc H.T2 * (H.T2 * H.T1) = (H.T2 * H.T2) * H.T1 := by rw [mul_assoc]
      _ = ((H.q - H.u) • H.T2 + 1) * H.T1 := by rw [H.T2_sq]
      _ = (H.q - H.u) • (H.T2 * H.T1) + H.T1 := by
            rw [add_mul, Algebra.smul_mul_assoc, one_mul]
  have h2 : H.T2 * (H.T1 * H.T2 * H.T1) = (H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T1 * H.T2 := by
    calc H.T2 * (H.T1 * H.T2 * H.T1) = H.T2 * (H.T2 * H.T1 * H.T2) := by rw [H.braid]
      _ = (H.T2 * H.T2) * (H.T1 * H.T2) := by noncomm_ring
      _ = ((H.q - H.u) • H.T2 + 1) * (H.T1 * H.T2) := by rw [H.T2_sq]
      _ = (H.q - H.u) • (H.T2 * H.T1 * H.T2) + H.T1 * H.T2 := by
            rw [add_mul, Algebra.smul_mul_assoc, one_mul, mul_assoc]
      _ = (H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T1 * H.T2 := by rw [← H.braid]
  calc H.T2 * (H.q ^ 3 • (1 : A) - H.q ^ 2 • H.T1 - H.q ^ 2 • H.T2 +
          H.q • (H.T1 * H.T2) + H.q • (H.T2 * H.T1) - H.T1 * H.T2 * H.T1)
      = H.q ^ 3 • H.T2 - H.q ^ 2 • (H.T2 * H.T1) - H.q ^ 2 • (H.T2 * H.T2) +
        H.q • (H.T2 * H.T1 * H.T2) + H.q • (H.T2 * (H.T2 * H.T1)) -
        H.T2 * (H.T1 * H.T2 * H.T1) := by
          simp only [mul_sub, mul_add, Algebra.mul_smul_comm, mul_one, mul_assoc]
    _ = H.q ^ 3 • H.T2 - H.q ^ 2 • (H.T2 * H.T1) - H.q ^ 2 • ((H.q - H.u) • H.T2 + 1) +
        H.q • (H.T1 * H.T2 * H.T1) + H.q • ((H.q - H.u) • (H.T2 * H.T1) + H.T1) -
        ((H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T1 * H.T2) := by
          rw [H.T2_sq, ← H.braid, h1, h2]
    _ = (-H.q ^ 2) • (1 : A) +
        H.q • H.T1 +
        (H.q ^ 3 - H.q ^ 2 * (H.q - H.u)) • H.T2 +
        (-1 : R) • (H.T1 * H.T2) +
        (H.q * (H.q - H.u) - H.q ^ 2) • (H.T2 * H.T1) +
        (H.q - (H.q - H.u)) • (H.T1 * H.T2 * H.T1) := by
          simp only [smul_add, smul_sub, sub_smul, smul_smul, neg_smul, one_smul, mul_sub]
          abel
    _ = (-H.u * H.q ^ 3) • (1 : A) - (-H.u * H.q ^ 2) • H.T1 - (-H.u * H.q ^ 2) • H.T2 +
        (-H.u * H.q) • (H.T1 * H.T2) + (-H.u * H.q) • (H.T2 * H.T1) -
        (-H.u) • (H.T1 * H.T2 * H.T1) := by
          have c1 : -H.q ^ 2 = -H.u * H.q ^ 3 := by linear_combination H.q ^ 2 * H.qu
          have c2 : H.q ^ 3 - H.q ^ 2 * (H.q - H.u) = -(-H.u * H.q ^ 2) := by ring
          have c3 : H.q = -(-H.u * H.q ^ 2) := by linear_combination -H.q * H.qu
          have c4 : H.q * (H.q - H.u) - H.q ^ 2 = -H.u * H.q := by ring
          have c5 : (-1 : R) = -H.u * H.q := by linear_combination H.qu
          have c6 : H.q - (H.q - H.u) = -(-H.u) := by ring
          have hT1 : H.q • H.T1 = (-(-H.u * H.q ^ 2)) • H.T1 := congrArg (· • H.T1) c3
          rw [c2, c4, c6, c1, c5, hT1]
          simp only [neg_smul]
          abel
    _ = (-H.u) • (H.q ^ 3 • (1 : A) - H.q ^ 2 • H.T1 - H.q ^ 2 • H.T2 +
          H.q • (H.T1 * H.T2) + H.q • (H.T2 * H.T1) - H.T1 * H.T2 * H.T1) := by
          simp only [smul_sub, smul_add, smul_smul]

/-- `X^k * E₁₁₁ = u^(2k) • E₁₁₁` for every `k : ℕ`. -/
theorem X_pow_mul_E111 (H : Hecke3Data R A) : ∀ k : ℕ, H.X ^ k * H.E111 = H.u ^ (2 * k) • H.E111
  | 0 => by simp
  | k + 1 => by
      calc H.X ^ (k + 1) * H.E111
          = H.X * (H.X ^ k * H.E111) := by rw [pow_succ', mul_assoc]
        _ = H.X * (H.u ^ (2 * k) • H.E111) := by rw [H.X_pow_mul_E111 k]
        _ = H.u ^ (2 * k) • (H.T1 * (H.T2 * H.E111)) := by
              rw [Algebra.mul_smul_comm]; unfold X; rw [mul_assoc]
        _ = H.u ^ (2 * k) • (H.T1 * ((-H.u) • H.E111)) := by rw [H.T2_mul_E111]
        _ = H.u ^ (2 * k) • ((-H.u) • ((-H.u) • H.E111)) := by
              rw [Algebra.mul_smul_comm, H.T1_mul_E111]
        _ = H.u ^ (2 * (k + 1)) • H.E111 := by
              simp only [smul_smul]; congr 1; ring

/-- Exact reduction of `X² = (T₁ T₂)²` into the 6-basis `{1, T₁, T₂, T₁ T₂, T₂ T₁, T₁ T₂ T₁}`. -/
theorem X_sq_eq (H : Hecke3Data R A) :
    H.X ^ 2 = (H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T2 * H.T1 := by
  unfold X
  calc (H.T1 * H.T2) ^ 2
      = (H.T1 * H.T2 * H.T1) * H.T2 := by noncomm_ring
    _ = (H.T2 * H.T1 * H.T2) * H.T2 := by rw [H.braid]
    _ = (H.T2 * H.T1) * (H.T2 * H.T2) := by noncomm_ring
    _ = (H.T2 * H.T1) * ((H.q - H.u) • H.T2 + 1) := by rw [H.T2_sq]
    _ = (H.q - H.u) • (H.T2 * H.T1 * H.T2) + H.T2 * H.T1 := by
          rw [mul_add, Algebra.mul_smul_comm, mul_one, mul_assoc]
    _ = (H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T2 * H.T1 := by rw [← H.braid]

/-- Exact reduction of `X³ = (T₁ T₂)³ = Δ²` into the 6-basis of `H₃(R, q)`:
`X³ = ((q - u)³ + (q - u)) T₁T₂T₁ + (q - u)² T₁T₂ + (q - u)² T₂T₁ + (q - u) T₁ + (q - u) T₂ + 1`. -/
theorem X_cube_eq (H : Hecke3Data R A) :
    H.X ^ 3 = ((H.q - H.u) ^ 3 + (H.q - H.u)) • (H.T1 * H.T2 * H.T1) +
              (H.q - H.u) ^ 2 • (H.T1 * H.T2) + (H.q - H.u) ^ 2 • (H.T2 * H.T1) +
              (H.q - H.u) • H.T1 + (H.q - H.u) • H.T2 + 1 := by
  have h121_1 : (H.T1 * H.T2 * H.T1) * H.T1 =
      (H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T1 * H.T2 := by
    calc (H.T1 * H.T2 * H.T1) * H.T1 = (H.T1 * H.T2) * (H.T1 * H.T1) := by noncomm_ring
      _ = (H.T1 * H.T2) * ((H.q - H.u) • H.T1 + 1) := by rw [H.T1_sq]
      _ = (H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T1 * H.T2 := by
            rw [mul_add, Algebra.mul_smul_comm, mul_one]
  have h121_2 : (H.T1 * H.T2 * H.T1) * H.T2 =
      (H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T2 * H.T1 := by
    simpa [X, pow_two, mul_assoc] using H.X_sq_eq
  have h12_2 : (H.T1 * H.T2) * H.T2 = (H.q - H.u) • (H.T1 * H.T2) + H.T1 := by
    calc (H.T1 * H.T2) * H.T2 = H.T1 * (H.T2 * H.T2) := by rw [mul_assoc]
      _ = H.T1 * ((H.q - H.u) • H.T2 + 1) := by rw [H.T2_sq]
      _ = (H.q - H.u) • (H.T1 * H.T2) + H.T1 := by
            rw [mul_add, Algebra.mul_smul_comm, mul_one]
  have h21_1 : (H.T2 * H.T1) * H.T1 = (H.q - H.u) • (H.T2 * H.T1) + H.T2 := by
    calc (H.T2 * H.T1) * H.T1 = H.T2 * (H.T1 * H.T1) := by rw [mul_assoc]
      _ = H.T2 * ((H.q - H.u) • H.T1 + 1) := by rw [H.T1_sq]
      _ = (H.q - H.u) • (H.T2 * H.T1) + H.T2 := by
            rw [mul_add, Algebra.mul_smul_comm, mul_one]
  have h21_2 : (H.T2 * H.T1) * H.T2 = H.T1 * H.T2 * H.T1 := H.braid.symm
  have h121_12 : (H.T1 * H.T2 * H.T1) * (H.T1 * H.T2) =
      (H.q - H.u) ^ 2 • (H.T1 * H.T2 * H.T1) +
      (H.q - H.u) • (H.T1 * H.T2) + (H.q - H.u) • (H.T2 * H.T1) + H.T1 := by
    calc (H.T1 * H.T2 * H.T1) * (H.T1 * H.T2)
        = ((H.T1 * H.T2 * H.T1) * H.T1) * H.T2 := by noncomm_ring
      _ = ((H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T1 * H.T2) * H.T2 := by rw [h121_1]
      _ = (H.q - H.u) • ((H.T1 * H.T2 * H.T1) * H.T2) + (H.T1 * H.T2) * H.T2 := by
            rw [add_mul, Algebra.smul_mul_assoc]
      _ = (H.q - H.u) • ((H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T2 * H.T1) +
          ((H.q - H.u) • (H.T1 * H.T2) + H.T1) := by rw [h121_2, h12_2]
      _ = (H.q - H.u) ^ 2 • (H.T1 * H.T2 * H.T1) +
          (H.q - H.u) • (H.T1 * H.T2) + (H.q - H.u) • (H.T2 * H.T1) + H.T1 := by
            simp only [smul_add, smul_smul, pow_two]; abel
  have h21_12 : (H.T2 * H.T1) * (H.T1 * H.T2) =
      (H.q - H.u) • (H.T1 * H.T2 * H.T1) + (H.q - H.u) • H.T2 + 1 := by
    calc (H.T2 * H.T1) * (H.T1 * H.T2)
        = ((H.T2 * H.T1) * H.T1) * H.T2 := by noncomm_ring
      _ = ((H.q - H.u) • (H.T2 * H.T1) + H.T2) * H.T2 := by rw [h21_1]
      _ = (H.q - H.u) • ((H.T2 * H.T1) * H.T2) + H.T2 * H.T2 := by
            rw [add_mul, Algebra.smul_mul_assoc]
      _ = (H.q - H.u) • (H.T1 * H.T2 * H.T1) + ((H.q - H.u) • H.T2 + 1) := by
            rw [h21_2, H.T2_sq]
      _ = (H.q - H.u) • (H.T1 * H.T2 * H.T1) + (H.q - H.u) • H.T2 + 1 := by abel
  calc H.X ^ 3 = H.X ^ 2 * H.X := by rw [pow_succ]
    _ = ((H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T2 * H.T1) * (H.T1 * H.T2) := by
          rw [H.X_sq_eq]; rfl
    _ = (H.q - H.u) • ((H.T1 * H.T2 * H.T1) * (H.T1 * H.T2)) +
        (H.T2 * H.T1) * (H.T1 * H.T2) := by
          rw [add_mul, Algebra.smul_mul_assoc]
    _ = (H.q - H.u) • ((H.q - H.u) ^ 2 • (H.T1 * H.T2 * H.T1) +
          (H.q - H.u) • (H.T1 * H.T2) + (H.q - H.u) • (H.T2 * H.T1) + H.T1) +
        ((H.q - H.u) • (H.T1 * H.T2 * H.T1) + (H.q - H.u) • H.T2 + 1) := by
          rw [h121_12, h21_12]
    _ = ((H.q - H.u) ^ 3 + (H.q - H.u)) • (H.T1 * H.T2 * H.T1) +
        (H.q - H.u) ^ 2 • (H.T1 * H.T2) + (H.q - H.u) ^ 2 • (H.T2 * H.T1) +
        (H.q - H.u) • H.T1 + (H.q - H.u) • H.T2 + 1 := by
          simp only [smul_add, smul_smul, add_smul]
          have hp2 : (H.q - H.u) * (H.q - H.u) = (H.q - H.u) ^ 2 := by ring
          have hp3 : (H.q - H.u) * (H.q - H.u) ^ 2 = (H.q - H.u) ^ 3 := by ring
          rw [hp2, hp3]
          abel

/-- **Exact cubic recurrence of `X = T₁ T₂` modulo `E₁₁₁` over any `[CommRing R]`:**
`X³ - (q² - 1) X² - (q² - 1) X - q² = (u³ - u) • E₁₁₁`. -/
theorem X_cubic_recurrence_eq_E111 (H : Hecke3Data R A) :
    H.X ^ 3 - (H.q ^ 2 - 1) • H.X ^ 2 - (H.q ^ 2 - 1) • H.X - H.q ^ 2 • (1 : A) =
    (H.u ^ 3 - H.u) • H.E111 := by
  rw [H.X_cube_eq, H.X_sq_eq]
  unfold X E111
  have c1 : (1 : R) - H.q ^ 2 = (H.u ^ 3 - H.u) * H.q ^ 3 := by
    linear_combination (-H.u ^ 2 * H.q ^ 2 - H.u * H.q - 1 + H.q ^ 2) * H.qu
  have c2 : H.q - H.u = -((H.u ^ 3 - H.u) * H.q ^ 2) := by
    linear_combination (H.u ^ 2 * H.q + H.u - H.q) * H.qu
  have c3 : (H.q - H.u) ^ 2 - (H.q ^ 2 - 1) = (H.u ^ 3 - H.u) * H.q := by
    linear_combination (-1 - H.u ^ 2) * H.qu
  have c4 : ((H.q - H.u) ^ 3 + (H.q - H.u)) - (H.q ^ 2 - 1) * (H.q - H.u) = -(H.u ^ 3 - H.u) := by
    linear_combination (3 * H.u - 2 * H.q) * H.qu
  calc ((H.q - H.u) ^ 3 + (H.q - H.u)) • (H.T1 * H.T2 * H.T1) +
        (H.q - H.u) ^ 2 • (H.T1 * H.T2) + (H.q - H.u) ^ 2 • (H.T2 * H.T1) +
        (H.q - H.u) • H.T1 + (H.q - H.u) • H.T2 + 1 -
        (H.q ^ 2 - 1) • ((H.q - H.u) • (H.T1 * H.T2 * H.T1) + H.T2 * H.T1) -
        (H.q ^ 2 - 1) • (H.T1 * H.T2) - H.q ^ 2 • (1 : A)
      = ((1 : R) - H.q ^ 2) • (1 : A) +
        (H.q - H.u) • H.T1 + (H.q - H.u) • H.T2 +
        ((H.q - H.u) ^ 2 - (H.q ^ 2 - 1)) • (H.T1 * H.T2) +
        ((H.q - H.u) ^ 2 - (H.q ^ 2 - 1)) • (H.T2 * H.T1) +
        (((H.q - H.u) ^ 3 + (H.q - H.u)) - (H.q ^ 2 - 1) * (H.q - H.u)) • (H.T1 * H.T2 * H.T1) := by
          simp only [smul_add, smul_sub, sub_smul, add_smul, smul_smul, one_smul,
            mul_sub, sub_mul, one_mul]
          abel
    _ = ((H.u ^ 3 - H.u) * H.q ^ 3) • (1 : A) -
        ((H.u ^ 3 - H.u) * H.q ^ 2) • H.T1 -
        ((H.u ^ 3 - H.u) * H.q ^ 2) • H.T2 +
        ((H.u ^ 3 - H.u) * H.q) • (H.T1 * H.T2) +
        ((H.u ^ 3 - H.u) * H.q) • (H.T2 * H.T1) -
        (H.u ^ 3 - H.u) • (H.T1 * H.T2 * H.T1) := by
          rw [c4, c3, c1, c2]
          simp only [neg_smul]
          abel
    _ = (H.u ^ 3 - H.u) • (H.q ^ 3 • (1 : A) - H.q ^ 2 • H.T1 - H.q ^ 2 • H.T2 +
          H.q • (H.T1 * H.T2) + H.q • (H.T2 * H.T1) - H.T1 * H.T2 * H.T1) := by
          simp only [smul_sub, smul_add, smul_smul]

/-- Shifted cubic recurrence for every `k : ℕ`:
`X^(k+3) - (q² - 1) X^(k+2) - (q² - 1) X^(k+1) - q² X^k = ((u³ - u) * u^(2k)) • E₁₁₁`. -/
theorem X_pow_recurrence (H : Hecke3Data R A) (k : ℕ) :
    H.X ^ (k + 3) =
      (H.q ^ 2 - 1) • H.X ^ (k + 2) + (H.q ^ 2 - 1) • H.X ^ (k + 1) +
      H.q ^ 2 • H.X ^ k + ((H.u ^ 3 - H.u) * H.u ^ (2 * k)) • H.E111 := by
  have hmul : H.X ^ k * (H.X ^ 3 - (H.q ^ 2 - 1) • H.X ^ 2 -
      (H.q ^ 2 - 1) • H.X - H.q ^ 2 • (1 : A)) =
      H.X ^ k * ((H.u ^ 3 - H.u) • H.E111) :=
    congrArg (H.X ^ k * ·) H.X_cubic_recurrence_eq_E111
  simp only [mul_sub, Algebra.mul_smul_comm, mul_one, ← pow_add] at hmul
  rw [H.X_pow_mul_E111 k, smul_smul] at hmul
  have hadd : H.X ^ (k + 3) - (H.q ^ 2 - 1) • H.X ^ (k + 2) -
      (H.q ^ 2 - 1) • H.X ^ (k + 1) - H.q ^ 2 • H.X ^ k =
      ((H.u ^ 3 - H.u) * H.u ^ (2 * k)) • H.E111 := by
    simpa [pow_succ] using hmul
  calc H.X ^ (k + 3)
      = (H.X ^ (k + 3) - (H.q ^ 2 - 1) • H.X ^ (k + 2) -
          (H.q ^ 2 - 1) • H.X ^ (k + 1) - H.q ^ 2 • H.X ^ k) +
        (H.q ^ 2 - 1) • H.X ^ (k + 2) + (H.q ^ 2 - 1) • H.X ^ (k + 1) +
        H.q ^ 2 • H.X ^ k := by abel
    _ = (H.q ^ 2 - 1) • H.X ^ (k + 2) + (H.q ^ 2 - 1) • H.X ^ (k + 1) +
        H.q ^ 2 • H.X ^ k + ((H.u ^ 3 - H.u) * H.u ^ (2 * k)) • H.E111 := by
          rw [hadd]; abel

end Hecke3Data

/-- The rank-2 Ocneanu–Jones Markov trace on `H₃(R, q)` with cleared Markov parameter
`(q² + 1) * z = q³`. -/
structure MarkovTrace3Data (R : Type*) [CommRing R] (A : Type*) [Ring A] [Algebra R A]
    extends Hecke3Data R A where
  z : R
  hz : (q ^ 2 + 1) * z = q ^ 3
  τ : A → R
  τ_add : ∀ x y : A, τ (x + y) = τ x + τ y
  τ_sub : ∀ x y : A, τ (x - y) = τ x - τ y
  τ_smul : ∀ (r : R) (x : A), τ (r • x) = r * τ x
  τ_one : τ 1 = 1
  τ_T1 : τ T1 = z
  τ_T2 : τ T2 = z
  τ_T12 : τ (T1 * T2) = z ^ 2
  τ_T21 : τ (T2 * T1) = z ^ 2
  τ_T121 : τ (T1 * T2 * T1) = (q - u) * z ^ 2 + z

namespace MarkovTrace3Data

/-- The rank-2 Markov trace annihilates the `(1,1,1)` antisymmetriser `E₁₁₁` identically
over every `[CommRing R]` (cleared by `(q² + 1)²`). -/
theorem trace_E111_vanishes (M : MarkovTrace3Data R A) :
    (M.q ^ 2 + 1) ^ 2 * M.τ M.E111 = 0 := by
  unfold Hecke3Data.E111
  simp only [M.τ_sub, M.τ_add, M.τ_smul,
    M.τ_one, M.τ_T1, M.τ_T2, M.τ_T12, M.τ_T21, M.τ_T121]
  have hz2 : (M.q ^ 2 + 1) ^ 2 * M.z ^ 2 = M.q ^ 6 := by
    calc (M.q ^ 2 + 1) ^ 2 * M.z ^ 2 = ((M.q ^ 2 + 1) * M.z) ^ 2 := by ring
      _ = (M.q ^ 3) ^ 2 := by rw [M.hz]
      _ = M.q ^ 6 := by ring
  linear_combination
    (-2 * M.q ^ 2 * (M.q ^ 2 + 1) - (M.q ^ 2 + 1)) * M.hz +
    (2 * M.q - (M.q - M.u)) * hz2 +
    (M.q ^ 5) * M.qu

/-- The 3-periodic Specht `(2,1)` character coefficient `c_k = 2` if `3 ∣ k`, else `-1`. -/
def c3 (R : Type*) [CommRing R] (k : ℕ) : R :=
  if k % 3 = 0 then 2 else -1

private theorem c3_recurrence (k : ℕ) :
    c3 R (k + 3) = c3 R k := by
  unfold c3
  have h : (k + 3) % 3 = k % 3 := by omega
  rw [h]

private theorem c3_sum_three (k : ℕ) :
    c3 R (k + 2) + c3 R (k + 1) + c3 R k = 0 := by
  unfold c3
  have hmod : k % 3 = 0 ∨ k % 3 = 1 ∨ k % 3 = 2 := by omega
  rcases hmod with h0 | h1 | h2
  · have h1' : (k + 1) % 3 = 1 := by omega
    have h2' : (k + 2) % 3 = 2 := by omega
    rw [h0, h1', h2']; norm_num
  · have h1' : (k + 1) % 3 = 2 := by omega
    have h2' : (k + 2) % 3 = 0 := by omega
    rw [h1, h1', h2']; norm_num
  · have h1' : (k + 1) % 3 = 0 := by omega
    have h2' : (k + 2) % 3 = 1 := by omega
    rw [h2, h1', h2']; norm_num

/-- **Exact closed-form Markov trace of `(T₁ T₂)^k` for ALL `k : ℕ` over `[CommRing R]`:**
`(q² + 1)² * τ((T₁ T₂)^k) = q^(2k + 4) + q^(2k) + c₃(k) * q²`. -/
theorem trace_X_pow (M : MarkovTrace3Data R A) :
    ∀ k : ℕ, (M.q ^ 2 + 1) ^ 2 * M.τ (M.X ^ k) =
      M.q ^ (2 * k + 4) + M.q ^ (2 * k) + c3 R k * M.q ^ 2 := by
  have hz2 : (M.q ^ 2 + 1) ^ 2 * M.z ^ 2 = M.q ^ 6 := by
    calc (M.q ^ 2 + 1) ^ 2 * M.z ^ 2 = ((M.q ^ 2 + 1) * M.z) ^ 2 := by ring
      _ = (M.q ^ 3) ^ 2 := by rw [M.hz]
      _ = M.q ^ 6 := by ring
  have h0 : (M.q ^ 2 + 1) ^ 2 * M.τ (M.X ^ 0) =
      M.q ^ (2 * 0 + 4) + M.q ^ (2 * 0) + c3 R 0 * M.q ^ 2 := by
    simp only [pow_zero, M.τ_one, c3, Nat.zero_mod, ↓reduceIte]
    ring
  have h1 : (M.q ^ 2 + 1) ^ 2 * M.τ (M.X ^ 1) =
      M.q ^ (2 * 1 + 4) + M.q ^ (2 * 1) + c3 R 1 * M.q ^ 2 := by
    simp only [pow_one, Hecke3Data.X, M.τ_T12, c3]
    norm_num
    linear_combination hz2
  have h2 : (M.q ^ 2 + 1) ^ 2 * M.τ (M.X ^ 2) =
      M.q ^ (2 * 2 + 4) + M.q ^ (2 * 2) + c3 R 2 * M.q ^ 2 := by
    rw [M.toHecke3Data.X_sq_eq]
    simp only [M.τ_add, M.τ_smul, M.τ_T121, M.τ_T21, c3]
    norm_num
    linear_combination
      ((M.q - M.u) ^ 2 + 1) * hz2 +
      (M.q - M.u) * (M.q ^ 2 + 1) * M.hz +
      (-M.q ^ 2 + M.q ^ 5 * M.u - 2 * M.q ^ 6) * M.qu
  intro k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    match k with
    | 0 => exact h0
    | 1 => exact h1
    | 2 => exact h2
    | m + 3 =>
      have ihm0 := ih m (by omega)
      have ihm1 := ih (m + 1) (by omega)
      have ihm2 := ih (m + 2) (by omega)
      have hrec := congrArg (fun a => (M.q ^ 2 + 1) ^ 2 * M.τ a)
        (M.toHecke3Data.X_pow_recurrence m)
      simp only [M.τ_add, M.τ_smul] at hrec
      have he0 : (M.q ^ 2 + 1) ^ 2 * (((M.u ^ 3 - M.u) * M.u ^ (2 * m)) * M.τ M.E111) = 0 := by
        calc (M.q ^ 2 + 1) ^ 2 * (((M.u ^ 3 - M.u) * M.u ^ (2 * m)) * M.τ M.E111)
            = ((M.u ^ 3 - M.u) * M.u ^ (2 * m)) * ((M.q ^ 2 + 1) ^ 2 * M.τ M.E111) := by ring
          _ = ((M.u ^ 3 - M.u) * M.u ^ (2 * m)) * 0 := by rw [M.trace_E111_vanishes]
          _ = 0 := mul_zero _
      have hstep : (M.q ^ 2 + 1) ^ 2 * M.τ (M.X ^ (m + 3)) =
          (M.q ^ 2 - 1) * ((M.q ^ 2 + 1) ^ 2 * M.τ (M.X ^ (m + 2))) +
          (M.q ^ 2 - 1) * ((M.q ^ 2 + 1) ^ 2 * M.τ (M.X ^ (m + 1))) +
          M.q ^ 2 * ((M.q ^ 2 + 1) ^ 2 * M.τ (M.X ^ m)) := by
        linear_combination hrec + he0
      rw [hstep, ihm2, ihm1, ihm0]
      have hsum3 : c3 R (m + 2) + c3 R (m + 1) + c3 R m = 0 := c3_sum_three m
      have hper3 : c3 R (m + 3) = c3 R m := c3_recurrence m
      rw [hper3]
      have hq1 : M.q ^ (2 * (m + 3) + 4) = M.q ^ 6 * M.q ^ (2 * m + 4) := by
        rw [← pow_add]; congr 1; omega
      have hq2 : M.q ^ (2 * (m + 3)) = M.q ^ 6 * M.q ^ (2 * m) := by
        rw [← pow_add]; congr 1; omega
      have hq3 : M.q ^ (2 * (m + 2) + 4) = M.q ^ 4 * M.q ^ (2 * m + 4) := by
        rw [← pow_add]; congr 1; omega
      have hq4 : M.q ^ (2 * (m + 2)) = M.q ^ 4 * M.q ^ (2 * m) := by
        rw [← pow_add]; congr 1; omega
      have hq5 : M.q ^ (2 * (m + 1) + 4) = M.q ^ 2 * M.q ^ (2 * m + 4) := by
        rw [← pow_add]; congr 1; omega
      have hq6 : M.q ^ (2 * (m + 1)) = M.q ^ 2 * M.q ^ (2 * m) := by
        rw [← pow_add]; congr 1; omega
      rw [hq1, hq2, hq3, hq4, hq5, hq6]
      linear_combination (M.q ^ 4 - M.q ^ 2) * hsum3

/-- Exact 2-strand trace `(q² + 1) * τ(T₁²) = q⁴ + 1` over `[CommRing R]`. -/
theorem trace_T1_sq (M : MarkovTrace3Data R A) :
    (M.q ^ 2 + 1) * M.τ (M.T1 ^ 2) = M.q ^ 4 + 1 := by
  rw [show M.T1 ^ 2 = M.T1 * M.T1 from pow_two M.T1, M.T1_sq,
    M.τ_add, M.τ_smul, M.τ_T1, M.τ_one]
  linear_combination (M.q - M.u) * M.hz - M.q ^ 2 * M.qu

/-- Exact 2-strand fourth-power trace `q² * (q² + 1) * (τ(T₁⁴) + 1) = (q⁴ + 1)²`
over `[CommRing R]`. -/
theorem trace_T1_pow_four (M : MarkovTrace3Data R A) :
    M.q ^ 2 * (M.q ^ 2 + 1) * (M.τ (M.T1 ^ 4) + 1) = (M.q ^ 4 + 1) ^ 2 := by
  have hT4 : M.T1 ^ 4 = ((M.q - M.u) ^ 3 + 2 * (M.q - M.u)) • M.T1 +
      ((M.q - M.u) ^ 2 + 1) • (1 : A) := by
    have h2 : M.T1 * M.T1 = (M.q - M.u) • M.T1 + 1 := M.T1_sq
    calc M.T1 ^ 4 = (M.T1 * M.T1) * (M.T1 * M.T1) := by noncomm_ring
      _ = ((M.q - M.u) • M.T1 + 1) * ((M.q - M.u) • M.T1 + 1) := by rw [h2]
      _ = (M.q - M.u) ^ 2 • (M.T1 * M.T1) + (2 * (M.q - M.u)) • M.T1 + 1 := by
            simp only [add_mul, mul_add, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
              smul_add, smul_smul, one_mul, mul_one, pow_two, two_mul, add_smul]
            abel
      _ = (M.q - M.u) ^ 2 • ((M.q - M.u) • M.T1 + 1) + (2 * (M.q - M.u)) • M.T1 + 1 := by
            rw [h2]
      _ = ((M.q - M.u) ^ 3 + 2 * (M.q - M.u)) • M.T1 +
          ((M.q - M.u) ^ 2 + 1) • (1 : A) := by
            simp only [smul_add, smul_smul, add_smul, one_smul]
            have hp3 : (M.q - M.u) ^ 2 * (M.q - M.u) = (M.q - M.u) ^ 3 := by ring
            rw [hp3]
            abel
  rw [hT4, M.τ_add, M.τ_smul, M.τ_smul, M.τ_T1, M.τ_one]
  linear_combination
    (M.q ^ 2 * ((M.q - M.u) ^ 3 + 2 * (M.q - M.u))) * M.hz +
    (1 + M.q * M.u - 2 * M.q ^ 2 - M.q ^ 4 - M.q ^ 4 * M.u ^ 2 +
     3 * M.q ^ 5 * M.u - 3 * M.q ^ 6) * M.qu

end MarkovTrace3Data

end HeckeThreeStrand

/-! ## Section 3: Exact `Φ_4(q) = q² + 1` expansion and valuation refutation -/

section Phi4Expansion

variable {R : Type*} [CommRing R]

/-- Binomial expansion `(U - 1)^n ≡ (-1)^n + (-1)^(n-1) * n * U (mod U²)` over `[CommRing R]`. -/
theorem sub_one_pow_mod_sq (U : R) :
    ∀ n : ℕ, ∃ Q : R, (U - 1) ^ n = (-1 : R) ^ n - (-1 : R) ^ n * (n : R) * U + U ^ 2 * Q
  | 0 => ⟨0, by simp⟩
  | n + 1 => by
      obtain ⟨Q, hQ⟩ := sub_one_pow_mod_sq U n
      refine ⟨-((-1 : R) ^ n * (n : R)) + (U - 1) * Q, ?_⟩
      rw [pow_succ, hQ]
      push_cast
      ring

/-- Odd-power full twist `Δ^(2(2j+1)) = (σ₁ σ₂)^(6j+3)`:
`q^(2(6j+3)+4) + q^(2(6j+3)) + 2 q² ≡ -4 (mod q² + 1)` over `[CommRing R]`. -/
theorem delta_odd_num_mod_phi4 (q : R) (j : ℕ) :
    ∃ P : R, q ^ (2 * (6 * j + 3) + 4) + q ^ (2 * (6 * j + 3)) + 2 * q ^ 2 =
      -4 + (q ^ 2 + 1) * P := by
  set U : R := q ^ 2 + 1
  have hq2 : q ^ 2 = U - 1 := by simp [U]
  obtain ⟨Q1, hQ1⟩ := sub_one_pow_mod_sq U (6 * j + 5)
  obtain ⟨Q2, hQ2⟩ := sub_one_pow_mod_sq U (6 * j + 3)
  have he1 : q ^ (2 * (6 * j + 3) + 4) = (U - 1) ^ (6 * j + 5) := by
    rw [← hq2, ← pow_mul]; congr 1
  have he2 : q ^ (2 * (6 * j + 3)) = (U - 1) ^ (6 * j + 3) := by
    rw [← hq2, ← pow_mul]
  have hodd1 : (-1 : R) ^ (6 * j + 5) = -1 := by
    have : 6 * j + 5 = 2 * (3 * j + 2) + 1 := by omega
    rw [this, pow_add, pow_mul]; norm_num
  have hodd2 : (-1 : R) ^ (6 * j + 3) = -1 := by
    have : 6 * j + 3 = 2 * (3 * j + 1) + 1 := by omega
    rw [this, pow_add, pow_mul]; norm_num
  rw [he1, he2, hq2, hQ1, hQ2, hodd1, hodd2]
  refine ⟨((6 * j + 5 : ℕ) : R) + ((6 * j + 3 : ℕ) : R) + 2 + U * (Q1 + Q2), ?_⟩
  ring

/-- Even-power full twist `Δ^(4m) = (σ₁ σ₂)^(6m)`:
`q^(2(6m)+4) + q^(2(6m)) + 2 q² = (q² + 1) * (-(12m) + (q² + 1) * Q)` over `[CommRing R]`. -/
theorem delta_even_num_mod_phi4_sq (q : R) (m : ℕ) :
    ∃ Q : R, q ^ (2 * (6 * m) + 4) + q ^ (2 * (6 * m)) + 2 * q ^ 2 =
      (q ^ 2 + 1) * (-((12 * m : ℕ) : R) + (q ^ 2 + 1) * Q) := by
  set U : R := q ^ 2 + 1
  have hq2 : q ^ 2 = U - 1 := by simp [U]
  obtain ⟨Q1, hQ1⟩ := sub_one_pow_mod_sq U (6 * m + 2)
  obtain ⟨Q2, hQ2⟩ := sub_one_pow_mod_sq U (6 * m)
  have he1 : q ^ (2 * (6 * m) + 4) = (U - 1) ^ (6 * m + 2) := by
    rw [← hq2, ← pow_mul]; congr 1
  have he2 : q ^ (2 * (6 * m)) = (U - 1) ^ (6 * m) := by
    rw [← hq2, ← pow_mul]
  have heven1 : (-1 : R) ^ (6 * m + 2) = 1 := by
    have : 6 * m + 2 = 2 * (3 * m + 1) := by omega
    rw [this, pow_mul]; norm_num
  have heven2 : (-1 : R) ^ (6 * m) = 1 := by
    have : 6 * m = 2 * (3 * m) := by omega
    rw [this, pow_mul]; norm_num
  rw [he1, he2, hq2, hQ1, hQ2, heven1, heven2]
  refine ⟨Q1 + Q2, ?_⟩
  push_cast
  ring

/-- Explicit polynomial quotient for `Δ² = (σ₁ σ₂)³`:
`q¹⁰ + q⁶ + 2 q² = -4 + (q² + 1) * (q⁸ - q⁶ + 2 q⁴ - 2 q² + 4)`. -/
theorem delta2_explicit_mod_phi4 (q : R) :
    q ^ 10 + q ^ 6 + 2 * q ^ 2 = -4 + (q ^ 2 + 1) * (q ^ 8 - q ^ 6 + 2 * q ^ 4 - 2 * q ^ 2 + 4) := by
  ring

/-- Explicit polynomial quotient for `Δ⁴ = (σ₁ σ₂)⁶`:
`q¹⁶ + q¹² + 2 q² = (q² + 1) * (-12 + (q² + 1) * (q¹² - 2q¹⁰ + 4q⁸ - 6q⁶ + 8q⁴ - 10q² + 12))`. -/
theorem delta4_explicit_mod_phi4_sq (q : R) :
    q ^ 16 + q ^ 12 + 2 * q ^ 2 =
      (q ^ 2 + 1) * (-12 + (q ^ 2 + 1) *
        (q ^ 12 - 2 * q ^ 10 + 4 * q ^ 8 - 6 * q ^ 6 + 8 * q ^ 4 - 10 * q ^ 2 + 12)) := by
  ring

/-- An additive valuation `val : R → WithTop ℤ` on a commutative ring `R`
(the exact ring-theoretic interface instantiated by every `AddValuation K (WithTop ℤ)`
in `QOU.LeastAction.AdelicLeastAction`). -/
structure RingPlace (R : Type*) [CommRing R] where
  val : R → WithTop ℤ
  map_zero : val 0 = ⊤
  map_one : val 1 = 0
  map_mul : ∀ a b, val (a * b) = val a + val b
  map_add_le : ∀ a b, min (val a) (val b) ≤ val (a + b)

namespace RingPlace

theorem map_neg_one (v : RingPlace R) : v.val (-1) = 0 := by
  have h : v.val (-1) + v.val (-1) = 0 := by
    rw [← v.map_mul]; simp [v.map_one]
  cases hv : v.val (-1) with
  | top =>
      rw [hv] at h
      exact absurd h (by simp)
  | coe n =>
      rw [hv] at h
      have hn : n + n = 0 := by
        exact_mod_cast h
      have : n = 0 := by omega
      subst this
      rfl

theorem map_neg (v : RingPlace R) (a : R) : v.val (-a) = v.val a := by
  calc v.val (-a) = v.val (-1 * a) := by simp
    _ = v.val (-1) + v.val a := v.map_mul (-1) a
    _ = 0 + v.val a := by rw [v.map_neg_one]
    _ = v.val a := zero_add _

/-- Strict ultrametric equality: if `v a < v b`, then `v (a + b) = v a`. -/
theorem map_add_eq_left (v : RingPlace R) {a b : R} (h : v.val a < v.val b) :
    v.val (a + b) = v.val a := by
  apply le_antisymm
  · exact le_of_not_gt fun hlt => by
      have ha : a = (a + b) + (-b) := by ring
      have hmin : min (v.val (a + b)) (v.val (-b)) ≤ v.val a := by
        conv_rhs => rw [ha]
        exact v.map_add_le (a + b) (-b)
      rw [v.map_neg] at hmin
      have hmin_gt : v.val a < min (v.val (a + b)) (v.val b) := lt_min hlt h
      exact not_lt_of_ge hmin hmin_gt
  · calc v.val a = min (v.val a) (v.val b) := (min_eq_left (le_of_lt h)).symm
      _ ≤ v.val (a + b) := v.map_add_le a b

/-- Helper: if `v.val x + ↑k = ↑m` in `WithTop ℤ`, then `v.val x = ↑(m - k)`. -/
theorem val_eq_sub_of_add_eq (v : RingPlace R) {x : R} {k m : ℤ}
    (h : ↑k + v.val x = (m : WithTop ℤ)) : v.val x = ((m - k : ℤ) : WithTop ℤ) := by
  cases hx : v.val x with
  | top =>
      rw [hx] at h
      exact absurd h (by simp)
  | coe a =>
      rw [hx, ← WithTop.coe_add] at h
      have hka : k + a = m := WithTop.coe_eq_coe.mp h
      have : a = m - k := by omega
      subst this
      rfl

/-- **Exact `Φ_4` refutation on the positive pure 3-braid pair `{Δ², Δ⁴}`:**
For EVERY additive valuation `v` normalised at `q² + 1` (`v(q² + 1) = 1`, `v(4) = 0`,
`v(12) = 0`, and `0 ≤ v` on the two explicit integer-polynomial remainders),
`v(τ Δ²) = -2 < -1 = v(τ Δ⁴)`, i.e. `a_{Φ_4}(Δ⁴) = 1 < 2 = a_{Φ_4}(Δ²)` — directly
refuting `LeastActionAtEveryPlace` at `Φ_4` while both initial coefficients (`-4`, `-12`)
lie in the single shifted positive cone `(-1) • ℚ_{>0}`. -/
theorem phi4_adelic_least_action_refuted {A : Type*} [Ring A] [Algebra R A]
    (M : MarkovTrace3Data R A) (v : RingPlace R)
    (hU : v.val (M.q ^ 2 + 1) = (1 : ℤ))
    (h4 : v.val 4 = (0 : ℤ))
    (h12 : v.val 12 = (0 : ℤ))
    (hP : (0 : ℤ) ≤ v.val (M.q ^ 8 - M.q ^ 6 + 2 * M.q ^ 4 - 2 * M.q ^ 2 + 4))
    (hQ : (0 : ℤ) ≤ v.val (M.q ^ 12 - 2 * M.q ^ 10 + 4 * M.q ^ 8 - 6 * M.q ^ 6 +
                           8 * M.q ^ 4 - 10 * M.q ^ 2 + 12)) :
    v.val (M.τ (M.X ^ 3)) = (-2 : ℤ) ∧
    v.val (M.τ (M.X ^ 6)) = (-1 : ℤ) ∧
    ¬ (v.val (M.τ (M.X ^ 6)) ≤ v.val (M.τ (M.X ^ 3))) := by
  have hU2 : v.val ((M.q ^ 2 + 1) ^ 2) = (2 : ℤ) := by
    rw [pow_two, v.map_mul, hU]; rfl
  -- Δ² = X³
  have htr3 : (M.q ^ 2 + 1) ^ 2 * M.τ (M.X ^ 3) =
      -4 + (M.q ^ 2 + 1) * (M.q ^ 8 - M.q ^ 6 + 2 * M.q ^ 4 - 2 * M.q ^ 2 + 4) := by
    have h := M.trace_X_pow 3
    simp only [MarkovTrace3Data.c3] at h
    norm_num at h
    rw [h]
    exact delta2_explicit_mod_phi4 M.q
  have hv3_rhs : v.val (-4 + (M.q ^ 2 + 1) *
      (M.q ^ 8 - M.q ^ 6 + 2 * M.q ^ 4 - 2 * M.q ^ 2 + 4)) = (0 : ℤ) := by
    have hneg4 : v.val (-4) = (0 : ℤ) := by rw [v.map_neg, h4]
    have hlt : v.val (-4) < v.val ((M.q ^ 2 + 1) *
        (M.q ^ 8 - M.q ^ 6 + 2 * M.q ^ 4 - 2 * M.q ^ 2 + 4)) := by
      rw [hneg4, v.map_mul, hU]
      calc ((0 : ℤ) : WithTop ℤ) < (1 : ℤ) := by exact_mod_cast (by omega : (0 : ℤ) < 1)
        _ = (1 : ℤ) + (0 : ℤ) := rfl
        _ ≤ (1 : ℤ) + v.val (M.q ^ 8 - M.q ^ 6 + 2 * M.q ^ 4 - 2 * M.q ^ 2 + 4) :=
            add_le_add le_rfl hP
    rw [v.map_add_eq_left hlt, hneg4]
  have hv3_mul : ((2 : ℤ) : WithTop ℤ) + v.val (M.τ (M.X ^ 3)) = (0 : ℤ) := by
    rw [← hU2, ← v.map_mul, htr3, hv3_rhs]
  have hv3 : v.val (M.τ (M.X ^ 3)) = (-2 : ℤ) := by
    simpa using v.val_eq_sub_of_add_eq hv3_mul
  -- Δ⁴ = X⁶
  have htr6 : (M.q ^ 2 + 1) ^ 2 * M.τ (M.X ^ 6) =
      (M.q ^ 2 + 1) * (-12 + (M.q ^ 2 + 1) *
        (M.q ^ 12 - 2 * M.q ^ 10 + 4 * M.q ^ 8 - 6 * M.q ^ 6 +
         8 * M.q ^ 4 - 10 * M.q ^ 2 + 12)) := by
    have h := M.trace_X_pow 6
    simp only [MarkovTrace3Data.c3] at h
    norm_num at h
    rw [h]
    exact delta4_explicit_mod_phi4_sq M.q
  have hv6_inner : v.val (-12 + (M.q ^ 2 + 1) *
      (M.q ^ 12 - 2 * M.q ^ 10 + 4 * M.q ^ 8 - 6 * M.q ^ 6 +
       8 * M.q ^ 4 - 10 * M.q ^ 2 + 12)) = (0 : ℤ) := by
    have hneg12 : v.val (-12) = (0 : ℤ) := by rw [v.map_neg, h12]
    have hlt : v.val (-12) < v.val ((M.q ^ 2 + 1) *
        (M.q ^ 12 - 2 * M.q ^ 10 + 4 * M.q ^ 8 - 6 * M.q ^ 6 +
         8 * M.q ^ 4 - 10 * M.q ^ 2 + 12)) := by
      rw [hneg12, v.map_mul, hU]
      calc ((0 : ℤ) : WithTop ℤ) < (1 : ℤ) := by exact_mod_cast (by omega : (0 : ℤ) < 1)
        _ = (1 : ℤ) + (0 : ℤ) := rfl
        _ ≤ (1 : ℤ) + v.val (M.q ^ 12 - 2 * M.q ^ 10 + 4 * M.q ^ 8 - 6 * M.q ^ 6 +
                             8 * M.q ^ 4 - 10 * M.q ^ 2 + 12) :=
            add_le_add le_rfl hQ
    rw [v.map_add_eq_left hlt, hneg12]
  have hv6_mul : ((2 : ℤ) : WithTop ℤ) + v.val (M.τ (M.X ^ 6)) = (1 : ℤ) := by
    rw [← hU2, ← v.map_mul, htr6, v.map_mul, hU, hv6_inner]; rfl
  have hv6 : v.val (M.τ (M.X ^ 6)) = (-1 : ℤ) := by
    simpa using v.val_eq_sub_of_add_eq hv6_mul
  refine ⟨hv3, hv6, ?_⟩
  rw [hv3, hv6]
  intro hle
  have : (-1 : ℤ) ≤ -2 := WithTop.coe_le_coe.mp hle
  omega

/-- **Infinite-family `Φ_4` refutation for ALL odd `Δ^(2(2j+1))` vs even `Δ^(4m)`:**
for every `j ≥ 0` and `m ≥ 1`, under ONLY the three normalisation conditions
`v(q² + 1) = 1`, `v(4) = 0`, and `v(12m) = 0`, every additive ring valuation `v` satisfies
`v(τ Δ^(2(2j+1))) = -2 < -1 = v(τ Δ^(4m))`. -/
theorem phi4_adelic_least_action_refuted_family {A : Type*} [Ring A] [Algebra R A]
    (M : MarkovTrace3Data R A) (v : RingPlace R)
    (hU : v.val (M.q ^ 2 + 1) = (1 : ℤ))
    (h4 : v.val 4 = (0 : ℤ))
    (j m : ℕ) (h12m : v.val ((12 * m : ℕ) : R) = (0 : ℤ)) :
    v.val (M.τ (M.X ^ (6 * j + 3))) = (-2 : ℤ) ∧
    v.val (M.τ (M.X ^ (6 * m))) = (-1 : ℤ) ∧
    ¬ (v.val (M.τ (M.X ^ (6 * m))) ≤ v.val (M.τ (M.X ^ (6 * j + 3)))) := by
  have hadd_nn : ∀ a b : R, ((0 : ℤ) : WithTop ℤ) ≤ v.val a →
      ((0 : ℤ) : WithTop ℤ) ≤ v.val b → ((0 : ℤ) : WithTop ℤ) ≤ v.val (a + b) :=
    fun a b ha hb => le_trans (le_min ha hb) (v.map_add_le a b)
  have hmul_nn : ∀ a b : R, ((0 : ℤ) : WithTop ℤ) ≤ v.val a →
      ((0 : ℤ) : WithTop ℤ) ≤ v.val b → ((0 : ℤ) : WithTop ℤ) ≤ v.val (a * b) := by
    intro a b ha hb
    rw [v.map_mul]
    calc ((0 : ℤ) : WithTop ℤ) = (0 : ℤ) + (0 : ℤ) := rfl
      _ ≤ v.val a + v.val b := add_le_add ha hb
  have hU_nn : ((0 : ℤ) : WithTop ℤ) ≤ v.val (M.q ^ 2 + 1) := by
    rw [hU]; exact_mod_cast (by omega : (0 : ℤ) ≤ 1)
  have hN_nn : ∀ n : ℕ, ((0 : ℤ) : WithTop ℤ) ≤ v.val (n : R) := by
    intro n
    induction n with
    | zero => simp [v.map_zero]
    | succ n ih =>
        push_cast
        exact hadd_nn _ _ ih (by simp [v.map_one])
  have hZ_nn : ∀ z : ℤ, ((0 : ℤ) : WithTop ℤ) ≤ v.val (z : R) := by
    intro z
    cases z with
    | ofNat n => simpa using hN_nn n
    | negSucc n =>
        have : ((Int.negSucc n : ℤ) : R) = -(((n + 1 : ℕ) : R)) := by push_cast; ring
        rw [this, v.map_neg]
        exact hN_nn (n + 1)
  have hU2 : v.val ((M.q ^ 2 + 1) ^ 2) = (2 : ℤ) := by
    rw [pow_two, v.map_mul, hU]; rfl
  -- Helper: the binomial quotient Q of (U - 1)^n is a ℤ[U] polynomial, hence v(Q) ≥ 0
  have hsub_nn : ∀ n : ℕ, ∃ Q : R, ((0 : ℤ) : WithTop ℤ) ≤ v.val Q ∧
      (M.q ^ 2 + 1 - 1) ^ n = (-1 : R) ^ n - (-1 : R) ^ n * (n : R) * (M.q ^ 2 + 1) +
        (M.q ^ 2 + 1) ^ 2 * Q := by
    intro n
    induction n with
    | zero =>
        exact ⟨0, by simp [v.map_zero], by simp⟩
    | succ n ih =>
        obtain ⟨Q, hQnn, hQ⟩ := ih
        have hUm1 : ((0 : ℤ) : WithTop ℤ) ≤ v.val (M.q ^ 2 + 1 - 1) := by
          rw [sub_eq_add_neg]
          exact hadd_nn _ _ hU_nn (by simpa using hZ_nn (-1))
        have hterm1 : ((0 : ℤ) : WithTop ℤ) ≤ v.val (-((-1 : R) ^ n * (n : R))) := by
          rw [v.map_neg]
          have : ((-1 : R) ^ n * (n : R)) = (((-1 : ℤ) ^ n * (n : ℤ) : ℤ) : R) := by push_cast; rfl
          rw [this]; exact hZ_nn _
        refine ⟨-((-1 : R) ^ n * (n : R)) + (M.q ^ 2 + 1 - 1) * Q,
          hadd_nn _ _ hterm1 (hmul_nn _ _ hUm1 hQnn), ?_⟩
        rw [pow_succ, hQ]; push_cast; ring
  -- Odd case k = 6j + 3
  have hc_odd : MarkovTrace3Data.c3 R (6 * j + 3) = 2 := by
    unfold MarkovTrace3Data.c3
    have : (6 * j + 3) % 3 = 0 := by omega
    rw [this]; simp
  obtain ⟨Q1, hQ1nn, hQ1⟩ := hsub_nn (6 * j + 5)
  obtain ⟨Q2, hQ2nn, hQ2⟩ := hsub_nn (6 * j + 3)
  let P_odd : R := (((6 * j + 5 : ℕ) : R) + ((6 * j + 3 : ℕ) : R) + 2) + (M.q ^ 2 + 1) * (Q1 + Q2)
  have htr_odd : (M.q ^ 2 + 1) ^ 2 * M.τ (M.X ^ (6 * j + 3)) = -4 + (M.q ^ 2 + 1) * P_odd := by
    have h := M.trace_X_pow (6 * j + 3)
    rw [hc_odd] at h
    rw [h]
    have hq2 : M.q ^ 2 = M.q ^ 2 + 1 - 1 := by ring
    have he1 : M.q ^ (2 * (6 * j + 3) + 4) = (M.q ^ 2 + 1 - 1) ^ (6 * j + 5) := by
      rw [← hq2, ← pow_mul]; congr 1
    have he2 : M.q ^ (2 * (6 * j + 3)) = (M.q ^ 2 + 1 - 1) ^ (6 * j + 3) := by
      rw [← hq2, ← pow_mul]
    have hodd1 : (-1 : R) ^ (6 * j + 5) = -1 := by
      have : 6 * j + 5 = 2 * (3 * j + 2) + 1 := by omega
      rw [this, pow_add, pow_mul]; norm_num
    have hodd2 : (-1 : R) ^ (6 * j + 3) = -1 := by
      have : 6 * j + 3 = 2 * (3 * j + 1) + 1 := by omega
      rw [this, pow_add, pow_mul]; norm_num
    rw [he1, he2, hQ1, hQ2, hodd1, hodd2]
    dsimp only [P_odd]
    ring
  have hP_nn : ((0 : ℤ) : WithTop ℤ) ≤ v.val P_odd := by
    dsimp only [P_odd]
    have hz : (((6 * j + 5 : ℕ) : R) + ((6 * j + 3 : ℕ) : R) + 2) =
        (((6 * j + 5 + (6 * j + 3) + 2 : ℕ) : ℤ) : R) := by push_cast; ring
    exact hadd_nn _ _ (by rw [hz]; exact hZ_nn _) (hmul_nn _ _ hU_nn (hadd_nn _ _ hQ1nn hQ2nn))
  have hv_odd_rhs : v.val (-4 + (M.q ^ 2 + 1) * P_odd) = (0 : ℤ) := by
    have hneg4 : v.val (-4) = (0 : ℤ) := by rw [v.map_neg, h4]
    have hlt : v.val (-4) < v.val ((M.q ^ 2 + 1) * P_odd) := by
      rw [hneg4, v.map_mul, hU]
      calc ((0 : ℤ) : WithTop ℤ) < (1 : ℤ) := by exact_mod_cast (by omega : (0 : ℤ) < 1)
        _ = (1 : ℤ) + (0 : ℤ) := rfl
        _ ≤ (1 : ℤ) + v.val P_odd := add_le_add le_rfl hP_nn
    rw [v.map_add_eq_left hlt, hneg4]
  have hv_odd : v.val (M.τ (M.X ^ (6 * j + 3))) = (-2 : ℤ) := by
    have hmul : ((2 : ℤ) : WithTop ℤ) + v.val (M.τ (M.X ^ (6 * j + 3))) = (0 : ℤ) := by
      rw [← hU2, ← v.map_mul, htr_odd, hv_odd_rhs]
    simpa using v.val_eq_sub_of_add_eq hmul
  -- Even case k = 6m
  have hc_even : MarkovTrace3Data.c3 R (6 * m) = 2 := by
    unfold MarkovTrace3Data.c3
    have : (6 * m) % 3 = 0 := by omega
    rw [this]; simp
  obtain ⟨Q3, hQ3nn, hQ3⟩ := hsub_nn (6 * m + 2)
  obtain ⟨Q4, hQ4nn, hQ4⟩ := hsub_nn (6 * m)
  have htr_even : (M.q ^ 2 + 1) ^ 2 * M.τ (M.X ^ (6 * m)) =
      (M.q ^ 2 + 1) * (-((12 * m : ℕ) : R) + (M.q ^ 2 + 1) * (Q3 + Q4)) := by
    have h := M.trace_X_pow (6 * m)
    rw [hc_even] at h
    rw [h]
    have hq2 : M.q ^ 2 = M.q ^ 2 + 1 - 1 := by ring
    have he1 : M.q ^ (2 * (6 * m) + 4) = (M.q ^ 2 + 1 - 1) ^ (6 * m + 2) := by
      rw [← hq2, ← pow_mul]; congr 1
    have he2 : M.q ^ (2 * (6 * m)) = (M.q ^ 2 + 1 - 1) ^ (6 * m) := by
      rw [← hq2, ← pow_mul]
    have heven1 : (-1 : R) ^ (6 * m + 2) = 1 := by
      have : 6 * m + 2 = 2 * (3 * m + 1) := by omega
      rw [this, pow_mul]; norm_num
    have heven2 : (-1 : R) ^ (6 * m) = 1 := by
      have : 6 * m = 2 * (3 * m) := by omega
      rw [this, pow_mul]; norm_num
    rw [he1, he2, hQ3, hQ4, heven1, heven2]
    push_cast
    ring
  have hv_even_inner : v.val (-((12 * m : ℕ) : R) + (M.q ^ 2 + 1) * (Q3 + Q4)) = (0 : ℤ) := by
    have hneg : v.val (-((12 * m : ℕ) : R)) = (0 : ℤ) := by rw [v.map_neg, h12m]
    have hlt : v.val (-((12 * m : ℕ) : R)) < v.val ((M.q ^ 2 + 1) * (Q3 + Q4)) := by
      rw [hneg, v.map_mul, hU]
      calc ((0 : ℤ) : WithTop ℤ) < (1 : ℤ) := by exact_mod_cast (by omega : (0 : ℤ) < 1)
        _ = (1 : ℤ) + (0 : ℤ) := rfl
        _ ≤ (1 : ℤ) + v.val (Q3 + Q4) := add_le_add le_rfl (hadd_nn _ _ hQ3nn hQ4nn)
    rw [v.map_add_eq_left hlt, hneg]
  have hv_even : v.val (M.τ (M.X ^ (6 * m))) = (-1 : ℤ) := by
    have hmul : ((2 : ℤ) : WithTop ℤ) + v.val (M.τ (M.X ^ (6 * m))) = (1 : ℤ) := by
      rw [← hU2, ← v.map_mul, htr_even, v.map_mul, hU, hv_even_inner]; rfl
    simpa using v.val_eq_sub_of_add_eq hmul
  refine ⟨hv_odd, hv_even, ?_⟩
  rw [hv_odd, hv_even]
  intro hle
  have : (-1 : ℤ) ≤ -2 := WithTop.coe_le_coe.mp hle
  omega

/-! ## Section 4: Exact `Φ_8(q) = q⁴ + 1` refutation and `Φ_1, Φ_2` universal triviality -/

/-- Exact identity `(q² + 1)⁴ = -4 + (q⁴ + 1) * (q⁴ + 4 q² + 5)` over `[CommRing R]`. -/
theorem phi4_pow_four_mod_phi8 (q : R) :
    (q ^ 2 + 1) ^ 4 = -4 + (q ^ 4 + 1) * (q ^ 4 + 4 * q ^ 2 + 5) := by
  ring

/-- **Exact `Φ_8` refutation on the positive pure 8-braid pair `{σ₁⁴, σ₁²σ₃²σ₅²σ₇²}`:**
For EVERY additive valuation `v` normalised at `q⁴ + 1` (`v(q⁴ + 1) = 1`, `v(q) = 0`,
`v(4) = 0`, `0 ≤ v(q⁴ + 4q² + 5)`):
- `v(τ(σ₁⁴)) = 0` with initial coefficient `-1` (since `τ(σ₁⁴) = -1 + (q⁴+1)²/(q²(q²+1))`),
- `v(τ(σ₁²)⁴) = 4` with initial coefficient `-1/4` (since `(q²+1)⁴ τ(σ₁²)⁴ = (q⁴+1)⁴` and `(q²+1)⁴ ≡ -4 (mod q⁴+1)`).
Both initial coefficients lie in the single shifted positive cone `(-1) • ℚ_{>0}`, yet
`v(τ(σ₁⁴)) = 0 < 4 = v(τ(σ₁²)⁴)` (i.e. `a_{Φ_8}(σ₁²σ₃²σ₅²σ₇²) = -4 < 0 = a_{Φ_8}(σ₁⁴)`). -/
theorem phi8_adelic_least_action_refuted {A : Type*} [Ring A] [Algebra R A]
    (M : MarkovTrace3Data R A) (v : RingPlace R)
    (hW : v.val (M.q ^ 4 + 1) = (1 : ℤ))
    (hq : v.val M.q = (0 : ℤ))
    (h4 : v.val 4 = (0 : ℤ))
    (hR : (0 : ℤ) ≤ v.val (M.q ^ 4 + 4 * M.q ^ 2 + 5)) :
    v.val (M.τ (M.T1 ^ 4)) = (0 : ℤ) ∧
    v.val (M.τ (M.T1 ^ 2) ^ 4) = (4 : ℤ) ∧
    ¬ (v.val (M.τ (M.T1 ^ 2) ^ 4) ≤ v.val (M.τ (M.T1 ^ 4))) := by
  -- First: v(q² + 1) = 0 because (q² + 1)⁴ = -4 + (q⁴ + 1)(q⁴ + 4q² + 5) has valuation 0
  have hvU4 : v.val ((M.q ^ 2 + 1) ^ 4) = (0 : ℤ) := by
    rw [phi4_pow_four_mod_phi8]
    have hneg4 : v.val (-4) = (0 : ℤ) := by rw [v.map_neg, h4]
    have hlt : v.val (-4) < v.val ((M.q ^ 4 + 1) * (M.q ^ 4 + 4 * M.q ^ 2 + 5)) := by
      rw [hneg4, v.map_mul, hW]
      calc ((0 : ℤ) : WithTop ℤ) < (1 : ℤ) := by exact_mod_cast (by omega : (0 : ℤ) < 1)
        _ = (1 : ℤ) + (0 : ℤ) := rfl
        _ ≤ (1 : ℤ) + v.val (M.q ^ 4 + 4 * M.q ^ 2 + 5) := add_le_add le_rfl hR
    rw [v.map_add_eq_left hlt, hneg4]
  have hvU : v.val (M.q ^ 2 + 1) = (0 : ℤ) := by
    cases h : v.val (M.q ^ 2 + 1) with
    | top =>
        have : v.val ((M.q ^ 2 + 1) ^ 4) = ⊤ := by
          rw [show (M.q ^ 2 + 1) ^ 4 = (M.q ^ 2 + 1) * ((M.q ^ 2 + 1) *
              ((M.q ^ 2 + 1) * (M.q ^ 2 + 1))) by ring]
          simp [v.map_mul, h]
        rw [this] at hvU4
        exact absurd hvU4 (by simp)
    | coe k =>
        have h4k : v.val ((M.q ^ 2 + 1) ^ 4) = ((k + k + k + k : ℤ) : WithTop ℤ) := by
          rw [show (M.q ^ 2 + 1) ^ 4 = (M.q ^ 2 + 1) * ((M.q ^ 2 + 1) *
              ((M.q ^ 2 + 1) * (M.q ^ 2 + 1))) by ring]
          simp [v.map_mul, h]
          rw [← WithTop.coe_add, ← WithTop.coe_add, ← WithTop.coe_add]
          congr 1; ring
        rw [h4k] at hvU4
        have hk : k + k + k + k = 0 := WithTop.coe_eq_coe.mp hvU4
        have : k = 0 := by omega
        subst this; rfl
  -- Valuation of τ(T₁²)⁴ is 4
  have htr2_4 : (M.q ^ 2 + 1) ^ 4 * M.τ (M.T1 ^ 2) ^ 4 = (M.q ^ 4 + 1) ^ 4 := by
    rw [← mul_pow, M.trace_T1_sq]
  have hvW4 : v.val ((M.q ^ 4 + 1) ^ 4) = (4 : ℤ) := by
    rw [show (M.q ^ 4 + 1) ^ 4 = (M.q ^ 4 + 1) * ((M.q ^ 4 + 1) *
        ((M.q ^ 4 + 1) * (M.q ^ 4 + 1))) by ring]
    simp [v.map_mul, hW]; rfl
  have hv24 : v.val (M.τ (M.T1 ^ 2) ^ 4) = (4 : ℤ) := by
    have hmul : ((0 : ℤ) : WithTop ℤ) + v.val (M.τ (M.T1 ^ 2) ^ 4) = (4 : ℤ) := by
      rw [← hvU4, ← v.map_mul, htr2_4, hvW4]
    simpa using v.val_eq_sub_of_add_eq hmul
  -- Valuation of τ(T₁⁴) is 0 (since τ(T₁⁴) + 1 has valuation 2 > 0)
  have hvq2 : v.val (M.q ^ 2) = (0 : ℤ) := by
    rw [pow_two, v.map_mul, hq]; rfl
  have hvW2 : v.val ((M.q ^ 4 + 1) ^ 2) = (2 : ℤ) := by
    rw [pow_two, v.map_mul, hW]; rfl
  have hv_plus1 : v.val (M.τ (M.T1 ^ 4) + 1) = (2 : ℤ) := by
    have hq2U : v.val (M.q ^ 2 * (M.q ^ 2 + 1)) = (0 : ℤ) := by
      rw [v.map_mul, hvq2, hvU]; rfl
    have hmul : ((0 : ℤ) : WithTop ℤ) + v.val (M.τ (M.T1 ^ 4) + 1) = (2 : ℤ) := by
      rw [← hq2U, ← v.map_mul, M.trace_T1_pow_four, hvW2]
    simpa using v.val_eq_sub_of_add_eq hmul
  have hv4 : v.val (M.τ (M.T1 ^ 4)) = (0 : ℤ) := by
    have hsplit : M.τ (M.T1 ^ 4) = -1 + (M.τ (M.T1 ^ 4) + 1) := by ring
    rw [hsplit]
    have hlt : v.val (-1) < v.val (M.τ (M.T1 ^ 4) + 1) := by
      rw [v.map_neg_one, hv_plus1]
      exact_mod_cast (by omega : (0 : ℤ) < 2)
    rw [v.map_add_eq_left hlt, v.map_neg_one]
    exact WithTop.coe_zero.symm
  refine ⟨hv4, hv24, ?_⟩
  rw [hv4, hv24]
  intro hle
  have : (4 : ℤ) ≤ 0 := WithTop.coe_le_coe.mp hle
  omega

end RingPlace

/-- **Universal triviality at `Φ_1(q) = q - 1`:** when `q = 1`, `u = 1`, `h = 0`, `T_i² = 1`
(symmetric group degeneration), and `2 * z = 1`. -/
theorem phi1_hecke_specialization {A : Type*} [Ring A] [Algebra R A]
    (M : MarkovTrace3Data R A) (hq1 : M.q = 1) :
    M.u = 1 ∧ M.q - M.u = 0 ∧ M.T1 * M.T1 = 1 ∧ M.T2 * M.T2 = 1 ∧ 2 * M.z = 1 := by
  have hu1 : M.u = 1 := by simpa [hq1] using M.qu
  have hh : M.q - M.u = 0 := by rw [hq1, hu1, sub_self]
  have hT1 : M.T1 * M.T1 = 1 := by rw [M.T1_sq, hh, zero_smul, zero_add]
  have hT2 : M.T2 * M.T2 = 1 := by rw [M.T2_sq, hh, zero_smul, zero_add]
  have hz : 2 * M.z = 1 := by
    have h := M.hz
    rw [hq1] at h
    norm_num at h
    exact h
  exact ⟨hu1, hh, hT1, hT2, hz⟩

/-- **Universal triviality at `Φ_2(q) = q + 1`:** when `q = -1`, `u = -1`, `h = 0`, `T_i² = 1`,
and `2 * z = -1`. -/
theorem phi2_hecke_specialization {A : Type*} [Ring A] [Algebra R A]
    (M : MarkovTrace3Data R A) (hqm1 : M.q = -1) :
    M.u = -1 ∧ M.q - M.u = 0 ∧ M.T1 * M.T1 = 1 ∧ M.T2 * M.T2 = 1 ∧ 2 * M.z = -1 := by
  have hum1 : M.u = -1 := by
    have h := M.qu
    rw [hqm1] at h
    linear_combination -h
  have hh : M.q - M.u = 0 := by rw [hqm1, hum1, sub_self]
  have hT1 : M.T1 * M.T1 = 1 := by rw [M.T1_sq, hh, zero_smul, zero_add]
  have hT2 : M.T2 * M.T2 = 1 := by rw [M.T2_sq, hh, zero_smul, zero_add]
  have hz : 2 * M.z = -1 := by
    have h := M.hz
    rw [hqm1] at h
    norm_num at h
    exact h
  exact ⟨hum1, hh, hT1, hT2, hz⟩

end Phi4Expansion

end QOU.LeastAction.AdelicCyclotomicObstruction

#print axioms QOU.LeastAction.AdelicCyclotomicObstruction.PositiveCone.not_mem_of_geomSum_eq_zero
#print axioms QOU.LeastAction.AdelicCyclotomicObstruction.PositiveCone.phi4_mixed_parity_impossible
#print axioms QOU.LeastAction.AdelicCyclotomicObstruction.MarkovTrace3Data.trace_X_pow
#print axioms QOU.LeastAction.AdelicCyclotomicObstruction.RingPlace.phi4_adelic_least_action_refuted
#print axioms QOU.LeastAction.AdelicCyclotomicObstruction.RingPlace.phi4_adelic_least_action_refuted_family
#print axioms QOU.LeastAction.AdelicCyclotomicObstruction.RingPlace.phi8_adelic_least_action_refuted
