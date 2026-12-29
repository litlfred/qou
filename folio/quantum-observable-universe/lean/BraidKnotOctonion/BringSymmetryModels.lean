import BraidKnotOctonion.BringSymmetryRepresentations
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination

/-!
# What the four integer tables are

The representation of degree `4` is the action of `S₅` on vectors of coordinate sum `0` on five points, the one
of degree `5` is the same for a transitive action of `S₅` on six points, and the one of degree `6` is the exterior
square of the first.
-/

set_option backward.isDefEq.respectTransparency false

namespace QOU.BringsSurface.SymmetryGroup

open Equiv MathlibExt.CharacterInversion

section Models

variable (k : Type*) [CommRing k]

theorem base_ind {p : Perm (Fin 5) → Prop} (h1 : p 1) (hm : ∀ i g, p g → p (adj i * g)) (g : Perm (Fin 5)) : p g := by
  refine (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem 4).simple_induction_left g h1 fun g i hg => ?_
  rw [show (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem 4).simple i = adj i from
    QOU.Hecke.SymmetricCoxeter.toPerm_simple 4 i]
  exact hm i g hg

variable {k}

/-- The vector on `n + 1` points with coordinate sum `0` and given first `n` coordinates. -/
def zsum {n : ℕ} (v : Fin n → k) : Fin (n + 1) → k := Fin.snoc v (-∑ i, v i)

theorem zsum_sum {n : ℕ} (v : Fin n → k) : ∑ x, zsum v x = 0 := by
  rw [Fin.sum_univ_castSucc]; simp [zsum]

theorem zsum_unique {n : ℕ} (u : Fin (n + 1) → k) (hu : ∑ x, u x = 0) : ∃! v : Fin n → k, zsum v = u := by
  refine ⟨fun i => u i.castSucc, ?_, fun v hv => by rw [← hv]; funext i; simp [zsum]⟩
  funext x
  refine Fin.lastCases ?_ (fun i => ?_) x
  · rw [Fin.sum_univ_castSucc] at hu
    simp only [zsum, Fin.snoc_last]
    linear_combination -hu
  · simp [zsum]

/-- The integer table of `zsum`. -/
def ztab (n : ℕ) (x : Fin (n + 1)) (j : Fin n) : ℤ := if x = j.castSucc then 1 else if x = Fin.last n then -1 else 0

theorem zsum_eq {n : ℕ} (v : Fin n → k) (x : Fin (n + 1)) : zsum v x = ∑ j, (ztab n x j : k) * v j := by
  refine Fin.lastCases ?_ (fun i => ?_) x
  · simp [zsum, ztab, (Fin.castSucc_lt_last _).ne', Finset.sum_neg_distrib]
  · simp [zsum, ztab, (Fin.castSucc_lt_last _).ne]

theorem zsum_op {n : ℕ} (A : Fin n → Fin n → ℤ) (x y : Fin (n + 1)) (h : ∀ j, ∑ l, ztab n y l * A l j = ztab n x j)
    (v : Fin n → k) : zsum (op k A v) y = zsum v x := by
  rw [zsum_eq, zsum_eq]
  simp only [op_apply, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← h j, Int.cast_sum, Finset.sum_mul]
  exact Finset.sum_congr rfl fun l _ => by push_cast; ring

/-- The six points: the images of the four transpositions. -/
def sixGen : Fin 4 → Perm (Fin 6) :=
  ![swap 0 1 * swap 2 3 * swap 4 5, swap 0 2 * swap 1 4 * swap 3 5, swap 0 1 * swap 2 5 * swap 3 4, swap 0 2 * swap 1 3 * swap 4 5]

/-- **The action of `S₅` on six points.** -/
noncomputable def six : Perm (Fin 5) →* Perm (Fin 6) :=
  (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem 4).lift ⟨sixGen,
    coxeter_of sixGen (by decide +kernel) (by decide +kernel) (by decide +kernel)⟩

theorem six_adj (i : Fin 4) : six (adj i) = sixGen i := by
  have h := (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem 4).lift_apply_simple (f := sixGen)
    (coxeter_of sixGen (by decide +kernel) (by decide +kernel) (by decide +kernel)) i
  rwa [show (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem 4).simple i = adj i from
    QOU.Hecke.SymmetricCoxeter.toPerm_simple 4 i] at h

theorem six_transitive (x : Fin 6) : ∃ g, six g 0 = x := by
  have h : ∀ x : Fin 6, ∃ i j l : Fin 4, sixGen i (sixGen j (sixGen l 0)) = x ∨
      ∃ m, sixGen i (sixGen j (sixGen l (sixGen m 0))) = x := by decide +kernel
  obtain ⟨i, j, l, h | ⟨m, h⟩⟩ := h x
  · exact ⟨adj i * (adj j * adj l), by rw [map_mul, map_mul, six_adj, six_adj, six_adj]; exact h⟩
  · exact ⟨adj i * (adj j * (adj l * adj m)), by rw [map_mul, map_mul, map_mul, six_adj, six_adj, six_adj, six_adj]; exact h⟩

theorem base_zero (g : Perm (Fin 5)) : base k 0 g = 1 := by
  refine base_ind (p := fun g => base k 0 g = 1) (map_one _) (fun i g hg => ?_) g
  change base k 0 (adj i * g) = 1
  rw [map_mul, show base k 0 g = 1 from hg, mul_one, base_adj, show tab 0 i = tone 1 by revert i; decide +kernel]
  exact op_tone

theorem base_one_adj (i : Fin 4) (v : Fin 4 → k) (x : Fin 5) : zsum (n := 4) (base k 1 (adj i) v) (adj i x) = zsum v x := by
  rw [base_adj]
  refine zsum_op (n := 4) _ _ _ ?_ v
  revert i x; decide +kernel

/-- **Degree `4`**: vectors of sum `0` on the five points. -/
theorem base_one (g : Perm (Fin 5)) : ∀ (v : Fin 4 → k) (x : Fin 5), zsum (n := 4) (base k 1 g v) (g x) = zsum v x := by
  refine base_ind (p := fun g => ∀ (v : Fin 4 → k) (x : Fin 5), zsum (n := 4) (base k 1 g v) (g x) = zsum v x)
    (fun v x => by rw [map_one]; rfl) (fun i g hg v x => ?_) g
  rw [map_mul, Module.End.mul_apply, Perm.mul_apply]
  exact (base_one_adj i _ _).trans (hg v x)

theorem base_two_adj (i : Fin 4) (v : Fin 5 → k) (x : Fin 6) : zsum (n := 5) (base k 2 (adj i) v) (sixGen i x) = zsum v x := by
  rw [base_adj]
  refine zsum_op (n := 5) _ _ _ ?_ v
  revert i x; decide +kernel

/-- **Degree `5`**: vectors of sum `0` on the six points. -/
theorem base_two (g : Perm (Fin 5)) : ∀ (v : Fin 5 → k) (x : Fin 6), zsum (n := 5) (base k 2 g v) (six g x) = zsum v x := by
  refine base_ind (p := fun g => ∀ (v : Fin 5 → k) (x : Fin 6), zsum (n := 5) (base k 2 g v) (six g x) = zsum v x)
    (fun v x => by rw [map_one, map_one]; rfl) (fun i g hg v x => ?_) g
  rw [map_mul, map_mul, Module.End.mul_apply, Perm.mul_apply, six_adj]
  exact (base_two_adj i _ _).trans (hg v x)

/-- The pairs `(0,1), (0,2), (0,3), (1,2), (1,3), (2,3)`. -/
def pair : Fin 6 → Fin 4 × Fin 4 := ![(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]

/-- The wedge `v ∧ w` in the coordinates of the six pairs. -/
def wedge (v w : Fin 4 → k) : Fin 6 → k := fun a => v (pair a).1 * w (pair a).2 - v (pair a).2 * w (pair a).1

/-- The integer table of the wedge. -/
def wedgeTab (a : Fin 6) (p q : Fin 4) : ℤ :=
  (if (pair a).1 = p ∧ (pair a).2 = q then 1 else 0) - if (pair a).2 = p ∧ (pair a).1 = q then 1 else 0

theorem wedge_eq (v w : Fin 4 → k) (a : Fin 6) : wedge v w a = ∑ p, ∑ q, (wedgeTab a p q : k) * (v p * w q) := by
  simp only [wedge, wedgeTab, Int.cast_sub, sub_mul, Finset.sum_sub_distrib, ite_and, Int.cast_ite, Int.cast_one, Int.cast_zero,
    ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.sum_ite_irrel, Finset.sum_const_zero, Finset.mem_univ, if_true]

theorem tab_wedge : ∀ (i : Fin 4) (a : Fin 6) (p q : Fin 4),
    ∑ b, tab 3 i a b * wedgeTab b p q = ∑ p', ∑ q', wedgeTab a p' q' * (tab 1 i p' p * tab 1 i q' q) := by decide +kernel

theorem base_three_adj (i : Fin 4) (v w : Fin 4 → k) :
    base k 3 (adj i) (wedge v w) = wedge (base k 1 (adj i) v) (base k 1 (adj i) w) := by
  rw [base_adj, base_adj]
  funext a
  have hl : op k (tab 3 i) (wedge v w) a = ∑ p, ∑ q, ((∑ b, tab 3 i a b * wedgeTab b p q : ℤ) : k) * (v p * w q) := by
    refine (op_apply _ _ _).trans ?_
    simp only [wedge_eq, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun p _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun q _ => ?_
    rw [Int.cast_sum, Finset.sum_mul]
    exact Finset.sum_congr rfl fun b _ => by push_cast; ring
  have hr : wedge (op k (tab 1 i) v) (op k (tab 1 i) w) a =
      ∑ p, ∑ q, ((∑ p', ∑ q', wedgeTab a p' q' * (tab 1 i p' p * tab 1 i q' q) : ℤ) : k) * (v p * w q) := by
    rw [wedge_eq]
    have h : ∀ (v : Fin 4 → k) (p' : Fin 4), op k (tab 1 i) v p' = ∑ p : Fin 4, (tab 1 i p' p : k) * v p := fun v => op_apply _ _
    have e : ∀ p' q', (wedgeTab a p' q' : k) * (op k (tab 1 i) v p' * op k (tab 1 i) w q') =
        ∑ p, ∑ q, ((wedgeTab a p' q' * (tab 1 i p' p * tab 1 i q' q) : ℤ) : k) * (v p * w q) := fun p' q' => by
      rw [h, h, Finset.sum_mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun q _ => by push_cast; ring
    rw [Finset.sum_congr rfl fun p' _ => Finset.sum_congr rfl fun q' _ => e p' q']
    simp only [Int.cast_sum, Finset.sum_mul]
    rw [Finset.sum_congr rfl fun p' _ => Finset.sum_comm, Finset.sum_comm]
    refine Finset.sum_congr rfl fun p _ => ?_
    rw [Finset.sum_congr rfl fun p' _ => Finset.sum_comm, Finset.sum_comm]
  refine hl.trans (Eq.trans ?_ hr.symm)
  exact Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => by rw [tab_wedge]

/-- **Degree `6`**: the exterior square of the degree `4`. -/
theorem base_three (g : Perm (Fin 5)) : ∀ v w : Fin 4 → k, base k 3 g (wedge v w) = wedge (base k 1 g v) (base k 1 g w) := by
  refine base_ind (p := fun g => ∀ v w : Fin 4 → k, base k 3 g (wedge v w) = wedge (base k 1 g v) (base k 1 g w))
    (fun v w => by rw [map_one, map_one]; rfl) (fun i g hg v w => ?_) g
  rw [map_mul, map_mul, Module.End.mul_apply, hg]
  exact base_three_adj i _ _

end Models

end QOU.BringsSurface.SymmetryGroup
