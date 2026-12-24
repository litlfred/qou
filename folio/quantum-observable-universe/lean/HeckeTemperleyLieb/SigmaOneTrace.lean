import HeckeTemperleyLieb.SeminormalHeckeRep
import Mathlib.LinearAlgebra.Trace

/-!
# The trace of `σ₁` in the seminormal representation, ring-first

Over any commutative ring `R` and any seminormal data `D` (`D.q * D.qi = 1`,
`D.a 1 = D.q`, `D.a x + D.a (-x) = D.q - D.qi`), Hoefsmit's operator for `σ₁` on the free
module with basis the standard tableaux of `μ` (`SeminormalGeneral.genLin`) has trace

  `tr σ₁ = r · q − k · q⁻¹`,

where `r` (`rowCount`) counts the tableaux with `1, 2` in the same row (axial distance `1`) and
`k` (`colCount`) those with `1, 2` in the same column (axial distance `−1`). Every standard
tableau has its first entry at the corner, so the second sits beside or below it, the swap of
the two entries is never standard, and `σ₁` is diagonal. Hence
`tr σ₁ · (q² − 1) = (r q² − k)(q − q⁻¹)`, the single-generator character table, and for a
self-conjugate shape transposition matches the two kinds, so `r = k` and `2 r = #SYT`.

Base ring: generic `[CommRing R]`. No division, no `Matrix` statement.

-- Ref: [hoefsmit1974] Hoefsmit, PhD thesis (UBC 1974), the seminormal form.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SigmaOneTrace

open QOU.BraidKnot.SeminormalGeneral

variable (μ : YoungDiagram) (m : ℕ)

/-- Tableaux with the first two entries in the same row. -/
def rowCount : ℕ :=
  (Finset.univ.filter fun T : SYT μ (m + 2) => rho T.1 0 1 = 1).card

/-- Tableaux with the first two entries in the same column. -/
def colCount : ℕ :=
  (Finset.univ.filter fun T : SYT μ (m + 2) => rho T.1 0 1 = -1).card

variable {μ m}

/-- In a standard filling the first entry sits weakly above and left of every entry. -/
theorem first_le {p : Filling μ (m + 2)} (hp : IsStd μ (m + 2) p) (l : Fin (m + 2)) :
    (p 0).1.1 ≤ (p l).1.1 ∧ (p 0).1.2 ≤ (p l).1.2 := by
  have h00 : ((0 : ℕ), (0 : ℕ)) ∈ μ.cells :=
    μ.up_left_mem (Nat.zero_le _) (Nat.zero_le _) (p 0).2
  obtain ⟨k, hk⟩ := hp.1 ⟨(0, 0), h00⟩
  have hk0 : k ≤ 0 := hp.2 k 0 (by rw [hk]; exact Nat.zero_le _) (by rw [hk]; exact Nat.zero_le _)
  have : k = 0 := Fin.ext (by have := Fin.le_iff_val_le_val.mp hk0; simp at this; omega)
  subst this
  rw [hk]
  exact ⟨Nat.zero_le _, Nat.zero_le _⟩

/-- The first two entries are in the same row or the same column. -/
theorem rho_zero_one (T : SYT μ (m + 2)) : rho T.1 0 1 = 1 ∨ rho T.1 0 1 = -1 :=
  T.2.rho_of_le (by simp) (first_le T.2 1).1 (first_le T.2 1).2

/-- Swapping the first two entries never gives a standard filling. -/
theorem swap_not_std (T : SYT μ (m + 2)) : ¬IsStd μ (m + 2) (T.1 ∘ Equiv.swap 0 1) := by
  intro hs
  have h1 := first_le hs 1
  have h0 := first_le T.2 1
  simp only [Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right] at h1
  have hc : T.1 0 = T.1 1 := Subtype.ext (Prod.ext (by omega) (by omega))
  have := T.2.injective hc
  exact absurd (congrArg Fin.val this) (by simp)

variable {R : Type*} [CommRing R] (D : SeminormalData R)

/-- The `σ₁` operator `genLin D μ (m + 1) 0`, on `SYT μ (m + 2) → R`. -/
abbrev sigmaOne : Module.End R (SYT μ (m + 2) → R) := genLin D μ (m + 1) 0

/-- `σ₁` is diagonal: its value on the basis vector of `T`, read at `T`, is `a(ρ_T)`. -/
theorem sigmaOne_single_self (T : SYT μ (m + 2)) :
    sigmaOne (μ := μ) (m := m) D (Pi.single T 1) T = D.a (rho T.1 0 1) := by
  simp only [sigmaOne, genLin_apply, gen]
  have hc : (Fin.castSucc (0 : Fin (m + 1))) = (0 : Fin (m + 2)) := rfl
  have hs : (Fin.succ (0 : Fin (m + 1))) = (1 : Fin (m + 2)) := rfl
  rw [hc, hs, dif_neg (swap_not_std T)]
  simp

/-- **`tr σ₁ = Σ_T a(ρ_T)`.** -/
theorem trace_sigmaOne_eq_sum :
    LinearMap.trace R _ (sigmaOne (μ := μ) (m := m) D) =
      ∑ T : SYT μ (m + 2), D.a (rho T.1 0 1) := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R (SYT μ (m + 2)))]
  refine Finset.sum_congr rfl fun T _ => ?_
  show LinearMap.toMatrix _ _ _ T T = _
  rw [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr, sigmaOne_single_self]

/-- **`tr σ₁ = r · q − k · q⁻¹`** over any commutative ring. -/
theorem trace_sigmaOne :
    LinearMap.trace R _ (sigmaOne (μ := μ) (m := m) D) =
      (rowCount μ m : R) * D.q - (colCount μ m : R) * D.qi := by
  have ha : D.a (-1) = -D.qi := by
    have := D.a_add_neg 1 one_ne_zero
    rw [D.a_one] at this
    linear_combination this
  rw [trace_sigmaOne_eq_sum, ← Finset.sum_filter_add_sum_filter_not Finset.univ
    (fun T : SYT μ (m + 2) => rho T.1 0 1 = 1)]
  have hrow : ∀ T ∈ Finset.univ.filter (fun T : SYT μ (m + 2) => rho T.1 0 1 = 1),
      D.a (rho T.1 0 1) = D.q := by
    intro T hT
    rw [(Finset.mem_filter.mp hT).2, D.a_one]
  have hfilt : Finset.univ.filter (fun T : SYT μ (m + 2) => ¬rho T.1 0 1 = 1) =
      Finset.univ.filter (fun T : SYT μ (m + 2) => rho T.1 0 1 = -1) := by
    ext T
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    rcases rho_zero_one T with h | h <;> simp [h]
  have hcol : ∀ T ∈ Finset.univ.filter (fun T : SYT μ (m + 2) => rho T.1 0 1 = -1),
      D.a (rho T.1 0 1) = -D.qi := by
    intro T hT
    rw [(Finset.mem_filter.mp hT).2, ha]
  rw [Finset.sum_congr rfl hrow, hfilt, Finset.sum_congr rfl hcol, Finset.sum_const,
    Finset.sum_const, nsmul_eq_mul, nsmul_eq_mul, rowCount, colCount]
  ring

/-- **The single-generator character table**, division-free:
`tr σ₁ · (q² − 1) = (r q² − k) · (q − q⁻¹)`, i.e. `χ_λ(σ₁) = c_λ h` with
`c_λ = (r q² − k)/(q² − 1)` wherever `q² − 1` is invertible. -/
theorem trace_sigmaOne_mul :
    LinearMap.trace R _ (sigmaOne (μ := μ) (m := m) D) * (D.q ^ 2 - 1) =
      ((rowCount μ m : R) * D.q ^ 2 - (colCount μ m : R)) * (D.q - D.qi) := by
  rw [trace_sigmaOne]
  linear_combination ((rowCount μ m : R) - (colCount μ m : R)) * D.q * D.q_mul_qi

/-! ## Self-conjugate shapes -/

/-- Transpose a cell. -/
def tcell (hsc : μ.transpose = μ) (c : μ.cells) : μ.cells :=
  ⟨(c.1.2, c.1.1), by
    have : (c.1.2, c.1.1) ∈ μ.transpose := YoungDiagram.mem_transpose.mpr c.2
    rw [hsc] at this; exact this⟩

theorem tcell_tcell (hsc : μ.transpose = μ) (c : μ.cells) : tcell hsc (tcell hsc c) = c := rfl

theorem isStd_transpose (hsc : μ.transpose = μ) {p : Filling μ (m + 2)}
    (hp : IsStd μ (m + 2) p) : IsStd μ (m + 2) (tcell hsc ∘ p) := by
  refine ⟨fun c => ?_, fun k l h1 h2 => hp.2 k l h2 h1⟩
  obtain ⟨k, hk⟩ := hp.1 (tcell hsc c)
  exact ⟨k, by simp [Function.comp_apply, hk, tcell_tcell]⟩

/-- Transposition of a standard tableau. -/
def tsyt (hsc : μ.transpose = μ) (T : SYT μ (m + 2)) : SYT μ (m + 2) :=
  ⟨tcell hsc ∘ T.1, isStd_transpose hsc T.2⟩

theorem tsyt_tsyt (hsc : μ.transpose = μ) (T : SYT μ (m + 2)) : tsyt hsc (tsyt hsc T) = T := rfl

theorem rho_tsyt (hsc : μ.transpose = μ) (T : SYT μ (m + 2)) :
    rho (tsyt hsc T).1 0 1 = -rho T.1 0 1 := by
  simp only [tsyt, rho, cont, Function.comp_apply, tcell]
  ring

/-- **Self-conjugate shapes**: `r = k`. -/
theorem rowCount_eq_colCount (hsc : μ.transpose = μ) : rowCount μ m = colCount μ m := by
  refine Finset.card_nbij' (tsyt hsc) (tsyt hsc) ?_ ?_ (fun T _ => tsyt_tsyt hsc T)
    (fun T _ => tsyt_tsyt hsc T)
  · intro T hT
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_setOf_eq] at hT ⊢
    rw [rho_tsyt, hT]
  · intro T hT
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_setOf_eq] at hT ⊢
    rw [rho_tsyt, hT]; rfl

/-- `r + k = #SYT`. -/
theorem rowCount_add_colCount : rowCount μ m + colCount μ m = Fintype.card (SYT μ (m + 2)) := by
  rw [rowCount, colCount, ← Finset.card_union_of_disjoint, ← Finset.card_univ]
  · congr 1
    ext T
    simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and]
    exact iff_of_true (rho_zero_one T) trivial
  · rw [Finset.disjoint_filter]
    intro T _ h1 h2
    rw [h1] at h2; exact absurd h2 (by decide)

/-- **Self-conjugate shapes**: `tr σ₁ = r · (q − q⁻¹)` with `2 r = #SYT`, so
`c_λ = f^λ / 2`. -/
theorem trace_sigmaOne_selfConj (hsc : μ.transpose = μ) :
    LinearMap.trace R _ (sigmaOne (μ := μ) (m := m) D) =
        (rowCount μ m : R) * (D.q - D.qi) ∧
      2 * rowCount μ m = Fintype.card (SYT μ (m + 2)) := by
  refine ⟨?_, ?_⟩
  · rw [trace_sigmaOne, ← rowCount_eq_colCount hsc]; ring
  · rw [← rowCount_add_colCount, ← rowCount_eq_colCount hsc]; ring

end QOU.SchurWeyl.SigmaOneTrace
