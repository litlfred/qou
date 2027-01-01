import BraidKnotOctonion.OpenBraidTrace.RnLClass
import QOU.MassTheory.NeumannZagierBloch

/-!
# The equations of `RⁿL` as exponent arrays

`BundleShapes.toNZSolution`: a solution of the equations in `Gluing` is a solution for the exponent arrays `raA n`, `raB n`, with
the same class. Nothing else depends on this file.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

open QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.SubstantiveFillers

theorem prod_ind {G : Type*} [CommGroup G] {n : ℕ} (w : ℕ → G) (c : ℤ) {p : ℕ} (hp : p ≤ n) :
    ∏ j : Fin (n + 1), w j ^ (c * ind p j) = w p ^ c := by
  rw [Finset.prod_eq_single (⟨p, by omega⟩ : Fin (n + 1))]
  · simp [ind]
  · intro b _ hb
    have : (b : ℕ) ≠ p := fun h => hb (Fin.ext h)
    simp [ind, this]
  · simp

/-- The rows of `RⁿL` for a sequence of shapes `w` with `w n` the letter before `w 0`. -/
theorem ra_rows {G : Type*} [CommGroup G] {n : ℕ} (hn : 3 ≤ n) (w v : ℕ → G)
    (h0 : w 0 ^ (-2 : ℤ) * v 0 ^ (2 : ℤ) * (w (n - 1) ^ (2 : ℤ) * v (n - 1) ^ (-2 : ℤ)) * (w n ^ (-2 : ℤ) * v n ^ (-2 : ℤ)) = 1)
    (h1 : w 0 ^ (-1 : ℤ) * v 0 ^ (1 : ℤ) * (w (n - 2) ^ (-1 : ℤ) * v (n - 2) ^ (1 : ℤ)) * (v (n - 1) ^ (-2 : ℤ) * v n ^ (-2 : ℤ)) = 1)
    (h2 : w 1 ^ (-1 : ℤ) * v 1 ^ (1 : ℤ) * (w n ^ (-1 : ℤ) * v n ^ (1 : ℤ)) * v 0 ^ (-2 : ℤ) = 1)
    (h3 : ∀ i, i + 3 ≤ n → w i ^ (-1 : ℤ) * v i ^ (1 : ℤ) * (w (i + 2) ^ (-1 : ℤ) * v (i + 2) ^ (1 : ℤ)) * v (i + 1) ^ (-2 : ℤ) = 1)
    (k : Fin (n + 1)) :
    ∏ j : Fin (n + 1), (w j ^ raA n k j * v j ^ raB n k j) = 1 := by
  obtain ⟨k, hk⟩ := k
  rw [Finset.prod_mul_distrib]
  rcases k with _ | _ | _ | i
  · rw [← h0]
    have e1 : ∀ j : Fin (n + 1), w j ^ raA n ⟨0, hk⟩ j = w j ^ (-2 * ind 0 j) * w j ^ (2 * ind (n - 1) j) * w j ^ (-2 * ind n j) := by
      intro j; rw [← zpow_add, ← zpow_add]; congr 1; simp [raA]; ring
    have e2 : ∀ j : Fin (n + 1), v j ^ raB n ⟨0, hk⟩ j = v j ^ (2 * ind 0 j) * v j ^ (-2 * ind (n - 1) j) * v j ^ (-2 * ind n j) := by
      intro j; rw [← zpow_add, ← zpow_add]; congr 1; simp [raB]; ring
    simp only [e1, e2, Finset.prod_mul_distrib]
    rw [prod_ind w _ (by omega), prod_ind w _ (by omega), prod_ind w _ le_rfl, prod_ind v _ (by omega), prod_ind v _ (by omega), prod_ind v _ le_rfl]
    simp only [mul_comm, mul_left_comm, mul_assoc]
  · rw [← h1]
    have e1 : ∀ j : Fin (n + 1), w j ^ raA n ⟨0 + 1, hk⟩ j = w j ^ (-1 * ind 0 j) * w j ^ (-1 * ind (n - 2) j) := by
      intro j; rw [← zpow_add]; congr 1; simp [raA]; ring
    have e2 : ∀ j : Fin (n + 1), v j ^ raB n ⟨0 + 1, hk⟩ j = v j ^ (1 * ind 0 j) * v j ^ (1 * ind (n - 2) j) * v j ^ (-2 * ind (n - 1) j) * v j ^ (-2 * ind n j) := by
      intro j; rw [← zpow_add, ← zpow_add, ← zpow_add]; congr 1; simp [raB]; ring
    simp only [e1, e2, Finset.prod_mul_distrib]
    rw [prod_ind w _ (by omega), prod_ind w _ (by omega), prod_ind v _ (by omega), prod_ind v _ (by omega), prod_ind v _ (by omega), prod_ind v _ le_rfl]
    simp only [mul_comm, mul_left_comm, mul_assoc]
  · rw [← h2]
    have e1 : ∀ j : Fin (n + 1), w j ^ raA n ⟨0 + 1 + 1, hk⟩ j = w j ^ (-1 * ind 1 j) * w j ^ (-1 * ind n j) := by
      intro j; rw [← zpow_add]; congr 1; simp [raA]; ring
    have e2 : ∀ j : Fin (n + 1), v j ^ raB n ⟨0 + 1 + 1, hk⟩ j = v j ^ (-2 * ind 0 j) * v j ^ (1 * ind 1 j) * v j ^ (1 * ind n j) := by
      intro j; rw [← zpow_add, ← zpow_add]; congr 1; simp [raB]
    simp only [e1, e2, Finset.prod_mul_distrib]
    rw [prod_ind w _ (by omega), prod_ind w _ le_rfl, prod_ind v _ (by omega), prod_ind v _ (by omega), prod_ind v _ le_rfl]
    simp only [mul_comm, mul_left_comm, mul_assoc]
  · rw [← h3 i (by omega)]
    have e1 : ∀ j : Fin (n + 1), w j ^ raA n ⟨i + 1 + 1 + 1, hk⟩ j = w j ^ (-1 * ind i j) * w j ^ (-1 * ind (i + 2) j) := by
      intro j; rw [← zpow_add]; congr 1; simp [raA]; ring
    have e2 : ∀ j : Fin (n + 1), v j ^ raB n ⟨i + 1 + 1 + 1, hk⟩ j = v j ^ (1 * ind i j) * v j ^ (-2 * ind (i + 1) j) * v j ^ (1 * ind (i + 2) j) := by
      intro j; rw [← zpow_add, ← zpow_add]; congr 1; simp [raB]; ring
    simp only [e1, e2, Finset.prod_mul_distrib]
    rw [prod_ind w _ (by omega), prod_ind w _ (by omega), prod_ind v _ (by omega), prod_ind v _ (by omega), prod_ind v _ (by omega)]
    simp only [mul_comm, mul_left_comm, mul_assoc]

namespace BundleShapes

variable {R : Type*} [CommRing R] {n : ℕ}

/-- The same solution, for the exponent arrays. -/
def toNZSolution (s : BundleShapes R n) (hn : 3 ≤ n) : NZSolution R (Fin (n + 1)) (raA n) (raB n) where
  w j := s.w j
  w' j := s.w' j
  hw' j := s.compl j (by omega)
  rows := ra_rows hn s.w s.w' s.cusp s.edge_last s.edge_zero s.edge

theorem nzClass_toNZSolution [Nontrivial R] [DecidableEq R] (s : BundleShapes R n) (hn : 3 ≤ n) :
    nzClass (s.toNZSolution hn) = s.cls := by
  have h : ∀ j : Fin (n + 1), (((s.toNZSolution hn).w j : Rˣ) : R) = s.w j := fun j => rfl
  rw [nzClass, nzSum]
  simp only [h]
  rw [Fin.sum_univ_eq_sum_range (fun j : ℕ => gen (s.w j : R))]
  exact (map_sum (QuotientAddGroup.mk' (pentagonSubgroup R)) _ _).trans rfl

end BundleShapes

end BraidKnotOctonion.OpenBraidTrace
