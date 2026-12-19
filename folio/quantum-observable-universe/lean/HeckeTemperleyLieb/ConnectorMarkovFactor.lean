import HeckeTemperleyLieb.BraidedBlockShiftTrace

/-!
# One connector crossing between disjoint blocks contributes exactly one factor `z`

Bean `qou-4dm5` (follow-up to `qou-gcmn`, PR #14947).

Let `tr` be a Markov trace with parameter `z` on a braided (Iwahori–Hecke) tower. Put
blocks `blk 0, blk 1, …` on consecutive, disjoint strand windows and join each block to
the next by a single crossing `g_{e k}` on the two boundary strands. Then

  `tr (blk 0 * g_{e 0} * blk 1 * g_{e 1} * ⋯ * blk n) = z ^ n * ∏ₖ tr (blk k)`

(`tr_connectedProd`). With `A = n + 1` blocks and `A − 1` connectors this is
`S_on = z ^ (A − 1) * S_off`, where `S_off = ∏ₖ tr (blk k)` is the disconnected product
(`BraidedBlockShiftTrace.tr_blockProd`). So `S_off / S_on = z ^ (-(A − 1))` wherever `z` is
a unit; the statement here is division-free.

The nucleon form `tr_connectedProd_words` places block `k` on strands `3k, 3k+1, 3k+2`
(letters at generator index `≤ 1`, offset `3k`) and uses the connector `g_{3k+2}`. Each
block's trace is then read at offset `0`.

## Proof

Write `P n` for the connected product up to block `n`. Then `P n ∈ H (e n)`, and
`g_{e n} * blk (n+1) ∈ shifted (e n)`. The disjoint-block law
(`DisjointBlockTrace.DisjointBlockMultiplicative`, proved for every braided tower as
`HeckeSandwichReduces.disjointBlock_of_braided`) splits off `tr (P n)`. A second use,
at level `e n + 1` with `g_{e n} ∈ H (e n + 1)` and `blk (n+1) ∈ shifted (e n + 1)`, gives
`tr (g_{e n} * blk (n+1)) = tr g_{e n} * tr (blk (n+1)) = z * tr (blk (n+1))`.

Base ring: generic `[CommRing R]`, generic `R`-algebra `A`; no `ℝ`, no ordering, no
division. `z` is an abstract ring element, so nothing here fixes a Markov convention.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [leitner2026] beans qou-4dm5, qou-gcmn, qou-5zl1.
-/

namespace QOU.MathlibExt.ConnectorMarkovFactor

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.BraidedBlockShiftTrace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A)

/-- The connected product `blk 0 * g_{e 0} * blk 1 * ⋯ * g_{e (n-1)} * blk n`. -/
def connectedProd (e : ℕ → ℕ) (blk : ℕ → A) : ℕ → A
  | 0 => blk 0
  | n + 1 => connectedProd e blk n * T.g (e n) * blk (n + 1)

@[simp] theorem connectedProd_zero (e : ℕ → ℕ) (blk : ℕ → A) :
    connectedProd T e blk 0 = blk 0 := rfl

theorem connectedProd_succ (e : ℕ → ℕ) (blk : ℕ → A) (n : ℕ) :
    connectedProd T e blk (n + 1) = connectedProd T e blk n * T.g (e n) * blk (n + 1) := rfl

/-- Block `k` lies in `H (e k)`, and the next window starts above the connector. -/
theorem connectedProd_mem_H (e : ℕ → ℕ) (blk : ℕ → A) (he : ∀ k, e k < e (k + 1))
    (hlow : ∀ k, blk k ∈ T.H (e k)) : ∀ n, connectedProd T e blk n ∈ T.H (e n)
  | 0 => hlow 0
  | n + 1 => by
      rw [connectedProd_succ]
      have hP := T.H_mono (le_of_lt (he n)) (connectedProd_mem_H e blk he hlow n)
      have hg : T.g (e n) ∈ T.H (e (n + 1)) :=
        T.H_mono (show e n + 1 ≤ e (n + 1) from he n) (T.g_mem (e n))
      exact Subalgebra.mul_mem _ (Subalgebra.mul_mem _ hP hg) (hlow (n + 1))

/-- **Core form.** Given the disjoint-block law, each connector contributes one `z`:
`tr (connectedProd n) = z ^ n * ∏_{k ≤ n} tr (blk k)`. -/
theorem tr_connectedProd_of_disjointBlock (hD : DisjointBlockMultiplicative T)
    (e : ℕ → ℕ) (blk : ℕ → A) (he : ∀ k, e k < e (k + 1))
    (hlow : ∀ k, blk k ∈ T.H (e k)) (hhigh : ∀ k, blk (k + 1) ∈ shifted T (e k + 1)) :
    ∀ n, T.tr (connectedProd T e blk n) = T.z ^ n * ∏ k ∈ Finset.range (n + 1), T.tr (blk k)
  | 0 => by simp
  | n + 1 => by
      have hP := connectedProd_mem_H T e blk he hlow n
      have hgS : T.g (e n) ∈ shifted T (e n) := by
        simpa using g_mem_shifted T (e n) 0
      have hbS : blk (n + 1) ∈ shifted T (e n) := by
        have hle : shifted T (e n + 1) ≤ shifted T (e n) := by
          refine Algebra.adjoin_le ?_
          intro x hx
          obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hx
          rcases hk with rfl | rfl
          · simpa [add_assoc] using g_mem_shifted T (e n) (1 + k)
          · simpa [add_assoc] using ginv_mem_shifted T (e n) (1 + k)
        exact hle (hhigh n)
      have e1 : T.tr (connectedProd T e blk n * T.g (e n) * blk (n + 1))
          = T.tr (connectedProd T e blk n) * T.tr (T.g (e n) * blk (n + 1)) := by
        rw [mul_assoc]
        exact hD _ _ hP _ ((shifted T (e n)).mul_mem hgS hbS)
      have e2 : T.tr (T.g (e n) * blk (n + 1)) = T.z * T.tr (blk (n + 1)) := by
        rw [hD (e n + 1) _ (T.g_mem (e n)) _ (hhigh n), MarkovTrace.tr_gen]
      rw [connectedProd_succ, e1, e2,
        tr_connectedProd_of_disjointBlock hD e blk he hlow hhigh n,
        Finset.prod_range_succ _ (n + 1), pow_succ]
      ring

/-! ## Any connector letter: each contributes its own trace

A connector need not be the positive crossing. If connector `k` lies in `H (e k + 1)` and in
`shifted (e k)` (it acts only on strands `e k, e k + 1`), the same two uses of the disjoint-block
law give one factor `tr (con k)` per connector. For `con k = g_{e k}` this is `z`, for the
inverse crossing it is `zinv`, and for an affine bond letter `c • g + d • 1` it is `c z + d`. -/

/-- The connected product with general connectors `con k` between block `k` and block `k + 1`. -/
def connectedProdWith (con blk : ℕ → A) : ℕ → A
  | 0 => blk 0
  | n + 1 => connectedProdWith con blk n * con n * blk (n + 1)

theorem connectedProdWith_mem_H (e : ℕ → ℕ) (con blk : ℕ → A) (he : ∀ k, e k < e (k + 1))
    (hconH : ∀ k, con k ∈ T.H (e k + 1)) (hlow : ∀ k, blk k ∈ T.H (e k)) :
    ∀ n, connectedProdWith con blk n ∈ T.H (e n)
  | 0 => hlow 0
  | n + 1 => by
      have hP := T.H_mono (le_of_lt (he n)) (connectedProdWith_mem_H e con blk he hconH hlow n)
      have hc : con n ∈ T.H (e (n + 1)) := T.H_mono (show e n + 1 ≤ e (n + 1) from he n) (hconH n)
      exact Subalgebra.mul_mem _ (Subalgebra.mul_mem _ hP hc) (hlow (n + 1))

theorem shifted_succ_le (m : ℕ) : shifted T (m + 1) ≤ shifted T m := by
  refine Algebra.adjoin_le ?_
  intro x hx
  obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hx
  rcases hk with rfl | rfl
  · simpa [add_assoc] using g_mem_shifted T m (1 + k)
  · simpa [add_assoc] using ginv_mem_shifted T m (1 + k)

/-- **Core form, general connectors.** Each connector contributes its own trace:
`tr (connectedProdWith n) = (∏_{k < n} tr (con k)) * ∏_{k ≤ n} tr (blk k)`. -/
theorem tr_connectedProdWith_of_disjointBlock (hD : DisjointBlockMultiplicative T)
    (e : ℕ → ℕ) (con blk : ℕ → A) (he : ∀ k, e k < e (k + 1))
    (hconH : ∀ k, con k ∈ T.H (e k + 1)) (hconS : ∀ k, con k ∈ shifted T (e k))
    (hlow : ∀ k, blk k ∈ T.H (e k)) (hhigh : ∀ k, blk (k + 1) ∈ shifted T (e k + 1)) :
    ∀ n, T.tr (connectedProdWith con blk n)
      = (∏ k ∈ Finset.range n, T.tr (con k)) * ∏ k ∈ Finset.range (n + 1), T.tr (blk k)
  | 0 => by simp [connectedProdWith]
  | n + 1 => by
      have hP := connectedProdWith_mem_H T e con blk he hconH hlow n
      have hbS : blk (n + 1) ∈ shifted T (e n) := shifted_succ_le T (e n) (hhigh n)
      have e1 : T.tr (connectedProdWith con blk n * con n * blk (n + 1))
          = T.tr (connectedProdWith con blk n) * T.tr (con n * blk (n + 1)) := by
        rw [mul_assoc]
        exact hD _ _ hP _ ((shifted T (e n)).mul_mem (hconS n) hbS)
      have e2 : T.tr (con n * blk (n + 1)) = T.tr (con n) * T.tr (blk (n + 1)) :=
        hD (e n + 1) _ (hconH n) _ (hhigh n)
      show T.tr (connectedProdWith con blk n * con n * blk (n + 1)) = _
      rw [e1, e2, tr_connectedProdWith_of_disjointBlock hD e con blk he hconH hconS hlow hhigh n,
        Finset.prod_range_succ (fun k => T.tr (con k)) n,
        Finset.prod_range_succ (fun k => T.tr (blk k)) (n + 1)]
      ring

/-- The affine connector letter `c • g_m + d • 1` acts on strands `m, m + 1` only. -/
theorem bondLetter_mem_H (m : ℕ) (c d : R) : c • T.g m + d • (1 : A) ∈ T.H (m + 1) :=
  Subalgebra.add_mem _ (Subalgebra.smul_mem _ (T.g_mem m) _)
    (Subalgebra.smul_mem _ (Subalgebra.one_mem _) _)

theorem bondLetter_mem_shifted (m : ℕ) (c d : R) :
    c • T.g m + d • (1 : A) ∈ shifted T m :=
  Subalgebra.add_mem _ (Subalgebra.smul_mem _ (by simpa using g_mem_shifted T m 0) _)
    (Subalgebra.smul_mem _ (Subalgebra.one_mem _) _)

/-- The trace of a bond letter is `c z + d`. -/
theorem tr_bondLetter (m : ℕ) (c d : R) : T.tr (c • T.g m + d • (1 : A)) = c * T.z + d := by
  rw [map_add, map_smul, map_smul, MarkovTrace.tr_gen, T.tr_one, smul_eq_mul, smul_eq_mul,
    mul_one]

variable [BraidedTower T]

/-- **On every braided tower**, `n` connector crossings between `n + 1` disjoint blocks
contribute exactly `z ^ n`. -/
theorem tr_connectedProd (e : ℕ → ℕ) (blk : ℕ → A) (he : ∀ k, e k < e (k + 1))
    (hlow : ∀ k, blk k ∈ T.H (e k)) (hhigh : ∀ k, blk (k + 1) ∈ shifted T (e k + 1))
    (n : ℕ) :
    T.tr (connectedProd T e blk n) = T.z ^ n * ∏ k ∈ Finset.range (n + 1), T.tr (blk k) :=
  tr_connectedProd_of_disjointBlock T (disjointBlock_of_braided T) e blk he hlow hhigh n

/-- **Connected against disconnected.** With the windows `3k, 3k+1, 3k+2`, the connected
product has trace `z ^ n` times the trace of the disconnected product `blockProd`:
`S_on = z ^ (A − 1) * S_off` for `A = n + 1` blocks. -/
theorem tr_connectedProd_eq_pow_mul_tr_blockProd (blk : ℕ → A)
    (hlow : ∀ k, blk k ∈ T.H (3 * k + 2)) (hhigh : ∀ k, blk k ∈ shifted T (3 * k)) (n : ℕ) :
    T.tr (connectedProd T (fun k => 3 * k + 2) blk n)
      = T.z ^ n * T.tr (blockProd blk n) := by
  rw [tr_blockProd T blk hlow hhigh n]
  exact tr_connectedProd T (fun k => 3 * k + 2) blk (fun k => by show 3 * k + 2 < 3 * (k + 1) + 2; omega) hlow
    (fun k => by simpa [show 3 * k + 2 + 1 = 3 * (k + 1) by ring] using hhigh (k + 1)) n

/-- **Nucleon blocks joined by one crossing each.** Block `k` is the word `word k` on
strands `3k, 3k+1, 3k+2`; consecutive blocks are joined by `g_{3k+2}`. The trace is
`z ^ n` times the product of the traces of the words, each read at offset `0`. -/
theorem tr_connectedProd_words (word : ℕ → List (ℕ × R × R))
    (hw : ∀ k, ∀ l ∈ word k, l.1 ≤ 1) (n : ℕ) :
    T.tr (connectedProd T (fun k => 3 * k + 2) (fun k => wordVal T (3 * k) (word k)) n)
      = T.z ^ n * ∏ k ∈ Finset.range (n + 1), T.tr (wordVal T 0 (word k)) := by
  rw [tr_connectedProd_eq_pow_mul_tr_blockProd T _
    (fun k => by simpa [add_assoc] using wordVal_mem_H T (3 * k) 1 (word k) (hw k))
    (fun k => wordVal_mem_shifted T (3 * k) (word k)) n,
    tr_blockProd_words T word hw n]

/-- **Bond letters as connectors, on every braided tower.** If connector `k` is the bond
letter `c k • g_{e k} + d k • 1`, the connected product has trace
`(∏_{k < n} (c k * z + d k)) * ∏_{k ≤ n} tr (blk k)`: one factor `c z + d` per bond. With
`c = 1, d = 0` this is `tr_connectedProd`; the inverse crossing is the letter `(1, -h)` on a
tower with `g² = h g + 1` (`BraidedBlockShiftTrace.ginv_letter`). -/
theorem tr_connectedProd_bondLetters (e : ℕ → ℕ) (c d : ℕ → R) (blk : ℕ → A)
    (he : ∀ k, e k < e (k + 1)) (hlow : ∀ k, blk k ∈ T.H (e k))
    (hhigh : ∀ k, blk (k + 1) ∈ shifted T (e k + 1)) (n : ℕ) :
    T.tr (connectedProdWith (fun k => c k • T.g (e k) + d k • (1 : A)) blk n)
      = (∏ k ∈ Finset.range n, (c k * T.z + d k)) * ∏ k ∈ Finset.range (n + 1), T.tr (blk k) := by
  rw [tr_connectedProdWith_of_disjointBlock T (disjointBlock_of_braided T) e _ blk he
    (fun k => bondLetter_mem_H T (e k) (c k) (d k))
    (fun k => bondLetter_mem_shifted T (e k) (c k) (d k)) hlow hhigh n]
  simp only [tr_bondLetter]

/-- **The inverse crossing as connector** contributes `zinv` per connector. -/
theorem tr_connectedProd_inv (e : ℕ → ℕ) (blk : ℕ → A) (he : ∀ k, e k < e (k + 1))
    (hlow : ∀ k, blk k ∈ T.H (e k)) (hhigh : ∀ k, blk (k + 1) ∈ shifted T (e k + 1)) (n : ℕ) :
    T.tr (connectedProdWith (fun k => T.ginv (e k)) blk n)
      = T.zinv ^ n * ∏ k ∈ Finset.range (n + 1), T.tr (blk k) := by
  rw [tr_connectedProdWith_of_disjointBlock T (disjointBlock_of_braided T) e _ blk he
    (fun k => T.ginv_mem (e k)) (fun k => by simpa using ginv_mem_shifted T (e k) 0)
    hlow hhigh n]
  simp [MarkovTrace.tr_gen_inv]

end QOU.MathlibExt.ConnectorMarkovFactor
