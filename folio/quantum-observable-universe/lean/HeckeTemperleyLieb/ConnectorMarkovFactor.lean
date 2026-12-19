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

end QOU.MathlibExt.ConnectorMarkovFactor
