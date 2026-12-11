import QOU.MassTheory.MTower.CableCut

/-!
# The cut through a mixed-shape cable: a `d × d` transfer law

Pure algebra over a commutative ring; no measured value; no division. Owner, 2026-12-07: card
"Bridge plus mixed shapes"; "next".

`CableCut.cable_cut` cuts a trace through a cable whose projector `P` absorbs the cable algebra
(`P y = μ(y) P`). That holds for blocks of dimension `1` (one-row and one-column colours). For a
mixed shape such as `(2,1)` it fails (`CentreChartVsTrace.scalar_cut_fails_mixed`). Here is the
law that replaces it.

**Setting.** On the cable window `n … L` let `e i j` (`i, j < d`) be matrix units of one block
of the cable algebra: `e i j · e k l = δ_{jk} e i l`. The minimal idempotent is `E = e 0 0`.
Two properties of the block are assumed (they are what "block of a semisimple algebra" means):

* `hmin` (minimality): `E y E ∈ R·E` for every `y` in the cable algebra;
* `hfull` (the block is all of `E`'s support): `E y = Σ_j E y e j j`.

**Result.**

* **`transfer_cut`**: for `a` left of and on the cable, `b` on and right of it,
  `tr(a E b) · tr(E) = Σ_{j<d} tr(a e 0 j) · tr(e j 0 b)`.

For `d = 1` it is the scalar cut. For `d > 1` a chain glued through mixed-shape cables is a product
of `d × d` transfer matrices `M_{jk} = tr(e j 0 · a · e' 0 k)`, not a product of scalars. The
existence of such matrix units in the Hecke cable algebra at generic `q` is the seminormal
(Wedderburn) decomposition (`SeminormalRep`); it is not constructed on the braided tower here.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableTransferCut

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.OcneanuExpectationLadder
  QOU.MassTheory.MTower.CableCut Finset

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A}

/-- **The transfer-matrix cut through a mixed-shape cable.** -/
theorem transfer_cut [BraidedTower T] (OE : OcneanuExpectation T) (n L j : ℕ) (hnL : n ≤ L + 1)
    (d : ℕ) [NeZero d] (e : Fin d → Fin d → A) (he_mem : ∀ i k, e i k ∈ shiftedUpTo T n L)
    (he_mul : ∀ i k l m, e i k * e l m = if k = l then e i m else 0)
    (hfull : ∀ y ∈ shiftedUpTo T n L, e 0 0 * y = ∑ k, e 0 0 * y * e k k)
    (hmin : ∀ y ∈ shiftedUpTo T n L, ∃ μ : R, e 0 0 * y * e 0 0 = μ • e 0 0)
    (a : A) (ha : a ∈ shiftedUpTo T 0 L) (b : A) (hb : b ∈ shiftedUpTo T n (L + j)) :
    T.tr (a * e 0 0 * b) * T.tr (e 0 0) = ∑ k, T.tr (a * e 0 k) * T.tr (e k 0 * b) := by
  obtain ⟨b', hb', hc, -⟩ := reduce_to_cable OE n L hnL j b hb
  have hw : ∀ i k, e i k ∈ shiftedUpTo T 0 L := fun i k =>
    window_mono (Nat.zero_le n) le_rfl (he_mem i k)
  -- the coefficients `μ_k` of `E b'` in the row `e 0 k`
  have hμ : ∀ k, ∃ μ : R, e 0 0 * (b' * e k 0) * e 0 0 = μ • e 0 0 := fun k =>
    hmin _ ((shiftedUpTo T n L).mul_mem hb' (he_mem k 0))
  choose μ hμ using hμ
  have hrow : e 0 0 * b' = ∑ k, μ k • e 0 k := by
    rw [hfull b' hb']
    refine sum_congr rfl fun k _ => ?_
    have h1 : e k k = e k 0 * e 0 k := by rw [he_mul, if_pos rfl]
    have h2 : e k 0 = e k 0 * e 0 0 := by rw [he_mul, if_pos rfl]
    have h3 : e 0 0 * e 0 k = e 0 k := by rw [he_mul, if_pos rfl]
    calc e 0 0 * b' * e k k = e 0 0 * (b' * e k 0) * e 0 0 * e 0 k := by
          rw [h1]; simp only [mul_assoc]; rw [← mul_assoc (e k 0) (e 0 0) (e 0 k), ← h2]
      _ = μ k • e 0 k := by rw [hμ k, smul_mul_assoc, h3]
  have htr_e : ∀ i k, T.tr (e i k) = if i = k then T.tr (e 0 0) else 0 := by
    intro i k
    have hsplit : e i k = e i 0 * e 0 k := by rw [he_mul, if_pos rfl]
    rw [hsplit, T.tr_mul_comm, he_mul]
    split_ifs with h1 h2 h2
    · rfl
    · exact absurd h1.symm h2
    · exact absurd h2.symm h1
    · exact map_zero _
  have hright : ∀ k, T.tr (e k 0 * b) = μ k * T.tr (e 0 0) := by
    intro k
    rw [hc _ (hw k 0)]
    have h2 : e k 0 = e k 0 * e 0 0 := by rw [he_mul, if_pos rfl]
    rw [h2, mul_assoc, hrow, mul_sum, map_sum]
    have : ∀ i ∈ (univ : Finset (Fin d)), T.tr (e k 0 * (μ i • e 0 i))
        = if i = k then μ k * T.tr (e 0 0) else 0 := by
      intro i _
      rw [mul_smul_comm, map_smul, he_mul, if_pos rfl, htr_e, smul_eq_mul]
      split_ifs with h1 h2 h2
      · subst h1; rfl
      · exact absurd h1.symm h2
      · exact absurd h2.symm h1
      · rw [mul_zero]
    rw [sum_congr rfl this, sum_ite_eq' univ k]
    simp
  have hleft : T.tr (a * e 0 0 * b) = ∑ k, μ k * T.tr (a * e 0 k) := by
    rw [hc _ ((shiftedUpTo T 0 L).mul_mem ha (hw 0 0)), mul_assoc, hrow, mul_sum, map_sum]
    exact sum_congr rfl fun k _ => by rw [mul_smul_comm, map_smul, smul_eq_mul]
  rw [hleft, sum_mul]
  refine sum_congr rfl fun k _ => ?_
  rw [hright]
  ring

end QOU.MassTheory.MTower.CableTransferCut
