import HeckeTemperleyLieb.BraidedBlockShiftTrace
import Mathlib.Tactic.Module

/-!
# Block multiplicativity of the per-generator `V̂` on the disjoint Hecke product

Content block
[`prop:block-multiplicativity-v-free`](../../../mass-theory/block-multiplicativity-v-free.md).

## 2026-11-27 rewrite: the conjecture is a theorem, under convention D

Until this date the file carried a class `BlockMultiplicativityVFree` whose one
conjectural field was discharged by choosing its predicate to be `q = 1`, a
`def` that inhabited it with `v_p = v_n = 1`, and a theorem comparing the float
literals `0.7084 / 0.6005`. None of that is kept: the class assumed nothing, and
float literals do not belong in a proof.

Since the 2026-11-18 owner ruling (`weight_scheme = "jones_wenzl"`, convention D),
the producer `computations/mass_at_3A_proper.py::per_generator_V_hat_3A` computes
`V̂_i` as the **Markov trace** of the generator's accumulated word
`W_i = α_i σ_i + β_i` (its own comment: "`V_hat_i = z*a_i + b_i`, the Markov trace
of the generator's word"). With that reading the block is proved here over a
generic commutative ring:

* `vhat_eq` — **`V̂` is independent of the strand count and of the position.**
  For every generator index `n`, `tr(a·1 + b·g_n) = a + b·z`. Nothing about
  `A = Z + N`, the block, or the other blocks enters.
* `tr_block_word` — the trace of a 3-strand block word with ascending letters
  `(a₀ + b₀ g₀)(a₁ + b₁ g₁)` is the product `V̂₀ · V̂₁` of its per-generator values.
  This is the producer's `v = V₀ · V₁`.
* `block_multiplicativity_v_free` — **the constituent vacuum.** For any
  arrangement of `Z` proton and `N` neutron blocks on disjoint 3-strand windows,
  `tr(𝓑_K^vac) = v_p^Z · v_n^N` with `v = V̂₀ V̂₁` read at offset `0`. This is the
  block's `T₁^free(K) = v_p^Z v_n^N`; it rests on the disjoint-block trace law
  `BraidedBlockShiftTrace.tr_blockProd_pn`, proved from the three Hecke relations.

## What this does not cover

* The `.md` writes the weights as `w_λ = dim_q(λ)² / [3A]_q!` ("plancherel"). That
  scheme is no longer the producer default, and it is not a Markov trace, so
  nothing here is about it.
* `tr_block_word` needs the letters in **ascending** generator order. The
  producer groups a block's factors by generator before multiplying, so
  `Π_g V̂_g` is the trace of the reordered word, which differs from the trace of
  the interleaved braid word whenever the order matters. Example: `σ₁σ₂σ₁σ₂`
  and its reordering `σ₁²σ₂²` carry the same per-generator data, and
  `tr(σ₁²σ₂²) = (hz + 1)²`, while `σ₁σ₂σ₁σ₂ = σ₂σ₁σ₂²` (braid relation) gives
  `tr(σ₁σ₂σ₁σ₂) = tr(σ₁σ₂³) = (h² + 1) z² + h z` (cyclicity, Hecke, Markov). The
  difference is `z² − hz − 1`, which at `z = q³/(q²+1)` equals
  `−(q⁴ + q² + 1)/(q² + 1)²`, never zero. The block's statement is
  about the producer's quantity, which is the reordered one.
* The numbers `0.7084`, `0.6005` are evaluations at the calibration point and
  are not used.

Base ring: generic `[CommRing R]`, generic `R`-algebra `A`; no ordering, no
numerics.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [leitner2026] mass-theory/block-multiplicativity-v-free.md
-/

namespace QOU.BraidKnot

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.BraidedBlockShiftTrace

/-- Flavor of a nucleon block. -/
inductive NucleonFlavor
  | proton
  | neutron
deriving DecidableEq, Inhabited

/-- The block-factor product `v_p^Z · v_n^N`. -/
def blockFactorProduct {R : Type*} [CommSemiring R] (v_p v_n : R) (Z N : ℕ) : R :=
  v_p ^ Z * v_n ^ N

/-- The block-factor product is multiplicative in `(Z, N)`. -/
theorem blockFactorProduct_add {R : Type*} [CommSemiring R] (v_p v_n : R) (Z N Z' N' : ℕ) :
    blockFactorProduct v_p v_n (Z + Z') (N + N') =
      blockFactorProduct v_p v_n Z N * blockFactorProduct v_p v_n Z' N' := by
  unfold blockFactorProduct
  rw [pow_add, pow_add]
  ring

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A)

/-- **`V̂` does not see the strand count or the position.** For every generator
index `n`, the Markov trace of `a·1 + b·g_n` is `a + b·z`. -/
theorem vhat_eq (n : ℕ) (a b : R) : T.tr (a • (1 : A) + b • T.g n) = a + b * T.z := by
  have hz : T.tr (T.g n) = T.z := by
    have := T.markov n 1 (Subalgebra.one_mem _)
    rwa [one_mul, T.tr_one, mul_one] at this
  rw [map_add, map_smul, map_smul, T.tr_one, hz, smul_eq_mul, smul_eq_mul, mul_one]

/-- **A 3-strand block word with ascending letters has trace `V̂₀ · V̂₁`.** -/
theorem tr_block_word (a₀ b₀ a₁ b₁ : R) :
    T.tr (wordVal T 0 [(0, a₀, b₀), (1, a₁, b₁)]) = (a₀ + b₀ * T.z) * (a₁ + b₁ * T.z) := by
  set x : A := letterVal T 0 (0, a₀, b₀)
  have hx : x ∈ T.H 1 := by
    simpa using letterVal_mem_H T 0 0 (0, a₀, b₀) le_rfl
  have htx : T.tr x = a₀ + b₀ * T.z := by
    simpa [x, letterVal] using vhat_eq T 0 a₀ b₀
  simp only [wordVal_cons, wordVal_nil, mul_one]
  change T.tr (x * letterVal T 0 (1, a₁, b₁)) = _
  simp only [letterVal, zero_add, mul_add, mul_smul_comm, mul_one, map_add, map_smul,
    smul_eq_mul]
  rw [T.markov 1 x hx, htx]
  ring

/-- **Block multiplicativity on the constituent vacuum (ascending per-generator form).**
Blocks `k = 0, …, n` sit on disjoint 3-strand windows (generators `3k, 3k+1`); block
`k` is a proton block when `isP k`. Then the trace of the vacuum is `v_p^Z · v_n^N`,
with `v_p = V̂^p₀ V̂^p₁` and `v_n = V̂^n₀ V̂^n₁` the per-generator values of the two
ascending block words, independent of `A = n + 1` and of the arrangement. -/
theorem block_multiplicativity_v_free [BraidedTower T] (isP : ℕ → Prop) [DecidablePred isP]
    (p₀ p₁ n₀ n₁ : R × R) (n : ℕ) :
    T.tr (blockProd (fun k => wordVal T (3 * k)
        (if isP k then [(0, p₀.1, p₀.2), (1, p₁.1, p₁.2)]
          else [(0, n₀.1, n₀.2), (1, n₁.1, n₁.2)])) n)
      = blockFactorProduct
          ((p₀.1 + p₀.2 * T.z) * (p₁.1 + p₁.2 * T.z))
          ((n₀.1 + n₀.2 * T.z) * (n₁.1 + n₁.2 * T.z))
          ((Finset.range (n + 1)).filter isP).card
          ((Finset.range (n + 1)).filter (fun k => ¬ isP k)).card := by
  have hw : ∀ l ∈ ([(0, p₀.1, p₀.2), (1, p₁.1, p₁.2)] : List (ℕ × R × R)), l.1 ≤ 1 := by
    simp
  have hw' : ∀ l ∈ ([(0, n₀.1, n₀.2), (1, n₁.1, n₁.2)] : List (ℕ × R × R)), l.1 ≤ 1 := by
    simp
  rw [tr_blockProd_pn T isP _ _ hw hw' n, tr_block_word, tr_block_word, blockFactorProduct]

/-- **Block multiplicativity for arbitrary interleaved 3-strand block words (`qou-m45w`).**
For any two 3-strand affine Hecke words `w_p, w_n` (supported on relative generators
`{0, 1}`, in arbitrary interleaved order), the Markov trace of the disjoint `A = n + 1`
constituent vacuum factors into `tr(w_p)^Z · tr(w_n)^N` with each factor read at offset `0`. -/
theorem block_multiplicativity_interleaved_pn [BraidedTower T] (isP : ℕ → Prop)
    [DecidablePred isP] (w_p w_n : List (ℕ × R × R))
    (hwp : ∀ l ∈ w_p, l.1 ≤ 1) (hwn : ∀ l ∈ w_n, l.1 ≤ 1) (n : ℕ) :
    T.tr (blockProd (fun k => wordVal T (3 * k) (if isP k then w_p else w_n)) n)
      = blockFactorProduct
          (T.tr (wordVal T 0 w_p))
          (T.tr (wordVal T 0 w_n))
          ((Finset.range (n + 1)).filter isP).card
          ((Finset.range (n + 1)).filter (fun k => ¬ isP k)).card := by
  rw [tr_blockProd_pn T isP w_p w_n hwp hwn n, blockFactorProduct]

/-- **Interleaved-versus-grouped Markov trace discrepancy on `(g₀ g₁)²` vs `g₀² g₁²`.**
Re-bucketing an interleaved 3-strand word by generator alters its Markov trace by
`z² - h z - 1`. -/
theorem tr_interleaved_sigma01_sq_sub_grouped (h : R)
    (hq0 : T.g 0 * T.g 0 = h • T.g 0 + 1)
    (hq1 : T.g 1 * T.g 1 = h • T.g 1 + 1)
    (hb : T.g 1 * T.g 0 * T.g 1 = T.g 0 * T.g 1 * T.g 0) :
    T.tr (T.g 0 * T.g 1 * T.g 0 * T.g 1) - T.tr ((T.g 0 * T.g 0) * (T.g 1 * T.g 1))
      = T.z ^ 2 - h * T.z - 1 := by
  have h_g1_cube : T.g 1 * (T.g 1 * T.g 1) = letterVal T 0 (1, h, h ^ 2 + 1) := by
    calc T.g 1 * (T.g 1 * T.g 1)
        = T.g 1 * (h • T.g 1 + 1) := by rw [hq1]
      _ = h • (T.g 1 * T.g 1) + T.g 1 := by rw [mul_add, mul_smul_comm, mul_one]
      _ = h • (h • T.g 1 + 1) + T.g 1 := by rw [hq1]
      _ = letterVal T 0 (1, h, h ^ 2 + 1) := by
            simp only [letterVal, zero_add]; module
  have h_inter : T.tr (T.g 0 * T.g 1 * T.g 0 * T.g 1) = (h ^ 2 + 1) * T.z ^ 2 + h * T.z := by
    have hstep : T.g 0 * T.g 1 * T.g 0 * T.g 1 = T.g 1 * (T.g 0 * (T.g 1 * T.g 1)) := by
      rw [← hb]
      simp only [mul_assoc]
    have hw : T.g 0 * (T.g 1 * (T.g 1 * T.g 1)) = wordVal T 0 [(0, 0, 1), (1, h, h ^ 2 + 1)] := by
      rw [h_g1_cube]
      simp [wordVal, letterVal]
    rw [hstep, T.tr_mul_comm, show (T.g 0 * (T.g 1 * T.g 1)) * T.g 1
      = T.g 0 * (T.g 1 * (T.g 1 * T.g 1)) by simp only [mul_assoc], hw,
      tr_block_word T 0 1 h (h ^ 2 + 1)]
    ring
  have h_group : T.tr ((T.g 0 * T.g 0) * (T.g 1 * T.g 1)) = (1 + h * T.z) * (1 + h * T.z) := by
    have hw : (T.g 0 * T.g 0) * (T.g 1 * T.g 1) = wordVal T 0 [(0, 1, h), (1, 1, h)] := by
      rw [hq0, hq1]
      simp [wordVal, letterVal, add_comm]
    rw [hw, tr_block_word T 1 h 1 h]
  rw [h_inter, h_group]
  ring

/-- **Cleared Jones–Wenzl specialisation of the interleaving defect.**
Whenever `q * qi = 1`, `h = q - qi`, and `z * (q² + 1) = q³`, the cleared defect satisfies
`(q² + 1)² * (z² - h * z - 1) = -(q⁴ + q² + 1)`. -/
theorem markov_interleaved_defect_cleared {q qi h z : R}
    (hqi : q * qi = 1) (hh : h = q - qi) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 2 + 1) ^ 2 * (z ^ 2 - h * z - 1) = -(q ^ 4 + q ^ 2 + 1) := by
  linear_combination
    (z * (q ^ 2 + 1) + q ^ 3 - h * (q ^ 2 + 1)) * hz
      - (q ^ 2 + 1) * q ^ 3 * hh
      + (q ^ 2 + 1) * q ^ 2 * hqi

/-- **Exact Markov-trace discrepancy for the 6-letter Borromean confinement core (`qou-m45w`).**
In any Markov trace whose first two generators satisfy the Hecke quadratic and braid
relations, the alternating core `(g₀ g₁⁻¹)³` and its per-generator re-bucketed product
`g₀³ (g₁⁻¹)³` differ in trace by `-(2 h² + 1) * (z² - h z - 1)`. -/
theorem tr_borromean_core_interleaved_sub_grouped (h : R)
    (hq0 : T.g 0 * T.g 0 = h • T.g 0 + 1)
    (hq1 : T.g 1 * T.g 1 = h • T.g 1 + 1)
    (hb : T.g 1 * T.g 0 * T.g 1 = T.g 0 * T.g 1 * T.g 0) :
    T.tr ((T.g 0 * T.ginv 1) ^ 3) - T.tr ((T.g 0 ^ 3) * (T.ginv 1 ^ 3))
      = -(2 * h ^ 2 + 1) * (T.z ^ 2 - h * T.z - 1) := by
  have hinv1 : T.ginv 1 = T.g 1 - h • (1 : A) := T.gen_inv_eq_of_quadratic 1 h hq1
  have hg0_cube : T.g 0 ^ 3 = letterVal T 0 (0, h, h ^ 2 + 1) := by
    calc T.g 0 ^ 3
        = T.g 0 * (T.g 0 * T.g 0) := by rw [pow_succ, pow_two, mul_assoc]
      _ = T.g 0 * (h • T.g 0 + 1) := by rw [hq0]
      _ = h • (T.g 0 * T.g 0) + T.g 0 := by rw [mul_add, mul_smul_comm, mul_one]
      _ = h • (h • T.g 0 + 1) + T.g 0 := by rw [hq0]
      _ = letterVal T 0 (0, h, h ^ 2 + 1) := by
            simp only [letterVal, zero_add]; module
  have hginv1_sq : T.ginv 1 * T.ginv 1 = letterVal T 0 (1, h ^ 2 + 1, -h) := by
    calc T.ginv 1 * T.ginv 1
        = (T.g 1 - h • (1 : A)) * (T.g 1 - h • (1 : A)) := by rw [hinv1]
      _ = T.g 1 * T.g 1 - h • T.g 1 - h • T.g 1 + (h * h) • (1 : A) := by
            rw [sub_mul, mul_sub, mul_sub, smul_mul_assoc, one_mul, mul_smul_comm, mul_one,
              smul_smul]
            abel
      _ = (h • T.g 1 + 1) - h • T.g 1 - h • T.g 1 + (h * h) • (1 : A) := by rw [hq1]
      _ = letterVal T 0 (1, h ^ 2 + 1, -h) := by
            simp only [letterVal, zero_add]; module
  have hginv1_cube : T.ginv 1 ^ 3 = letterVal T 0 (1, -(h ^ 3 + 2 * h), h ^ 2 + 1) := by
    calc T.ginv 1 ^ 3
        = (T.ginv 1 * T.ginv 1) * T.ginv 1 := by rw [pow_succ, pow_two]
      _ = letterVal T 0 (1, h ^ 2 + 1, -h) * (T.g 1 - h • (1 : A)) := by
            rw [hginv1_sq, hinv1]
      _ = (h ^ 2 + 1) • T.g 1 - ((h ^ 2 + 1) * h) • (1 : A)
            - h • (T.g 1 * T.g 1) + (h * h) • T.g 1 := by
            simp only [letterVal, zero_add, neg_smul, add_mul, mul_sub, smul_mul_assoc, one_mul,
              mul_smul_comm, mul_one, smul_smul, neg_mul]
            module
      _ = (h ^ 2 + 1) • T.g 1 - ((h ^ 2 + 1) * h) • (1 : A)
            - h • (h • T.g 1 + 1) + (h * h) • T.g 1 := by rw [hq1]
      _ = letterVal T 0 (1, -(h ^ 3 + 2 * h), h ^ 2 + 1) := by
            simp only [letterVal, zero_add]; module
  have h_group :
      T.tr ((T.g 0 ^ 3) * (T.ginv 1 ^ 3))
        = (h + (h ^ 2 + 1) * T.z) * (-(h ^ 3 + 2 * h) + (h ^ 2 + 1) * T.z) := by
    have hw : (T.g 0 ^ 3) * (T.ginv 1 ^ 3)
        = wordVal T 0 [(0, h, h ^ 2 + 1), (1, -(h ^ 3 + 2 * h), h ^ 2 + 1)] := by
      rw [hg0_cube, hginv1_cube]
      simp [wordVal]
    rw [hw, tr_block_word T h (h ^ 2 + 1) (-(h ^ 3 + 2 * h)) (h ^ 2 + 1)]
  -- Now reduce `(g₀ * ginv 1)²` using `(g₀ g₁ g₀) ginv 1 = (g₁ g₀ g₁) ginv 1 = g₁ g₀`.
  have h_sandwich : (T.g 0 * T.g 1 * T.g 0) * T.ginv 1 = T.g 1 * T.g 0 := by
    rw [← hb, mul_assoc (T.g 1 * T.g 0), T.mul_ginv 1, mul_one]
  have h_u2 :
      (T.g 0 * T.ginv 1) * (T.g 0 * T.ginv 1)
        = T.g 1 * T.g 0 - (h ^ 2) • (T.g 0 * T.ginv 1) - h • T.ginv 1 := by
    calc (T.g 0 * T.ginv 1) * (T.g 0 * T.ginv 1)
        = T.g 0 * (T.g 1 - h • (1 : A)) * T.g 0 * T.ginv 1 := by
            rw [hinv1]; simp only [mul_assoc]
      _ = (T.g 0 * T.g 1 * T.g 0) * T.ginv 1 - h • ((T.g 0 * T.g 0) * T.ginv 1) := by
            rw [mul_sub, sub_mul, sub_mul, mul_smul_comm, mul_one, smul_mul_assoc, smul_mul_assoc]
            simp only [mul_assoc]
      _ = T.g 1 * T.g 0 - h • ((h • T.g 0 + 1) * T.ginv 1) := by rw [h_sandwich, hq0]
      _ = T.g 1 * T.g 0 - (h ^ 2) • (T.g 0 * T.ginv 1) - h • T.ginv 1 := by
            rw [add_mul, one_mul, smul_mul_assoc, smul_add, smul_smul, ← pow_two, sub_add_eq_sub_sub]
  have h_tr_g0 : T.tr (T.g 0) = T.z := by
    simpa [one_smul, zero_smul] using vhat_eq T 0 0 1
  have h_tr_ginv1 : T.tr (T.ginv 1) = T.z - h := by
    have heq : T.ginv 1 = (-h) • (1 : A) + (1 : R) • T.g 1 := by
      rw [hinv1, one_smul, neg_smul]; abel
    rw [heq, vhat_eq T 1 (-h) 1]; ring
  have h_tr_g1_g0 : T.tr (T.g 1 * T.g 0) = T.z ^ 2 := by
    rw [T.tr_mul_comm]
    have hw : T.g 0 * T.g 1 = wordVal T 0 [(0, 0, 1), (1, 0, 1)] := by
      simp [wordVal, letterVal]
    rw [hw, tr_block_word T 0 1 0 1]; ring
  have h_tr_g0_ginv1 : T.tr (T.g 0 * T.ginv 1) = T.z * (T.z - h) := by
    have hw : T.g 0 * T.ginv 1 = wordVal T 0 [(0, 0, 1), (1, -h, 1)] := by
      rw [hinv1]; simp [wordVal, letterVal, sub_eq_add_neg, add_comm]
    rw [hw, tr_block_word T 0 1 (-h) 1]; ring
  have h_tr_u2 :
      T.tr ((T.g 0 * T.ginv 1) * (T.g 0 * T.ginv 1))
        = T.z ^ 2 - h ^ 2 * (T.z * (T.z - h)) - h * (T.z - h) := by
    rw [h_u2, map_sub, map_sub, map_smul, map_smul, smul_eq_mul, smul_eq_mul,
      h_tr_g1_g0, h_tr_g0_ginv1, h_tr_ginv1]
  have h_tr_head : T.tr ((T.g 1 * T.g 0) * (T.g 0 * T.ginv 1)) = h * T.z + 1 := by
    have h1 : (T.g 1 * T.g 0) * (T.g 0 * T.ginv 1)
        = h • (T.g 1 * T.g 0 * T.ginv 1) + T.g 1 * T.ginv 1 := by
      calc (T.g 1 * T.g 0) * (T.g 0 * T.ginv 1)
          = T.g 1 * (T.g 0 * T.g 0) * T.ginv 1 := by simp only [mul_assoc]
        _ = T.g 1 * (h • T.g 0 + 1) * T.ginv 1 := by rw [hq0]
        _ = h • (T.g 1 * T.g 0 * T.ginv 1) + T.g 1 * T.ginv 1 := by
              rw [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one]
    have hconj : T.tr (T.g 1 * T.g 0 * T.ginv 1) = T.z := by
      rw [T.tr_mul_comm, ← mul_assoc, T.ginv_mul 1, one_mul, h_tr_g0]
    rw [h1, T.mul_ginv 1, map_add, map_smul, smul_eq_mul, hconj, T.tr_one]
  have h_tr_tail : T.tr (T.ginv 1 * (T.g 0 * T.ginv 1)) = T.z * (h ^ 2 + 1 - h * T.z) := by
    rw [T.tr_mul_comm, mul_assoc]
    have hw : T.g 0 * (T.ginv 1 * T.ginv 1) = wordVal T 0 [(0, 0, 1), (1, h ^ 2 + 1, -h)] := by
      rw [hginv1_sq]; simp [wordVal, letterVal]
    rw [hw, tr_block_word T 0 1 (h ^ 2 + 1) (-h)]; ring
  have h_inter :
      T.tr ((T.g 0 * T.ginv 1) ^ 3) = h ^ 4 * T.z ^ 2 - h ^ 5 * T.z - h ^ 4 + 1 := by
    have h3 : (T.g 0 * T.ginv 1) ^ 3
        = (T.g 1 * T.g 0) * (T.g 0 * T.ginv 1)
          - (h ^ 2) • ((T.g 0 * T.ginv 1) * (T.g 0 * T.ginv 1))
          - h • (T.ginv 1 * (T.g 0 * T.ginv 1)) := by
      calc (T.g 0 * T.ginv 1) ^ 3
          = ((T.g 0 * T.ginv 1) * (T.g 0 * T.ginv 1)) * (T.g 0 * T.ginv 1) := by
              rw [pow_succ, pow_two]
        _ = (T.g 1 * T.g 0 - (h ^ 2) • (T.g 0 * T.ginv 1) - h • T.ginv 1) * (T.g 0 * T.ginv 1) := by
              rw [h_u2]
        _ = (T.g 1 * T.g 0) * (T.g 0 * T.ginv 1)
              - (h ^ 2) • ((T.g 0 * T.ginv 1) * (T.g 0 * T.ginv 1))
              - h • (T.ginv 1 * (T.g 0 * T.ginv 1)) := by
              rw [sub_mul, sub_mul, smul_mul_assoc, smul_mul_assoc]
    rw [h3, map_sub, map_sub, map_smul, map_smul, smul_eq_mul, smul_eq_mul,
      h_tr_head, h_tr_u2, h_tr_tail]
    ring
  rw [h_inter, h_group]
  ring

end QOU.BraidKnot
