/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.CurveTriangulation.ChamberExact

/-!
# A function on the sides without periods over the eight curves is exact

`exists_potential` writes a closed function `J` on the sides as the change of a function on the
chambers plus a combination of eight integral functions. The sums of the eight functions along the
eight curves are an integral matrix with an integral inverse (`inv_sums`), so the combination is `0`
if the sums of `J` along the eight curves are `0`.

`orb_sum`: the values of `J` around each corner add up to `0`, if `J` is the change of a function on
the corners of the chambers. -/

set_option autoImplicit false

namespace QOU.Brings.ChamberTable

open QOU.Core.AngledGluing Finset

/-- The side of exit number `j`, from the table. -/
def leave (o t : Bool) (k : Fin 4) (j : ℕ) : Fin 240 × Fin 3 := dec (ent exT 10 (num o t k) j)

theorem exit_eq : ∀ o t k, ∀ j < len t,
    (sides o).exit (turn o t k j) (enter o t k j) = leave o t k j := by decide +kernel

/-- The chamber of an exit, and the chamber behind it. -/
theorem leave_enter (o t : Bool) (k : Fin 4) {j : ℕ} (hj : j < len t) :
    (leave o t k j).1 = (enter o t k j).1 ∧
      nb (leave o t k j).2 (leave o t k j).1 = (enter o t k (j + 1)).1 := by
  have h1 : ∀ b d, ((sides o).exit b d).1 = d.1 := fun b d => by cases b <;> rfl
  constructor
  · rw [← exit_eq o t k j hj, h1]
  · rw [← enter_succ o t k j hj, ← exit_eq o t k j hj]; rfl

/-- The sums of the eight functions along the curves of the orientation `false`. -/
def sumsT : Fin 8 → Fin 8 → ℤ := ![![1, -1, -1, 1, 0, 1, 0, 0],
    ![0, -1, 0, 0, 1, 1, -1, 0],
    ![2, 0, -1, 1, 0, 0, 0, -1],
    ![1, 0, -1, 0, 1, 1, 0, 0],
    ![0, -1, -1, 1, -1, 0, 1, 0],
    ![-1, -1, 1, 0, 1, 1, -1, 0],
    ![2, 1, -1, 1, 0, -1, 0, -1],
    ![0, 0, 0, -1, 1, 1, 0, 1]]

/-- The inverse matrix. -/
def invT : Fin 8 → Fin 8 → ℤ := ![![0, 0, 1, -1, 0, 0, 0, 1],
    ![1, -1, -1, 1, -1, 0, 0, -1],
    ![0, -1, 1, -1, 0, 1, 0, 1],
    ![1, -1, -1, 0, 0, 1, 1, 0],
    ![-1, 0, 0, 0, 1, 1, 1, 1],
    ![1, -1, 0, 1, -1, 0, -1, -1],
    ![-1, -1, 1, 0, 1, 1, 0, 1],
    ![1, 0, -1, -1, 0, 0, 1, 1]]

theorem sums_A : ∀ k : Fin 4, ∀ m, ∑ j ∈ range (len false), ho m (leave false false k j).1
    (leave false false k j).2 = sumsT (k.castAdd 4) m := by decide +kernel

theorem sums_B : ∀ k : Fin 4, ∀ m, ∑ j ∈ range (len true), ho m (leave false true k j).1
    (leave false true k j).2 = sumsT (k.natAdd 4) m := by decide +kernel

theorem inv_sums : ∀ m n, ∑ l, invT m l * sumsT l n = if m = n then 1 else 0 := by decide +kernel

variable {M : Type*} [AddCommGroup M]

theorem exists_potential_of_loops (J : Fin 240 → Fin 3 → M) (hn : ∀ i f, J (nb f i) f = -J i f)
    (ho' : ∀ i f e, e ≠ f → ∑ n ∈ range (nc e), J (orb e i f n).1 (orb e i f n).2 = 0)
    (hl : ∀ t k, ∑ j ∈ range (len t), J (leave false t k j).1 (leave false t k j).2 = 0) :
    ∃ k : Fin 240 → M, ∀ i f, J i f = k (nb f i) - k i := by
  obtain ⟨k, z, h⟩ := exists_potential J hn ho'
  refine ⟨k, fun i f => ?_⟩
  -- the sums along a curve
  have h1 : ∀ t c, ∑ m, (∑ j ∈ range (len t), ho m (leave false t c j).1 (leave false t c j).2) •
      z m = 0 :=
    fun t c => by
      have h2 := hl t c
      have h3 : ∑ j ∈ range (len t),
          (k (nb (leave false t c j).2 (leave false t c j).1) - k (leave false t c j).1) = 0 := by
        have h4 : ∀ j ∈ range (len t),
            k (nb (leave false t c j).2 (leave false t c j).1) - k (leave false t c j).1 =
              k (enter false t c (j + 1)).1 - k (enter false t c j).1 := fun j hj => by
          have h5 := leave_enter false t c (mem_range.1 hj)
          rw [h5.2, h5.1]
        rw [sum_congr rfl h4, sum_range_sub fun j => k (enter false t c j).1, enter_len, sub_self]
      simp only [h, sum_add_distrib, h3, zero_add] at h2
      rw [sum_comm] at h2
      simpa only [sum_smul] using h2
  have h2 : ∀ l, ∑ m, sumsT l m • z m = 0 := fun l => by
    refine Fin.addCases (m := 4) (n := 4) (fun c => ?_) (fun c => ?_) l
    · simpa only [sums_A] using h1 false c
    · simpa only [sums_B] using h1 true c
  have hz : ∀ n, z n = 0 := fun n => by
    have h3 : ∑ l, invT n l • ∑ m, sumsT l m • z m = 0 := by
        simp only [h2, smul_zero, sum_const_zero]
    simp only [smul_sum, smul_smul] at h3
    rw [sum_comm] at h3
    simp only [← sum_smul, inv_sums, ite_smul, one_smul, zero_smul, sum_ite_eq, mem_univ,
        ite_true] at h3
    exact h3
  rw [h i f]
  simp only [hz, smul_zero, sum_const_zero, add_zero]

/-- The changes of a function on the corners add up to `0` around each corner. -/
theorem orb_sum {J : Fin 240 → Fin 3 → M} {T : Fin 240 → Fin 3 → M}
    (h : ∀ i f e, f ≠ e → T (nb f i) e = T i e + J i f) (i : Fin 240) (f e : Fin 3) (he : e ≠ f) :
    ∑ n ∈ range (nc e), J (orb e i f n).1 (orb e i f n).2 = 0 := by
  have h1 : ∀ n, (orb e i f n).2 ≠ e := fun n => by
    induction n with
    | zero => exact he.symm
    | succ n ih => exact (by decide : ∀ f e : Fin 3, f ≠ e → oth f e ≠ e) _ _ ih
  have h2 := sum_range_sub (fun n => T (orb e i f n).1 e) (nc e)
  rw [orb_nc e i f he] at h2
  have h3 : ∀ n, T (orb e i f (n + 1)).1 e - T (orb e i f n).1 e =
      J (orb e i f n).1 (orb e i f n).2 :=
    fun n => by
      show T (nb (orb e i f n).2 (orb e i f n).1) e - _ = _
      rw [h _ _ _ (h1 n), add_sub_cancel_left]
  simp only [h3] at h2
  exact h2.trans (sub_self _)

end QOU.Brings.ChamberTable
