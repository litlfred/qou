import HeckeTemperleyLieb.OcneanuTrace
import HeckeTemperleyLieb.HeckeSandwichReduces
import QOU.MassTheory.MTower.CableStabilisationWeight
import QOU.MassTheory.MTower.CableStabilisationWeightK3

/-!
# Markov stabilisation weight of the INVERSE three-strand cable on a braided tower

Pure algebra over a commutative ring `R` acting on a ring `A`; no ordering, no square root, no
division, no measured value.  This is the negative-sign `k = 3` companion of
`CableStabilisationWeightK3.lean` (positive cable `C`), exactly as `tr_cable_stabilisation_inv`
is the negative-sign companion of `tr_cable_stabilisation` for `k = 2`.

Setting: a Markov trace `T` on a braided tower with `q * qi = 1` and the Hecke quadratic relation
`g k * g k = (q - qi) • g k + 1`.  The literal inverse of the cable crossing
`C = (g₃ g₂ g₁)(g₄ g₃ g₂)(g₅ g₄ g₃)` (levels `m … m+4`) is the word in the inverse generators

  `C⁻¹ = (g₃⁻¹ g₄⁻¹ g₅⁻¹)(g₂⁻¹ g₃⁻¹ g₄⁻¹)(g₁⁻¹ g₂⁻¹ g₃⁻¹)`.

**Result (`tr_cable3_stabilisation_inv`).** For `y ∈ H (m+2)`, `S_A = symm3 qi (g m) (g (m+1))`,
`S_B = symm3 qi (g (m+3)) (g (m+4))`:

  `tr (y * S_A * C⁻¹ * S_B) = z'³ qi⁶ [2][3] tr (y * S_A)`,   `[2][3] = (q + qi)(q² + 1 + qi²)`,

with `z' = T.zinv` the Markov parameter of the inverse generators.  (`k = 2`: `z'² qi² (q + qi)`.)

**Derivation (same route as `k = 2`).**
* `cable3_rev_eq`: for generators with the far commutations, the *reversed* word
  `(g₃ g₄ g₅)(g₂ g₃ g₄)(g₁ g₂ g₃)` equals the cable word `(g₃ g₂ g₁)(g₄ g₃ g₂)(g₅ g₄ g₃)`:
  both are the positive permutation braid of the `3 | 3` block swap; nine far commutations
  (`g₅g₂`, `g₄g₂`, `g₅g₃`, `g₄g₁`, `g₅g₁`, `g₃g₁`, `g₄g₁`, `g₄g₂`, `g₅g₂`) move one into the other.
  Applied to the inverse generators it identifies the literal `C⁻¹` with `cable3` of them.
* `symm3_inv`: `symm3 q a₁⁻¹ a₂⁻¹ = symm3 qi a₁ a₂` (the `q`-symmetriser on the inverse generators,
  which is the swapped trace's symmetriser, is the same element).
* The swapped trace `swapTrace T` (`g ↔ ginv`, `z ↔ zinv`, `q ↔ qi`) is again a braided tower, so
  `tr_cable3_stabilisation` applies to it verbatim.

## Literature

* H. Wenzl, "Hecke algebras of type `A_n` and subfactors", Invent. Math. 92 (1988) 349–383.
  Key `[wenzl1988]`.
* C. Kassel and V. Turaev, *Braid Groups*, GTM 247 (2008), chapter 4. Key `[kassel2008]`.

-- Ref: [wenzl1988] https://doi.org/10.1007/BF01393699
-- Ref: [kassel2008]
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableStabilisation

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-! ## The reversed word equals the cable word -/

/-- **The two reduced words of the `3 | 3` block-swap permutation braid coincide.**  Needs the
braid-tower far commutations in full (`c13 c14 c15 c24 c25 c35`); no braid relation is used. -/
theorem cable3_rev_word {g1 g2 g3 g4 g5 : A} (h : Braid5 g1 g2 g3 g4 g5)
    (c14 : g4 * g1 = g1 * g4) (c15 : g5 * g1 = g1 * g5) (c25 : g5 * g2 = g2 * g5) (w : A) :
    g3 * (g4 * (g5 * (g2 * (g3 * (g4 * (g1 * (g2 * (g3 * w))))))))
      = g3 * (g2 * (g1 * (g4 * (g3 * (g2 * (g5 * (g4 * (g3 * w)))))))) := by
  calc g3 * (g4 * (g5 * (g2 * (g3 * (g4 * (g1 * (g2 * (g3 * w))))))))
      _ = g3 * (g4 * (g2 * (g5 * (g3 * (g4 * (g1 * (g2 * (g3 * w)))))))) := by
          rw [cm_tail c25 (g3 * (g4 * (g1 * (g2 * (g3 * w)))))]
      _ = g3 * (g2 * (g4 * (g5 * (g3 * (g4 * (g1 * (g2 * (g3 * w)))))))) := by
          rw [cm_tail h.c24 (g5 * (g3 * (g4 * (g1 * (g2 * (g3 * w))))))]
      _ = g3 * (g2 * (g4 * (g3 * (g5 * (g4 * (g1 * (g2 * (g3 * w)))))))) := by
          rw [cm_tail h.c35 (g4 * (g1 * (g2 * (g3 * w))))]
      _ = g3 * (g2 * (g4 * (g3 * (g5 * (g1 * (g4 * (g2 * (g3 * w)))))))) := by
          rw [cm_tail c14 (g2 * (g3 * w))]
      _ = g3 * (g2 * (g4 * (g3 * (g1 * (g5 * (g4 * (g2 * (g3 * w)))))))) := by
          rw [cm_tail c15 (g4 * (g2 * (g3 * w)))]
      _ = g3 * (g2 * (g4 * (g1 * (g3 * (g5 * (g4 * (g2 * (g3 * w)))))))) := by
          rw [cm_tail h.c13 (g5 * (g4 * (g2 * (g3 * w))))]
      _ = g3 * (g2 * (g1 * (g4 * (g3 * (g5 * (g4 * (g2 * (g3 * w)))))))) := by
          rw [cm_tail c14 (g3 * (g5 * (g4 * (g2 * (g3 * w)))))]
      _ = g3 * (g2 * (g1 * (g4 * (g3 * (g5 * (g2 * (g4 * (g3 * w)))))))) := by
          rw [cm_tail h.c24 (g3 * w)]
      _ = g3 * (g2 * (g1 * (g4 * (g3 * (g2 * (g5 * (g4 * (g3 * w)))))))) := by
          rw [cm_tail c25 (g4 * (g3 * w))]

/-- The reversed word `(g₃ g₄ g₅)(g₂ g₃ g₄)(g₁ g₂ g₃)` is `cable3`. -/
theorem cable3_rev_eq {g1 g2 g3 g4 g5 : A} (h : Braid5 g1 g2 g3 g4 g5)
    (c14 : g4 * g1 = g1 * g4) (c15 : g5 * g1 = g1 * g5) (c25 : g5 * g2 = g2 * g5) :
    (g3 * g4 * g5) * (g2 * g3 * g4) * (g1 * g2 * g3) = cable3 g1 g2 g3 g4 g5 := by
  have := cable3_rev_word h c14 c15 c25 1
  simp only [mul_one] at this
  rw [cable3_eq, ← this]
  simp only [mul_assoc]

/-! ## The symmetriser on the inverse generators -/

/-- `symm3 q a₁⁻¹ a₂⁻¹ = symm3 qi a₁ a₂` where `aᵢ⁻¹ = aᵢ - (q - qi)`. -/
theorem symm3_inv (q qi : R) (hqq : q * qi = 1) (a1 a2 a1' a2' : A)
    (h1 : a1' = a1 - (q - qi) • (1 : A)) (h2 : a2' = a2 - (q - qi) • (1 : A))
    (hq1 : a1 * a1 = (q - qi) • a1 + 1) :
    symm3 q a1' a2' = symm3 qi a1 a2 := by
  subst h1 h2
  unfold symm3
  have e : (a1 - (q - qi) • (1 : A)) * (a2 - (q - qi) • (1 : A)) * (a1 - (q - qi) • (1 : A))
      = a1 * a2 * a1 - (q - qi) • (a1 * a2) - (q - qi) • (a1 * a1) + (q - qi) ^ 2 • a1
        - (q - qi) • (a2 * a1) + (q - qi) ^ 2 • a2 + (q - qi) ^ 2 • a1 - (q - qi) ^ 3 • (1 : A) := by
    simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, mul_one, one_mul]
    module
  rw [e, hq1]
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, smul_smul,
    smul_add, smul_sub]
  match_scalars <;>
    first
    | ring1
    | linear_combination (q - qi) * hqq

/-! ## The swapped trace is again a braided tower -/

/-- Distant inverse generators commute (the inverse generator is affine in `g`). -/
theorem ginv_ginv_far (T : MarkovTrace R A) [BraidedTower T] (q qi : R)
    (hq : ∀ k, T.g k * T.g k = (q - qi) • T.g k + 1) (m k : ℕ) (hk : k + 1 < m) :
    T.ginv m * T.ginv k = T.ginv k * T.ginv m := by
  have hinv : ∀ k, T.ginv k = T.g k - (q - qi) • (1 : A) :=
    fun k => T.gen_inv_eq_of_quadratic k _ (hq k)
  have hf := BraidedTower.far (T := T) m k hk
  rw [hinv, hinv]
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, hf]
  module

/-- `swapTrace T` is a braided tower: the inverse generators satisfy the quadratic relation
(`ginv_quad`), commute at distance (`ginv_ginv_far`) and satisfy the braid relation (`inv_braid`). -/
theorem swapTrace_braidedTower (T : MarkovTrace R A) [BraidedTower T] (q qi : R)
    (hq : ∀ k, T.g k * T.g k = (q - qi) • T.g k + 1) :
    BraidedTower (swapTrace T) where
  quad m := ⟨qi - q, ginv_quad T q qi hq m⟩
  far m k hk := ginv_ginv_far T q qi hq m k hk
  braid m := inv_braid (T.mul_ginv m) (T.ginv_mul m) (T.mul_ginv (m + 1)) (T.ginv_mul (m + 1))
    (BraidedTower.braid m)

/-! ## The inverse cable -/

/-- **Stabilisation weight of the inverse three-strand cable.**  With `S_A = symm3 qi (g m) (g (m+1))`,
`S_B = symm3 qi (g (m+3)) (g (m+4))`, `y ∈ H (m+2)` and the literal inverse word
`C⁻¹ = (g₃⁻¹ g₄⁻¹ g₅⁻¹)(g₂⁻¹ g₃⁻¹ g₄⁻¹)(g₁⁻¹ g₂⁻¹ g₃⁻¹)` of the cable crossing (levels `m … m+4`):

  `tr (y * S_A * C⁻¹ * S_B) = z'³ qi⁶ [2][3] tr (y * S_A)`,  `[2][3] = (q + qi)(q² + 1 + qi²)`,

with `z' = T.zinv`. -/
theorem tr_cable3_stabilisation_inv (T : MarkovTrace R A) [BraidedTower T] (q qi : R)
    (hqq : q * qi = 1) (hq : ∀ k, T.g k * T.g k = (q - qi) • T.g k + 1) (m : ℕ)
    (y : A) (hy : y ∈ T.H (m + 2)) :
    T.tr (y * symm3 qi (T.g m) (T.g (m + 1)) *
        ((T.ginv (m + 2) * T.ginv (m + 3) * T.ginv (m + 4)) *
          (T.ginv (m + 1) * T.ginv (m + 2) * T.ginv (m + 3)) *
          (T.ginv m * T.ginv (m + 1) * T.ginv (m + 2))) *
        symm3 qi (T.g (m + 3)) (T.g (m + 4)))
      = T.zinv ^ 3 * qi ^ 6 * ((q + qi) * (q ^ 2 + 1 + qi ^ 2)) *
        T.tr (y * symm3 qi (T.g m) (T.g (m + 1))) := by
  haveI : BraidedTower (swapTrace T) := swapTrace_braidedTower T q qi hq
  have hinv : ∀ k, T.ginv k = T.g k - (q - qi) • (1 : A) :=
    fun k => T.gen_inv_eq_of_quadratic k _ (hq k)
  -- the inverse generators satisfy `Braid5` and the three extra far commutations
  have hB : Braid5 (T.ginv m) (T.ginv (m + 1)) (T.ginv (m + 2)) (T.ginv (m + 3))
      (T.ginv (m + 4)) := Braid5.ofTower (swapTrace T) m
  have hrev := cable3_rev_eq hB
    (ginv_ginv_far T q qi hq (m + 3) m (by omega))
    (ginv_ginv_far T q qi hq (m + 4) m (by omega))
    (ginv_ginv_far T q qi hq (m + 4) (m + 1) (by omega))
  have sA : symm3 qi (T.g m) (T.g (m + 1)) = symm3 q (T.ginv m) (T.ginv (m + 1)) :=
    (symm3_inv q qi hqq _ _ _ _ (hinv m) (hinv (m + 1)) (hq m)).symm
  have sB : symm3 qi (T.g (m + 3)) (T.g (m + 4))
      = symm3 q (T.ginv (m + 3)) (T.ginv (m + 4)) :=
    (symm3_inv q qi hqq _ _ _ _ (hinv (m + 3)) (hinv (m + 4)) (hq (m + 3))).symm
  have h : T.tr (y * symm3 q (T.ginv m) (T.ginv (m + 1)) *
        cable3 (T.ginv m) (T.ginv (m + 1)) (T.ginv (m + 2)) (T.ginv (m + 3)) (T.ginv (m + 4)) *
        symm3 q (T.ginv (m + 3)) (T.ginv (m + 4)))
      = T.zinv ^ 3 * qi ^ 6 * ((qi + q) * (qi ^ 2 + 1 + q ^ 2)) *
        T.tr (y * symm3 q (T.ginv m) (T.ginv (m + 1))) :=
    tr_cable3_stabilisation (swapTrace T) qi q (by rw [mul_comm]; exact hqq)
      (ginv_quad T q qi hq) m y hy
  rw [hrev, sA, sB, h]
  ring

end QOU.MassTheory.MTower.CableStabilisation
