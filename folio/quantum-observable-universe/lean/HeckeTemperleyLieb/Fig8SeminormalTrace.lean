import HeckeTemperleyLieb.SeminormalEnd
import HeckeTemperleyLieb.SytAdmissible

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open TableauCells

namespace Fig8SeminormalTrace

variable {μ : YoungDiagram}

/-- The cell above a cell of `μ` carries a smaller entry, and every entry is at least `1`:
the up-neighbour of a cell holding `e` carries an entry in `[1, e)`. -/
theorem up_entry (T : StandardYoungTableau μ) {a b : ℕ} (ha : 1 ≤ a) (hab : (a, b) ∈ μ) :
    1 ≤ T.entry (a - 1) b ∧ T.entry (a - 1) b < T.entry a b := by
  have hm : (a - 1, b) ∈ μ := μ.up_left_mem (Nat.sub_le a 1) (le_refl b) hab
  exact ⟨(Set.mem_Icc.mp (T.mapsTo_cells (StandardYoungTableau.mem_coe_cells hm))).1,
    T.toSsyt.col_strict (by omega) hab⟩

/-- The left-neighbour version of `up_entry`. -/
theorem left_entry (T : StandardYoungTableau μ) {a b : ℕ} (hb : 1 ≤ b) (hab : (a, b) ∈ μ) :
    1 ≤ T.entry a (b - 1) ∧ T.entry a (b - 1) < T.entry a b := by
  have hm : (a, b - 1) ∈ μ := μ.up_left_mem (le_refl a) (Nat.sub_le b 1) hab
  exact ⟨(Set.mem_Icc.mp (T.mapsTo_cells (StandardYoungTableau.mem_coe_cells hm))).1,
    T.row_strict (by omega) hab⟩

theorem mem_of_cellOf (T : StandardYoungTableau μ) {k : ℕ} (hk : k ∈ Set.Icc 1 μ.cells.card) :
    ((cellOf T k).1, (cellOf T k).2) ∈ μ := by
  rw [← YoungDiagram.mem_cells]; simpa using cellOf_mem T hk

/-- A cell of `μ` carrying entry `k` is `cellOf T k`. -/
theorem cell_eq (T : StandardYoungTableau μ) {a b k : ℕ} (hab : (a, b) ∈ μ)
    (he : T.entry a b = k) : cellOf T k = (a, b) :=
  cellOf_unique T ((YoungDiagram.mem_cells _).mpr hab) he

/-- **Where `2` sits**: `(0,1)` or `(1,0)`. -/
theorem cellOf_two (T : StandardYoungTableau μ) (hn : 2 ≤ μ.cells.card) :
    cellOf T 2 = (0, 1) ∨ cellOf T 2 = (1, 0) := by
  have h1 : cellOf T 1 = (0, 0) := cellOf_one T (by omega)
  have hk : (2 : ℕ) ∈ Set.Icc 1 μ.cells.card := ⟨by norm_num, hn⟩
  set a := (cellOf T 2).1 with ha
  set b := (cellOf T 2).2 with hb
  have hab : (a, b) ∈ μ := mem_of_cellOf T hk
  have he : T.entry a b = 2 := entry_cellOf T hk
  have hc : cellOf T 2 = (a, b) := rfl
  rcases Nat.eq_zero_or_pos a with ha0 | ha1
  · rcases Nat.eq_zero_or_pos b with hb0 | hb1
    · exfalso
      rw [ha0, hb0] at he
      have h1' := entry_cellOf T (k := 1) ⟨le_refl 1, by omega⟩
      rw [h1] at h1'
      simp only at h1'
      omega
    · obtain ⟨hl1, hl2⟩ := left_entry T hb1 hab
      have hle : T.entry a (b - 1) = 1 := by omega
      have := cell_eq T (μ.up_left_mem (le_refl a) (Nat.sub_le b 1) hab) hle
      rw [h1] at this
      left; rw [hc]; simp only [Prod.mk.injEq] at this ⊢; omega
  · obtain ⟨hu1, hu2⟩ := up_entry T ha1 hab
    have hue : T.entry (a - 1) b = 1 := by omega
    have := cell_eq T (μ.up_left_mem (Nat.sub_le a 1) (le_refl b) hab) hue
    rw [h1] at this
    right; rw [hc]; simp only [Prod.mk.injEq] at this ⊢; omega

/-- A cell of `μ` whose entry is `1` or `2` is `(0,0)` or `cellOf T 2`. -/
theorem cell_of_small (T : StandardYoungTableau μ) (hn : 2 ≤ μ.cells.card) {a b : ℕ}
    (hab : (a, b) ∈ μ) (h1 : 1 ≤ T.entry a b) (h2 : T.entry a b ≤ 2) :
    (a, b) = (0, 0) ∨ (a, b) = cellOf T 2 := by
  rcases (show T.entry a b = 1 ∨ T.entry a b = 2 by omega) with e | e
  · left; rw [← cell_eq T hab e, cellOf_one T (by omega)]
  · right; rw [cell_eq T hab e]

/-- **Where `3` sits, given `2`.** With `1` at the corner, `(cellOf 2, cellOf 3)` is one of
four configurations: `1,2,3` in row `0`; in column `0`; `2` right of `1` with `3` below `1`;
or `2` below `1` with `3` right of `1`. -/
theorem cellOf_three (T : StandardYoungTableau μ) (hn : 3 ≤ μ.cells.card) :
    (cellOf T 2 = (0, 1) ∧ cellOf T 3 = (0, 2)) ∨
    (cellOf T 2 = (1, 0) ∧ cellOf T 3 = (2, 0)) ∨
    (cellOf T 2 = (0, 1) ∧ cellOf T 3 = (1, 0)) ∨
    (cellOf T 2 = (1, 0) ∧ cellOf T 3 = (0, 1)) := by
  have h1 : cellOf T 1 = (0, 0) := cellOf_one T (by omega)
  have hk2 : (2 : ℕ) ∈ Set.Icc 1 μ.cells.card := ⟨by norm_num, by omega⟩
  have hk3 : (3 : ℕ) ∈ Set.Icc 1 μ.cells.card := ⟨by norm_num, hn⟩
  have h23 : cellOf T 2 ≠ cellOf T 3 := by
    intro h
    have e2 := entry_cellOf T hk2
    rw [h, entry_cellOf T hk3] at e2
    omega
  have hc2 := cellOf_two T (by omega)
  set a := (cellOf T 3).1 with ha
  set b := (cellOf T 3).2 with hb
  have hab : (a, b) ∈ μ := mem_of_cellOf T hk3
  have he : T.entry a b = 3 := entry_cellOf T hk3
  have hc : cellOf T 3 = (a, b) := rfl
  rw [hc] at h23 ⊢
  rcases Nat.eq_zero_or_pos a with ha0 | ha1 <;> rcases Nat.eq_zero_or_pos b with hb0 | hb1
  · exfalso
    rw [ha0, hb0] at he
    have h1' := entry_cellOf T (k := 1) ⟨le_refl 1, by omega⟩
    rw [h1] at h1'
    simp only at h1'
    omega
  · obtain ⟨hl1, hl2⟩ := left_entry T hb1 hab
    rcases cell_of_small T (by omega) (μ.up_left_mem (le_refl a) (Nat.sub_le b 1) hab) hl1
      (by omega) with hz | hz
    · simp only [Prod.mk.injEq] at hz
      rcases hc2 with h | h
      · exfalso; apply h23; rw [h]; simp only [Prod.mk.injEq]; omega
      · right; right; right; exact ⟨h, by simp only [Prod.mk.injEq]; omega⟩
    · rcases hc2 with h | h <;> rw [h] at hz <;> simp only [Prod.mk.injEq] at hz
      · left; exact ⟨h, by simp only [Prod.mk.injEq]; omega⟩
      · omega
  · obtain ⟨hu1, hu2⟩ := up_entry T ha1 hab
    rcases cell_of_small T (by omega) (μ.up_left_mem (Nat.sub_le a 1) (le_refl b) hab) hu1
      (by omega) with hz | hz
    · simp only [Prod.mk.injEq] at hz
      rcases hc2 with h | h
      · right; right; left; exact ⟨h, by simp only [Prod.mk.injEq]; omega⟩
      · exfalso; apply h23; rw [h]; simp only [Prod.mk.injEq]; omega
    · rcases hc2 with h | h <;> rw [h] at hz <;> simp only [Prod.mk.injEq] at hz
      · omega
      · right; left; exact ⟨h, by simp only [Prod.mk.injEq]; omega⟩
  · exfalso
    obtain ⟨hu1, hu2⟩ := up_entry T ha1 hab
    obtain ⟨hl1, hl2⟩ := left_entry T hb1 hab
    rcases cell_of_small T (by omega) (μ.up_left_mem (Nat.sub_le a 1) (le_refl b) hab) hu1
      (by omega) with hz | hz
    · simp only [Prod.mk.injEq] at hz; omega
    · rcases cell_of_small T (by omega) (μ.up_left_mem (le_refl a) (Nat.sub_le b 1) hab) hl1
        (by omega) with hw | hw
      · simp only [Prod.mk.injEq] at hw; omega
      · rw [← hw] at hz; simp only [Prod.mk.injEq] at hz; omega

/-! ## The seminormal parameters at axial distance `±1`, `±2` -/

section Params

open QOU.SchurWeyl.Seminormal QOU.SchurWeyl.GenericParameter

variable {K : Type*} [CommRing K] {q : K}

/-- The four units the figure-eight computation needs, `1 - q^{±2}` and `1 - q^{±4}`, all
follow from `1 - q⁴` being a unit (`q` a unit). -/
theorem unit_rz (hq : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) {m : ℤ}
    (hm : m = -2 ∨ m = 2 ∨ m = -4 ∨ m = 4) : IsUnit (1 - rzpow q m) := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have hQ : IsUnit (Ring.inverse q) := hq.ringInverse
  have h2 : IsUnit (1 - q ^ 2) := by
    have e : 1 - q ^ 4 = (1 - q ^ 2) * (1 + q ^ 2) := by ring
    rw [e] at h4; exact isUnit_of_mul_isUnit_left h4
  rcases hm with rfl | rfl | rfl | rfl
  · rw [show (-2 : ℤ) = -((2 : ℕ) : ℤ) by norm_num, rzpow_neg_natCast]
    have e : 1 - Ring.inverse q ^ 2 = Ring.inverse q ^ 2 * -(1 - q ^ 2) := by
      linear_combination (-(q * Ring.inverse q) - 1) * h1
    rw [e]; exact (hQ.pow 2).mul h2.neg
  · rw [show (2 : ℤ) = ((2 : ℕ) : ℤ) by norm_num, rzpow_natCast]; exact h2
  · rw [show (-4 : ℤ) = -((4 : ℕ) : ℤ) by norm_num, rzpow_neg_natCast]
    have e : 1 - Ring.inverse q ^ 4 = Ring.inverse q ^ 4 * -(1 - q ^ 4) := by
      linear_combination (-(q * Ring.inverse q) ^ 3 - (q * Ring.inverse q) ^ 2
        - q * Ring.inverse q - 1) * h1
    rw [e]; exact (hQ.pow 4).mul h4.neg
  · rw [show (4 : ℤ) = ((4 : ℕ) : ℤ) by norm_num, rzpow_natCast]; exact h4

theorem param_one (hq : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) : seminormalParam q 1 = q :=
  seminormalParam_one_of_isUnit q hq (unit_rz hq h4 (by norm_num))

theorem param_neg_one (hq : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) :
    seminormalParam q (-1) = -Ring.inverse q :=
  seminormalParam_neg_one_of_isUnit q hq (unit_rz hq h4 (by norm_num))

/-- `a(2)·(q + q⁻¹) = q²`: the seminormal recursion `a(p+r)(a(p) + a(r) - h) = a(p) a(r)`
at `p = r = 1`. -/
theorem param_two (hq : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) :
    seminormalParam q 2 * (q + Ring.inverse q) = q ^ 2 := by
  have e := seminormalParam_rel_of_isUnit q 1 1 hq (unit_rz hq h4 (by norm_num))
    (unit_rz hq h4 (by norm_num))
    (unit_rz hq h4 (by norm_num))
  rw [param_one hq h4, show (1 + 1 : ℤ) = 2 by norm_num] at e
  linear_combination e

/-- `a(-2)·(q + q⁻¹) = -q⁻²`, the same recursion at `p = r = -1`. -/
theorem param_neg_two (hq : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) :
    seminormalParam q (-2) * (q + Ring.inverse q) = -Ring.inverse q ^ 2 := by
  have e := seminormalParam_rel_of_isUnit q (-1) (-1) hq (unit_rz hq h4 (by norm_num))
    (unit_rz hq h4 (by norm_num)) (unit_rz hq h4 (by norm_num))
  rw [param_neg_one hq h4, show (-1 + -1 : ℤ) = -2 by norm_num] at e
  linear_combination -e

/-- `q + q⁻¹ = q⁻¹ (1 + q²)` is a unit: `1 - q⁴ = (1 - q²)(1 + q²)` is one. -/
theorem isUnit_q_add_inv (hq : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) :
    IsUnit (q + Ring.inverse q) := by
  have h4' := h4
  have hfac : (1 - q ^ 4) = (1 + q ^ 2) * (1 - q ^ 2) := by ring
  rw [hfac] at h4'
  have hs : IsUnit (1 + q ^ 2) := isUnit_of_mul_isUnit_left h4'
  have hqi : IsUnit (Ring.inverse q) := hq.ringInverse
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have : q + Ring.inverse q = Ring.inverse q * (1 + q ^ 2) := by linear_combination -q * h1
  rw [this]
  exact hqi.mul hs

/-- **The `(2,1)` pair value.** With `x = a(-2)`, `y = a(2)`, `h = q - q⁻¹`:
`q²(x - h)² + q⁻²(y - h)² - 2(1 + xy) = -1 + 2h² + h⁴`. -/
theorem pair_value (hq : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) :
    q ^ 2 * (seminormalParam q (-2) - (q - Ring.inverse q)) ^ 2
      + Ring.inverse q ^ 2 * (seminormalParam q 2 - (q - Ring.inverse q)) ^ 2
      - 2 * (1 + seminormalParam q (-2) * seminormalParam q 2)
      = -1 + 2 * (q - Ring.inverse q) ^ 2 + (q - Ring.inverse q) ^ 4 := by
  set Q := Ring.inverse q
  set x := seminormalParam q (-2)
  set y := seminormalParam q 2
  have h1 : q * Q = 1 := Ring.mul_inverse_cancel q hq
  have hx : x * (q + Q) = -Q ^ 2 := param_neg_two hq h4
  have hy : y * (q + Q) = q ^ 2 := param_two hq h4
  have hu := (isUnit_q_add_inv hq h4).pow 2
  have key : (q ^ 2 * (x - (q - Q)) ^ 2 + Q ^ 2 * (y - (q - Q)) ^ 2 - 2 * (1 + x * y)
      - (-1 + 2 * (q - Q) ^ 2 + (q - Q) ^ 4)) * (q + Q) ^ 2 = 0 := by
    linear_combination (Q^2*q^2 + Q*q^2*x - 2*Q*y - 2*q^4 + q^3*x - 2*q*y) * hx
      + (Q^2*(2*Q^2 + Q*y - q^2 + q*y + 2)) * hy
      + (2*Q^4 + Q^3*q - 4*Q^2*q^2 + Q^2 + Q*q^3 + 2*Q*q + 2*q^4 + q^2) * h1
  have := (hu.mul_left_eq_zero).mp key
  linear_combination this

end Params

/-! ## The figure-eight word in the seminormal representation -/

section Trace

open QOU.SchurWeyl.Seminormal QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.SeminormalEnd
open QOU.SchurWeyl.SeminormalRep (offDiag offDiag_of_not_neg swapTableau_ne)

variable {K : Type*} [CommRing K] (q : K)

/-- The `(S, T)` entry of `ρ(σ₂)⁻¹ = ρ(σ₂) - h` on `SYT μ`, `h = q - q⁻¹`. -/
noncomputable def invGen2 (hn : 3 ≤ μ.cells.card) (S T : StandardYoungTableau μ) : K :=
  genEntry q 2 (by norm_num) hn S T - (q - Ring.inverse q) * (if S = T then 1 else 0)

/-- `ρ(σ₂)⁻¹ = ρ(σ₂) - h` as an endomorphism of `SYT μ → K`. -/
noncomputable def inv2End (hn : 3 ≤ μ.cells.card) : Module.End K (StandardYoungTableau μ → K) :=
  genEnd q 2 (by norm_num) hn - (q - Ring.inverse q) • LinearMap.id

/-- `ρ(σ₁ σ₂⁻¹)` as an endomorphism of `SYT μ → K`. -/
noncomputable def fig8Half (hn : 3 ≤ μ.cells.card) :
    Module.End K (StandardYoungTableau μ → K) :=
  genEnd q 1 le_rfl (by omega) * inv2End q hn

/-- **The figure-eight character** `χ(4₁, μ) = tr ρ((σ₁σ₂⁻¹)²)` in Hoefsmit's seminormal
representation on `SYT μ`. -/
noncomputable def fig8Trace (hn : 3 ≤ μ.cells.card) : K :=
  LinearMap.trace K _ (fig8Half q hn * fig8Half q hn)

theorem not_admissible_one (T : StandardYoungTableau μ) (hn : 2 ≤ μ.cells.card) :
    ¬ SwapAdmissible T 1 := by
  rintro ⟨hr, hc⟩
  rw [cellOf_one T (by omega)] at hr hc
  rcases cellOf_two T hn with h | h <;> rw [h] at hr hc <;> simp at hr hc

theorem gen1_apply (hn : 3 ≤ μ.cells.card) (T' T : StandardYoungTableau μ) :
    genEntry q 1 le_rfl (by omega) T' T
      = if T' = T then seminormalParam q (axialDist T 1) else 0 := by
  split_ifs with h
  · subst h; exact genEntry_diag q 1 le_rfl _ T'
  · exact genEntry_of_not_admissible q 1 le_rfl _ h (not_admissible_one T (by omega))

theorem inv2End_apply (hn : 3 ≤ μ.cells.card) (v : StandardYoungTableau μ → K)
    (T : StandardYoungTableau μ) :
    inv2End q hn v T = ∑ S, invGen2 q hn T S * v S := by
  simp only [inv2End, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply,
    Pi.sub_apply, Pi.smul_apply, smul_eq_mul, genEnd_apply, invGen2, sub_mul,
    Finset.sum_sub_distrib]
  congr 1
  rw [Finset.sum_eq_single T]
  · simp
  · intro b _ hb; simp [Ne.symm hb]
  · intro h; exact absurd (Finset.mem_univ T) h

/-- `ρ(σ₁)` is diagonal, so `ρ(σ₁σ₂⁻¹)` scales row `T` of `ρ(σ₂)⁻¹` by `ρ(σ₁)_{TT}`. -/
theorem fig8Half_apply (hn : 3 ≤ μ.cells.card) (v : StandardYoungTableau μ → K)
    (T : StandardYoungTableau μ) :
    fig8Half q hn v T
      = seminormalParam q (axialDist T 1) * ∑ S, invGen2 q hn T S * v S := by
  rw [fig8Half, Module.End.mul_apply, genEnd_apply, Finset.sum_eq_single T]
  · rw [gen1_apply q hn, if_pos rfl, inv2End_apply]
  · intro b _ hb; rw [gen1_apply q hn, if_neg (Ne.symm hb), zero_mul]
  · intro h; exact absurd (Finset.mem_univ T) h

/-- Summing a weight against column `T` of `ρ(σ₂)⁻¹`. -/
theorem sum_mul_invGen2 (hn : 3 ≤ μ.cells.card) (T : StandardYoungTableau μ)
    (f : StandardYoungTableau μ → K) :
    ∑ S, f S * invGen2 q hn S T
      = ∑ S, f S * genEntry q 2 (by norm_num) hn S T - (q - Ring.inverse q) * f T := by
  simp only [invGen2, mul_sub, Finset.sum_sub_distrib]
  congr 1
  rw [Finset.sum_eq_single T]
  · simp; ring
  · intro b _ hb; simp [hb]
  · intro h; exact absurd (Finset.mem_univ T) h

/-- The trace of the squared word as a double sum over tableaux. -/
theorem trace_eq_sum (hn : 3 ≤ μ.cells.card) :
    fig8Trace q hn = ∑ T : StandardYoungTableau μ, ∑ S,
      (seminormalParam q (axialDist T 1) * invGen2 q hn T S
        * seminormalParam q (axialDist S 1)) * invGen2 q hn S T := by
  rw [fig8Trace, SeminormalEnd.trace_eq_sum]
  refine Finset.sum_congr rfl fun T _ => ?_
  rw [Module.End.mul_apply, fig8Half_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun S _ => ?_
  rw [fig8Half_apply]
  have hs : ∑ U, invGen2 q hn S U * (Pi.single T (1 : K) : StandardYoungTableau μ → K) U
      = invGen2 q hn S T := by
    rw [Finset.sum_eq_single T]
    · simp
    · intro b _ hb; simp [hb]
    · intro h; exact absurd (Finset.mem_univ T) h
  rw [hs]; ring

theorem invGen2_diag (hn : 3 ≤ μ.cells.card) (T : StandardYoungTableau μ) :
    invGen2 q hn T T = seminormalParam q (axialDist T 2) - (q - Ring.inverse q) := by
  rw [invGen2, genEntry_diag, if_pos rfl, mul_one]

/-- The entry of `ρ(σ₂)⁻¹` from `s₂·T` back to `T` is the plain off-diagonal entry of the
partner. -/
theorem invGen2_partner (hn : 3 ≤ μ.cells.card) (T : StandardYoungTableau μ)
    (hadm : SwapAdmissible T 2) :
    invGen2 q hn T (swapTableau T 2 (by norm_num) hn hadm)
      = offDiag q (axialDist (swapTableau T 2 (by norm_num) hn hadm) 2) := by
  set U := swapTableau T 2 (by norm_num) hn hadm
  have hU : SwapAdmissible U 2 := swapAdmissible_swapTableau T (by norm_num) hn hadm
  have hinv : swapTableau U 2 (by norm_num) hn hU = T :=
    swapTableau_involutive T (by norm_num) hn hadm
  have hne : swapTableau U 2 (by norm_num) hn hU ≠ U := swapTableau_ne U (by norm_num) hn hU
  have e := genEntry_swap q 2 (by norm_num) hn hU hne
  rw [hinv] at e
  have hTU : T ≠ U := by rw [← hinv]; exact hne
  rw [invGen2, e, if_neg hTU, mul_zero, sub_zero]

/-- The `T`-th diagonal term of the trace when `σ₂` fixes `T`. -/
theorem inner_of_not_admissible (hn : 3 ≤ μ.cells.card) (T : StandardYoungTableau μ)
    (hadm : ¬ SwapAdmissible T 2) :
    ∑ S, (seminormalParam q (axialDist T 1) * invGen2 q hn T S
        * seminormalParam q (axialDist S 1)) * invGen2 q hn S T
      = (seminormalParam q (axialDist T 1)
          * (seminormalParam q (axialDist T 2) - (q - Ring.inverse q))) ^ 2 := by
  rw [sum_mul_invGen2, sum_mul_genEntry_column_of_not_admissible q 2 (by norm_num) hn hadm,
    invGen2_diag]
  ring

/-- The `T`-th diagonal term of the trace when `σ₂` moves `T`. -/
theorem inner_of_admissible (hn : 3 ≤ μ.cells.card) (T : StandardYoungTableau μ)
    (hadm : SwapAdmissible T 2) :
    ∑ S, (seminormalParam q (axialDist T 1) * invGen2 q hn T S
        * seminormalParam q (axialDist S 1)) * invGen2 q hn S T
      = (seminormalParam q (axialDist T 1)
          * (seminormalParam q (axialDist T 2) - (q - Ring.inverse q))) ^ 2
        + seminormalParam q (axialDist T 1)
          * offDiag q (axialDist (swapTableau T 2 (by norm_num) hn hadm) 2)
          * seminormalParam q (axialDist (swapTableau T 2 (by norm_num) hn hadm) 1)
          * offDiag q (axialDist T 2) := by
  rw [sum_mul_invGen2, sum_mul_genEntry_column q 2 (by norm_num) hn hadm, invGen2_diag,
    invGen2_partner]
  ring

/-! ### The four classes of tableaux -/

/-- `1, 2, 3` in row `0`. -/
noncomputable def classR (μ : YoungDiagram) : Finset (StandardYoungTableau μ) :=
  Finset.univ.filter fun T => cellOf T 2 = (0, 1) ∧ cellOf T 3 = (0, 2)

/-- `1, 2, 3` in column `0`. -/
noncomputable def classC (μ : YoungDiagram) : Finset (StandardYoungTableau μ) :=
  Finset.univ.filter fun T => cellOf T 2 = (1, 0) ∧ cellOf T 3 = (2, 0)

/-- `2` right of `1`, `3` below `1`. -/
noncomputable def classX (μ : YoungDiagram) : Finset (StandardYoungTableau μ) :=
  Finset.univ.filter fun T => cellOf T 2 = (0, 1) ∧ cellOf T 3 = (1, 0)

/-- `2` below `1`, `3` right of `1`. -/
noncomputable def classY (μ : YoungDiagram) : Finset (StandardYoungTableau μ) :=
  Finset.univ.filter fun T => cellOf T 2 = (1, 0) ∧ cellOf T 3 = (0, 1)

theorem axialDist_one_of (T : StandardYoungTableau μ) (hn : 3 ≤ μ.cells.card) {c : ℕ × ℕ}
    (h : cellOf T 2 = c) : axialDist T 1 = cellContent c := by
  rw [axialDist, cellOf_one T (by omega), show (1 + 1 : ℕ) = 2 from rfl, h, axialDistance]
  simp [cellContent]

theorem axialDist_two_of (T : StandardYoungTableau μ) {c d : ℕ × ℕ}
    (h2 : cellOf T 2 = c) (h3 : cellOf T 3 = d) :
    axialDist T 2 = cellContent d - cellContent c := by
  rw [axialDist, show (2 + 1 : ℕ) = 3 from rfl, h2, h3, axialDistance]

/-- `s₂` exchanges the classes `X` and `Y`. -/
theorem swap_cells (hn : 3 ≤ μ.cells.card) (T : StandardYoungTableau μ)
    (hadm : SwapAdmissible T 2) :
    cellOf (swapTableau T 2 (by norm_num) hn hadm) 2 = cellOf T 3 ∧
    cellOf (swapTableau T 2 (by norm_num) hn hadm) 3 = cellOf T 2 :=
  ⟨cellOf_swapTableau_self T (by norm_num) hn hadm,
    cellOf_swapTableau_succ T (by norm_num) hn hadm⟩

theorem admissible_of_X {T : StandardYoungTableau μ} (h2 : cellOf T 2 = (0, 1))
    (h3 : cellOf T 3 = (1, 0)) : SwapAdmissible T 2 := by
  refine ⟨?_, ?_⟩ <;> simp [h2, h3]

theorem admissible_of_Y {T : StandardYoungTableau μ} (h2 : cellOf T 2 = (1, 0))
    (h3 : cellOf T 3 = (0, 1)) : SwapAdmissible T 2 := by
  refine ⟨?_, ?_⟩ <;> simp [h2, h3]

theorem card_classX_eq_classY (hn : 3 ≤ μ.cells.card) :
    (classX μ).card = (classY μ).card := by
  refine Finset.card_bij'
    (fun T hT => swapTableau T 2 (by norm_num) hn
      (admissible_of_X (Finset.mem_filter.mp hT).2.1 (Finset.mem_filter.mp hT).2.2))
    (fun T hT => swapTableau T 2 (by norm_num) hn
      (admissible_of_Y (Finset.mem_filter.mp hT).2.1 (Finset.mem_filter.mp hT).2.2))
    ?_ ?_ ?_ ?_
  · intro T hT
    obtain ⟨_, h2, h3⟩ := Finset.mem_filter.mp hT
    obtain ⟨e2, e3⟩ := swap_cells hn T (admissible_of_X h2 h3)
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by rw [e2, h3], by rw [e3, h2]⟩
  · intro T hT
    obtain ⟨_, h2, h3⟩ := Finset.mem_filter.mp hT
    obtain ⟨e2, e3⟩ := swap_cells hn T (admissible_of_Y h2 h3)
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by rw [e2, h3], by rw [e3, h2]⟩
  · intro T hT
    exact swapTableau_involutive T (by norm_num) hn _
  · intro T hT
    exact swapTableau_involutive T (by norm_num) hn _

/-! ### The diagonal term on each class -/

variable {q}

/-- The `T`-th diagonal term of `ρ((σ₁σ₂⁻¹)²)`. -/
noncomputable def inner (q : K) (hn : 3 ≤ μ.cells.card) (T : StandardYoungTableau μ) : K :=
  ∑ S, (seminormalParam q (axialDist T 1) * invGen2 q hn T S
    * seminormalParam q (axialDist S 1)) * invGen2 q hn S T

/-- The value on the class `X` (and, after `s₂`, on `Y`). -/
noncomputable def valX (q : K) : K :=
  q ^ 2 * (seminormalParam q (-2) - (q - Ring.inverse q)) ^ 2
    - (1 + seminormalParam q (-2) * seminormalParam q 2)

noncomputable def valY (q : K) : K :=
  Ring.inverse q ^ 2 * (seminormalParam q 2 - (q - Ring.inverse q)) ^ 2
    - (1 + seminormalParam q (-2) * seminormalParam q 2)

theorem inner_R (hq : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) (hn : 3 ≤ μ.cells.card)
    {T : StandardYoungTableau μ} (h2 : cellOf T 2 = (0, 1)) (h3 : cellOf T 3 = (0, 2)) :
    inner q hn T = 1 := by
  have hadm : ¬ SwapAdmissible T 2 := fun h => h.1 (by rw [h2, h3])
  have e1 : axialDist T 1 = 1 := by rw [axialDist_one_of T hn h2]; simp [cellContent]
  have e2 : axialDist T 2 = 1 := by rw [axialDist_two_of T h2 h3]; simp [cellContent]
  rw [inner, inner_of_not_admissible q hn T hadm, e1, e2, param_one hq h4]
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  linear_combination (q * Ring.inverse q + 1) * h1

theorem inner_C (hq : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) (hn : 3 ≤ μ.cells.card)
    {T : StandardYoungTableau μ} (h2 : cellOf T 2 = (1, 0)) (h3 : cellOf T 3 = (2, 0)) :
    inner q hn T = 1 := by
  have hadm : ¬ SwapAdmissible T 2 := fun h => h.2 (by rw [h2, h3])
  have e1 : axialDist T 1 = -1 := by rw [axialDist_one_of T hn h2]; simp [cellContent]
  have e2 : axialDist T 2 = -1 := by rw [axialDist_two_of T h2 h3]; simp [cellContent]
  rw [inner, inner_of_not_admissible q hn T hadm, e1, e2, param_neg_one hq h4]
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  linear_combination (q * Ring.inverse q + 1) * h1

theorem inner_X (hq : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) (hn : 3 ≤ μ.cells.card)
    {T : StandardYoungTableau μ} (h2 : cellOf T 2 = (0, 1)) (h3 : cellOf T 3 = (1, 0)) :
    inner q hn T = valX q := by
  have hadm := admissible_of_X h2 h3
  obtain ⟨s2, s3⟩ := swap_cells hn T hadm
  have e1 : axialDist T 1 = 1 := by rw [axialDist_one_of T hn h2]; simp [cellContent]
  have e2 : axialDist T 2 = -2 := by rw [axialDist_two_of T h2 h3]; simp [cellContent]
  have f1 : axialDist (swapTableau T 2 (by norm_num) hn hadm) 1 = -1 := by
    rw [axialDist_one_of _ hn (s2.trans h3)]; simp [cellContent]
  have f2 : axialDist (swapTableau T 2 (by norm_num) hn hadm) 2 = 2 := by
    rw [axialDist_two_of _ (s2.trans h3) (s3.trans h2)]; simp [cellContent]
  rw [inner, inner_of_admissible q hn T hadm, e1, e2, f1, f2, param_one hq h4,
    param_neg_one hq h4, offDiag_of_not_neg q (by norm_num : ¬ (2 : ℤ) < 0), offDiag,
    if_pos (by norm_num : (-2 : ℤ) < 0), valX, show -(-2 : ℤ) = 2 by norm_num]
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  linear_combination -(1 + seminormalParam q (-2) * seminormalParam q 2) * h1

theorem inner_Y (hq : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) (hn : 3 ≤ μ.cells.card)
    {T : StandardYoungTableau μ} (h2 : cellOf T 2 = (1, 0)) (h3 : cellOf T 3 = (0, 1)) :
    inner q hn T = valY q := by
  have hadm := admissible_of_Y h2 h3
  obtain ⟨s2, s3⟩ := swap_cells hn T hadm
  have e1 : axialDist T 1 = -1 := by rw [axialDist_one_of T hn h2]; simp [cellContent]
  have e2 : axialDist T 2 = 2 := by rw [axialDist_two_of T h2 h3]; simp [cellContent]
  have f1 : axialDist (swapTableau T 2 (by norm_num) hn hadm) 1 = 1 := by
    rw [axialDist_one_of _ hn (s2.trans h3)]; simp [cellContent]
  have f2 : axialDist (swapTableau T 2 (by norm_num) hn hadm) 2 = -2 := by
    rw [axialDist_two_of _ (s2.trans h3) (s3.trans h2)]; simp [cellContent]
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  rw [inner, inner_of_admissible q hn T hadm, e1, e2, f1, f2, param_one hq h4,
    param_neg_one hq h4, offDiag_of_not_neg q (by norm_num : ¬ (2 : ℤ) < 0), offDiag,
    if_pos (by norm_num : (-2 : ℤ) < 0), valY, show -(-2 : ℤ) = 2 by norm_num]
  linear_combination -(1 + seminormalParam q (-2) * seminormalParam q 2) * h1

/-- **The figure-eight character of the seminormal representation.** For every Young
diagram `μ` with at least three cells, over a commutative ring with `q` and `1 - q⁴` units
(implied by `GenericUnits q`; over a field: `q ≠ 0`, `q⁴ ≠ 1`),

`tr ρ_μ((σ₁σ₂⁻¹)²) = |R| + |C| + |X|·(-1 + 2h² + h⁴)`, `h = q - q⁻¹`,

where `R`, `C`, `X` are the standard tableaux of shape `μ` whose entries `1, 2, 3` fill the
row `(0,0),(0,1),(0,2)`, the column `(0,0),(1,0),(2,0)`, or the cells `(0,0),(0,1),(1,0)`
in that order. -/
theorem fig8Trace_eq (hq : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) (hn : 3 ≤ μ.cells.card) :
    fig8Trace q hn = ((classR μ).card + (classC μ).card : K)
      + ((classX μ).card : K)
        * (-1 + 2 * (q - Ring.inverse q) ^ 2 + (q - Ring.inverse q) ^ 4) := by
  have hsum : fig8Trace q hn = ∑ T, inner q hn T := trace_eq_sum q hn
  have hpt : ∀ T : StandardYoungTableau μ, inner q hn T =
      ((if T ∈ classR μ then 1 else 0) + (if T ∈ classC μ then 1 else 0)
        + (if T ∈ classX μ then valX q else 0) + (if T ∈ classY μ then valY q else 0)) := by
    intro T
    rcases cellOf_three T hn with ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩
    · simp [classR, classC, classX, classY, h2, h3, inner_R hq h4 hn h2 h3]
    · simp [classR, classC, classX, classY, h2, h3, inner_C hq h4 hn h2 h3]
    · simp [classR, classC, classX, classY, h2, h3, inner_X hq h4 hn h2 h3]
    · simp [classR, classC, classX, classY, h2, h3, inner_Y hq h4 hn h2 h3]
  rw [hsum, Finset.sum_congr rfl fun T _ => hpt T]
  simp only [Finset.sum_add_distrib, Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_const,
    nsmul_eq_mul, mul_one]
  rw [← card_classX_eq_classY hn]
  have hp := pair_value hq h4
  unfold valX valY
  linear_combination ((classX μ).card : K) * hp

end Trace

end Fig8SeminormalTrace

end QOU.SchurWeyl
