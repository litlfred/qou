/-
Multiplicative-chain identity for the inverse fine-structure constant.

LaTeX label:        prop:alpha-em-shift-multiplicative-chain
Computational ref:  computations/alpha/alpha_em_shift_chain.py
Witness:            computations/alpha/alpha-em-shift-multiplicative-chain.witness.json

  α_EM⁻¹ = q · [α_shift(T_{2,9})]_q · [α_shift(T_{3,5})]_q

Composes:
  - prop:em-coupling-projection         (α_EM⁻¹ = q · [9]_q · [10]_q)
  - prop:alpha-shift-torus-knot         (α_shift(T_{p,k}) = k(p-1) on V_{(1^p)})
                                         specialised at (2,9) and (3,5).

The Lean statement is a pure algebraic substitution: given the two
class instances HasAlphaShiftTorus 2 9 and HasAlphaShiftTorus 3 5
(which carry α_shift(T_{2,9}) = 9 and α_shift(T_{3,5}) = 10
respectively), the chain form follows from the bare em-coupling-
projection by `simp` / `rw`. We state it abstractly here against
a generic q-integer / q-power presentation.
-/

import Mathlib.Data.Nat.Basic
import BraidKnotOctonion.AlphaShiftTorus.AlphaShiftTorusKnot
import BraidKnotOctonion.AlphaShiftTorus.FullTwistValuation
import HeckeTemperleyLieb.GroundRing

namespace QOU.Archimedean.AlphaEmShiftChain

open QOU.BraidKnot.AlphaShiftTorus

/-- Abstract q-integer indexing.  Concrete model: a record carrying
    the integer index `n` itself (so `qIntegerIndex n` records the
    target degree of the `[n]_q` q-integer being indexed). -/
structure qIntegerIndex (_n : ℕ) where
  /-- The numerical index `n` of the `[n]_q` q-integer. -/
  idx : ℕ
  deriving Repr

/-- Abstract bare-form indexing for `α_EM⁻¹ = q · [9]_q · [10]_q`
    from prop:em-coupling-projection.  Concrete model: `[9, 10]`,
    matching the `bareIndices` def below. -/
def alphaEmInvIndices : List ℕ := [9, 10]

/-- The chain-form indices: `[alphaShift 2 9, alphaShift 3 5]`. -/
def chainIndices : List ℕ := [alphaShift 2 9, alphaShift 3 5]

/-- The bare-form indices fixed by prop:em-coupling-projection:
`[9, 10]`. -/
def bareIndices : List ℕ := [9, 10]

/-- **The multiplicative-chain identity.**

  α_EM⁻¹ = q · [α_shift(T_{2,9})]_q · [α_shift(T_{3,5})]_q
        = q · [9]_q · [10]_q.

Proof: the two `HasAlphaShiftTorus` instances supply
`alphaShift 2 9 = 9 · (2 − 1) = 9` and `alphaShift 3 5 = 5 · (3 − 1) = 10`.
Substitution into the bare form is by definition.

This is a *theorem* (no conjecture beyond the witness-backed class
instances): every step is a named identity composed with another
named identity.

-- Ref: [leitner2026] prop:em-coupling-projection (the bare 1/α formula)
-- Ref: [leitner2026] prop:alpha-shift-torus-knot (the closed-form α_shift)
-- Ref: [leitner2026] prop:force-carrier-bring-uniqueness (the basis is exactly two knots)
-/
theorem alpha_em_shift_chain
    [HasAlphaShiftTorus 2 9] [HasAlphaShiftTorus 3 5] :
    chainIndices = bareIndices := by
  unfold chainIndices bareIndices
  rw [alpha_shift_torus_knot 2 9, alpha_shift_torus_knot 3 5]

end QOU.Archimedean.AlphaEmShiftChain

/-!
## The pole-order content of `α_shift`, and the statement

`alpha_em_shift_chain` above only rewrites the closed form `alphaShift p k = k(p − 1)`.
The proposition says more: the shift exponents of `prop:alpha-shift-torus-knot` (the
maximal pole order of the torus-braid character over the channels `V_λ`) take the values
`9` and `10`. That is `alpha_shift_torus_knot_seminormal` of the block sibling
`mass-habiro-plancherel/alpha-shift-torus-knot.lean`, specialised at `(p, k) = (2, 9)` and `(3, 5)`.
Block siblings are not importable modules, so the content-sum lemmas and that theorem are
reproduced verbatim below (namespace `Seminormal`), over the library module
`BraidKnotOctonion.AlphaShiftTorus.FullTwistValuation`.
-/

namespace QOU.Archimedean.AlphaEmShiftChain.Seminormal

open QOU.BraidKnot.AlphaShiftTorus

/-- Twice the content sum, `2 c(λ) = Σ_{boxes (i,j)} 2(j − i)`, of the diagram
    with rows `l = [λ₀, λ₁, …]` (row `0` first). -/
def contentSum2 : List ℕ → ℤ
  | [] => 0
  | a :: t => (a : ℤ) * ((a : ℤ) - 1) + contentSum2 t - 2 * (t.sum : ℤ)

/-- **Content-sum bound.**  For a diagram with nonempty rows and `p` boxes,
    `2 c(λ) + p(p−1) ≥ 0`, with equality iff every row has one box
    (`λ = (1^p)`). -/
theorem contentSum2_bound (l : List ℕ) (hpos : ∀ a ∈ l, 1 ≤ a) :
    0 ≤ contentSum2 l + (l.sum : ℤ) * ((l.sum : ℤ) - 1) ∧
      (contentSum2 l + (l.sum : ℤ) * ((l.sum : ℤ) - 1) = 0 ↔ ∀ a ∈ l, a = 1) := by
  induction l with
  | nil => simp [contentSum2]
  | cons a t ih =>
    have ha : 1 ≤ a := hpos a List.mem_cons_self
    obtain ⟨ih1, ih2⟩ := ih (fun b hb => hpos b (List.mem_cons_of_mem a hb))
    have key : contentSum2 (a :: t) + ((a :: t).sum : ℤ) * (((a :: t).sum : ℤ) - 1) =
        (contentSum2 t + (t.sum : ℤ) * ((t.sum : ℤ) - 1)) +
          2 * ((a : ℤ) - 1) * ((a : ℤ) + (t.sum : ℤ)) := by
      simp only [contentSum2, List.sum_cons]; push_cast; ring
    have ha' : (1 : ℤ) ≤ a := by exact_mod_cast ha
    have hs : (0 : ℤ) ≤ t.sum := by positivity
    have hinc : 0 ≤ 2 * ((a : ℤ) - 1) * ((a : ℤ) + (t.sum : ℤ)) := by
      have : (0 : ℤ) ≤ (a : ℤ) - 1 := by linarith
      positivity
    rw [key]
    refine ⟨by linarith, ?_⟩
    constructor
    · intro h0
      have h1 : contentSum2 t + (t.sum : ℤ) * ((t.sum : ℤ) - 1) = 0 := by linarith
      have h2 : 2 * ((a : ℤ) - 1) * ((a : ℤ) + (t.sum : ℤ)) = 0 := by linarith
      have hpos2 : (0 : ℤ) < (a : ℤ) + (t.sum : ℤ) := by linarith
      have ha1 : (a : ℤ) = 1 := by
        rcases mul_eq_zero.mp h2 with h | h
        · rcases mul_eq_zero.mp h with h | h
          · norm_num at h
          · linarith
        · linarith
      intro b hb
      rcases List.mem_cons.mp hb with rfl | hb
      · exact_mod_cast ha1
      · exact ih2.mp h1 b hb
    · intro hall
      have ha1 : a = 1 := hall a List.mem_cons_self
      have h1 := ih2.mpr (fun b hb => hall b (List.mem_cons_of_mem a hb))
      rw [h1, ha1]; push_cast; ring

/-- The single-column diagram `(1^p)` has `2 c = −p(p−1)`. -/
theorem contentSum2_column (p : ℕ) :
    contentSum2 (List.replicate p 1) = -((p : ℤ) * ((p : ℤ) - 1)) := by
  have h := (contentSum2_bound (List.replicate p 1)
    (fun a ha => by rw [List.eq_of_mem_replicate ha])).2.mpr
    (fun a ha => List.eq_of_mem_replicate ha)
  simp only [List.sum_replicate, smul_eq_mul, mul_one] at h
  linarith


/-! ## The full-twist bound, discharged on the seminormal modules -/

open QOU.SchurWeyl QOU.SchurWeyl.TableauCells QOU.SchurWeyl.SeminormalRep
open QOU.BraidKnot.TorusFullTwist

/-- Summing twice the content over the cells of a row-length list gives `contentSum2`; the
number of cells is the sum of the row lengths.  Row `0` contributes `Σ_{j<a} 2j = a(a−1)`, and
shifting the remaining rows down by one lowers each of their contents by `1`. -/
theorem content_cellsOfRowLens (w : List ℕ) :
    (∑ c ∈ YoungDiagram.cellsOfRowLens w, 2 * cellContent c) = contentSum2 w ∧
      (YoungDiagram.cellsOfRowLens w).card = w.sum := by
  induction w with
  | nil => simp [YoungDiagram.cellsOfRowLens, contentSum2]
  | cons a t ih =>
    obtain ⟨ih1, ih2⟩ := ih
    have hdisj : Disjoint (({0} : Finset ℕ) ×ˢ Finset.range a)
        ((YoungDiagram.cellsOfRowLens t).map
          (Function.Embedding.prodMap ⟨_, Nat.succ_injective⟩ (Function.Embedding.refl ℕ))) := by
      rw [Finset.disjoint_left]
      rintro ⟨i, j⟩ h1 h2
      simp only [Finset.mem_product, Finset.mem_singleton] at h1
      obtain ⟨⟨i', j'⟩, -, he⟩ := Finset.mem_map.mp h2
      simp only [Function.Embedding.prodMap, Function.Embedding.coeFn_mk, Prod.map,
        Function.Embedding.refl_apply, Prod.mk.injEq] at he
      omega
    simp only [YoungDiagram.cellsOfRowLens]
    rw [Finset.sum_union hdisj, Finset.card_union_of_disjoint hdisj, Finset.sum_map,
      Finset.card_map, Finset.card_product, Finset.card_singleton, Finset.card_range, ih2,
      Finset.sum_product, Finset.sum_singleton, List.sum_cons]
    refine ⟨?_, by ring⟩
    have hrow : (∑ j ∈ Finset.range a, 2 * cellContent ((0 : ℕ), j)) = (a : ℤ) * ((a : ℤ) - 1) := by
      simp only [cellContent, Nat.cast_zero, sub_zero]
      rw [← Finset.mul_sum]
      have h := Finset.sum_range_id_mul_two a
      have h' : ((∑ i ∈ Finset.range a, i : ℕ) : ℤ) * 2 = (a : ℤ) * ((a : ℤ) - 1) := by
        rw [← Nat.cast_ofNat, ← Nat.cast_mul, h]
        rcases a with _ | a
        · simp
        · push_cast; ring
      push_cast at h'
      linarith
    have hshift : (∑ c ∈ YoungDiagram.cellsOfRowLens t,
        2 * cellContent ((Function.Embedding.prodMap ⟨_, Nat.succ_injective⟩
          (Function.Embedding.refl ℕ)) c))
        = (∑ c ∈ YoungDiagram.cellsOfRowLens t, 2 * cellContent c)
          - 2 * ((YoungDiagram.cellsOfRowLens t).card : ℤ) := by
      rw [Finset.card_eq_sum_ones, Nat.cast_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun c _ => ?_
      simp only [Function.Embedding.prodMap, Function.Embedding.coeFn_mk, Prod.map,
        Function.Embedding.refl_apply, cellContent, Nat.succ_eq_add_one]
      push_cast; ring
    rw [hrow, hshift, ih1, ih2, contentSum2]; ring

/-- The content sum of a Young diagram, as `contentSum2` of its row lengths. -/
theorem content_cells (μ : YoungDiagram) :
    (∑ c ∈ μ.cells, 2 * cellContent c) = contentSum2 μ.rowLens ∧ μ.cells.card = μ.rowLens.sum := by
  rw [cells_eq_cellsOfRowLens]
  exact content_cellsOfRowLens μ.rowLens

variable {K Γ₀ : Type*} [Field K] [LinearOrderedCommGroupWithZero Γ₀]

/-- **`prop:alpha-shift-torus-knot`, with the full-twist bound proved.**  Let `v` be a valuation
on a field `K` and `q ∈ K` not a root of unity with `v(q) < 1` (so a pole at `q = 0` makes `v`
large).  For the seminormal module `V_λ` of `H_{m+1}(q)` and `β = γ^k`, `k ≥ 1`:
* the column `(1^{m+1})` has `v(χ(β)) = v(q)^{−km}`, i.e. pole order exactly `k(p−1)`;
* every other `λ` has `v(χ_λ(β)) < v(q)^{−km}`, i.e. strictly smaller pole order.
So `(1^p)` is the unique maximiser.  The proof: `v(χ_λ)^p ≤ v(q)^{2k·c(λ)}`
(`valuation_character_torus_le`, with equality on the one-dimensional column), and
`2c(λ) > −p(p−1)` off the column (`contentSum2_bound`). -/
theorem alpha_shift_torus_knot_seminormal (v : Valuation K Γ₀) (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (hvq : v q < 1) (m k : ℕ) (hk : 1 ≤ k)
    {μ : YoungDiagram} (hN : μ.cells.card = m + 1) :
    (μ.rowLens = List.replicate (m + 1) 1 →
        v (seminormalRep q hq0 hq2 m hN (gamma q m ^ k)).trace = v q ^ (-((k * m : ℕ) : ℤ))) ∧
      (μ.rowLens ≠ List.replicate (m + 1) 1 →
        v (seminormalRep q hq0 hq2 m hN (gamma q m ^ k)).trace < v q ^ (-((k * m : ℕ) : ℤ))) := by
  obtain ⟨hc, hcard⟩ := content_cells μ
  have hsum : μ.rowLens.sum = m + 1 := by rw [← hcard, hN]
  have hrows : ∀ a ∈ μ.rowLens, 1 ≤ a := fun a ha => μ.pos_of_mem_rowLens a ha
  obtain ⟨hD, hDeq⟩ := contentSum2_bound μ.rowLens hrows
  rw [hsum] at hD hDeq
  have hvq0 : 0 < v q := (Valuation.pos_iff v).mpr hq0
  set χ := (seminormalRep q hq0 hq2 m hN (gamma q m ^ k)).trace
  -- the target value, raised to the `(m+1)`-th power
  have htarget : (v q ^ (-((k * m : ℕ) : ℤ))) ^ (m + 1)
      = v q ^ ((k : ℤ) * contentSum2 (List.replicate (m + 1) 1)) := by
    rw [contentSum2_column, ← zpow_natCast, ← zpow_mul]
    congr 1
    push_cast; ring
  refine ⟨fun hcol => ?_, fun hcol => ?_⟩
  · have h := valuation_character_column v q hq0 hq2 m k hN hcol
    rw [hc, hcol, ← htarget] at h
    rcases lt_trichotomy (v χ) (v q ^ (-((k * m : ℕ) : ℤ))) with hlt | heq | hgt
    · exact absurd h (ne_of_lt (pow_lt_pow_left₀ hlt zero_le' (Nat.succ_ne_zero m)))
    · exact heq
    · exact absurd h (ne_of_gt (pow_lt_pow_left₀ hgt zero_le' (Nat.succ_ne_zero m)))
  · have h := valuation_character_torus_le v q hq0 hq2 m k hN
    rw [hc] at h
    have hne : contentSum2 μ.rowLens + ((m + 1 : ℕ) : ℤ) * (((m + 1 : ℕ) : ℤ) - 1) ≠ 0 := by
      intro h0
      apply hcol
      have hall := hDeq.mp h0
      rw [List.eq_replicate_iff.mpr ⟨rfl, hall⟩]
      congr 1
      have hlen : μ.rowLens.sum = μ.rowLens.length := by
        conv_lhs => rw [List.eq_replicate_iff.mpr ⟨rfl, hall⟩]
        simp [List.sum_replicate]
      omega
    have hlt : (k : ℤ) * contentSum2 (List.replicate (m + 1) 1) < (k : ℤ) * contentSum2 μ.rowLens := by
      rw [contentSum2_column]
      have hk' : (0 : ℤ) < k := by exact_mod_cast hk
      have := lt_of_le_of_ne hD (Ne.symm hne)
      push_cast at this ⊢
      nlinarith
    have hlt' := zpow_lt_zpow_right_of_lt_one₀ hvq0 hvq hlt
    rw [← htarget] at hlt'
    exact lt_of_pow_lt_pow_left' (m + 1) (lt_of_le_of_lt h hlt')


end QOU.Archimedean.AlphaEmShiftChain.Seminormal

namespace QOU.Archimedean.AlphaEmShiftChain

open QOU.BraidKnot.AlphaShiftTorus QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep
open QOU.BraidKnot.TorusFullTwist

/-- **`prop:alpha-em-shift-multiplicative-chain`, the statement.** Let `v` be a valuation on
a field `K` and `t ∈ K` a nonzero non-root of unity with `v(t) < 1`.

1. `α_shift(T_{2,9})`: on the seminormal modules of `H_2(t)` (`m + 1 = 2`), the character of
   `β = γ⁹` has pole order exactly `alphaShift 2 9` on the column `(1²)` and strictly smaller
   pole order on every other channel; likewise `α_shift(T_{3,5})` on `H_3(t)` with `β = γ⁵`
   and `alphaShift 3 5`.
2. These maximal pole orders are `alphaShift 2 9 = 9` and `alphaShift 3 5 = 10`.
3. Hence the chain form equals the bare form,
   `q · [α_shift(T_{2,9})]_q · [α_shift(T_{3,5})]_q = q · [9]_q · [10]_q`, in
   `ℤ[q, q⁻¹]` and so after any ring map `ℤ[q, q⁻¹] → R` to a commutative ring.

No claim about `α_EM` is made here (that is `prop:em-coupling-projection`). -/
theorem alpha_em_shift_chain_statement {K Γ₀ : Type*} [Field K]
    [LinearOrderedCommGroupWithZero Γ₀] (v : Valuation K Γ₀) (t : K) (ht0 : t ≠ 0)
    (ht2 : GenericParameter.NotRootOfUnity t) (hvt : v t < 1) :
    (∀ {μ : YoungDiagram} (hN : μ.cells.card = 1 + 1),
      (μ.rowLens = List.replicate (1 + 1) 1 →
        v (seminormalRep t ht0 ht2 1 hN (gamma t 1 ^ 9)).trace
          = v t ^ (-((alphaShift 2 9 : ℕ) : ℤ))) ∧
      (μ.rowLens ≠ List.replicate (1 + 1) 1 →
        v (seminormalRep t ht0 ht2 1 hN (gamma t 1 ^ 9)).trace
          < v t ^ (-((alphaShift 2 9 : ℕ) : ℤ)))) ∧
    (∀ {μ : YoungDiagram} (hN : μ.cells.card = 2 + 1),
      (μ.rowLens = List.replicate (2 + 1) 1 →
        v (seminormalRep t ht0 ht2 2 hN (gamma t 2 ^ 5)).trace
          = v t ^ (-((alphaShift 3 5 : ℕ) : ℤ))) ∧
      (μ.rowLens ≠ List.replicate (2 + 1) 1 →
        v (seminormalRep t ht0 ht2 2 hN (gamma t 2 ^ 5)).trace
          < v t ^ (-((alphaShift 3 5 : ℕ) : ℤ)))) ∧
    alphaShift 2 9 = 9 ∧ alphaShift 3 5 = 10 ∧
    QOU.Archimedean.q * qInt (alphaShift 2 9 : ℕ) * qInt (alphaShift 3 5 : ℕ)
      = QOU.Archimedean.q * qInt 9 * qInt 10 ∧
    (∀ {R : Type} [CommRing R] (ι : R_q →+* R),
      ι QOU.Archimedean.q * ι (qInt (alphaShift 2 9 : ℕ)) * ι (qInt (alphaShift 3 5 : ℕ))
        = ι QOU.Archimedean.q * ι (qInt 9) * ι (qInt 10)) := by
  have h29 : alphaShift 2 9 = 9 := rfl
  have h35 : alphaShift 3 5 = 10 := rfl
  refine ⟨fun hN => ?_, fun hN => ?_, h29, h35, ?_, fun ι => ?_⟩
  · exact Seminormal.alpha_shift_torus_knot_seminormal v t ht0 ht2 hvt 1 9 (by norm_num) hN
  · exact Seminormal.alpha_shift_torus_knot_seminormal v t ht0 ht2 hvt 2 5 (by norm_num) hN
  · rw [h29, h35]; rfl
  · rw [h29, h35]; rfl

end QOU.Archimedean.AlphaEmShiftChain
