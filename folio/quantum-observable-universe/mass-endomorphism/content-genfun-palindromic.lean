import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Data.Fintype.Perm
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

/-!
# QOU.Mass — the content generating function is palindromic and bar-even

The content-only face of the binding statistic (lever-1),

  `C_n(q) = Σ_{λ⊢n} f^λ · q^{content(λ)}`,     `content(λ) = Σ_{(i,j)∈λ} (j−i)`,

is **palindromic** `C_n(q) = C_n(q⁻¹)` and its q-deformation is **bar-even**
`C_n(q) − C_n(1) = O((q−1)²)`. LaTeX label: `prop:content-genfun-palindromic`.

## What is formalised, for every `n`

Partitions of `n` are Mathlib `YoungDiagram`s with `n` cells (`SizeN n`, proved finite);
`f^λ` is `numSYT λ`, the number of injective fillings of the cells by `Fin |λ|` that
increase strictly in the componentwise cell order (standard Young tableaux).

* `content_transpose`  — `content(λᵀ) = −content(λ)`;
* `numSYT_transpose`   — `f^{λᵀ} = f^λ` (transpose the tableau);
* `C_palindromic`      — `C_n(q) = C_n(q⁻¹)`;
* `first_moment_zero`  — `Σ_λ f^λ content(λ) = 0`;
* `C_sub_C_one_sq_dvd` — `(q − 1)² ∣ C_n(q) − C_n(1)`;
* `C_one`              — `C_n(1) = Σ_λ f^λ = I(n)`, the number of involutions `σ * σ = 1`
  of `Fin n` (`totalSYT_eq_numInvolutions`);
* `content_genfun_palindromic` — the four together.

`C_n(1) = I(n)` is proved without RSK, by showing that both sides satisfy
`a(n+2) = a(n+1) + (n+1)·a(n)` with `a(0) = a(1) = 1`.

* Involutions (`numInvolutions_succ_succ`): split by the image of one point `z`; those
  fixing `z` are the involutions of the other `n+1` points, and those sending `z ↦ a`
  correspond, after multiplying by the transposition `(z a)`, to the involutions of the
  remaining `n` points.
* Tableaux (`totalSYT_succ_succ`): in Young's lattice, `addRow`/`removeRow` add or remove
  the cell at the end of a row. `numSYT_branch` (the largest entry sits in a corner) gives
  `f^ρ = Σ_{μ ⋖ ρ} f^μ`; `card_addRows` gives #covers = #corners + 1; `up_down_ne` gives,
  for `μ ≠ ν` of equal size, #common covers = #common lower covers (via `μ ⊔ ν`, `μ ⊓ ν`).
  Together these give `Σ_{ρ ⋗ κ} f^ρ = (|κ| + 1) f^κ` (`sum_up_numSYT`), and summing it
  yields the recurrence.

The `n = 4` instance `C_4(q) = q⁶ + 3q² + 2 + 3q⁻² + q⁻⁶` is kept below as a worked example.

## Ground ring (§7c) — a `CommRing` with `q` carried as a unit

Content exponents are negative as well as positive, so `q : Rˣ`; the intended instance
is `ℤ[q, q⁻¹] = LaurentPolynomial ℤ`. No division appears.
-/

set_option autoImplicit false

namespace QOU.Mass
namespace ContentGenfun

open YoungDiagram

/-- The content sum `content(μ) = Σ_{(i,j)∈μ} (j − i)`. -/
def content (μ : YoungDiagram) : ℤ := ∑ c ∈ μ.cells, ((c.2 : ℤ) - c.1)

/-- Transposition negates the content. -/
theorem content_transpose (μ : YoungDiagram) : content μ.transpose = - content μ := by
  simp only [content, YoungDiagram.transpose, Equiv.finsetCongr_apply, Finset.sum_map,
    Equiv.coe_toEmbedding, Equiv.prodComm_apply, Prod.fst_swap, Prod.snd_swap]
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun c _ => by ring

theorem card_cells_transpose (μ : YoungDiagram) : μ.transpose.cells.card = μ.cells.card := by
  simp [YoungDiagram.transpose]

/-- A filling `T` of the cells of `μ` by `Fin N` is **standard** when it is injective and
strictly increasing in the componentwise order on cells (so along every row and down every
column). -/
def IsStd (μ : YoungDiagram) {N : ℕ} (T : μ.cells → Fin N) : Prop :=
  Function.Injective T ∧
    ∀ a b : μ.cells, a.1.1 ≤ b.1.1 → a.1.2 ≤ b.1.2 → a ≠ b → T a < T b

/-- Number of standard fillings of `μ` by `Fin N`. -/
noncomputable def stdCount (μ : YoungDiagram) (N : ℕ) : ℕ :=
  Nat.card {T : μ.cells → Fin N // IsStd μ T}

/-- `f^μ`: the number of standard Young tableaux of shape `μ` (entries `0, …, |μ| − 1`). -/
noncomputable def numSYT (μ : YoungDiagram) : ℕ := stdCount μ μ.cells.card

/-- The cells of `μᵀ` are the swapped cells of `μ`. -/
def cellsTransposeEquiv (μ : YoungDiagram) : μ.transpose.cells ≃ μ.cells where
  toFun c := ⟨c.1.swap, by
    have := c.2; rw [YoungDiagram.mem_cells, YoungDiagram.mem_transpose] at this
    exact (YoungDiagram.mem_cells _).2 this⟩
  invFun c := ⟨c.1.swap, by
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_transpose, Prod.swap_swap]
    exact (YoungDiagram.mem_cells _).1 c.2⟩
  left_inv c := by simp
  right_inv c := by simp

theorem stdCount_transpose (μ : YoungDiagram) (N : ℕ) :
    stdCount μ.transpose N = stdCount μ N := by
  unfold stdCount
  refine Nat.card_congr (Equiv.subtypeEquiv
    ((cellsTransposeEquiv μ).arrowCongr (Equiv.refl _)) ?_)
  intro T
  set e := cellsTransposeEquiv μ
  have hT : ∀ c, ((e.arrowCongr (Equiv.refl _)) T) c = T (e.symm c) := fun c => rfl
  constructor
  · rintro ⟨hinj, hmono⟩
    refine ⟨fun a b h => ?_, fun a b h1 h2 hne => ?_⟩
    · rw [hT, hT] at h; exact e.symm.injective (hinj h)
    · rw [hT, hT]
      refine hmono _ _ h2 h1 fun h => hne (e.symm.injective h)
  · rintro ⟨hinj, hmono⟩
    refine ⟨fun a b h => ?_, fun a b h1 h2 hne => ?_⟩
    · have := @hinj (e a) (e b) (by rw [hT, hT]; simpa using h)
      exact e.injective this
    · have := hmono (e a) (e b) h2 h1 (fun h => hne (e.injective h))
      rw [hT, hT] at this; simpa using this

/-- **`f^{μᵀ} = f^μ`**: transposing a standard tableau gives a standard tableau. -/
theorem numSYT_transpose (μ : YoungDiagram) : numSYT μ.transpose = numSYT μ := by
  unfold numSYT; rw [card_cells_transpose, stdCount_transpose]

/-- Every cell of `μ` has both coordinates below `|μ|`. -/
theorem cell_lt_card (μ : YoungDiagram) {c : ℕ × ℕ} (hc : c ∈ μ.cells) :
    c.1 < μ.cells.card ∧ c.2 < μ.cells.card := by
  rw [YoungDiagram.mem_cells] at hc
  constructor
  · have hsub : (Finset.range (c.1 + 1)).map ⟨fun k => (k, c.2), fun a b h => by simpa using h⟩
        ⊆ μ.cells := by
      intro x hx
      simp only [Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk] at hx
      obtain ⟨k, hk, rfl⟩ := hx
      exact (YoungDiagram.mem_cells _).2 (μ.up_left_mem (by omega) le_rfl hc)
    have := Finset.card_le_card hsub
    simp at this; omega
  · have hsub : (Finset.range (c.2 + 1)).map ⟨fun k => (c.1, k), fun a b h => by simpa using h⟩
        ⊆ μ.cells := by
      intro x hx
      simp only [Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk] at hx
      obtain ⟨k, hk, rfl⟩ := hx
      exact (YoungDiagram.mem_cells _).2 (μ.up_left_mem le_rfl (by omega) hc)
    have := Finset.card_le_card hsub
    simp at this; omega

/-- Young diagrams with `n` cells (partitions of `n`). -/
abbrev SizeN (n : ℕ) := {μ : YoungDiagram // μ.cells.card = n}

instance (n : ℕ) : Finite (SizeN n) := by
  let S := ((Finset.range n) ×ˢ (Finset.range n)).powerset
  refine Finite.of_injective (fun μ : SizeN n => (⟨μ.1.cells, ?_⟩ : S)) ?_
  · rw [Finset.mem_powerset]
    intro c hc
    have := cell_lt_card μ.1 hc
    rw [μ.2] at this
    simp [this.1, this.2]
  · intro μ ν h
    apply Subtype.ext
    exact YoungDiagram.ext (congrArg Subtype.val h)

noncomputable instance (n : ℕ) : Fintype (SizeN n) := Fintype.ofFinite _

/-- Transposition as an involution of the partitions of `n`. -/
def transposeSizeN (n : ℕ) : SizeN n ≃ SizeN n where
  toFun μ := ⟨μ.1.transpose, by rw [card_cells_transpose]; exact μ.2⟩
  invFun μ := ⟨μ.1.transpose, by rw [card_cells_transpose]; exact μ.2⟩
  left_inv μ := Subtype.ext (transpose_transpose _)
  right_inv μ := Subtype.ext (transpose_transpose _)

variable {R : Type*} [CommRing R]

/-- The content generating function `C_n(q) = Σ_{λ⊢n} f^λ q^{content(λ)}`, `q` a unit. -/
noncomputable def C (n : ℕ) (q : Rˣ) : R :=
  ∑ μ : SizeN n, (numSYT μ.1 : R) * ↑(q ^ content μ.1)

/-- **Palindromy for every `n`**: `C_n(q) = C_n(q⁻¹)`. -/
theorem C_palindromic (n : ℕ) (q : Rˣ) : C n q = C n q⁻¹ := by
  unfold C
  rw [← (transposeSizeN n).sum_comp]
  refine Finset.sum_congr rfl fun μ _ => ?_
  simp only [transposeSizeN, Equiv.coe_fn_mk, numSYT_transpose, content_transpose,
    inv_zpow']

/-- **First moment vanishes for every `n`**: `Σ_{λ⊢n} f^λ content(λ) = 0`. -/
theorem first_moment_zero (n : ℕ) :
    ∑ μ : SizeN n, (numSYT μ.1 : ℤ) * content μ.1 = 0 := by
  have h : ∑ μ : SizeN n, (numSYT μ.1 : ℤ) * content μ.1
      = - ∑ μ : SizeN n, (numSYT μ.1 : ℤ) * content μ.1 := by
    conv_lhs => rw [← (transposeSizeN n).sum_comp]
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun μ _ => ?_
    simp only [transposeSizeN, Equiv.coe_fn_mk, numSYT_transpose, content_transpose]
    ring
  omega


/-- `(q − 1)² ∣ qᵐ − 1 − m(q − 1)` for natural `m` (ring-first: `X_{m+1} = q·X_m + m(q−1)²`). -/
theorem sq_dvd_pow_nat (x : R) (m : ℕ) : (x - 1) ^ 2 ∣ x ^ m - 1 - (m : R) * (x - 1) := by
  induction m with
  | zero => simp
  | succ m ih =>
    obtain ⟨k, hk⟩ := ih
    refine ⟨x * k + m, ?_⟩
    have : x ^ (m + 1) - 1 - ((m + 1 : ℕ) : R) * (x - 1)
        = x * (x ^ m - 1 - (m : R) * (x - 1)) + (m : R) * (x - 1) ^ 2 := by
      push_cast; ring
    rw [this, hk]; ring

/-- `(q − 1)² ∣ q^e − 1 − e(q − 1)` for every integer exponent `e`, `q` a unit. -/
theorem sq_dvd_zpow (q : Rˣ) (e : ℤ) :
    ((q : R) - 1) ^ 2 ∣ ↑(q ^ e) - 1 - (e : R) * ((q : R) - 1) := by
  obtain ⟨m, rfl | rfl⟩ := Int.eq_nat_or_neg e
  · simpa [zpow_natCast, Units.val_pow_eq_pow_val] using sq_dvd_pow_nat (q : R) m
  · -- multiply by the unit `q^m`
    rw [← Units.dvd_mul_left (u := q ^ m)]
    have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
    have hval : ((q ^ m : Rˣ) : R) * ↑(q ^ (-(m : ℤ)))  = 1 := by
      rw [← Units.val_mul, zpow_neg, zpow_natCast, mul_inv_cancel, Units.val_one]
    have key : ((q ^ m : Rˣ) : R) * (↑(q ^ (-(m : ℤ))) - 1 - ((-(m : ℤ) : ℤ) : R) * ((q : R) - 1))
        = -((q : R) ^ m - 1 - (m : R) * ((q : R) - 1)) + (m : R) * ((q : R) - 1) * ((q : R) ^ m - 1) := by
      rw [mul_sub, mul_sub, hval, Units.val_pow_eq_pow_val]; push_cast; ring
    rw [key]
    refine dvd_add (dvd_neg.2 (sq_dvd_pow_nat _ m)) ?_
    obtain ⟨t, ht⟩ := sub_dvd_pow_sub_pow (q : R) 1 m
    rw [one_pow] at ht
    exact ⟨(m : R) * t, by rw [ht]; ring⟩

/-- **Bar-even of second order for every `n`**: `(q − 1)² ∣ C_n(q) − C_n(1)` in `R`
(for `R = ℤ[q, q⁻¹]` this is `C_n(q) − C_n(1) = O((q − 1)²)`). -/
theorem C_sub_C_one_sq_dvd (n : ℕ) (q : Rˣ) : ((q : R) - 1) ^ 2 ∣ C n q - C n 1 := by
  have hfm : ∑ μ : SizeN n, (numSYT μ.1 : R) * (content μ.1 : R) = 0 := by
    have := congrArg (Int.cast (R := R)) (first_moment_zero n)
    push_cast at this; exact this
  have : C n q - C n 1 = ∑ μ : SizeN n, (numSYT μ.1 : R) *
      (↑(q ^ content μ.1) - 1 - (content μ.1 : R) * ((q : R) - 1)) := by
    have e2 : ∑ μ : SizeN n, (numSYT μ.1 : R) *
        (↑(q ^ content μ.1) - 1 - (content μ.1 : R) * ((q : R) - 1))
        = ∑ μ : SizeN n, ((numSYT μ.1 : R) * ↑(q ^ content μ.1) - (numSYT μ.1 : R) * 1)
          - (∑ μ : SizeN n, (numSYT μ.1 : R) * (content μ.1 : R)) * ((q : R) - 1) := by
      rw [Finset.sum_mul, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun _ _ => by ring
    rw [e2, hfm, zero_mul, sub_zero, Finset.sum_sub_distrib]
    unfold C
    simp only [one_zpow, Units.val_one]
  rw [this]
  exact Finset.dvd_sum fun μ _ => dvd_mul_of_dvd_right (sq_dvd_zpow q _) _


/-! ## Young's lattice: adding and removing a cell -/

instance decEqYD : DecidableEq YoungDiagram := fun a b =>
  decidable_of_iff (a.cells = b.cells) ⟨fun h => YoungDiagram.ext h, fun h => h ▸ rfl⟩

instance decLeYD : DecidableRel (fun a b : YoungDiagram => a ≤ b) := fun a b =>
  decidable_of_iff (a.cells ⊆ b.cells) cells_subset_iff

/-- Row `i` can take a new cell at its end. -/
def AddCond (μ : YoungDiagram) (i : ℕ) : Prop := i = 0 ∨ μ.rowLen i < μ.rowLen (i - 1)

/-- The last cell of row `i` is a corner. -/
def RemCond (μ : YoungDiagram) (i : ℕ) : Prop := μ.rowLen (i + 1) < μ.rowLen i

instance (μ : YoungDiagram) : DecidablePred (AddCond μ) := fun i => by
  unfold AddCond; infer_instance

instance (μ : YoungDiagram) : DecidablePred (RemCond μ) := fun i => by
  unfold RemCond; infer_instance

/-- The rows that can take a new cell. -/
def addRows (μ : YoungDiagram) : Finset ℕ :=
  (Finset.range (μ.cells.card + 1)).filter (AddCond μ)

/-- The rows ending in a corner. -/
def remRows (μ : YoungDiagram) : Finset ℕ :=
  (Finset.range μ.cells.card).filter (RemCond μ)

theorem mem_of_lt_rowLen (μ : YoungDiagram) {i j : ℕ} (h : j < μ.rowLen i) :
    (i, j) ∈ μ.cells := (mem_cells _).2 (mem_iff_lt_rowLen.2 h)

theorem mem_remRows {μ : YoungDiagram} {i : ℕ} : i ∈ remRows μ ↔ RemCond μ i := by
  unfold remRows
  rw [Finset.mem_filter, Finset.mem_range]
  refine ⟨fun h => h.2, fun h => ⟨?_, h⟩⟩
  exact (cell_lt_card μ (mem_of_lt_rowLen μ (j := 0) (by unfold RemCond at h; omega))).1

theorem mem_addRows {μ : YoungDiagram} {i : ℕ} : i ∈ addRows μ ↔ AddCond μ i := by
  unfold addRows
  rw [Finset.mem_filter, Finset.mem_range]
  refine ⟨fun h => h.2, fun h => ⟨?_, h⟩⟩
  rcases h with h | h
  · omega
  · have := (cell_lt_card μ (mem_of_lt_rowLen μ (i := i - 1) (j := 0) (by omega))).1
    omega

/-- Row `0` is always addable, and row `k + 1` is addable exactly when row `k` ends in a corner. -/
theorem card_addRows (μ : YoungDiagram) : (addRows μ).card = (remRows μ).card + 1 := by
  have : addRows μ = insert 0 ((remRows μ).map ⟨Nat.succ, Nat.succ_injective⟩) := by
    ext i
    rw [mem_addRows, Finset.mem_insert, Finset.mem_map]
    cases i with
    | zero => simp [AddCond]
    | succ k =>
      simp only [AddCond, mem_remRows, RemCond, Function.Embedding.coeFn_mk, Nat.succ_eq_add_one,
        Nat.add_one_sub_one, Nat.add_right_cancel_iff, exists_eq_right]
  rw [this, Finset.card_insert_of_notMem (by simp), Finset.card_map]

/-- Add a cell at the end of row `i` (nothing happens when the row cannot take one). -/
def addRow (μ : YoungDiagram) (i : ℕ) : YoungDiagram where
  cells := if AddCond μ i then insert (i, μ.rowLen i) μ.cells else μ.cells
  isLowerSet := by
    split_ifs with h
    · intro a b hba ha
      simp only [Finset.coe_insert, Set.mem_insert_iff, Finset.mem_coe] at ha ⊢
      rcases ha with rfl | ha
      · obtain ⟨b1, b2⟩ := b
        obtain ⟨h1, h2⟩ := Prod.mk_le_mk.1 hba
        by_cases hb : (b1, b2) = (i, μ.rowLen i)
        · exact Or.inl hb
        refine Or.inr (mem_of_lt_rowLen μ ?_)
        rcases Nat.lt_or_ge b2 (μ.rowLen i) with hlt | hge
        · exact lt_of_lt_of_le hlt (μ.rowLen_anti _ _ h1)
        · have hb2 : b2 = μ.rowLen i := le_antisymm h2 hge
          have hb1 : b1 < i := lt_of_le_of_ne h1 (fun e => hb (by rw [e, hb2]))
          rcases h with h | h
          · omega
          · rw [hb2]; exact lt_of_lt_of_le h (μ.rowLen_anti _ _ (by omega))
      · exact Or.inr (μ.isLowerSet hba ha)
    · exact μ.isLowerSet

/-- Remove the last cell of row `i` (nothing happens unless it is a corner). -/
def removeRow (μ : YoungDiagram) (i : ℕ) : YoungDiagram where
  cells := if RemCond μ i then μ.cells.erase (i, μ.rowLen i - 1) else μ.cells
  isLowerSet := by
    split_ifs with h
    · intro a b hba ha
      simp only [Finset.coe_erase, Set.mem_diff, Finset.mem_coe, Set.mem_singleton_iff] at ha ⊢
      refine ⟨μ.isLowerSet hba ha.1, fun hb => ha.2 ?_⟩
      subst hb
      obtain ⟨a1, a2⟩ := a
      obtain ⟨h1, h2⟩ := Prod.mk_le_mk.1 hba
      have ha1 := ha.1
      rw [mem_cells, mem_iff_lt_rowLen] at ha1
      unfold RemCond at h
      rcases Nat.eq_or_lt_of_le h1 with e | e
      · subst e; simp only [Prod.mk.injEq, true_and]; omega
      · have := μ.rowLen_anti (i + 1) a1 e
        omega
    · exact μ.isLowerSet

theorem addRow_cells {μ : YoungDiagram} {i : ℕ} (h : AddCond μ i) :
    (addRow μ i).cells = insert (i, μ.rowLen i) μ.cells := if_pos h

theorem removeRow_cells {μ : YoungDiagram} {i : ℕ} (h : RemCond μ i) :
    (removeRow μ i).cells = μ.cells.erase (i, μ.rowLen i - 1) := if_pos h

theorem new_notMem (μ : YoungDiagram) (i : ℕ) : (i, μ.rowLen i) ∉ μ.cells := by
  rw [mem_cells, mem_iff_lt_rowLen]; exact lt_irrefl _

theorem corner_mem {μ : YoungDiagram} {i : ℕ} (h : RemCond μ i) :
    (i, μ.rowLen i - 1) ∈ μ.cells := mem_of_lt_rowLen μ (by unfold RemCond at h; omega)

theorem card_addRow {μ : YoungDiagram} {i : ℕ} (h : AddCond μ i) :
    (addRow μ i).cells.card = μ.cells.card + 1 := by
  rw [addRow_cells h, Finset.card_insert_of_notMem (new_notMem μ i)]

theorem card_removeRow {μ : YoungDiagram} {i : ℕ} (h : RemCond μ i) :
    (removeRow μ i).cells.card + 1 = μ.cells.card := by
  rw [removeRow_cells h, Finset.card_erase_add_one (corner_mem h)]

theorem le_addRow (μ : YoungDiagram) (i : ℕ) : μ ≤ addRow μ i := by
  rw [← cells_subset_iff]; unfold addRow; split_ifs
  · exact Finset.subset_insert _ _
  · exact Finset.Subset.refl _

theorem removeRow_le (μ : YoungDiagram) (i : ℕ) : removeRow μ i ≤ μ := by
  rw [← cells_subset_iff]; unfold removeRow; split_ifs
  · exact Finset.erase_subset _ _
  · exact Finset.Subset.refl _

/-- One more cell than `μ` and containing `μ`: the difference is a single cell. -/
theorem exists_sdiff_single {μ ν : YoungDiagram} (hle : μ ≤ ν)
    (hc : ν.cells.card = μ.cells.card + 1) :
    ∃ c, ν.cells \ μ.cells = {c} := by
  apply Finset.card_eq_one.1
  rw [Finset.card_sdiff_of_subset (cells_subset_iff.2 hle)]; omega

/-- **Sums over the diagrams covering `μ`** are sums over the addable rows. -/
theorem sum_up {M : Type*} [AddCommMonoid M] (g : YoungDiagram → M) {m : ℕ} (μ : SizeN m) :
    ∑ ν ∈ (Finset.univ : Finset (SizeN (m + 1))).filter (fun ν => μ.1 ≤ ν.1), g ν.1
      = ∑ i ∈ addRows μ.1, g (addRow μ.1 i) := by
  symm
  refine Finset.sum_bij (fun i hi => ⟨addRow μ.1 i, by
      rw [card_addRow (mem_addRows.1 hi), μ.2]⟩) ?_ ?_ ?_ (fun _ _ => rfl)
  · intro i _
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact le_addRow _ _
  · intro i hi i' hi' he
    have he' := congrArg (fun ν : SizeN (m + 1) => ν.1.cells) he
    simp only [addRow_cells (mem_addRows.1 hi), addRow_cells (mem_addRows.1 hi')] at he'
    have : (i, μ.1.rowLen i) ∈ insert (i', μ.1.rowLen i') μ.1.cells := by
      rw [← he']; exact Finset.mem_insert_self _ _
    rcases Finset.mem_insert.1 this with h | h
    · exact (Prod.mk.inj h).1
    · exact absurd h (new_notMem _ _)
  · intro ν hν
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hν
    obtain ⟨c, hcd⟩ := exists_sdiff_single hν (by rw [ν.2, μ.2])
    have hsub : μ.1.cells ⊆ ν.1.cells := cells_subset_iff.2 hν
    have key : ∀ x ∈ ν.1.cells, x ∉ μ.1.cells → x = c := fun x hx hnx =>
      Finset.mem_singleton.1 (hcd ▸ Finset.mem_sdiff.2 ⟨hx, hnx⟩)
    have hcmem : c ∈ ν.1.cells ∧ c ∉ μ.1.cells :=
      Finset.mem_sdiff.1 (hcd ▸ Finset.mem_singleton_self c)
    obtain ⟨i, j⟩ := c
    have hj : j = μ.1.rowLen i := by
      have hge : μ.1.rowLen i ≤ j := by
        have := hcmem.2; rw [mem_cells, mem_iff_lt_rowLen] at this; omega
      by_contra hne
      have hx : (i, μ.1.rowLen i) ∈ ν.1.cells :=
        (mem_cells _).2 (ν.1.up_left_mem le_rfl hge ((mem_cells _).1 hcmem.1))
      have := key _ hx (new_notMem _ _)
      exact hne (Prod.mk.inj this).2.symm
    subst hj
    have hcond : AddCond μ.1 i := by
      by_contra hn
      unfold AddCond at hn
      push_neg at hn
      have hx : (i - 1, μ.1.rowLen i) ∈ ν.1.cells :=
        (mem_cells _).2 (ν.1.up_left_mem (Nat.sub_le _ _) le_rfl ((mem_cells _).1 hcmem.1))
      have hnx : (i - 1, μ.1.rowLen i) ∉ μ.1.cells := by
        rw [mem_cells, mem_iff_lt_rowLen]; omega
      have := (Prod.mk.inj (key _ hx hnx)).1
      omega
    refine ⟨i, mem_addRows.2 hcond, Subtype.ext (YoungDiagram.ext ?_)⟩
    rw [addRow_cells hcond]
    ext x
    rw [Finset.mem_insert]
    constructor
    · rintro (rfl | hx)
      · exact hcmem.1
      · exact hsub hx
    · intro hx
      by_cases hxm : x ∈ μ.1.cells
      · exact Or.inr hxm
      · exact Or.inl (key x hx hxm)

/-- **Sums over the diagrams covered by `μ`** are sums over the corner rows. -/
theorem sum_down {M : Type*} [AddCommMonoid M] (g : YoungDiagram → M) {m : ℕ}
    (μ : SizeN (m + 1)) :
    ∑ κ ∈ (Finset.univ : Finset (SizeN m)).filter (fun κ => κ.1 ≤ μ.1), g κ.1
      = ∑ i ∈ remRows μ.1, g (removeRow μ.1 i) := by
  symm
  refine Finset.sum_bij (fun i hi => ⟨removeRow μ.1 i, by
      have := card_removeRow (mem_remRows.1 hi); rw [μ.2] at this; omega⟩) ?_ ?_ ?_
      (fun _ _ => rfl)
  · intro i _
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact removeRow_le _ _
  · intro i hi i' hi' he
    have he' := congrArg (fun ν : SizeN m => ν.1.cells) he
    simp only [removeRow_cells (mem_remRows.1 hi), removeRow_cells (mem_remRows.1 hi')] at he'
    have : (i, μ.1.rowLen i - 1) ∉ μ.1.cells.erase (i', μ.1.rowLen i' - 1) := by
      rw [← he']; exact Finset.notMem_erase _ _
    rw [Finset.mem_erase, not_and_or, not_not] at this
    rcases this with h | h
    · exact (Prod.mk.inj h).1
    · exact absurd (corner_mem (mem_remRows.1 hi)) h
  · intro κ hκ
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hκ
    obtain ⟨c, hcd⟩ := exists_sdiff_single hκ (by rw [κ.2, μ.2])
    have hsub : κ.1.cells ⊆ μ.1.cells := cells_subset_iff.2 hκ
    have key : ∀ x ∈ μ.1.cells, x ∉ κ.1.cells → x = c := fun x hx hnx =>
      Finset.mem_singleton.1 (hcd ▸ Finset.mem_sdiff.2 ⟨hx, hnx⟩)
    have hcmem : c ∈ μ.1.cells ∧ c ∉ κ.1.cells :=
      Finset.mem_sdiff.1 (hcd ▸ Finset.mem_singleton_self c)
    -- a cell of `μ` weakly below-right of `c` is outside `κ`
    have outside : ∀ x ∈ μ.1.cells, c ≤ x → x = c := fun x hx hcx =>
      key x hx (fun hxk => hcmem.2 (Finset.mem_coe.1 (κ.1.isLowerSet hcx (Finset.mem_coe.2 hxk))))
    obtain ⟨i, j⟩ := c
    have hjlt : j < μ.1.rowLen i := by
      have := hcmem.1; rw [mem_cells, mem_iff_lt_rowLen] at this; exact this
    have hj : j = μ.1.rowLen i - 1 := by
      by_contra hne
      have hx := mem_of_lt_rowLen μ.1 (i := i) (j := j + 1) (by omega)
      have := outside _ hx (Prod.mk_le_mk.2 ⟨le_rfl, Nat.le_succ j⟩)
      exact absurd (Prod.mk.inj this).2 (by omega)
    have hcond : RemCond μ.1 i := by
      by_contra hn
      unfold RemCond at hn
      push_neg at hn
      have hx := mem_of_lt_rowLen μ.1 (i := i + 1) (j := j) (by omega)
      have := outside _ hx (Prod.mk_le_mk.2 ⟨Nat.le_succ i, le_rfl⟩)
      exact absurd (Prod.mk.inj this).1 (by omega)
    subst hj
    refine ⟨i, mem_remRows.2 hcond, Subtype.ext (YoungDiagram.ext ?_)⟩
    rw [removeRow_cells hcond]
    ext x
    rw [Finset.mem_erase]
    constructor
    · rintro ⟨hne, hx⟩
      by_contra hxk
      exact hne (key x hx hxk)
    · intro hx
      exact ⟨fun h => hcmem.2 (h ▸ hx), hsub hx⟩

/-! ## Branching: the largest entry of a standard tableau sits in a corner -/

instance (μ : YoungDiagram) (N : ℕ) : DecidablePred (@IsStd μ N) := fun T => by
  unfold IsStd; infer_instance

/-- The corner ending row `i` is maximal in `μ`. -/
theorem corner_max {μ : YoungDiagram} {i : ℕ} (h : RemCond μ i) :
    ∀ d ∈ μ.cells, (i, μ.rowLen i - 1) ≤ d → d = (i, μ.rowLen i - 1) := by
  intro ⟨a1, a2⟩ hd hle
  obtain ⟨h1, h2⟩ := Prod.mk_le_mk.1 hle
  rw [mem_cells, mem_iff_lt_rowLen] at hd
  unfold RemCond at h
  rcases Nat.eq_or_lt_of_le h1 with e | e
  · subst e; simp only [Prod.mk.injEq, true_and]; omega
  · have := μ.rowLen_anti (i + 1) a1 e
    omega

/-- Standard fillings of `ρ` taking the largest value at a maximal cell `c` are the standard
fillings of `ρ` with `c` removed. -/
theorem stdCount_erase_corner (ρ κ : YoungDiagram) (c : ℕ × ℕ) (hc : c ∈ ρ.cells)
    (hmax : ∀ d ∈ ρ.cells, c ≤ d → d = c)
    (hκ : ∀ x, x ∈ κ.cells ↔ x ≠ c ∧ x ∈ ρ.cells) (n : ℕ) :
    Nat.card {T : ρ.cells → Fin (n + 1) // IsStd ρ T ∧ T ⟨c, hc⟩ = Fin.last n}
      = stdCount κ n := by
  unfold stdCount
  have hne : ∀ (T : {T : ρ.cells → Fin (n + 1) // IsStd ρ T ∧ T ⟨c, hc⟩ = Fin.last n})
      (x : κ.cells), T.1 ⟨x.1, ((hκ x.1).1 x.2).2⟩ ≠ Fin.last n := by
    intro T x h
    have := T.2.1.1 (h.trans T.2.2.symm)
    exact ((hκ x.1).1 x.2).1 (congrArg Subtype.val this)
  let fwd : {T : ρ.cells → Fin (n + 1) // IsStd ρ T ∧ T ⟨c, hc⟩ = Fin.last n} →
      {S : κ.cells → Fin n // IsStd κ S} := fun T =>
    ⟨fun x => (T.1 ⟨x.1, ((hκ x.1).1 x.2).2⟩).castPred (hne T x),
      fun a b h => by
        have h' := T.2.1.1 (Fin.castPred_inj.1 h)
        exact Subtype.ext (Subtype.mk.inj h'),
      fun a b h1 h2 hab => Fin.castPred_lt_castPred_iff.2
        (T.2.1.2 _ _ h1 h2 (fun e => hab (Subtype.ext (Subtype.mk.inj e))))⟩
  let bwdF : {S : κ.cells → Fin n // IsStd κ S} → ρ.cells → Fin (n + 1) := fun S x =>
    if h : x.1 = c then Fin.last n else Fin.castSucc (S.1 ⟨x.1, (hκ x.1).2 ⟨h, x.2⟩⟩)
  have bwd_std : ∀ S, IsStd ρ (bwdF S) := by
    intro S
    refine ⟨fun a b h => ?_, fun a b h1 h2 hab => ?_⟩
    · by_cases ha : a.1 = c <;> by_cases hb : b.1 = c
      · exact Subtype.ext (ha.trans hb.symm)
      · simp only [bwdF, dif_pos ha, dif_neg hb] at h
        exact absurd h.symm (Fin.castSucc_lt_last _).ne
      · simp only [bwdF, dif_neg ha, dif_pos hb] at h
        exact absurd h (Fin.castSucc_lt_last _).ne
      · simp only [bwdF, dif_neg ha, dif_neg hb] at h
        have := S.2.1 (Fin.castSucc_injective _ h)
        exact Subtype.ext (Subtype.mk.inj this)
    · by_cases hb : b.1 = c
      · have ha : a.1 ≠ c := fun ha => hab (Subtype.ext (ha.trans hb.symm))
        simp only [bwdF, dif_neg ha, dif_pos hb]
        exact Fin.castSucc_lt_last _
      · by_cases ha : a.1 = c
        · exact absurd (hmax b.1 b.2 (ha ▸ Prod.mk_le_mk.2 ⟨h1, h2⟩)) hb
        · simp only [bwdF, dif_neg ha, dif_neg hb, Fin.castSucc_lt_castSucc_iff]
          exact S.2.2 _ _ h1 h2 (fun e => hab (Subtype.ext (Subtype.mk.inj e)))
  have bwd_last : ∀ S, bwdF S ⟨c, hc⟩ = Fin.last n := fun S => dif_pos rfl
  refine Nat.card_congr
    { toFun := fwd
      invFun := fun S => ⟨bwdF S, bwd_std S, bwd_last S⟩
      left_inv := fun T => ?_
      right_inv := fun S => ?_ }
  · apply Subtype.ext
    funext x
    by_cases hx : x.1 = c
    · have : x = ⟨c, hc⟩ := Subtype.ext hx
      simp only [bwdF, dif_pos hx]
      rw [this, T.2.2]
    · simp only [bwdF, dif_neg hx, fwd, Fin.castSucc_castPred]
  · apply Subtype.ext
    funext x
    have hx : x.1 ≠ c := ((hκ x.1).1 x.2).1
    simp only [fwd, bwdF, dif_neg hx, Fin.castPred_castSucc]

/-- The largest entry of a standard tableau sits in the corner ending some row. -/
theorem std_last_cell {ρ : YoungDiagram} {n : ℕ} (hρ : ρ.cells.card = n + 1)
    {T : ρ.cells → Fin (n + 1)} (hT : IsStd ρ T) :
    ∃ c : ρ.cells, T c = Fin.last n ∧ RemCond ρ c.1.1 ∧ c.1 = (c.1.1, ρ.rowLen c.1.1 - 1) := by
  have hsurj : Function.Surjective T :=
    ((Fintype.bijective_iff_injective_and_card T).2 ⟨hT.1, by simp [hρ]⟩).2
  obtain ⟨c, hc⟩ := hsurj (Fin.last n)
  have hmax : ∀ d : ρ.cells, c.1 ≤ d.1 → d = c := by
    intro d hcd
    by_contra hne
    have := hT.2 c d hcd.1 hcd.2 (Ne.symm hne)
    rw [hc] at this
    exact absurd (Fin.le_last (T d)) (not_le.2 this)
  obtain ⟨⟨i, j⟩, hmem⟩ := c
  have hjlt : j < ρ.rowLen i := by
    have := hmem; rw [mem_cells, mem_iff_lt_rowLen] at this; exact this
  have hj : j + 1 = ρ.rowLen i := by
    by_contra hne
    have := hmax ⟨(i, j + 1), mem_of_lt_rowLen ρ (by omega)⟩
      (Prod.mk_le_mk.2 ⟨le_rfl, Nat.le_succ j⟩)
    have := congrArg (fun d : ρ.cells => d.1.2) this
    simp at this
  have hcond : RemCond ρ i := by
    by_contra hn
    unfold RemCond at hn
    push_neg at hn
    have := hmax ⟨(i + 1, j), mem_of_lt_rowLen ρ (by omega)⟩
      (Prod.mk_le_mk.2 ⟨Nat.le_succ i, le_rfl⟩)
    have := congrArg (fun d : ρ.cells => d.1.1) this
    simp at this
  exact ⟨⟨(i, j), hmem⟩, hc, hcond, by simp only [Prod.mk.injEq, true_and]; omega⟩

/-- **Branching rule** `f^ρ = Σ_{corners} f^{ρ ∖ corner}`. -/
theorem numSYT_branch (ρ : YoungDiagram) {n : ℕ} (hρ : ρ.cells.card = n + 1) :
    numSYT ρ = ∑ i ∈ remRows ρ, numSYT (removeRow ρ i) := by
  let lastRow : (ρ.cells → Fin (n + 1)) → ℕ := fun T =>
    ∑ c ∈ Finset.univ.filter (fun c : ρ.cells => T c = Fin.last n), c.1.1
  have hlast : ∀ T, IsStd ρ T → ∀ c : ρ.cells, T c = Fin.last n → lastRow T = c.1.1 := by
    intro T hT c hc
    have : Finset.univ.filter (fun c' : ρ.cells => T c' = Fin.last n) = {c} := by
      ext c'
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
      exact ⟨fun h => hT.1 (h.trans hc.symm), fun h => h ▸ hc⟩
    simp only [lastRow, this, Finset.sum_singleton]
  have h1 : numSYT ρ = (Finset.univ.filter (@IsStd ρ (n + 1))).card := by
    unfold numSYT stdCount; rw [hρ, Nat.card_eq_fintype_card, Fintype.card_subtype]
  rw [h1, Finset.card_eq_sum_card_fiberwise (f := lastRow) (t := remRows ρ)]
  · refine Finset.sum_congr rfl fun i hi => ?_
    have hcond := mem_remRows.1 hi
    have hcm := corner_mem hcond
    have hκcard : (removeRow ρ i).cells.card = n := by have := card_removeRow hcond; omega
    have : (Finset.univ.filter (@IsStd ρ (n + 1))).filter (fun T => lastRow T = i)
        = Finset.univ.filter (fun T => IsStd ρ T ∧ T ⟨_, hcm⟩ = Fin.last n) := by
      ext T
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · rintro ⟨hT, hl⟩
        refine ⟨hT, ?_⟩
        obtain ⟨c, hc, -, hcc⟩ := std_last_cell hρ hT
        rw [hlast T hT c hc] at hl
        have : c = ⟨_, hcm⟩ := Subtype.ext (by rw [hcc, hl])
        rw [← this]; exact hc
      · rintro ⟨hT, hc⟩
        exact ⟨hT, hlast T hT _ hc⟩
    rw [this, ← Fintype.card_subtype, ← Nat.card_eq_fintype_card,
      stdCount_erase_corner ρ (removeRow ρ i) _ hcm (corner_max hcond)
        (fun x => by rw [removeRow_cells hcond, Finset.mem_erase]) n, numSYT, hκcard]
  · intro T hT
    have hT' := (Finset.mem_filter.1 (Finset.mem_coe.1 hT)).2
    obtain ⟨c, hc, hcond, -⟩ := std_last_cell hρ hT'
    rw [Finset.mem_coe, hlast T hT' c hc]
    exact mem_remRows.2 hcond

/-! ## The up–down relation in Young's lattice -/

/-- Diagrams of size `k` containing a fixed `ρ` with `k ≤ |ρ|`: only `ρ` itself. -/
theorem card_above (ρ : YoungDiagram) (k : ℕ) (hk : k ≤ ρ.cells.card) :
    ((Finset.univ : Finset (SizeN k)).filter (fun ν => ρ ≤ ν.1)).card
      = if ρ.cells.card = k then 1 else 0 := by
  split_ifs with h
  · rw [Finset.card_eq_one]
    refine ⟨⟨ρ, h⟩, ?_⟩
    ext ν
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
    constructor
    · intro hle
      apply Subtype.ext; apply YoungDiagram.ext
      exact (Finset.eq_of_subset_of_card_le (cells_subset_iff.2 hle) (by rw [ν.2, h])).symm
    · rintro rfl; exact le_rfl
  · rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro ν _ hle
    have := Finset.card_le_card (cells_subset_iff.2 hle)
    rw [ν.2] at this; omega

/-- Diagrams of size `k` inside a fixed `ρ` with `|ρ| ≤ k`: only `ρ` itself. -/
theorem card_below (ρ : YoungDiagram) (k : ℕ) (hk : ρ.cells.card ≤ k) :
    ((Finset.univ : Finset (SizeN k)).filter (fun ν => ν.1 ≤ ρ)).card
      = if ρ.cells.card = k then 1 else 0 := by
  split_ifs with h
  · rw [Finset.card_eq_one]
    refine ⟨⟨ρ, h⟩, ?_⟩
    ext ν
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
    constructor
    · intro hle
      apply Subtype.ext; apply YoungDiagram.ext
      exact Finset.eq_of_subset_of_card_le (cells_subset_iff.2 hle) (by rw [ν.2, h])
    · rintro rfl; exact le_rfl
  · rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro ν _ hle
    have := Finset.card_le_card (cells_subset_iff.2 hle)
    rw [ν.2] at this; omega

/-- The number of diagrams covering `μ` is one more than the number of corners of `μ`. -/
theorem card_up {m : ℕ} (μ : SizeN m) :
    ((Finset.univ : Finset (SizeN (m + 1))).filter (fun ν => μ.1 ≤ ν.1)).card
      = (remRows μ.1).card + 1 := by
  rw [Finset.card_eq_sum_ones, sum_up (fun _ => 1) μ, ← Finset.card_eq_sum_ones, card_addRows]

/-- The number of diagrams covered by `μ` is the number of corners of `μ`. -/
theorem card_down {m : ℕ} (μ : SizeN (m + 1)) :
    ((Finset.univ : Finset (SizeN m)).filter (fun κ => κ.1 ≤ μ.1)).card = (remRows μ.1).card := by
  rw [Finset.card_eq_sum_ones, sum_down (fun _ => 1) μ, ← Finset.card_eq_sum_ones]

/-- For distinct `μ, ν` of the same size: a common cover exists exactly when a common
lower cover does (`μ ⊔ ν` and `μ ⊓ ν`, whose sizes add up to `|μ| + |ν|`). -/
theorem up_down_ne {m : ℕ} (μ ν : SizeN (m + 1)) (hne : μ ≠ ν) :
    ((Finset.univ : Finset (SizeN (m + 2))).filter (fun ρ => μ.1 ≤ ρ.1 ∧ ν.1 ≤ ρ.1)).card
      = ((Finset.univ : Finset (SizeN m)).filter (fun κ => κ.1 ≤ μ.1 ∧ κ.1 ≤ ν.1)).card := by
  have hcells : μ.1.cells ≠ ν.1.cells := fun h => hne (Subtype.ext (YoungDiagram.ext h))
  have hsum : (μ.1 ⊔ ν.1).cells.card + (μ.1 ⊓ ν.1).cells.card = 2 * (m + 1) := by
    rw [cells_sup, cells_inf, Finset.card_union_add_card_inter, μ.2, ν.2]; ring
  have hinf : (μ.1 ⊓ ν.1).cells.card < m + 1 := by
    have hlt : (μ.1.cells ∩ ν.1.cells).card < μ.1.cells.card := by
      refine Finset.card_lt_card (Finset.ssubset_iff_subset_ne.2 ⟨Finset.inter_subset_left, ?_⟩)
      intro h
      exact hcells (Finset.eq_of_subset_of_card_le (Finset.inter_eq_left.1 h) (by rw [μ.2, ν.2]))
    rw [cells_inf]; have := μ.2; omega
  rw [Finset.filter_congr (q := fun ρ : SizeN (m + 2) => μ.1 ⊔ ν.1 ≤ ρ.1)
      (fun ρ _ => sup_le_iff.symm),
    Finset.filter_congr (q := fun κ : SizeN m => κ.1 ≤ μ.1 ⊓ ν.1) (fun κ _ => le_inf_iff.symm),
    card_above _ _ (by omega), card_below _ _ (by omega)]
  by_cases h : (μ.1 ⊔ ν.1).cells.card = m + 2
  · rw [if_pos h, if_pos (by omega)]
  · rw [if_neg h, if_neg (by omega)]

/-- `Σ_{b ∈ B} Σ_{a ∈ A, r b a} f a = Σ_{a ∈ A} #{b ∈ B | r b a} · f a`. -/
theorem sum_swap {α β : Type*} (A : Finset α) (B : Finset β) (r : β → α → Prop)
    [DecidableRel r] (f : α → ℕ) :
    ∑ b ∈ B, ∑ a ∈ A.filter (r b ·), f a = ∑ a ∈ A, (B.filter (r · a)).card * f a := by
  simp_rw [Finset.sum_filter]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← Finset.sum_filter, Finset.sum_const, smul_eq_mul]

theorem sum_swap_le {m k : ℕ} (B : Finset (SizeN k)) (f : YoungDiagram → ℕ) :
    ∑ ρ ∈ B, ∑ μ ∈ (Finset.univ : Finset (SizeN m)).filter (fun μ => μ.1 ≤ ρ.1), f μ.1
      = ∑ μ : SizeN m, (B.filter (fun ρ => μ.1 ≤ ρ.1)).card * f μ.1 := by
  simp_rw [Finset.sum_filter]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← Finset.sum_filter, Finset.sum_const, smul_eq_mul]

theorem sum_swap_ge {m k : ℕ} (B : Finset (SizeN k)) (f : YoungDiagram → ℕ) :
    ∑ ν ∈ B, ∑ μ ∈ (Finset.univ : Finset (SizeN m)).filter (fun μ => ν.1 ≤ μ.1), f μ.1
      = ∑ μ : SizeN m, (B.filter (fun ν => ν.1 ≤ μ.1)).card * f μ.1 := by
  simp_rw [Finset.sum_filter]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← Finset.sum_filter, Finset.sum_const, smul_eq_mul]

/-- The branching rule level by level: `f^ρ = Σ_{μ ⋖ ρ} f^μ`. -/
theorem numSYT_branch_level {m : ℕ} (ρ : SizeN (m + 1)) :
    numSYT ρ.1 = ∑ μ ∈ (Finset.univ : Finset (SizeN m)).filter (fun μ => μ.1 ≤ ρ.1), numSYT μ.1 := by
  rw [sum_down numSYT ρ, numSYT_branch ρ.1 ρ.2]

instance : Subsingleton (SizeN 0) :=
  ⟨fun μ ν => Subtype.ext (YoungDiagram.ext (by
    rw [Finset.card_eq_zero.1 μ.2, Finset.card_eq_zero.1 ν.2]))⟩

theorem remRows_zero (μ : SizeN 0) : remRows μ.1 = ∅ := by
  unfold remRows; rw [μ.2]; rfl

theorem numSYT_zero (μ : SizeN 0) : numSYT μ.1 = 1 := by
  have he : μ.1.cells = ∅ := Finset.card_eq_zero.1 μ.2
  have hE : IsEmpty μ.1.cells := ⟨fun x => Finset.notMem_empty x.1 (he ▸ x.2)⟩
  unfold numSYT stdCount
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype,
    Finset.filter_true_of_mem (fun T _ => ⟨fun a => hE.elim a, fun a => hE.elim a⟩),
    Finset.card_univ, Fintype.card_fun, Fintype.card_eq_zero (α := {x // x ∈ μ.1.cells}),
    pow_zero]

/-- **Up-sum**: `Σ_{ρ ⋗ κ} f^ρ = (|κ| + 1) f^κ` (from `DU − UD = 1`). -/
theorem sum_up_numSYT : ∀ (m : ℕ) (κ : SizeN m),
    ∑ ρ ∈ (Finset.univ : Finset (SizeN (m + 1))).filter (fun ρ => κ.1 ≤ ρ.1), numSYT ρ.1
      = (m + 1) * numSYT κ.1
  | 0, κ => by
    rw [Finset.sum_congr rfl fun ρ _ => numSYT_branch_level ρ,
      sum_swap_le _ numSYT, Fintype.sum_subsingleton _ κ,
      Finset.filter_filter]
    simp only [and_self]
    rw [card_up, remRows_zero, Finset.card_empty]
  | m + 1, κ => by
    rw [Finset.sum_congr rfl fun ρ _ => numSYT_branch_level ρ, sum_swap_le _ numSYT]
    have hdu : ∀ μ : SizeN (m + 1),
        (((Finset.univ : Finset (SizeN (m + 2))).filter (fun ρ => κ.1 ≤ ρ.1)).filter
          (fun ρ => μ.1 ≤ ρ.1)).card
        = (if μ = κ then 1 else 0)
          + (((Finset.univ : Finset (SizeN m)).filter (fun ν => ν.1 ≤ κ.1)).filter
              (fun ν => ν.1 ≤ μ.1)).card := by
      intro μ
      rw [Finset.filter_filter, Finset.filter_filter]
      split_ifs with h
      · subst h; simp only [and_self]; rw [card_up, card_down]; ring
      · rw [zero_add, Finset.filter_congr (q := fun ρ : SizeN (m + 2) => μ.1 ≤ ρ.1 ∧ κ.1 ≤ ρ.1)
          (fun _ _ => and_comm), up_down_ne μ κ h]
        exact congrArg Finset.card (Finset.filter_congr fun _ _ => and_comm)
    simp_rw [hdu, add_mul, Finset.sum_add_distrib, ite_mul, one_mul, zero_mul,
      Finset.sum_ite_eq', Finset.mem_univ, if_true]
    rw [← sum_swap_ge ((Finset.univ : Finset (SizeN m)).filter (fun ν => ν.1 ≤ κ.1)) numSYT,
      Finset.sum_congr rfl fun ν _ => sum_up_numSYT m ν, ← Finset.mul_sum,
      ← numSYT_branch_level κ]
    ring

/-- `t(n) = Σ_{λ ⊢ n} f^λ`, the number of standard Young tableaux with `n` cells. -/
noncomputable def totalSYT (n : ℕ) : ℕ := ∑ μ : SizeN n, numSYT μ.1

theorem totalSYT_zero : totalSYT 0 = 1 := by
  unfold totalSYT
  rw [Fintype.sum_subsingleton _ ⟨⊥, by simp⟩, numSYT_zero]

theorem totalSYT_one : totalSYT 1 = 1 := by
  unfold totalSYT
  rw [Finset.sum_congr rfl fun ρ _ => numSYT_branch_level ρ,
    sum_swap_le _ numSYT, Fintype.sum_subsingleton _ ⟨⊥, by simp⟩,
    card_up, remRows_zero, numSYT_zero, Finset.card_empty]

/-- **Tableau recurrence** `t(m+2) = t(m+1) + (m+1)·t(m)`. -/
theorem totalSYT_succ_succ (m : ℕ) :
    totalSYT (m + 2) = totalSYT (m + 1) + (m + 1) * totalSYT m := by
  unfold totalSYT
  rw [Finset.sum_congr rfl fun ρ _ => numSYT_branch_level ρ, sum_swap_le _ numSYT]
  simp_rw [card_up]
  rw [show (∑ μ : SizeN (m + 1), ((remRows μ.1).card + 1) * numSYT μ.1)
      = ∑ μ : SizeN (m + 1),
          (((Finset.univ : Finset (SizeN m)).filter (fun κ => κ.1 ≤ μ.1)).card * numSYT μ.1
            + numSYT μ.1) from
      Finset.sum_congr rfl fun μ _ => by rw [card_down]; ring,
    Finset.sum_add_distrib, ← sum_swap_ge (Finset.univ : Finset (SizeN m)) numSYT,
    Finset.sum_congr rfl fun κ _ => sum_up_numSYT m κ, ← Finset.mul_sum]
  ring


/-! ## Involutions of a finite type -/

section Involutions

open Equiv

/-- Number of involutions `σ * σ = 1` of a finite type. -/
def invCount (α : Type*) [Fintype α] [DecidableEq α] : ℕ :=
  Fintype.card {σ : Perm α // σ * σ = 1}

theorem invCount_congr {α β : Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
    (e : α ≃ β) : invCount α = invCount β := by
  unfold invCount
  refine Fintype.card_congr (e.permCongr.subtypeEquiv fun σ => ?_)
  have hmul : ∀ a b : Perm α, e.permCongr (a * b) = e.permCongr a * e.permCongr b := by
    intro a b; ext x; simp [Equiv.permCongr_apply]
  have hone : e.permCongr (1 : Perm α) = 1 := by ext x; simp [Equiv.permCongr_apply]
  rw [← hmul, ← hone]
  exact e.permCongr.injective.eq_iff.symm

/-- Involutions fixing every point outside `p` are the involutions of `Subtype p`. -/
theorem card_inv_fix_outside {α : Type*} [Fintype α] [DecidableEq α] (p : α → Prop)
    [DecidablePred p] :
    Fintype.card {σ : Perm α // σ * σ = 1 ∧ ∀ x, ¬ p x → σ x = x} = invCount (Subtype p) := by
  unfold invCount
  symm
  refine Fintype.card_congr
    (((Perm.subtypeEquivSubtypePerm p).subtypeEquiv
      (p := fun g : Perm (Subtype p) => g * g = 1)
      (q := fun f : {f : Perm α // ∀ a, ¬ p a → f a = a} => f.1 * f.1 = 1) fun g => ?_).trans
      (Equiv.subtypeSubtypeEquivSubtypeInter (fun σ : Perm α => ∀ x, ¬ p x → σ x = x)
        (fun σ => σ * σ = 1)) |>.trans (Equiv.subtypeEquivRight fun σ => and_comm))
  simp only [Perm.subtypeEquivSubtypePerm_apply_coe]
  rw [← map_mul, ← map_one (Perm.ofSubtype (p := p))]
  exact Perm.ofSubtype_injective.eq_iff.symm

/-- Multiplying by the transposition `(z a)` matches involutions sending `z ↦ a` with
involutions fixing `z` and `a`. -/
theorem card_inv_send {α : Type*} [Fintype α] [DecidableEq α] (z a : α) (hza : z ≠ a) :
    Fintype.card {σ : Perm α // σ * σ = 1 ∧ σ z = a}
      = Fintype.card {σ : Perm α // σ * σ = 1 ∧ ∀ x, ¬ (x ≠ z ∧ x ≠ a) → σ x = x} := by
  have key : ∀ σ : Perm α, σ * σ = 1 → (σ z = a ∨ (σ z = z ∧ σ a = a)) →
      σ * swap z a = swap z a * σ := by
    intro σ hσ h
    have hσa : σ (σ z) = z := by rw [← Perm.mul_apply, hσ, Perm.one_apply]
    rw [mul_swap_eq_swap_mul]
    rcases h with h | ⟨h1, h2⟩
    · rw [h] at hσa; rw [h, hσa, swap_comm]
    · rw [h1, h2]
  refine Fintype.card_congr
    { toFun := fun σ => ⟨swap z a * σ.1, ?_, ?_⟩
      invFun := fun τ => ⟨swap z a * τ.1, ?_, ?_⟩
      left_inv := fun σ => Subtype.ext (swap_mul_self_mul z a σ.1)
      right_inv := fun τ => Subtype.ext (swap_mul_self_mul z a τ.1) }
  · obtain ⟨σ, hσ, hz⟩ := σ
    have hc := key σ hσ (Or.inl hz)
    calc swap z a * σ * (swap z a * σ) = swap z a * (σ * swap z a) * σ := by
            simp only [mul_assoc]
      _ = 1 := by rw [hc, ← mul_assoc, swap_mul_self, one_mul, hσ]
  · obtain ⟨σ, hσ, hz⟩ := σ
    have hσa : σ a = z := by rw [← hz, ← Perm.mul_apply, hσ, Perm.one_apply]
    intro x hx
    have : x = z ∨ x = a := by tauto
    rcases this with rfl | rfl
    · simp [Perm.mul_apply, hz]
    · simp [Perm.mul_apply, hσa]
  · obtain ⟨τ, hτ, hfix⟩ := τ
    have h1 : τ z = z := hfix z (by tauto)
    have h2 : τ a = a := hfix a (by tauto)
    have hc := key τ hτ (Or.inr ⟨h1, h2⟩)
    calc swap z a * τ * (swap z a * τ) = swap z a * (τ * swap z a) * τ := by
            simp only [mul_assoc]
      _ = 1 := by rw [hc, ← mul_assoc, swap_mul_self, one_mul, hτ]
  · obtain ⟨τ, hτ, hfix⟩ := τ
    have h1 : τ z = z := hfix z (by tauto)
    simp [Perm.mul_apply, h1]

/-- `I(n)`: the number of involutions of `{0, …, n−1}`. -/
def numInvolutions (n : ℕ) : ℕ := Fintype.card {σ : Perm (Fin n) // σ * σ = 1}

theorem invCount_eq {α : Type*} [Fintype α] [DecidableEq α] {n : ℕ}
    (h : Fintype.card α = n) : invCount α = numInvolutions n :=
  invCount_congr (Fintype.equivFinOfCardEq h)

theorem card_ne_one {α : Type*} [Fintype α] [DecidableEq α] (z : α) :
    Fintype.card {x : α // x ≠ z} = Fintype.card α - 1 := by
  rw [Fintype.card_subtype, Finset.filter_ne', Finset.card_erase_of_mem (Finset.mem_univ _),
    Finset.card_univ]

theorem card_ne_two {α : Type*} [Fintype α] [DecidableEq α] (z a : α) (hza : z ≠ a) :
    Fintype.card {x : α // x ≠ z ∧ x ≠ a} = Fintype.card α - 2 := by
  rw [Fintype.card_subtype]
  have : (Finset.univ.filter fun x : α => x ≠ z ∧ x ≠ a) = (Finset.univ.erase z).erase a := by
    ext x; simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase]; tauto
  rw [this, Finset.card_erase_of_mem (Finset.mem_erase.2 ⟨hza.symm, Finset.mem_univ _⟩),
    Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ]
  omega

/-- Split the involutions of `α` by the image of a point `z`. -/
theorem invCount_split {α : Type*} [Fintype α] [DecidableEq α] (z : α) :
    invCount α = ∑ a : α, Fintype.card {σ : Perm α // σ * σ = 1 ∧ σ z = a} := by
  unfold invCount
  rw [← Fintype.card_sigma]
  exact Fintype.card_congr
    { toFun := fun σ => ⟨σ.1 z, σ.1, σ.2, rfl⟩
      invFun := fun s => ⟨s.2.1, s.2.2.1⟩
      left_inv := fun σ => rfl
      right_inv := fun s => by
        obtain ⟨a, σ, h1, h2⟩ := s
        subst h2; rfl }

theorem invCount_succ_succ {α : Type*} [Fintype α] [DecidableEq α] {n : ℕ}
    (hα : Fintype.card α = n + 2) (z : α) :
    invCount α = numInvolutions (n + 1) + (n + 1) * numInvolutions n := by
  rw [invCount_split z, ← Finset.add_sum_erase _ _ (Finset.mem_univ z)]
  congr 1
  · have : Fintype.card {σ : Perm α // σ * σ = 1 ∧ σ z = z}
        = Fintype.card {σ : Perm α // σ * σ = 1 ∧ ∀ x, ¬ x ≠ z → σ x = x} :=
      Fintype.card_congr (Equiv.subtypeEquivRight fun σ =>
        and_congr_right fun _ => ⟨fun h x hx => by rw [not_not] at hx; rw [hx, h],
          fun h => h z (not_not.2 rfl)⟩)
    rw [this, card_inv_fix_outside]
    exact invCount_eq (by rw [card_ne_one, hα]; rfl)
  · rw [Finset.sum_congr rfl (g := fun _ => numInvolutions n), Finset.sum_const,
      Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ, hα, smul_eq_mul]
    · rfl
    intro a ha
    have hza : z ≠ a := (Finset.ne_of_mem_erase ha).symm
    rw [card_inv_send z a hza, card_inv_fix_outside]
    exact invCount_eq (by rw [card_ne_two z a hza, hα]; rfl)

/-- **Involution recurrence** `I(n+2) = I(n+1) + (n+1)·I(n)`. -/
theorem numInvolutions_succ_succ (n : ℕ) :
    numInvolutions (n + 2) = numInvolutions (n + 1) + (n + 1) * numInvolutions n :=
  invCount_succ_succ (α := Fin (n + 2)) (Fintype.card_fin _) 0

theorem numInvolutions_zero : numInvolutions 0 = 1 := by decide
theorem numInvolutions_one : numInvolutions 1 = 1 := by decide

end Involutions

/-! ## `C_n(1) = Σ_{λ ⊢ n} f^λ = I(n)`, the number of involutions -/

/-- **`Σ_{λ ⊢ n} f^λ = I(n)` for every `n`**: both sides start `1, 1` and satisfy
`a(n+2) = a(n+1) + (n+1)·a(n)`. -/
theorem totalSYT_eq_numInvolutions (n : ℕ) : totalSYT n = numInvolutions n := by
  have h : ∀ n, totalSYT n = numInvolutions n ∧ totalSYT (n + 1) = numInvolutions (n + 1) := by
    intro n
    induction n with
    | zero => exact ⟨by rw [totalSYT_zero, numInvolutions_zero],
        by rw [totalSYT_one, numInvolutions_one]⟩
    | succ m ih =>
      refine ⟨ih.2, ?_⟩
      rw [totalSYT_succ_succ, numInvolutions_succ_succ, ih.1, ih.2]
  exact (h n).1

/-- **`C_n(1) = I(n)` for every `n`**, in any commutative ring. -/
theorem C_one (n : ℕ) : C (R := R) n 1 = (numInvolutions n : R) := by
  rw [← totalSYT_eq_numInvolutions]
  unfold C totalSYT
  simp

/-- **The proposition, for every `n`**: `C_n` is palindromic, its first moment vanishes,
`(q − 1)² ∣ C_n(q) − C_n(1)`, and `C_n(1) = I(n)`. -/
theorem content_genfun_palindromic (n : ℕ) (q : Rˣ) :
    C n q = C n q⁻¹ ∧ ∑ μ : SizeN n, (numSYT μ.1 : ℤ) * content μ.1 = 0 ∧
      ((q : R) - 1) ^ 2 ∣ C n q - C n 1 ∧ C (R := R) n 1 = (numInvolutions n : R) :=
  ⟨C_palindromic n q, first_moment_zero n, C_sub_C_one_sq_dvd n q, C_one n⟩

/-! ## Worked example: `n = 4` -/

/-- `C_4(q) = q⁶ + 3q² + 2 + 3q⁻² + q⁻⁶` (the `n = 4` content generating
function), read into `R` through the unit coercion. -/
def C4 (q : Rˣ) : R :=
  ↑(q ^ (6 : ℤ)) + 3 * ↑(q ^ (2 : ℤ)) + 2 + 3 * ↑(q ^ (-2 : ℤ)) + ↑(q ^ (-6 : ℤ))

/-- **Palindromy (n = 4 instance)**: `C_4(q) = C_4(q⁻¹)`. Over the unit group the
exponent flip `q ^ e ↦ q ^ (-e)` permutes the five terms, so no non-vanishing
hypothesis is needed. -/
theorem C4_palindromic (q : Rˣ) : C4 (R := R) q = C4 q⁻¹ := by
  have e : ∀ n : ℤ, (q⁻¹ : Rˣ) ^ n = q ^ (-n) := fun n => by rw [inv_zpow, zpow_neg]
  unfold C4
  simp only [e, neg_neg]
  ring

/-- **First moment vanishes (n = 4 instance)**: `Σ_λ f^λ · content(λ) = 0` — the
bar-even `O((q−1)²)` rigidity coefficient's linear term. -/
theorem C4_first_moment_zero :
    (1 * 6 + 3 * 2 + 2 * 0 + 3 * (-2) + 1 * (-6) : ℤ) = 0 := by decide

end ContentGenfun
end QOU.Mass
