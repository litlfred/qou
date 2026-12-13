import HeckeTemperleyLieb.MurphyProductScalar

/-!
# The full twist is the product of the Murphy elements, for every number of strands

Work in any monoid `M` with elements `s₀, s₁, …, s_{N−1}` satisfying the braid relations
`sᵢ s_{i+1} sᵢ = s_{i+1} sᵢ s_{i+1}` and far commutation `sᵢ sⱼ = sⱼ sᵢ` for `|i − j| ≥ 2`. No
quadratic relation and no inverses are used, so the result holds in the braid monoid and in every
image of it (the Hecke algebra, any braided monoidal category).

Define

* the Murphy elements `L₀ = 1`, `L_{k+1} = s_k L_k s_k`;
* the half twist `Δ₀ = 1`, `Δ_{k+1} = Δ_k · (s_{k−1} ⋯ s₀)`.

**Main statement** (`halfTwist_sq_eq_murphy`): for `n ≤ N + 1`,

  `Δ_n² = L₀ L₁ ⋯ L_{n−1}`.

The proof has three steps, each using only the two relations:

1. `Δ_{k+1} = (s₀ ⋯ s_{k−1}) · Δ_k` (`halfTwist_succ_asc`), because `s_k` commutes with `Δ_k`;
2. `L_k = (s_{k−1} ⋯ s₀)(s₀ ⋯ s_{k−1})` (`murphy_eq_desc_asc`);
3. `L_k` commutes with `Δ_k` (`halfTwist_comm_murphy`), because it commutes with every `sⱼ`,
   `j ≤ k − 2`. The case `j = k − 2` is one braid move.

So `Δ_{k+1}² = Δ_k (s_{k−1}⋯s₀)(s₀⋯s_{k−1}) Δ_k = Δ_k L_k Δ_k = Δ_k² L_k`, and induction finishes.

`hecke_halfTwist_sq_eq_murphyProduct` specialises to `H_{n+1}(q)`, and
`seminormalRep_halfTwist_sq` combines it with `MurphyProductScalar`: the full twist `Δ²` acts on
the seminormal representation of every shape `μ` as `q^{2c(μ)}`.

Refs: [jucys1974]; [murphy1992]; [kassel2008] (braid groups, the Garside element).
-/

namespace QOU.SchurWeyl

namespace BraidMonoidTwist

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

variable {s} {N : ℕ}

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
theorem desc_comm : ∀ k j, k + 1 ≤ j → j < N → s j * desc s k = desc s k * s j
  | 0, _, _, _ => by simp [desc]
  | k + 1, j, hk, hj => by
      simp only [desc]
      rw [← mul_assoc, hfar j k (by omega) hj, mul_assoc, desc_comm k j (by omega) hj, mul_assoc]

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

end BraidMonoidTwist

/-! ## In the Hecke algebra -/

open BraidMonoidTwist SeminormalRep Hecke

/-- The Hecke generators as a sequence, frozen to `1` beyond the last one. -/
noncomputable def heckeGen (K : Type*) [CommRing K] (q qi : K) (n : ℕ) (i : ℕ) : Hecke K q qi n :=
  if h : i < n then σ K q qi n ⟨i, h⟩ else 1

theorem heckeGen_braid (K : Type*) [CommRing K] (q qi : K) (n : ℕ) :
    ∀ i, i + 1 < n → heckeGen K q qi n i * heckeGen K q qi n (i + 1) * heckeGen K q qi n i
      = heckeGen K q qi n (i + 1) * heckeGen K q qi n i * heckeGen K q qi n (i + 1) := by
  intro i hi
  simp only [heckeGen, dif_pos hi, dif_pos (show i < n by omega)]
  exact σ_braid K q qi n ⟨i, by omega⟩ hi

theorem heckeGen_far (K : Type*) [CommRing K] (q qi : K) (n : ℕ) :
    ∀ i j, j + 2 ≤ i → i < n → heckeGen K q qi n i * heckeGen K q qi n j
      = heckeGen K q qi n j * heckeGen K q qi n i := by
  intro i j hij hi
  simp only [heckeGen, dif_pos hi, dif_pos (show j < n by omega)]
  exact σ_commute K q qi n ⟨i, hi⟩ ⟨j, by omega⟩ hij

/-- The abstract Murphy elements are the Hecke ones. -/
theorem murphy_heckeGen (K : Type*) [CommRing K] (q qi : K) (n : ℕ) :
    ∀ k, k ≤ n → murphy (heckeGen K q qi n) k = qJM K q qi n k
  | 0, _ => rfl
  | k + 1, hk => by
      rw [qJM_succ K q qi n (show k < n by omega), murphy, murphy_heckeGen K q qi n k (by omega)]
      simp only [heckeGen, dif_pos (show k < n by omega)]

theorem murphyProd_heckeGen (K : Type*) [CommRing K] (q qi : K) (n : ℕ) :
    ∀ m, m ≤ n + 1 →
      murphyProd (heckeGen K q qi n) m = ((List.range m).map (qJM K q qi n)).prod
  | 0, _ => by simp [murphyProd]
  | m + 1, hm => by
      rw [murphyProd, murphyProd_heckeGen K q qi n m (by omega), List.range_succ, List.map_append,
        List.prod_append, murphy_heckeGen K q qi n m (by omega)]
      simp

/-- **In `H_{n+1}(q)` the full twist is the Murphy product**: `Δ² = L₀ L₁ ⋯ L_n`. -/
theorem hecke_halfTwist_sq_eq_murphyProduct (K : Type*) [CommRing K] (q qi : K) (n : ℕ) :
    halfTwist (heckeGen K q qi n) (n + 1) * halfTwist (heckeGen K q qi n) (n + 1)
      = murphyProduct K q qi n := by
  rw [halfTwist_sq_eq_murphy (heckeGen_braid K q qi n) (heckeGen_far K q qi n) (n + 1) le_rfl,
    murphyProd_heckeGen K q qi n (n + 1) le_rfl, murphyProduct]

/-- **The full twist acts by `q^{2c(μ)}` on every channel `μ`.** -/
theorem seminormalRep_halfTwist_sq {μ : YoungDiagram} {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (hN : μ.cells.card = n + 1) :
    seminormalRep q hq0 hq2 n hN
        (halfTwist (heckeGen K q q⁻¹ n) (n + 1) * halfTwist (heckeGen K q q⁻¹ n) (n + 1))
      = q ^ (2 * contentSum μ)
          • (1 : Matrix (QOU.Mathlib.StandardYoungTableau μ)
              (QOU.Mathlib.StandardYoungTableau μ) K) := by
  rw [hecke_halfTwist_sq_eq_murphyProduct, seminormalRep_murphyProduct]

end QOU.SchurWeyl
