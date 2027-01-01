import BraidKnotOctonion.OpenBraidTrace.Fan
import QOU.MassTheory.NeumannZagierBloch
import QOU.MassTheory.TriangulationBlochClass

/-!
# The shapes solve the equations of `RⁿL`

`bundleSolution`: for every `n ≥ 3` the shapes of the fan solve the gluing and cusp equations `raA n`, `raB n` of the
punctured-torus bundle `RⁿL`.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

open QOU.Archimedean.NeumannZagierBloch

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

section Groups
variable {G : Type*} [CommGroup G]

theorem grp0 (a b c : G) : a ^ (-2 : ℤ) * (b ^ 2 * a) ^ (2 : ℤ) * (c ^ (2 : ℤ) * b ^ (-2 : ℤ)) * (c ^ (-2 : ℤ) * b ^ (-2 : ℤ)) = 1 := by
  apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_zpow, ofMul_pow, ofMul_one]; module

theorem grp1' (a c b : G) : a ^ (-1 : ℤ) * (b ^ 2 * a) ^ (1 : ℤ) * (c ^ (-1 : ℤ) * (b ^ 2 * c) ^ (1 : ℤ)) * (b ^ (-2 : ℤ) * b ^ (-2 : ℤ)) = 1 := by
  apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_zpow, ofMul_pow, ofMul_one]; module

theorem grp3 {a b c a' b' : G} (h : a' * b' = c ^ 2 * (a * b)) :
    a ^ (-1 : ℤ) * a' ^ (1 : ℤ) * (b ^ (-1 : ℤ) * b' ^ (1 : ℤ)) * c ^ (-2 : ℤ) = 1 := by
  have h := congrArg Additive.ofMul h
  apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_zpow, ofMul_pow, ofMul_one] at h ⊢
  linear_combination (norm := module) h

theorem grp2 {a b c a' b' : G} (h : b' * a' = c ^ 2 * (b * a)) :
    a ^ (-1 : ℤ) * a' ^ (1 : ℤ) * (b ^ (-1 : ℤ) * b' ^ (1 : ℤ)) * c ^ (-2 : ℤ) = 1 :=
  grp3 (by rw [mul_comm, h, mul_comm a])

end Groups

section Bundle

open QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.SubstantiveFillers QOU.Archimedean.PreArchimedeanBloch

variable {R : Type*} [CommRing R]

namespace FanData

variable {n : ℕ} (D : FanData R n)

/-- The letter `n` of the bundle is the first shape of the fan; the letters `0, …, n - 1` follow. -/
def pos (n j : ℕ) : ℕ := if j = n then 0 else j + 1

/-- **The shapes solve the gluing and cusp equations of `RⁿL`**, for every `n ≥ 3`. -/
def bundleSolution (hn : 3 ≤ n) : NZSolution R (Fin (n + 1)) (raA n) (raB n) where
  w j := D.shape (pos n j)
  w' j := D.coshape (pos n j)
  hw' j := by
    refine (D.one_sub_shape ?_).symm
    unfold pos; split_ifs <;> omega
  rows := by
    have pn : pos n n = 0 := ite_eq_left rfl
    have pl : ∀ j, j < n → pos n j = j + 1 := fun j h => ite_eq_right (by omega)
    have b0 := D.V_zero
    have b1 := D.V_one
    have b2 := D.V_two
    have bn := D.V_last
    have bn1 := D.V_last_one
    have bn2 := D.V_last_two
    have l : D.shape (pos n (n - 1)) = D.shape (pos n n) := by
      rw [pn, pl _ (by omega), show n - 1 + 1 = n by omega, D.shape_last, D.shape_zero]
    have l' : D.coshape (pos n (n - 1)) = D.coshape (pos n n) := by
      rw [pn, pl _ (by omega), show n - 1 + 1 = n by omega]
      simp only [coshape, y, zero_add, pow_succ D.T n, D.T_pow]
      rw [b0, b2, bn, bn2]; mono
    -- each row is an equality of monomials
    have ed : ∀ i, i + 2 ≤ n → D.coshape i * D.coshape (i + 2) = D.coshape (i + 1) ^ 2 * (D.shape i * D.shape (i + 2)) := by
      intro i _
      simp only [coshape, shape, y, pow_succ D.T, show i + 2 + 1 = i + 1 + 2 from rfl, show i + 1 + 1 = i + 2 from rfl]; mono
    have r0 : D.coshape 1 = D.coshape 0 ^ 2 * D.shape 1 := by
      simp only [coshape, shape, y, w, zero_add]; rw [b0, b2]; mono
    have r1 : D.coshape (n - 1) = D.coshape 0 ^ 2 * D.shape (n - 1) := by
      have hT := D.T_pow
      have e1 : n - 1 + 1 = n := by omega
      simp only [coshape, shape, y, w, zero_add, e1]; rw [b0, b2, bn, hT]; mono
    refine ra_rows hn (fun j => D.shape (pos n j)) (fun j => D.coshape (pos n j)) ?_ ?_ ?_ ?_
    · simp only [l, l', pn, pl 0 (by omega), zero_add]; rw [r0]; exact grp0 _ _ _
    · simp only [l', pn, pl 0 (by omega), pl (n - 2) (by omega), zero_add, show n - 2 + 1 = n - 1 by omega]
      rw [r0, r1]; exact grp1' _ _ _
    · simp only [pn, pl 0 (by omega), pl 1 (by omega), zero_add]; exact grp2 (ed 0 (by omega))
    · intro i hi
      rcases Nat.lt_or_ge (i + 2) n with h1 | h1
      · simp only [pl i (by omega), pl (i + 1) (by omega), pl (i + 2) h1]; exact grp3 (ed (i + 1) (by omega))
      · omega

end FanData

end Bundle

end BraidKnotOctonion.OpenBraidTrace
