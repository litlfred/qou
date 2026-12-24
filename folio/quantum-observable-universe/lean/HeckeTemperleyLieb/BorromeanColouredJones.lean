import HeckeTemperleyLieb.HabiroProp71
import MathlibExt.KashaevJones.Tensor
import Mathlib.RingTheory.Polynomial.Chebyshev

/-!
# The coloured Jones polynomials of the Borromean rings

The colour `N = d + 1` of a zero-framed strand is the Chebyshev polynomial `S_d(z)` of its core `z` (`S_0 = 1`, `S_1 = z`,
`S_{d+2} = z S_{d+1} - S_d`). Over every commutative ring `K` with a unit `A`, `a = A²`:

* `chebyshevS_eq`: `S_d = Σ_{i≤d} (-1)^{d+i} [d+1+i choose 2i+1] R_i` in Habiro's basis `R_i` of `K[z]`;
* `eval_chebyshevS`: the bracket of the unknot with colour `N` is `(-1)^{N-1} [N]`;
* `bor_chebyshevS`: the bracket of the Borromean rings with colour `N` on each component is the bracket of the unknot with
  colour `N`, times `borJones A N = Σ_{i<N} (-1)^i [N+i choose 2i+1]² (a - a⁻¹)^{4i} [i]!² ∏_{j=1}^{i} [N+j][N-j]`.

So `borJones` is the coloured Jones polynomial of the closure of `(σ₁σ₂⁻¹)³`, normalised to be `1` on the unknot. The
polynomial of this braid defined by the R-matrix of quantum `sl₂` is the same (`colouredJones_borromean`). That the closure is the
Borromean rings is cited ([rolfsen]).

-- Ref: [habiro2000] §§5, 7; [habiro2008]
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Polynomial Finset MathlibExt.KashaevJones

namespace QOU.HeckeTemperleyLieb.TLRect

universe u

variable {K : Type u} [CommRing K] {δ : K} (A : Kˣ)

/-! ### Quantum integers and Gaussian binomials -/

theorem zp_two_mul (k : ℕ) : zp A (2 * k) = (A : K) ^ (2 * k) := by
  rw [zp, show (2 * (k : ℤ)) = ((2 * k : ℕ) : ℤ) by push_cast; ring, zpow_natCast, Units.val_pow_eq_pow_val]

theorem zp_neg_two_mul (k : ℕ) : zp A (-2 * k) = ((A⁻¹ : Kˣ) : K) ^ (2 * k) := by
  rw [zp, show (-2 * (k : ℤ)) = -((2 * k : ℕ) : ℤ) by push_cast; ring, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]

theorem pow_mul_inv_pow (k : ℕ) : (A : K) ^ k * ((A⁻¹ : Kˣ) : K) ^ k = 1 := by rw [← mul_pow, A.mul_inv, one_pow]

/-- `[n+1 choose k+1] = a^{k+1} [n choose k+1] + a^{-(n-k)} [n choose k]`. -/
theorem sBinom_pascal {n k : ℕ} (h : k ≤ n) : sBinom A (n + 1) (k + 1) =
    (A : K) ^ (2 * (k + 1)) * sBinom A n (k + 1) + ((A⁻¹ : Kˣ) : K) ^ (2 * (n - k)) * sBinom A n k := by
  have := pascal₁ A h 0
  rwa [zp_zero, one_mul, zero_add, zero_sub, show 2 * ((k : ℤ) + 1) = 2 * ((k + 1 : ℕ) : ℤ) by push_cast; ring, zp_two_mul,
    show -(2 * ((n : ℤ) - k)) = -2 * ((n - k : ℕ) : ℤ) by push_cast [Nat.cast_sub h]; ring, zp_neg_two_mul] at this

/-- `[n+1 choose k+1] = a^{-(k+1)} [n choose k+1] + a^{n-k} [n choose k]`. -/
theorem sBinom_pascal' {n k : ℕ} (h : k ≤ n) : sBinom A (n + 1) (k + 1) =
    ((A⁻¹ : Kˣ) : K) ^ (2 * (k + 1)) * sBinom A n (k + 1) + (A : K) ^ (2 * (n - k)) * sBinom A n k := by
  have := pascal₂ A h 0
  rwa [zp_zero, one_mul, zero_add, zero_sub, show -(2 * ((k : ℤ) + 1)) = -2 * ((k + 1 : ℕ) : ℤ) by push_cast; ring, zp_neg_two_mul,
    show (2 * ((n : ℤ) - k)) = 2 * ((n - k : ℕ) : ℤ) by push_cast [Nat.cast_sub h]; ring, zp_two_mul] at this

theorem aInt_add (x y : ℕ) : aInt A (x + y) = (A : K) ^ (2 * x) * aInt A y + ((A⁻¹ : Kˣ) : K) ^ (2 * y) * aInt A x := by
  induction x with
  | zero => simp [aInt]
  | succ x ih =>
    rw [show x + 1 + y = (x + y) + 1 by omega, aInt_succ, ih, aInt_succ, show 2 * (x + 1) = 2 * x + 2 by ring,
      show 2 * (x + y) = 2 * x + 2 * y by ring, pow_add, pow_add]
    ring

/-- `[k+1] [n choose k+1] = [n-k] [n choose k]`. -/
theorem sBinom_absorb (n : ℕ) : ∀ k ≤ n, aInt A (k + 1) * sBinom A n (k + 1) = aInt A (n - k) * sBinom A n k := by
  induction n with
  | zero => intro k hk; obtain rfl := Nat.le_zero.1 hk; simp [sBinom_eq_zero, aInt]
  | succ n ih =>
    intro k hk
    have e1 : ∀ k ≤ n, aInt A (k + 1) * sBinom A (n + 1) (k + 1) = aInt A (n + 1) * sBinom A n k := fun k hk => by
      have h2 : aInt A (n + 1) = (A : K) ^ (2 * (k + 1)) * aInt A (n - k)
          + ((A⁻¹ : Kˣ) : K) ^ (2 * (n - k)) * aInt A (k + 1) := by
        rw [← aInt_add]; congr 1; omega
      rw [sBinom_pascal A hk, h2]
      linear_combination (A : K) ^ (2 * (k + 1)) * ih k hk
    have e2 : aInt A (n + 1 - k) * sBinom A (n + 1) k = aInt A (n + 1) * sBinom A n k := by
      rcases k with _ | k
      · simp [sBinom_zero]
      · have h := ih k (by omega)
        rw [sBinom_pascal' A (by omega : k ≤ n), show n + 1 - (k + 1) = n - k by omega]
        have h2 : aInt A (n + 1) = (A : K) ^ (2 * (n - k)) * aInt A (k + 1)
            + ((A⁻¹ : Kˣ) : K) ^ (2 * (k + 1)) * aInt A (n - k) := by
          rw [← aInt_add]; congr 1; omega
        rw [h2]
        linear_combination -(A : K) ^ (2 * (n - k)) * h
    rcases hk.lt_or_eq with h | rfl
    · rw [e1 k (by omega), e2]
    · rw [sBinom_eq_zero A (by omega : n + 1 < n + 1 + 1), Nat.sub_self]; simp [aInt]

theorem aInt_one : aInt A 1 = 1 := by simp [aInt]

theorem sBinom_one (n : ℕ) : sBinom A n 1 = aInt A n := by
  have := sBinom_absorb A n 0 (Nat.zero_le _)
  rwa [aInt_one, one_mul, sBinom_zero, mul_one] at this

theorem aFact_succ (n : ℕ) : aFact A (n + 1) = aFact A n * aInt A (n + 1) := prod_range_succ _ _

/-- `[n choose k] [k]! = [n][n-1]⋯[n-k+1]`. -/
theorem sBinom_mul_aFact {n k : ℕ} (h : k ≤ n) : sBinom A n k * aFact A k = ∏ t ∈ range k, aInt A (n - t) := by
  induction k with
  | zero => simp [sBinom_zero, aFact]
  | succ k ih =>
    rw [prod_range_succ, ← ih (by omega), aFact_succ]
    linear_combination aFact A k * sBinom_absorb A n k (by omega)

theorem prod_aInt_symm {N i : ℕ} (h : i < N) : ∏ t ∈ range (2 * i + 1), aInt A (N + i - t)
    = aInt A N * ∏ j ∈ range i, (aInt A (N + (j + 1)) * aInt A (N - (j + 1))) := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [show 2 * (i + 1) + 1 = (2 * i + 1 + 1) + 1 by ring, prod_range_succ', prod_range_succ, prod_range_succ (n := i), ← mul_assoc,
      ← ih (by omega)]
    rw [show N + (i + 1) - (2 * i + 1 + 1) = N - (i + 1) by omega, Nat.sub_zero]
    simp only [show ∀ t, N + (i + 1) - (t + 1) = N + i - t by intro t; omega]
    ring

/-- `[N+i choose 2i+1] [2i+1]! = [N] ∏_{j=1}^{i} [N+j][N-j]`. -/
theorem sBinom_mul_aFact_symm {N i : ℕ} (h : i < N) : sBinom A (N + i) (2 * i + 1) * aFact A (2 * i + 1)
    = aInt A N * ∏ j ∈ range i, (aInt A (N + (j + 1)) * aInt A (N - (j + 1))) := by
  rw [sBinom_mul_aFact A (by omega), prod_aInt_symm A h]

/-! ### The Chebyshev polynomials in Habiro's basis -/

theorem aSum_eq (k : ℕ) : aSum A k = (A : K) ^ (2 * k) + ((A⁻¹ : Kˣ) : K) ^ (2 * k) := rfl

theorem sBinom_three_one (n : ℕ) : sBinom A (n + 2) 1 + sBinom A n 1 = aSum A 1 * sBinom A (n + 1) 1 := by
  simp only [sBinom_one, aSum_eq]
  have h0 := aInt_succ A (n + 1)
  have h1 := aInt_succ A n
  have h := pow_mul_inv_pow A 2
  rw [show 2 * (n + 1) = 2 * n + 2 by ring, pow_add] at h0
  linear_combination h0 - ((A⁻¹ : Kˣ) : K) ^ 2 * h1 - aInt A n * h

/-- `[n+2 choose k+2] + [n choose k+2] = [n choose k] + (a^{k+2} + a^{-(k+2)}) [n+1 choose k+2]`. -/
theorem sBinom_three {n k : ℕ} (h : k ≤ n) : sBinom A (n + 2) (k + 2) + sBinom A n (k + 2)
    = sBinom A n k + aSum A (k + 2) * sBinom A (n + 1) (k + 2) := by
  rcases h.lt_or_eq with h | rfl
  · have e1 := sBinom_pascal A (by omega : k + 1 ≤ n + 1)
    have e2 := sBinom_pascal A (by omega : k + 1 ≤ n)
    have e3 := sBinom_pascal' A (by omega : k ≤ n)
    rw [show n + 1 - (k + 1) = n - k by omega] at e1
    rw [e1, aSum_eq, e3]
    obtain ⟨m, rfl⟩ : ∃ m, n = k + 1 + m := ⟨n - (k + 1), by omega⟩
    rw [show k + 1 + m - (k + 1) = m by omega] at e2
    rw [show k + 1 + m - k = m + 1 by omega]
    have h1 := pow_mul_inv_pow A (2 * (m + 1))
    have h2 := pow_mul_inv_pow A (2 * (k + 1 + 1))
    have h3 : ((A⁻¹ : Kˣ) : K) ^ (2 * (m + 1)) * ((A⁻¹ : Kˣ) : K) ^ (2 * (k + 1))
        = ((A⁻¹ : Kˣ) : K) ^ (2 * (k + 1 + 1)) * ((A⁻¹ : Kˣ) : K) ^ (2 * m) := by rw [← pow_add, ← pow_add]; congr 1; ring
    linear_combination sBinom A (k + 1 + m) k * h1 - sBinom A (k + 1 + m) (k + 1 + 1) * h2 + sBinom A (k + 1 + m) (k + 1) * h3
      - ((A⁻¹ : Kˣ) : K) ^ (2 * (k + 1 + 1)) * e2
  · rw [sBinom_self, sBinom_self, sBinom_eq_zero A (by omega : k < k + 2), sBinom_eq_zero A (by omega : k + 1 < k + 2)]; ring

/-- The coefficient `(-1)^{d+i} [d+1+i choose 2i+1]`. -/
def chebCoeff (d i : ℕ) : K := (-1) ^ (d + i) * sBinom A (d + 1 + i) (2 * i + 1)

theorem chebCoeff_eq_zero {d i : ℕ} (h : d < i) : chebCoeff A d i = 0 := by
  rw [chebCoeff, sBinom_eq_zero A (by omega), mul_zero]

theorem chebCoeff_zero_rec (d : ℕ) : chebCoeff A (d + 2) 0 = -(aSum A 1 * chebCoeff A (d + 1) 0) - chebCoeff A d 0 := by
  have := sBinom_three_one A (d + 1)
  simp only [chebCoeff, add_zero, Nat.mul_zero, zero_add, pow_succ]
  linear_combination (-1) ^ d * this

theorem chebCoeff_succ_rec (d i : ℕ) : chebCoeff A (d + 2) (i + 1)
    = chebCoeff A (d + 1) i - aSum A (2 * i + 3) * chebCoeff A (d + 1) (i + 1) - chebCoeff A d (i + 1) := by
  by_cases h : 2 * i + 1 ≤ d + 2 + i
  · have := sBinom_three A h
    simp only [chebCoeff, show d + 2 + 1 + (i + 1) = d + 2 + i + 2 by ring, show 2 * (i + 1) + 1 = 2 * i + 1 + 2 by ring,
      show d + 1 + 1 + (i + 1) = d + 2 + i + 1 by ring, show d + 1 + (i + 1) = d + 2 + i by ring,
      show d + 1 + 1 + i = d + 2 + i by ring, show d + 1 + i = d + i + 1 by ring,
      pow_succ]
    rw [show 2 * i + 1 + 2 = 2 * i + 3 by ring] at this ⊢
    linear_combination -(-1) ^ (d + i) * this
  · rw [chebCoeff_eq_zero A (by omega), chebCoeff_eq_zero A (by omega), chebCoeff_eq_zero A (by omega), chebCoeff_eq_zero A (by omega)]
    ring

theorem X_mul_habR (i : ℕ) : X * habR A i = habR A (i + 1) - C (aSum A (2 * i + 1)) * habR A i := by
  rw [habR, habR, prod_range_succ]; ring

/-- **The colour `d + 1` in Habiro's basis**: `S_d(z) = Σ_i (-1)^{d+i} [d+1+i choose 2i+1] R_i`. -/
theorem chebyshevS_eq (d : ℕ) : ∀ M, d < M → Chebyshev.S K d = ∑ i ∈ range M, C (chebCoeff A d i) * habR A i := by
  induction d using Nat.twoStepInduction with
  | zero =>
    intro M hM
    rw [sum_eq_single_of_mem 0 (mem_range.2 hM) fun i _ hi => by rw [chebCoeff_eq_zero A (Nat.pos_of_ne_zero hi), C_0, zero_mul]]
    simp [chebCoeff, sBinom_one, aInt_one, habR]
  | one =>
    intro M hM
    obtain ⟨M, rfl⟩ : ∃ M', M = M' + 2 := ⟨M - 2, by omega⟩
    rw [sum_range_succ', sum_range_succ', sum_eq_zero fun i _ => by rw [chebCoeff_eq_zero A (by omega), C_0, zero_mul]]
    have h2 : aInt A 2 = aSum A 1 := by simp [aInt, aSum, sum_range_succ]
    simp [chebCoeff, sBinom_one, habR, sBinom_self, h2]
  | more d ih0 ih1 =>
    intro M hM
    obtain ⟨M, rfl⟩ : ∃ M', M = M' + 1 := ⟨M - 1, by omega⟩
    rw [show ((d + 2 : ℕ) : ℤ) = (d : ℤ) + 2 by push_cast; ring, Chebyshev.S_add_two, show (d : ℤ) + 1 = ((d + 1 : ℕ) : ℤ) by push_cast; ring]
    have e : (X : K[X]) * Chebyshev.S K ((d + 1 : ℕ) : ℤ) = ∑ i ∈ range M, C (chebCoeff A (d + 1) i) * habR A (i + 1)
        - ∑ i ∈ range (M + 1), C (chebCoeff A (d + 1) i) * (C (aSum A (2 * i + 1)) * habR A i) := by
      rw [ih1 (M + 1) (by omega), mul_sum]
      have : ∀ i, (X : K[X]) * (C (chebCoeff A (d + 1) i) * habR A i) = C (chebCoeff A (d + 1) i) * habR A (i + 1)
          - C (chebCoeff A (d + 1) i) * (C (aSum A (2 * i + 1)) * habR A i) := fun i => by
        rw [mul_left_comm, X_mul_habR, mul_sub]
      simp only [this]
      rw [sum_sub_distrib, sum_range_succ (n := M), chebCoeff_eq_zero A (by omega : d + 1 < M), C_0, zero_mul, add_zero]
    rw [e, ih0 (M + 1) (by omega), sum_range_succ' _ M, sum_range_succ' _ M, sum_range_succ' _ M, chebCoeff_zero_rec]
    simp only [chebCoeff_succ_rec, C_sub, C_mul, C_neg, sub_mul, sum_sub_distrib]
    have e2 : ∀ i, 2 * (i + 1) + 1 = 2 * i + 3 := fun i => by ring
    simp only [e2, mul_zero, zero_add, ← mul_assoc, mul_comm (C (aSum A _)) (C _)]
    ring

/-- The bracket of the unknot with colour `d + 1` is `(-1)^d [d+1]`. -/
theorem eval_chebyshevS (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2)) (d : ℕ) :
    (Chebyshev.S K d).eval δ = (-1) ^ d * aInt A (d + 1) := by
  rw [chebyshevS_eq A d (d + 1) d.lt_succ_self, eval_finset_sum, sum_eq_single_of_mem 0 (by simp) fun i _ hi => ?_]
  · simp [chebCoeff, sBinom_one, habR]
  · obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hi
    rw [habR, eval_mul, eval_prod, prod_eq_zero (i := 0) (by simp), mul_zero]
    simp only [hδ, aSum, eval_add, eval_X, eval_C]; ring

/-! ### The Borromean rings -/

section Borromean

variable (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

theorem bor_C_mul_right (c : K) (p r s : K[X]) : bor A hδ p r (C c * s) = c * bor A hδ p r s := by
  rw [bor_eq, bor_eq]
  simp only [Polynomial.sum_def, mul_sum]
  refine sum_congr rfl fun l _ => sum_congr rfl fun m _ => ?_
  rw [map_mul, aeval_C, Module.algebraMap_end_eq_smul_id, Module.End.mul_apply, LinearMap.smul_apply, LinearMap.id_apply, Linear.comp_smul]
  refine (congrArg (_ * ·) (closure_smul _ _ _)).trans ?_
  ring

theorem bor_C_mul_left (c : K) (p r s : K[X]) : bor A hδ (C c * s) p r = c * bor A hδ s p r := by
  rw [bor_cyclic, bor_C_mul_right, ← bor_cyclic]

theorem bor_C_mul_mid (c : K) (p r s : K[X]) : bor A hδ p (C c * s) r = c * bor A hδ p s r := by
  rw [bor_cyclic, bor_C_mul_left, ← bor_cyclic]

theorem bor_zero_right (p r : K[X]) : bor A hδ p r 0 = 0 := by simp [bor, Polynomial.sum_def]

theorem bor_zero_left (p r : K[X]) : bor A hδ 0 p r = 0 := by rw [bor_cyclic, bor_zero_right]

theorem bor_zero_mid (p r : K[X]) : bor A hδ p 0 r = 0 := by rw [bor_cyclic, bor_zero_left]

theorem bor_sum_right (p r : K[X]) (S : Finset ℕ) (f : ℕ → K[X]) :
    bor A hδ p r (∑ i ∈ S, f i) = ∑ i ∈ S, bor A hδ p r (f i) :=
  map_sum (⟨⟨bor A hδ p r, bor_zero_right A hδ p r⟩, bor_add_right A hδ p r⟩ : K[X] →+ K) f S

theorem bor_sum_left (p r : K[X]) (S : Finset ℕ) (f : ℕ → K[X]) :
    bor A hδ (∑ i ∈ S, f i) p r = ∑ i ∈ S, bor A hδ (f i) p r :=
  map_sum (⟨⟨fun s => bor A hδ s p r, bor_zero_left A hδ p r⟩, bor_add_left A hδ p r⟩ : K[X] →+ K) f S

theorem bor_sum_mid (p r : K[X]) (S : Finset ℕ) (f : ℕ → K[X]) :
    bor A hδ p (∑ i ∈ S, f i) r = ∑ i ∈ S, bor A hδ p (f i) r :=
  map_sum (⟨⟨fun s => bor A hδ p s r, bor_zero_mid A hδ p r⟩, bor_add_mid A hδ p r⟩ : K[X] →+ K) f S

/-- A combination of Habiro's basis elements in each component: only the diagonal terms remain. -/
theorem bor_habR_comb (x y z : ℕ → K) (M : ℕ) :
    bor A hδ (∑ i ∈ range M, C (x i) * habR A i) (∑ i ∈ range M, C (y i) * habR A i) (∑ i ∈ range M, C (z i) * habR A i)
      = ∑ i ∈ range M, x i * y i * z i *
        (((A : K) ^ 2 - ((A⁻¹ : Kˣ) : K) ^ 2) ^ (4 * i) * aFact A i ^ 2 * aFact A (2 * i + 1)) := by
  rw [bor_sum_left]
  refine sum_congr rfl fun i hi => ?_
  rw [bor_sum_mid, sum_eq_single_of_mem i hi fun j _ hj => ?_, bor_sum_right, sum_eq_single_of_mem i hi fun k _ hk => ?_]
  · rw [bor_C_mul_left, bor_C_mul_mid, bor_C_mul_right, (habiroProp71 A hδ).2]; ring
  · rw [bor_C_mul_left, bor_C_mul_mid, bor_C_mul_right, (habiroProp71 A hδ).1 _ _ _ fun h => hk h.2.symm]; ring
  · rw [bor_sum_right]
    refine sum_eq_zero fun k _ => ?_
    rw [bor_C_mul_left, bor_C_mul_mid, bor_C_mul_right, (habiroProp71 A hδ).1 _ _ _ fun h => hj h.1.symm]; ring

/-- `Σ_{i<N} (-1)^i [N+i choose 2i+1]² (a - a⁻¹)^{4i} [i]!² ∏_{j=1}^{i} [N+j][N-j]`, `a = A²`. -/
def borJones (N : ℕ) : K := ∑ i ∈ range N, (-1) ^ i * sBinom A (N + i) (2 * i + 1) ^ 2 *
  (((A : K) ^ 2 - ((A⁻¹ : Kˣ) : K) ^ 2) ^ (4 * i) * aFact A i ^ 2 *
    ∏ j ∈ range i, (aInt A (N + (j + 1)) * aInt A (N - (j + 1))))

/-- **The coloured Jones polynomial of the Borromean rings.** With the colour `N = d + 1` on each component, the bracket is
the bracket of the unknot with colour `N` times `borJones A N`. -/
theorem bor_chebyshevS (d : ℕ) : bor A hδ (Chebyshev.S K d) (Chebyshev.S K d) (Chebyshev.S K d)
    = (Chebyshev.S K d).eval δ * borJones A (d + 1) := by
  rw [eval_chebyshevS A hδ, chebyshevS_eq A d (d + 1) d.lt_succ_self, bor_habR_comb, borJones, mul_sum]
  refine sum_congr rfl fun i hi => ?_
  have h := sBinom_mul_aFact_symm A (mem_range.1 hi)
  have h1 : ((-1 : K) ^ (d + i)) ^ 2 = 1 := by rw [← pow_mul, mul_comm, pow_mul, neg_one_sq, one_pow]
  simp only [chebCoeff]
  rw [pow_add] at h1 ⊢
  set D := (A : K) ^ 2 - ((A⁻¹ : Kˣ) : K) ^ 2
  set P := ∏ j ∈ range i, (aInt A (d + 1 + (j + 1)) * aInt A (d + 1 - (j + 1)))
  set B := sBinom A (d + 1 + i) (2 * i + 1)
  linear_combination ((-1) ^ d * (-1) ^ i) ^ 3 * B ^ 2 * D ^ (4 * i) * aFact A i ^ 2 * h
    + (-1) ^ d * (-1) ^ i * B ^ 2 * D ^ (4 * i) * aFact A i ^ 2 * aInt A (d + 1) * P * h1

end Borromean

end QOU.HeckeTemperleyLieb.TLRect
