import BraidKnotOctonion.AlphaShiftTorus.FullTwistValuation
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# α_shift of the torus braid β_{p,k} — maximality

`prop:alpha-shift-torus-knot`.  The alternating channel `V_{(1^p)}` has
character `(−q⁻¹)^{k(p−1)}`, pole order `k(p−1)` (`alternating_character`).
Every other channel has pole order `< k(p−1)` because the full twist
`Δ² = γ^p` acts on `V_λ` by `q^{2c(λ)}` and the content sum `c(λ)` is
uniquely minimal at `(1^p)` (`contentSum2_bound`), so `(1^p)` is the unique
maximiser (`alpha_shift_torus_knot`, which takes the full-twist bound as `hFT`).

The bound `hFT` is **proved** for the seminormal modules in
`BraidKnotOctonion.AlphaShiftTorus.FullTwistValuation`: there `Δ² = γ^p` is shown to act on
`V_λ` by the scalar `q^{2c(λ)}`, and a matrix whose `p`-th power is a scalar `c` has trace of
valuation `≤ v(c)^{1/p}`.  This file turns that into the statement:
`alpha_shift_torus_knot_seminormal` says, for any valuation `v` on any field with
`v(q) < 1` and `q` not a root of unity, that `v(χ_{(1^p)}(β_{p,k})) = v(q)^{−k(p−1)}` and
`v(χ_λ(β_{p,k})) < v(q)^{−k(p−1)}` for every other `λ ⊢ p`; `hFT_of_valuation` gives `hFT`
itself once the pole order is read off as `v(χ) = v(q)^{−ord}`.
-/

namespace QOU.BraidKnot.AlphaShiftTorus

/-- The closed form `k(p − 1)` of the shift exponent. -/
def alphaShift (p k : ℕ) : ℕ := k * (p - 1)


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

open LaurentPolynomial in
/-- **Item 1 (the alternating channel).**  On `V_{(1^p)}` every `σ_i` acts
    by `−q⁻¹`, so the character of the word `β_{p,k}` of length `k(p−1)` is
    the single monomial `(−1)^{k(p−1)} q^{−k(p−1)}`: pole order `k(p−1)`. -/
theorem alternating_character (p k : ℕ) :
    (-(T (-1) : LaurentPolynomial ℤ)) ^ (k * (p - 1)) =
      C ((-1 : ℤ) ^ (k * (p - 1))) * T (-((k * (p - 1) : ℕ) : ℤ)) := by
  rw [neg_pow, T_pow, mul_neg_one, map_pow, map_neg, map_one]

/-- **Item 2 (unique maximiser).**  Channels `ι` (one per `λ ⊢ p`, shape
    `shape λ` with nonempty rows and `p` boxes, distinct shapes), pole orders
    `ord λ = ord⁻_{q=0} χ_λ(β_{p,k})`.  Hypotheses:
    * (FT) the full-twist valuation bound: `Δ² = γ^p` acts on `V_λ` by
      `q^{2c(λ)}`, so every eigenvalue of `γ` has valuation `2c(λ)/p` and
      `p · ord λ ≤ −k · 2c(λ)` (`hFT`);
    * the alternating channel `λ₀ = (1^p)` has pole order `k(p−1)` (`halt`,
      the exponent of `alternating_character`).
    Then every other channel has pole order `< k(p−1)`, so `(1^p)` is the
    unique maximiser and `α_shift(β_{p,k}) = k(p−1)`. -/
-- Ref: [leitner2026] prop:alpha-shift-torus-knot
theorem alpha_shift_torus_knot {ι : Type*} (p k : ℕ) (hp : 1 ≤ p) (hk : 1 ≤ k)
    (shape : ι → List ℕ) (hrows : ∀ l, ∀ a ∈ shape l, 1 ≤ a)
    (hsum : ∀ l, (shape l).sum = p) (ord : ι → ℚ) (l₀ : ι)
    (hl₀ : shape l₀ = List.replicate p 1)
    (hinj : ∀ l, shape l = shape l₀ → l = l₀)
    (hFT : ∀ l, (p : ℚ) * ord l ≤ -((k : ℚ) * (contentSum2 (shape l) : ℚ)))
    (halt : ord l₀ = ((k * (p - 1) : ℕ) : ℚ)) :
    (∀ l, l ≠ l₀ → ord l < ((k * (p - 1) : ℕ) : ℚ)) ∧
      (∀ l, ord l ≤ ord l₀) ∧ ord l₀ = ((k * (p - 1) : ℕ) : ℚ) := by
  have hstrict : ∀ l, l ≠ l₀ → ord l < ((k * (p - 1) : ℕ) : ℚ) := by
    intro l hl
    obtain ⟨hD, hDeq⟩ := contentSum2_bound (shape l) (hrows l)
    have hne : contentSum2 (shape l) + ((shape l).sum : ℤ) * (((shape l).sum : ℤ) - 1) ≠ 0 := by
      intro h0
      apply hl
      apply hinj
      have hall := hDeq.mp h0
      have hrep : shape l = List.replicate (shape l).length 1 :=
        List.eq_replicate_iff.mpr ⟨rfl, hall⟩
      have hlen : (shape l).sum = (shape l).length := by
        conv_lhs => rw [hrep]
        simp [List.sum_replicate]
      rw [hl₀, ← hsum l, hlen]
      exact hrep
    rw [hsum l] at hD hne
    have hDpos : 0 < contentSum2 (shape l) + (p : ℤ) * ((p : ℤ) - 1) := lt_of_le_of_ne hD (Ne.symm hne)
    have hDq : (0 : ℚ) < (contentSum2 (shape l) : ℚ) + (p : ℚ) * ((p : ℚ) - 1) := by
      exact_mod_cast hDpos
    have hpq : (0 : ℚ) < p := by exact_mod_cast hp
    have hkq : (0 : ℚ) < k := by exact_mod_cast hk
    have hcast : (((k * (p - 1) : ℕ) : ℚ)) = (k : ℚ) * ((p : ℚ) - 1) := by
      rw [Nat.cast_mul, Nat.cast_sub hp, Nat.cast_one]
    rw [hcast]
    have h1 := hFT l
    by_contra hcon
    push_neg at hcon
    have : (p : ℚ) * ((k : ℚ) * ((p : ℚ) - 1)) ≤ (p : ℚ) * ord l :=
      mul_le_mul_of_nonneg_left hcon hpq.le
    nlinarith [mul_pos hkq hDq]
  refine ⟨hstrict, fun l => ?_, halt⟩
  by_cases hl : l = l₀
  · rw [hl]
  · rw [halt]; exact (hstrict l hl).le

/-- The maximal pole order equals the closed form `alphaShift p k`. -/
theorem alphaShift_eq_max_pole_order {ι : Type*} (p k : ℕ) (hp : 1 ≤ p) (hk : 1 ≤ k)
    (shape : ι → List ℕ) (hrows : ∀ l, ∀ a ∈ shape l, 1 ≤ a)
    (hsum : ∀ l, (shape l).sum = p) (ord : ι → ℚ) (l₀ : ι)
    (hl₀ : shape l₀ = List.replicate p 1)
    (hinj : ∀ l, shape l = shape l₀ → l = l₀)
    (hFT : ∀ l, (p : ℚ) * ord l ≤ -((k : ℚ) * (contentSum2 (shape l) : ℚ)))
    (halt : ord l₀ = ((k * (p - 1) : ℕ) : ℚ)) :
    (∀ l, ord l ≤ (alphaShift p k : ℚ)) ∧ ord l₀ = (alphaShift p k : ℚ) := by
  obtain ⟨-, hmax, h0⟩ := alpha_shift_torus_knot p k hp hk shape hrows hsum ord l₀ hl₀ hinj hFT halt
  exact ⟨fun l => (hmax l).trans h0.le, h0⟩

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

/-- **`hFT`, from the seminormal construction.**  Reading the pole order off as
`v(χ_λ(β)) = v(q)^{−ord λ}` with `v(q) < 1`, the full-twist bound `p · ord λ ≤ −k · 2c(λ)`
holds for every seminormal module.  This is the hypothesis `hFT` of `alpha_shift_torus_knot`. -/
theorem hFT_of_valuation (v : Valuation K Γ₀) (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (hvq : v q < 1) (m k : ℕ)
    {μ : YoungDiagram} (hN : μ.cells.card = m + 1) (ord : ℤ)
    (hord : v (seminormalRep q hq0 hq2 m hN (gamma q m ^ k)).trace = v q ^ (-ord)) :
    ((m + 1 : ℕ) : ℚ) * (ord : ℚ) ≤ -((k : ℚ) * (contentSum2 μ.rowLens : ℚ)) := by
  have hvq0 : 0 < v q := (Valuation.pos_iff v).mpr hq0
  have h := valuation_character_torus_le v q hq0 hq2 m k hN
  rw [(content_cells μ).1, hord, ← zpow_natCast, ← zpow_mul] at h
  have hz : (k : ℤ) * contentSum2 μ.rowLens ≤ -ord * ((m + 1 : ℕ) : ℤ) := by
    by_contra hcon
    push_neg at hcon
    exact absurd h (not_le.mpr (zpow_lt_zpow_right_of_lt_one₀ hvq0 hvq hcon))
  have hq : ((k : ℤ) * contentSum2 μ.rowLens : ℚ) ≤ ((-ord * ((m + 1 : ℕ) : ℤ) : ℤ) : ℚ) := by
    exact_mod_cast hz
  push_cast at hq ⊢
  linarith

end QOU.BraidKnot.AlphaShiftTorus
