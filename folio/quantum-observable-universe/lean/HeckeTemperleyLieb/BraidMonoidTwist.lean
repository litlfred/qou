import MathlibExt.ConsecutiveWord
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.NoncommRing

/-!
# The Murphy elements multiply to the full twist, in every monoid

Let `s₀, s₁, …, s_{N−1}` be elements of a monoid that satisfy the braid relations
`sᵢ s_{i+1} sᵢ = s_{i+1} sᵢ s_{i+1}` and commute when their indices differ by at least 2. No
quadratic relation, no inverse and no addition is used, so everything here holds in the braid
monoid and in each of its images: the Hecke algebra, endomorphisms in a braided category.

With the Murphy elements `L₀ = 1`, `L_{k+1} = s_k L_k s_k`, the half twist `Δ₀ = 1`,
`Δ_{k+1} = Δ_k · (s_{k−1} ⋯ s₀)`, and `n ≤ N`:

* `halfTwist_sq_eq_murphy`: `Δ_{n+1}² = L₀ L₁ ⋯ L_n`;
* `ascPow_eq_murphyProd`: `(s₀ s₁ ⋯ s_{n−1})^(n+1) = L₀ L₁ ⋯ L_n`;
* `ascPow_eq_halfTwist_sq`: so the two usual words for the full twist agree.

*The square of the half twist.* The half twist has a second factorisation
`Δ_{k+1} = (s₀ ⋯ s_{k−1}) Δ_k`, so `Δ_{k+1}² = Δ_k (s_{k−1} ⋯ s₀)(s₀ ⋯ s_{k−1}) Δ_k = Δ_k L_k Δ_k`.
The element `L_k` commutes with `sⱼ` for `j ≤ k − 2`, hence with `Δ_k`, and `Δ_{k+1}² = Δ_k² L_k`.

*The power of the ascending word.* Write `γ_p = s₀ ⋯ s_{p−1}`. Moving a generator through `γ_p`
lowers its index by one, `s_{j+1} γ_p = γ_p s_j` (`gen_mul_asc`). Since `γ_{n+1} = γ_n s_n`, this
gives `γ_{n+1}^k = γ_n^k · s_n s_{n−1} ⋯ s_{n−k+1}` by induction on `k` (`asc_pow`), and at
`k = n + 1` one more factor `γ_{n+1}` turns the descending word into `L_{n+1}`.

Refs: [jucys1974]; [murphy1992]; [kassel2008] (braid groups, the Garside element).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl

namespace BraidMonoidTwist

/-! ## The square of the half twist -/

variable {M : Type*} [Monoid M] (s : ℕ → M)

/-- Murphy elements `L₀ = 1`, `L_{k+1} = s_k L_k s_k`. -/
def murphy : ℕ → M
  | 0 => 1
  | k + 1 => s k * murphy k * s k

/-- Descending word `s_{k−1} ⋯ s₀`. -/
def desc : ℕ → M
  | 0 => 1
  | k + 1 => s k * desc k

/-- Ascending word `s₀ ⋯ s_{k−1}`. -/
def asc : ℕ → M
  | 0 => 1
  | k + 1 => asc k * s k

/-- Half twist `Δ₀ = 1`, `Δ_{k+1} = Δ_k · (s_{k−1} ⋯ s₀)`. -/
def halfTwist : ℕ → M
  | 0 => 1
  | k + 1 => halfTwist k * desc s k

/-- Ordered Murphy product `L₀ L₁ ⋯ L_{n−1}`. -/
def murphyProd : ℕ → M
  | 0 => 1
  | k + 1 => murphyProd k * murphy s k

@[simp] theorem murphy_zero : murphy s 0 = 1 := rfl
theorem murphy_succ (k : ℕ) : murphy s (k + 1) = s k * murphy s k * s k := rfl
@[simp] theorem asc_zero : asc s 0 = 1 := rfl
theorem asc_succ (k : ℕ) : asc s (k + 1) = asc s k * s k := rfl
@[simp] theorem murphyProd_zero : murphyProd s 0 = 1 := rfl
theorem murphyProd_succ (k : ℕ) : murphyProd s (k + 1) = murphyProd s k * murphy s k := rfl

variable {s} {N : ℕ}

/-- The two words are those of `MathlibExt.ConsecutiveWord` that start at `s₀`. -/
theorem asc_eq : ∀ k, asc s k = ConsecutiveWord.asc s 0 k
  | 0 => rfl
  | k + 1 => by rw [asc, asc_eq k, ConsecutiveWord.asc_zero_succ]

theorem desc_eq : ∀ k, desc s k = ConsecutiveWord.desc s 0 k
  | 0 => rfl
  | k + 1 => by rw [desc, desc_eq k, ConsecutiveWord.desc_zero_succ]

/-- `L_k = (s_{k−1}⋯s₀)(s₀⋯s_{k−1})`; no relations needed. -/
theorem murphy_eq_desc_asc : ∀ k, murphy s k = desc s k * asc s k
  | 0 => by simp [murphy, desc, asc]
  | k + 1 => by
      simp only [murphy, desc, asc, murphy_eq_desc_asc k, mul_assoc]

section Relations

variable (hbraid : ∀ i, i + 1 < N → s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1))
  (hfar : ∀ i j, j + 2 ≤ i → i < N → s i * s j = s j * s i)
include hfar

/-- A generator far above commutes with the descending word. -/
theorem desc_comm (k j : ℕ) (hk : k + 1 ≤ j) (hj : j < N) :
    s j * desc s k = desc s k * s j := by
  rw [desc_eq]
  exact ConsecutiveWord.commute_desc fun i _ hi => hfar j i (by omega) hj

/-- A generator `s_j` with `j ≥ k` commutes with `Δ_k`. -/
theorem halfTwist_comm_gen : ∀ k j, k ≤ j → j < N → s j * halfTwist s k = halfTwist s k * s j
  | 0, _, _, _ => by simp [halfTwist]
  | k + 1, j, hk, hj => by
      simp only [halfTwist]
      rw [← mul_assoc, halfTwist_comm_gen k j (by omega) hj, mul_assoc,
        desc_comm hfar k j (by omega) hj, mul_assoc]

/-- `Δ_{k+1} = (s₀ ⋯ s_{k−1}) · Δ_k`. -/
theorem halfTwist_succ_asc : ∀ k, k ≤ N → halfTwist s (k + 1) = asc s k * halfTwist s k
  | 0, _ => by simp [halfTwist, desc, asc]
  | k + 1, hk => by
      have ih := halfTwist_succ_asc k (by omega)
      calc halfTwist s (k + 2) = halfTwist s (k + 1) * (s k * desc s k) := rfl
        _ = asc s k * (halfTwist s k * s k) * desc s k := by rw [ih]; simp only [mul_assoc]
        _ = asc s k * (s k * halfTwist s k) * desc s k := by
              rw [halfTwist_comm_gen hfar k k le_rfl (by omega)]
        _ = asc s (k + 1) * halfTwist s (k + 1) := by
              simp only [asc, halfTwist, mul_assoc]

/-- A generator far above commutes with `L_k`. -/
theorem murphy_comm_up : ∀ k j, k + 1 ≤ j → j < N → s j * murphy s k = murphy s k * s j
  | 0, _, _, _ => by simp [murphy]
  | k + 1, j, hk, hj => by
      simp only [murphy]
      rw [← mul_assoc, ← mul_assoc, hfar j k (by omega) hj, mul_assoc (s k),
        murphy_comm_up k j (by omega) hj, mul_assoc, mul_assoc, hfar j k (by omega) hj,
        ← mul_assoc, ← mul_assoc]

include hbraid in
/-- A generator `s_j` with `j ≤ k − 2` commutes with `L_k`. -/
theorem murphy_comm_down : ∀ k j, j + 2 ≤ k → k ≤ N → s j * murphy s k = murphy s k * s j
  | 0, _, h, _ => by omega
  | k + 1, j, hk, hkN => by
      rcases Nat.lt_or_ge (j + 2) (k + 1) with hlt | hge
      · simp only [murphy]
        have hf : s k * s j = s j * s k := hfar k j (by omega) (by omega)
        rw [← mul_assoc, ← mul_assoc, ← hf, mul_assoc (s k),
          murphy_comm_down k j (by omega) (by omega), mul_assoc, mul_assoc, ← hf,
          ← mul_assoc, ← mul_assoc]
      · -- k = j + 1:  L_{k+1} = s_k s_j L_j s_j s_k, and L_j commutes with s_k
        obtain rfl : k = j + 1 := by omega
        have hB : s (j + 1) * murphy s j = murphy s j * s (j + 1) :=
          murphy_comm_up hfar j (j + 1) le_rfl (by omega)
        have hb := hbraid j (by omega)
        set B := murphy s j
        set t := s (j + 1)
        set u := s j
        show u * (t * (u * B * u) * t) = t * (u * B * u) * t * u
        calc u * (t * (u * B * u) * t) = (u * t * u) * B * (u * t) := by noncomm_ring
          _ = (t * u * t) * B * (u * t) := by rw [hb]
          _ = t * u * (t * B) * u * t := by noncomm_ring
          _ = t * u * (B * t) * u * t := by rw [hB]
          _ = t * u * B * (t * u * t) := by noncomm_ring
          _ = t * u * B * (u * t * u) := by rw [hb]
          _ = t * (u * B * u) * t * u := by noncomm_ring

include hbraid in
/-- The Murphy elements commute. -/
theorem murphy_comm {k : ℕ} (hk : k ≤ N) : ∀ m, m ≤ k → Commute (murphy s m) (murphy s k)
  | 0, _ => Commute.one_left _
  | m + 1, hm => by
      rcases hm.eq_or_lt with rfl | hlt
      · exact Commute.refl _
      · have hs : Commute (s m) (murphy s k) := murphy_comm_down hbraid hfar k m (by omega) hk
        exact (hs.mul_left (murphy_comm hk m (by omega))).mul_left hs

include hbraid in
/-- The descending word `s_{m−1}⋯s₀` commutes with `L_k` when `m + 1 ≤ k`. -/
theorem desc_comm_murphy : ∀ m k, m + 1 ≤ k → k ≤ N → desc s m * murphy s k = murphy s k * desc s m
  | 0, _, _, _ => by simp [desc]
  | m + 1, k, hm, hk => by
      simp only [desc]
      rw [mul_assoc, desc_comm_murphy m k (by omega) hk, ← mul_assoc,
        murphy_comm_down hbraid hfar k m (by omega) hk, mul_assoc]

include hbraid in
/-- `Δ_m` commutes with `L_k` for `m ≤ k`. -/
theorem halfTwist_comm_murphy : ∀ m k, m ≤ k → k ≤ N →
    halfTwist s m * murphy s k = murphy s k * halfTwist s m
  | 0, _, _, _ => by simp [halfTwist]
  | m + 1, k, hm, hk => by
      simp only [halfTwist]
      rw [mul_assoc, desc_comm_murphy hbraid hfar m k (by omega) hk, ← mul_assoc,
        halfTwist_comm_murphy m k (by omega) hk, mul_assoc]

include hbraid in
/-- **The full twist is the product of the Murphy elements**: `Δ_n² = L₀ ⋯ L_{n−1}` for
`n ≤ N + 1`. -/
theorem halfTwist_sq_eq_murphy : ∀ n, n ≤ N + 1 → halfTwist s n * halfTwist s n = murphyProd s n
  | 0, _ => by simp [halfTwist, murphyProd]
  | k + 1, hk => by
      have ih := halfTwist_sq_eq_murphy k (by omega)
      calc halfTwist s (k + 1) * halfTwist s (k + 1)
          = halfTwist s k * (desc s k * asc s k) * halfTwist s k := by
            conv_lhs => rw [show halfTwist s (k + 1) * halfTwist s (k + 1)
              = halfTwist s (k + 1) * (asc s k * halfTwist s k) by
                rw [← halfTwist_succ_asc hfar k (by omega)]]
            simp only [halfTwist, mul_assoc]
        _ = halfTwist s k * murphy s k * halfTwist s k := by rw [murphy_eq_desc_asc]
        _ = halfTwist s k * halfTwist s k * murphy s k := by
            rw [mul_assoc, ← halfTwist_comm_murphy hbraid hfar k k le_rfl (by omega), mul_assoc]
        _ = murphyProd s (k + 1) := by rw [ih]; rfl

end Relations

/-! ## The power of the ascending word -/

section Power

variable (s) in
/-- `s_n s_{n-1} ⋯ s_{n-k+1}`, a descending word with `k` letters. -/
def descFrom : ℕ → ℕ → M
  | _, 0 => 1
  | n, k + 1 => s n * descFrom (n - 1) k

variable (s) in
theorem descFrom_full : ∀ n, descFrom s n (n + 1) = desc s (n + 1)
  | 0 => rfl
  | n + 1 => by rw [descFrom, Nat.add_sub_cancel, descFrom_full n]; rfl

variable (hbraid : ∀ i, i + 1 < N → s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1))
  (hfar : ∀ i j, j + 2 ≤ i → i < N → s i * s j = s j * s i)
include hfar

include hbraid

/-- Moving a generator through `s₀ ⋯ s_{p-1}` lowers its index by one. -/
theorem gen_mul_asc (j p : ℕ) (hj : j + 2 ≤ p) (hp : p ≤ N) :
    s (j + 1) * asc s p = asc s p * s j := by
  rw [asc_eq]
  exact ConsecutiveWord.gen_mul_asc (Nat.zero_le j) (by omega) (hbraid j (by omega))
    (fun i _ hi => hfar (j + 1) i (by omega) (by omega))
    fun i hi _ => (hfar i j hi (by omega)).symm

theorem descFrom_mul_asc {p : ℕ} (hp : p ≤ N) : ∀ k m, k ≤ m + 1 → m + 2 ≤ p →
    descFrom s (m + 1) k * asc s p = asc s p * descFrom s m k
  | 0, _, _, _ => by simp [descFrom]
  | 1, m, _, hm => by
      simp only [descFrom, mul_one]
      exact gen_mul_asc hbraid hfar m p hm hp
  | k + 2, m, hk, hm => by
      obtain ⟨m, rfl⟩ : ∃ i, m = i + 1 := ⟨m - 1, by omega⟩
      rw [descFrom, Nat.add_sub_cancel, mul_assoc, descFrom_mul_asc hp (k + 1) m (by omega)
        (by omega), ← mul_assoc, gen_mul_asc hbraid hfar (m + 1) p hm hp, mul_assoc]
      rfl

theorem asc_pow (n : ℕ) (hn : n + 1 ≤ N) : ∀ k, k ≤ n + 1 →
    asc s (n + 1) ^ k = asc s n ^ k * descFrom s n k
  | 0, _ => by simp [descFrom]
  | k + 1, hk => by
      have h : descFrom s n k * asc s (n + 1) = asc s (n + 1) * descFrom s (n - 1) k := by
        rcases k with _ | k
        · simp [descFrom]
        · obtain ⟨m, rfl⟩ : ∃ i, n = i + 1 := ⟨n - 1, by omega⟩
          exact descFrom_mul_asc hbraid hfar hn (k + 1) m (by omega) (by omega)
      rw [pow_succ, asc_pow n hn k (by omega), mul_assoc, h, pow_succ, descFrom]
      simp only [asc, mul_assoc]

/-- **The full twist is a power**: `(s₀ ⋯ s_{n-1})^(n+1) = L₀ L₁ ⋯ L_n`. -/
theorem ascPow_eq_murphyProd : ∀ n, n ≤ N → asc s n ^ (n + 1) = murphyProd s (n + 1)
  | 0, _ => by simp [asc, murphyProd, murphy]
  | n + 1, hn => by
      rw [pow_succ, asc_pow hbraid hfar n hn (n + 1) le_rfl,
        ascPow_eq_murphyProd n (by omega), descFrom_full, mul_assoc, ← murphy_eq_desc_asc]
      rfl

/-- `(s₀ ⋯ s_{n-1})^(n+1) = Δ²`. -/
theorem ascPow_eq_halfTwist_sq (n : ℕ) (hn : n ≤ N) :
    asc s n ^ (n + 1) = halfTwist s (n + 1) * halfTwist s (n + 1) := by
  rw [ascPow_eq_murphyProd hbraid hfar n hn, halfTwist_sq_eq_murphy hbraid hfar (n + 1) (by omega)]

end Power

end BraidMonoidTwist

end QOU.SchurWeyl
