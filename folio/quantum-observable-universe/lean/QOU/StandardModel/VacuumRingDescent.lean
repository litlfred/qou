/-
  What of the aether deformation parameter descends to the vacuum ring.

  Owner, 2026-12-14 (issues #14247, follow-up): *"q is (point in) in quadratic extension of
  vacuum ring"*, *"I meant x² − δx+1"*, and the card *"Separate follow-up PR"* on pulling the
  corpus back to the vacuum ring and `δ`.

  Setting: `k` a commutative ring (the vacuum ring), `δ ∈ k` (the loop value), `K` a commutative
  `k`-algebra (for instance `k′ = k[x]/(x² − δx + 1)`), and `q, q' ∈ K` with `q q' = 1` and
  `q + q' = δ`. So `q' = q⁻¹` and `q, q⁻¹` are the two roots of `x² − δx + 1`; the bar
  involution exchanges them. Define in `k`, by the Chebyshev recursions,

      s₀ = 2, s₁ = δ, s_{n+2} = δ s_{n+1} − s_n,
      u₀ = 0, u₁ = 1, u_{n+2} = δ u_{n+1} − u_n.

  Then (`pow_add_pow_eq`, `pow_sub_pow_eq`, `qint_eq`):

      qⁿ + q⁻ⁿ = s_n(δ),    qⁿ − q⁻ⁿ = (q − q⁻¹)·u_n(δ),
      [n]_q = Σ_{i<n} q^{n−1−i} q⁻ⁱ = u_n(δ),

  and `h = q − q⁻¹` satisfies `h² = δ² − 4`, `1 + h² = δ² − 3` (`h_sq_eq`, `one_add_h_sq_eq`).
  So every q-integer, every `qⁿ + q⁻ⁿ`, and `h²` are images of elements of the vacuum ring; only
  odd powers of `h` need the extension. The photon vertex `V = σ₀σ₁⁻¹` therefore satisfies a cubic
  with coefficients in `k`: `(V − 1)(V² + (δ² − 3)V + 1) = 0` (`vertex_cubic_vacuum`).

  No division, no field, no numerical `q` (§7c).

  -- Ref: [kassel1995] C. Kassel, Quantum Groups, GTM 155 (1995), §VI.1 (q-integers)
  -- Ref: [leitner2026] prop:q-integers-over-vacuum-ring, prop:hecke-relations-from-braiding
-/
import QOU.StandardModel.HeckeRelationsFromBraiding
import Mathlib.Algebra.BigOperators.Intervals

set_option autoImplicit false

namespace QOU.StandardModel.VacuumRingDescent

open QOU.Mass.BorromeanPhotonFactorisation (HeckeH3Rel vertex vertex_cubic_factor)

variable {k : Type*} [CommRing k]

/-- `s_n(δ)`: `s₀ = 2`, `s₁ = δ`, `s_{n+2} = δ s_{n+1} − s_n`. -/
def chebS (δ : k) : ℕ → k
  | 0 => 2
  | 1 => δ
  | n + 2 => δ * chebS δ (n + 1) - chebS δ n

/-- `u_n(δ)`: `u₀ = 0`, `u₁ = 1`, `u_{n+2} = δ u_{n+1} − u_n`. -/
def chebU (δ : k) : ℕ → k
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * chebU δ (n + 1) - chebU δ n


/-- **Cassini identity for `u_n(δ)`:** `u_{n+1}² − u_n u_{n+2} = 1`. With `u_n = [n]_q` this is
the Chebyshev identity `[n+1]_q² − 1 = [n]_q [n+2]_q`, an identity in `δ` alone. -/
theorem chebU_cassini (δ : k) (n : ℕ) :
    chebU δ (n + 1) ^ 2 - chebU δ n * chebU δ (n + 2) = 1 := by
  induction n with
  | zero => simp [chebU]
  | succ m ih =>
    have e2 : chebU δ (m + 2) = δ * chebU δ (m + 1) - chebU δ m := rfl
    have e3 : chebU δ (m + 1 + 2) = δ * chebU δ (m + 2) - chebU δ (m + 1) := rfl
    rw [e3, show m + 1 + 1 = m + 2 from rfl]
    linear_combination ih + chebU δ (m + 2) * e2

variable {K : Type*} [CommRing K] [Algebra k K]
variable {δ : k} {q q' : K}

/-- The balanced q-integer `[n]_q = Σ_{i<n} q^{n−1−i} q⁻ⁱ`. -/
def qint (q q' : K) (n : ℕ) : K := ∑ i ∈ Finset.range n, q ^ (n - 1 - i) * q' ^ i

theorem qint_succ_succ (q q' : K) (hq : q * q' = 1) (m : ℕ) :
    qint q q' (m + 2) = (q + q') * qint q q' (m + 1) - qint q q' m := by
  -- `[m+2] = q[m+1] + q'^(m+1)` and `[m+1] = q'[m] + q^m`, and `q q' = 1`.
  have hA : ∀ n, qint q q' (n + 1) = q * qint q q' n + q' ^ n := by
    intro n
    unfold qint
    rw [Finset.sum_range_succ, Finset.mul_sum]
    congr 1
    · refine Finset.sum_congr rfl fun i hi => ?_
      have : n + 1 - 1 - i = (n - 1 - i) + 1 := by
        have := Finset.mem_range.mp hi; omega
      rw [this, pow_succ]; ring
    · simp
  have hB : ∀ n, qint q q' (n + 1) = q' * qint q q' n + q ^ n := by
    intro n
    unfold qint
    rw [Finset.sum_range_succ', Finset.mul_sum]
    congr 1
    · refine Finset.sum_congr rfl fun i hi => ?_
      have : n + 1 - 1 - (i + 1) = n - 1 - i := by omega
      rw [this, pow_succ]; ring
    · simp
  rw [hA (m + 1), hB m]
  linear_combination q' * (hB m) - q' * (hA m) - qint q q' m * hq

section
variable (hq : q * q' = 1) (hδ : q + q' = algebraMap k K δ)
include hq hδ

/-- **`qⁿ + q⁻ⁿ = s_n(δ)`.** -/
theorem pow_add_pow_eq (n : ℕ) : q ^ n + q' ^ n = algebraMap k K (chebS δ n) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp only [chebS, pow_zero, map_ofNat]; norm_num
    | 1, _ => simp [chebS, hδ]
    | m + 2, ih =>
      have h1 := ih (m + 1) (by omega)
      have h0 := ih m (by omega)
      simp only [chebS, map_sub, map_mul, ← h1, ← h0, ← hδ]
      linear_combination -(q ^ m + q' ^ m) * hq

/-- **`qⁿ − q⁻ⁿ = (q − q⁻¹)·u_n(δ)`.** -/
theorem pow_sub_pow_eq (n : ℕ) : q ^ n - q' ^ n = (q - q') * algebraMap k K (chebU δ n) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [chebU]
    | 1, _ => simp [chebU]
    | m + 2, ih =>
      have h1 := ih (m + 1) (by omega)
      have h0 := ih m (by omega)
      simp only [chebU, map_sub, map_mul, ← hδ]
      linear_combination (q + q') * h1 - h0 - (q ^ m - q' ^ m) * hq

/-- **The q-integers are values of the vacuum ring:** `[n]_q = u_n(δ)`. -/
theorem qint_eq (n : ℕ) : qint q q' n = algebraMap k K (chebU δ n) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [qint, chebU]
    | 1, _ => simp [qint, chebU]
    | m + 2, ih =>
      rw [qint_succ_succ q q' hq, ih (m + 1) (by omega), ih m (by omega), hδ]
      simp [chebU, map_sub, map_mul]

/-- **`h² = δ² − 4`** for `h = q − q⁻¹`. -/
theorem h_sq_eq : (q - q') ^ 2 = algebraMap k K (δ ^ 2 - 4) := by
  rw [map_sub, map_pow, map_ofNat, ← hδ]
  linear_combination (-4 : K) * hq

/-- **`1 + h² = δ² − 3`.** -/
theorem one_add_h_sq_eq : 1 + (q - q') ^ 2 = algebraMap k K (δ ^ 2 - 3) := by
  rw [h_sq_eq hq hδ, ← map_one (algebraMap k K), ← map_add]
  congr 1; ring

/-- **The photon vertex satisfies a cubic over the vacuum ring:**
`(V − 1)(V² + (δ² − 3)V + 1) = 0`, for any `K`-algebra elements with the `H₃(q)` relations. -/
theorem vertex_cubic_vacuum {A : Type*} [Ring A] [Algebra K A] {a b : A}
    (H : HeckeH3Rel (q - q') a b) :
    (vertex (q - q') a b - 1) * (vertex (q - q') a b * vertex (q - q') a b
      + algebraMap k K (δ ^ 2 - 3) • vertex (q - q') a b + 1) = 0 := by
  have := vertex_cubic_factor H
  rwa [one_add_h_sq_eq hq hδ] at this

end



/-- **The classical point is `δ = 2`:** `q (δ − 2) = (q − 1)²`, so `δ − 2` is a bar-invariant
coordinate vanishing to second order at `q = 1`. -/
theorem classical_point (hq : q * q' = 1) (hδ : q + q' = algebraMap k K δ) :
    q * algebraMap k K (δ - 2) = (q - 1) ^ 2 := by
  rw [map_sub, map_ofNat, ← hδ]
  linear_combination hq

section QuadExt

open HeckeRelationsFromBraiding

/-- **In `k′ = k[x]/(x² − δx + 1)`, every q-integer lies in the vacuum ring:**
`[n]_q = u_n(δ)` with `q` the class of `x` and `q⁻¹ = δ − q`. -/
theorem quadExt_qint_eq (δ : k) (n : ℕ) :
    qint (qRoot δ) (algebraMap k (QuadExt δ) δ - qRoot δ) n
      = algebraMap k (QuadExt δ) (chebU δ n) :=
  qint_eq (qRoot_mul_inv δ) (by ring) n

/-- **In `k′`, `qⁿ + q⁻ⁿ = s_n(δ)` lies in the vacuum ring.** -/
theorem quadExt_pow_add_pow_eq (δ : k) (n : ℕ) :
    qRoot δ ^ n + (algebraMap k (QuadExt δ) δ - qRoot δ) ^ n
      = algebraMap k (QuadExt δ) (chebS δ n) :=
  pow_add_pow_eq (qRoot_mul_inv δ) (by ring) n

end QuadExt

end QOU.StandardModel.VacuumRingDescent
