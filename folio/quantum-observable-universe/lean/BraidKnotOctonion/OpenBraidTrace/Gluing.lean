import BraidKnotOctonion.OpenBraidTrace.Fan
import QOU.MassTheory.TriangulationBlochClass

/-!
# The shapes solve the equations of `RⁿL`

`BundleShapes R n`: units `w j` and `w' j = 1 - w j` for the letters `j = 0, …, n` that solve the gluing and cusp equations of
the punctured-torus bundle `RⁿL`. Each equation is a monomial in at most four letters.

`bundleShapes`: for every `n ≥ 3` the shapes of the fan solve them.

`GluingMatrix` compares these equations with the exponent arrays used elsewhere.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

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

open QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.SubstantiveFillers QOU.Archimedean.PreArchimedeanBloch

variable {R : Type*} [CommRing R]

/-- **The gluing and cusp equations of `RⁿL`.** `w j` is the shape at the letter `j`, and `w' j` is `1 - w j`. -/
structure BundleShapes (R : Type*) [CommRing R] (n : ℕ) where
  /-- The shapes. -/
  w : ℕ → Rˣ
  /-- The complementary shapes. -/
  w' : ℕ → Rˣ
  compl : ∀ j ≤ n, (w' j : R) = 1 - w j
  cusp : w 0 ^ (-2 : ℤ) * w' 0 ^ (2 : ℤ) * (w (n - 1) ^ (2 : ℤ) * w' (n - 1) ^ (-2 : ℤ)) * (w n ^ (-2 : ℤ) * w' n ^ (-2 : ℤ)) = 1
  edge_last : w 0 ^ (-1 : ℤ) * w' 0 ^ (1 : ℤ) * (w (n - 2) ^ (-1 : ℤ) * w' (n - 2) ^ (1 : ℤ)) * (w' (n - 1) ^ (-2 : ℤ) * w' n ^ (-2 : ℤ)) = 1
  edge_zero : w 1 ^ (-1 : ℤ) * w' 1 ^ (1 : ℤ) * (w n ^ (-1 : ℤ) * w' n ^ (1 : ℤ)) * w' 0 ^ (-2 : ℤ) = 1
  edge : ∀ i, i + 3 ≤ n → w i ^ (-1 : ℤ) * w' i ^ (1 : ℤ) * (w (i + 2) ^ (-1 : ℤ) * w' (i + 2) ^ (1 : ℤ)) * w' (i + 1) ^ (-2 : ℤ) = 1

/-- The class of the `n + 1` shapes. -/
noncomputable def BundleShapes.cls [Nontrivial R] [DecidableEq R] {n : ℕ} (s : BundleShapes R n) : PreBloch R := ∑ j ∈ Finset.range (n + 1), QOU.Archimedean.TriangulationBlochClass.cls (s.w j : R)

namespace FanData

variable {n : ℕ} (D : FanData R n)

/-- The letter `n` of the bundle is the first shape of the fan; the letters `0, …, n - 1` follow. -/
def pos (n j : ℕ) : ℕ := if j = n then 0 else j + 1

theorem shapes_aux (hn : 3 ≤ n) :
    (D.shape (pos n (n - 1)) = D.shape (pos n n) ∧ D.coshape (pos n (n - 1)) = D.coshape (pos n n)) ∧
    D.coshape 1 = D.coshape 0 ^ 2 * D.shape 1 ∧ D.coshape (n - 1) = D.coshape 0 ^ 2 * D.shape (n - 1) ∧
    ∀ i, i + 2 ≤ n → D.coshape i * D.coshape (i + 2) = D.coshape (i + 1) ^ 2 * (D.shape i * D.shape (i + 2)) := by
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
  exact ⟨⟨l, l'⟩, r0, r1, ed⟩

theorem pos_last : pos n n = 0 := ite_eq_left rfl

theorem pos_lt {j : ℕ} (h : j < n) : pos n j = j + 1 := ite_eq_right (by omega)

/-- **The shapes solve the gluing and cusp equations of `RⁿL`**, for every `n ≥ 3`. -/
def bundleShapes (hn : 3 ≤ n) : BundleShapes R n where
  w j := D.shape (pos n j)
  w' j := D.coshape (pos n j)
  compl j hj := by
    refine (D.one_sub_shape ?_).symm
    unfold pos; split_ifs <;> omega
  cusp := by
    obtain ⟨⟨l, l'⟩, r0, -, -⟩ := D.shapes_aux hn
    rw [l, l', pos_last, pos_lt (by omega : 0 < n), zero_add, r0]; exact grp0 _ _ _
  edge_last := by
    obtain ⟨⟨-, l'⟩, r0, r1, -⟩ := D.shapes_aux hn
    rw [l', pos_last, pos_lt (by omega : 0 < n), pos_lt (by omega : n - 2 < n), zero_add, show n - 2 + 1 = n - 1 by omega, r0, r1]
    exact grp1' _ _ _
  edge_zero := by
    rw [pos_last, pos_lt (by omega : 0 < n), pos_lt (by omega : 1 < n)]
    exact grp2 ((D.shapes_aux hn).2.2.2 0 (by omega))
  edge i hi := by
    rw [pos_lt (by omega : i < n), pos_lt (by omega : i + 1 < n), pos_lt (by omega : i + 2 < n)]
    exact grp3 ((D.shapes_aux hn).2.2.2 (i + 1) (by omega))

end FanData

end Bundle

end BraidKnotOctonion.OpenBraidTrace
