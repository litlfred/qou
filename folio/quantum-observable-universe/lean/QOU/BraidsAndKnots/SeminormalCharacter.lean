import QOU.BraidsAndKnots.SeminormalGeneral

/-!
# The single-generator Hecke character in the seminormal form, ring-first

`SeminormalGeneral` builds Hoefsmit's operator `σ = gen μ D i j` on the free module
`SYT μ n → R` and proves the Hecke and braid relations for it. This file computes its trace
in the tableau basis, so the character is a statement about the Hecke operator itself, not
about a sum chosen by hand.

* `gen_vec_diag` — the diagonal coefficient of `σ` at `v_T` is `a(ρ_T)`: the second term of
  `σ v_T` sits on the swapped tableau, which is never `T`.
* `trace_gen` — `tr σ = Σ_T a(ρ_T)`.
* `trace_gen_eq_counts` — **for every shape and every adjacent pair**,
  `tr σ = (N₊ + r)·q − (N₊ + k)·q⁻¹`, with `r` (`k`) the number of tableaux holding
  `i, i+1` in one row (column) and `N₊` the number with axial distance `ρ ≥ 2`. The
  tableaux with `ρ ≤ −2` are paired with those with `ρ ≥ 2` by the swap `s`, and
  `a ρ + a (−ρ) = q − q⁻¹` on each pair. No division.
* `card_eq_counts` — `#SYT = r + k + 2 N₊` (the same pairing).
* `rowCount_eq_colCount` — for a self-conjugate shape the transpose of tableaux exchanges
  the two classes, so `r = k`.
* `trace_gen_selfConj` — hence for a self-conjugate shape `tr σ = c·(q − q⁻¹)` with
  `2c = #SYT`: the character is an integer multiple of `h = q − q⁻¹`.

Refs: [hoefsmit1974] §2.3; [ram1997] §3.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.SeminormalCharacter

open QOU.BraidKnot.SeminormalGeneral Finset

variable {μ : YoungDiagram} {n : ℕ} {R : Type*} [CommRing R] (D : SeminormalData R)

/-! ## The diagonal of the seminormal operator -/

theorem rho_comp_swap (p : Filling μ n) (i j : Fin n) :
    rho (p ∘ Equiv.swap i j) i j = -rho p i j := by
  rw [rho_comp, Equiv.swap_apply_left, Equiv.swap_apply_right]; unfold rho; ring

/-- The swapped tableau is never the tableau itself. -/
theorem swap_ne_self {i j : Fin n} (hij : (j : ℕ) = i + 1) (T : SYT μ n)
    (h : IsStd μ n (T.1 ∘ Equiv.swap i j)) : (⟨_, h⟩ : SYT μ n) ≠ T := by
  intro he
  have hne : i ≠ j := fun e => by rw [e] at hij; omega
  have h1 := congrArg (fun S : SYT μ n => S.1 i) he
  simp only [Function.comp_apply, Equiv.swap_apply_left] at h1
  exact hne (T.2.injective h1).symm

/-- **The diagonal coefficient** of Hoefsmit's operator at `v_T` is `a(ρ_T)`. -/
theorem gen_vec_diag {i j : Fin n} (hij : (j : ℕ) = i + 1) (T : SYT μ n) :
    gen μ D i j (vec R T) T = D.a (rho T.1 i j) := by
  show D.a (rho T.1 i j) * vec R T T +
      (if h : IsStd μ n (T.1 ∘ Equiv.swap i j) then D.c (-rho T.1 i j) * vec R T ⟨_, h⟩
        else 0) = _
  have hTT : vec R T T = 1 := by simp [vec]
  rw [hTT, mul_one]
  split_ifs with h
  · have : vec R T ⟨_, h⟩ = 0 := by simp [vec, swap_ne_self hij T h]
    rw [this, mul_zero, add_zero]
  · rw [add_zero]

/-- The trace of an endomorphism of `SYT μ n → R` in the tableau basis. -/
def trace (F : (SYT μ n → R) → (SYT μ n → R)) : R := ∑ T, F (vec R T) T

variable (μ) in
/-- **The single-generator character** `χ(σ_i) = tr σ_i`. -/
theorem trace_gen {i j : Fin n} (hij : (j : ℕ) = i + 1) :
    trace (gen μ D i j) = ∑ T : SYT μ n, D.a (rho T.1 i j) := by
  unfold trace; exact Finset.sum_congr rfl fun T _ => gen_vec_diag D hij T

/-! ## The swap pairing of tableaux with `|ρ| ≥ 2` -/

/-- The swap `s T = T ∘ (i j)` when standard, and `T` otherwise. -/
def swapT (i j : Fin n) (T : SYT μ n) : SYT μ n :=
  if h : IsStd μ n (T.1 ∘ Equiv.swap i j) then ⟨_, h⟩ else T

theorem isStd_swap_of_two_le {i j : Fin n} (hij : (j : ℕ) = i + 1) (T : SYT μ n)
    (h2 : 2 ≤ |rho T.1 i j|) : IsStd μ n (T.1 ∘ Equiv.swap i j) := by
  by_contra h
  rcases T.2.rho_of_not_swap hij h with h1 | h1 <;> rw [h1] at h2 <;> norm_num at h2

theorem rho_swapT {i j : Fin n} (hij : (j : ℕ) = i + 1) (T : SYT μ n)
    (h2 : 2 ≤ |rho T.1 i j|) : rho (swapT i j T).1 i j = -rho T.1 i j := by
  unfold swapT; rw [dif_pos (isStd_swap_of_two_le hij T h2)]; exact rho_comp_swap _ _ _

theorem swapT_val {i j : Fin n} (T : SYT μ n) (hs : IsStd μ n (T.1 ∘ Equiv.swap i j)) :
    (swapT i j T).1 = T.1 ∘ Equiv.swap i j := by
  unfold swapT; rw [dif_pos hs]

theorem swapT_swapT {i j : Fin n} (hij : (j : ℕ) = i + 1) (T : SYT μ n)
    (h2 : 2 ≤ |rho T.1 i j|) : swapT i j (swapT i j T) = T := by
  have hs := isStd_swap_of_two_le hij T h2
  have h2' : 2 ≤ |rho (swapT i j T).1 i j| := by rw [rho_swapT hij T h2, abs_neg]; exact h2
  have hs' := isStd_swap_of_two_le hij _ h2'
  apply Subtype.ext
  rw [swapT_val _ hs', swapT_val _ hs, comp_swap_swap]

variable (μ n) in
/-- Tableaux with `i, i+1` in one row (`ρ = 1`). -/
def rowSet (i j : Fin n) : Finset (SYT μ n) := univ.filter fun T => rho T.1 i j = 1
variable (μ n) in
/-- Tableaux with `i, i+1` in one column (`ρ = −1`). -/
def colSet (i j : Fin n) : Finset (SYT μ n) := univ.filter fun T => rho T.1 i j = -1
variable (μ n) in
/-- Tableaux with `ρ ≥ 2`. -/
def posSet (i j : Fin n) : Finset (SYT μ n) := univ.filter fun T => 2 ≤ rho T.1 i j
variable (μ n) in
/-- Tableaux with `ρ ≤ −2`. -/
def negSet (i j : Fin n) : Finset (SYT μ n) := univ.filter fun T => rho T.1 i j ≤ -2

/-- The swap is a bijection `negSet → posSet`, reversing `ρ`. -/
theorem sum_negSet {M : Type*} [AddCommMonoid M] {i j : Fin n} (hij : (j : ℕ) = i + 1)
    (f : ℤ → M) :
    ∑ T ∈ negSet μ n i j, f (rho T.1 i j) = ∑ T ∈ posSet μ n i j, f (-rho T.1 i j) := by
  have hab : ∀ T : SYT μ n, 2 ≤ |rho T.1 i j| ↔ (2 ≤ rho T.1 i j ∨ rho T.1 i j ≤ -2) := by
    intro T; constructor
    · intro h; rcases le_abs'.mp h with h | h <;> [right; left] <;> omega
    · rintro (h | h)
      · exact le_trans h (le_abs_self _)
      · rw [abs_of_neg (by omega)]; omega
  have hn : ∀ T, T ∈ negSet μ n i j ↔ rho T.1 i j ≤ -2 := by
    intro T; simp [negSet]
  have hp : ∀ T, T ∈ posSet μ n i j ↔ 2 ≤ rho T.1 i j := by
    intro T; simp [posSet]
  refine Finset.sum_nbij' (swapT i j) (swapT i j) ?_ ?_ ?_ ?_ ?_
  · intro T hT
    rw [hn] at hT; rw [hp, rho_swapT hij T ((hab T).2 (Or.inr hT))]; omega
  · intro T hT
    rw [hp] at hT; rw [hn, rho_swapT hij T ((hab T).2 (Or.inl hT))]; omega
  · intro T hT
    rw [hn] at hT; exact swapT_swapT hij T ((hab T).2 (Or.inr hT))
  · intro T hT
    rw [hp] at hT; exact swapT_swapT hij T ((hab T).2 (Or.inl hT))
  · intro T hT
    have hT' : rho T.1 i j ≤ -2 := by simpa [negSet] using hT
    rw [rho_swapT hij T ((hab T).2 (Or.inr hT')), neg_neg]

theorem card_negSet {i j : Fin n} (hij : (j : ℕ) = i + 1) :
    (negSet μ n i j).card = (posSet μ n i j).card := by
  have := sum_negSet (μ := μ) (M := ℕ) hij (fun _ => 1)
  simpa using this

/-- Split a sum over all tableaux by the sign and size of `ρ` (never `0`). -/
theorem sum_split {M : Type*} [AddCommMonoid M] {i j : Fin n} (hij : (j : ℕ) = i + 1)
    (f : ℤ → M) :
    ∑ T : SYT μ n, f (rho T.1 i j) =
      ∑ T ∈ rowSet μ n i j, f (rho T.1 i j) + ∑ T ∈ colSet μ n i j, f (rho T.1 i j) +
        ∑ T ∈ posSet μ n i j, f (rho T.1 i j) + ∑ T ∈ negSet μ n i j, f (rho T.1 i j) := by
  have hdisj : ∀ T : SYT μ n, rho T.1 i j = 1 ∨ rho T.1 i j = -1 ∨ 2 ≤ rho T.1 i j ∨
      rho T.1 i j ≤ -2 := by
    intro T; have := T.2.rho_ne_zero hij; omega
  rw [← Finset.sum_filter_add_sum_filter_not univ (fun T : SYT μ n => rho T.1 i j = 1)]
  rw [← Finset.sum_filter_add_sum_filter_not (univ.filter fun T : SYT μ n => ¬rho T.1 i j = 1)
    (fun T => rho T.1 i j = -1)]
  rw [← Finset.sum_filter_add_sum_filter_not
    ((univ.filter fun T : SYT μ n => ¬rho T.1 i j = 1).filter fun T => ¬rho T.1 i j = -1)
    (fun T => 2 ≤ rho T.1 i j)]
  have e2 : (univ.filter fun T : SYT μ n => ¬rho T.1 i j = 1).filter
      (fun T => rho T.1 i j = -1) = colSet μ n i j := by
    ext T; simp only [colSet, mem_filter, mem_univ, true_and]; omega
  have e3 : ((univ.filter fun T : SYT μ n => ¬rho T.1 i j = 1).filter
      fun T => ¬rho T.1 i j = -1).filter (fun T => 2 ≤ rho T.1 i j) = posSet μ n i j := by
    ext T; simp only [posSet, mem_filter, mem_univ, true_and]; omega
  have e4 : ((univ.filter fun T : SYT μ n => ¬rho T.1 i j = 1).filter
      fun T => ¬rho T.1 i j = -1).filter (fun T => ¬2 ≤ rho T.1 i j) = negSet μ n i j := by
    ext T; simp only [negSet, mem_filter, mem_univ, true_and]
    have := hdisj T; omega
  rw [e2, e3, e4]; unfold rowSet; abel

/-! ## The character in closed form -/

theorem a_neg_one : D.a (-1) = -D.qi := by
  have := D.a_add_neg 1 one_ne_zero
  rw [D.a_one] at this; linear_combination this

variable (μ) in
/-- **The single-generator character, every shape, ring-first**:
`χ(σ_i) = (N₊ + r)·q − (N₊ + k)·q⁻¹`. -/
theorem trace_gen_eq_counts {i j : Fin n} (hij : (j : ℕ) = i + 1) :
    trace (gen μ D i j) =
      ((posSet μ n i j).card + (rowSet μ n i j).card : R) * D.q -
        ((posSet μ n i j).card + (colSet μ n i j).card : R) * D.qi := by
  rw [trace_gen μ D hij, sum_split hij D.a, sum_negSet hij D.a]
  have hrow : ∑ T ∈ rowSet μ n i j, D.a (rho T.1 i j) = (rowSet μ n i j).card * D.q := by
    rw [Finset.sum_congr rfl (g := fun _ => D.q), sum_const, nsmul_eq_mul]
    intro T hT; simp only [rowSet, mem_filter, mem_univ, true_and] at hT; rw [hT, D.a_one]
  have hcol : ∑ T ∈ colSet μ n i j, D.a (rho T.1 i j) = (colSet μ n i j).card * (-D.qi) := by
    rw [Finset.sum_congr rfl (g := fun _ => -D.qi), sum_const, nsmul_eq_mul]
    intro T hT; simp only [colSet, mem_filter, mem_univ, true_and] at hT; rw [hT, a_neg_one]
  have hpair : ∑ T ∈ posSet μ n i j, D.a (rho T.1 i j) +
      ∑ T ∈ posSet μ n i j, D.a (-rho T.1 i j) = (posSet μ n i j).card * (D.q - D.qi) := by
    rw [← sum_add_distrib, Finset.sum_congr rfl (g := fun _ => D.q - D.qi), sum_const,
      nsmul_eq_mul]
    intro T hT; simp only [posSet, mem_filter, mem_univ, true_and] at hT
    exact D.a_add_neg _ (by omega)
  rw [hrow, hcol, add_assoc, hpair]; ring

/-- **The tableau count** `#SYT = r + k + 2 N₊`. -/
theorem card_eq_counts {i j : Fin n} (hij : (j : ℕ) = i + 1) :
    Fintype.card (SYT μ n) =
      (rowSet μ n i j).card + (colSet μ n i j).card + 2 * (posSet μ n i j).card := by
  have := sum_split (M := ℕ) (μ := μ) hij (fun _ => 1)
  simp only [sum_const, smul_eq_mul, mul_one, Finset.card_univ] at this
  rw [card_negSet hij] at this; omega

/-! ## Self-conjugate shapes: the transpose exchanges rows and columns -/

theorem swap_mem_of_selfConj (h : μ.transpose = μ) {c : ℕ × ℕ} (hc : c ∈ μ) : c.swap ∈ μ := by
  rw [← h]; exact YoungDiagram.mem_transpose.2 (by simpa using hc)

/-- The transposed filling `k ↦ swap (p k)` of a self-conjugate shape. -/
def tFill (h : μ.transpose = μ) (p : Filling μ n) : Filling μ n :=
  fun k => ⟨(p k).1.swap, by
    have := swap_mem_of_selfConj h ((YoungDiagram.mem_cells _).1 (p k).2)
    exact (YoungDiagram.mem_cells _).2 this⟩

theorem tFill_tFill (h : μ.transpose = μ) (p : Filling μ n) : tFill h (tFill h p) = p := by
  funext k; apply Subtype.ext; simp [tFill]

theorem isStd_tFill (h : μ.transpose = μ) {p : Filling μ n} (hp : IsStd μ n p) :
    IsStd μ n (tFill h p) := by
  refine ⟨fun c => ?_, fun k l h1 h2 => ?_⟩
  · have hc' : (c.1.swap) ∈ μ.cells :=
      (YoungDiagram.mem_cells _).2 (swap_mem_of_selfConj h ((YoungDiagram.mem_cells _).1 c.2))
    obtain ⟨k, hk⟩ := hp.1 ⟨_, hc'⟩
    refine ⟨k, Subtype.ext ?_⟩
    simp only [tFill, hk, Prod.swap_swap]
  · exact hp.2 k l h2 h1

theorem rho_tFill (h : μ.transpose = μ) (p : Filling μ n) (i j : Fin n) :
    rho (tFill h p) i j = -rho p i j := by
  simp only [rho, tFill, cont, Prod.fst_swap, Prod.snd_swap]; ring

/-- The transpose of a standard tableau of a self-conjugate shape. -/
def tSYT (h : μ.transpose = μ) (T : SYT μ n) : SYT μ n := ⟨tFill h T.1, isStd_tFill h T.2⟩

theorem tSYT_tSYT (h : μ.transpose = μ) (T : SYT μ n) : tSYT h (tSYT h T) = T :=
  Subtype.ext (tFill_tFill h T.1)

/-- **For a self-conjugate shape `r = k`.** -/
theorem rowCount_eq_colCount (h : μ.transpose = μ) (i j : Fin n) :
    (rowSet μ n i j).card = (colSet μ n i j).card := by
  refine Finset.card_nbij' (tSYT h) (tSYT h) ?_ ?_ (fun T _ => tSYT_tSYT h T)
    (fun T _ => tSYT_tSYT h T)
  · intro T hT
    simp only [rowSet, colSet, coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at hT ⊢
    show rho (tFill h T.1) i j = -1; rw [rho_tFill, hT]
  · intro T hT
    simp only [rowSet, colSet, coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at hT ⊢
    show rho (tFill h T.1) i j = 1; rw [rho_tFill, hT]; rfl

variable (μ) in
/-- **Self-conjugate shapes**: `χ(σ_i) = c·(q − q⁻¹)` with `c = N₊ + r` and `2c = #SYT`. -/
theorem trace_gen_selfConj (h : μ.transpose = μ) {i j : Fin n} (hij : (j : ℕ) = i + 1) :
    trace (gen μ D i j) =
        ((posSet μ n i j).card + (rowSet μ n i j).card : R) * (D.q - D.qi) ∧
      2 * ((posSet μ n i j).card + (rowSet μ n i j).card) = Fintype.card (SYT μ n) := by
  refine ⟨?_, ?_⟩
  · rw [trace_gen_eq_counts μ D hij, ← rowCount_eq_colCount h i j]; ring
  · rw [card_eq_counts hij, ← rowCount_eq_colCount h i j]; ring

end QOU.BraidKnot.SeminormalCharacter
