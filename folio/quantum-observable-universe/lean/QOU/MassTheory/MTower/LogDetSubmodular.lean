import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Data.Real.StarOrdered

/-!
# Determinant submodularity & PSD resolvent bounds (algebraic core, `0` `Real.log`)

Algebraic core (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/LogDetSubmodular.lean`
(bean `qou-mx0b`, front F15c).

1. `variational_bound`: `Y` positive definite: `2 g·x − x·Yx ≤ g·Y⁻¹g`.
2. `inv_quad_antitone`: `Y` positive definite, `H` positive semidefinite:
   `g·(Y + H)⁻¹g ≤ g·Y⁻¹g`.
3. `det_add_vecMulVec_self`: `det(Z + g gᵀ) = det Z · (1 + g·Z⁻¹g)`.
4. `det_gain_antitone`: multiplicative determinant submodularity
   `det(Y + H + ggᵀ) · det Y ≤ det(Y + ggᵀ) · det(Y + H)` (`0` `Real.log`!).
5. `gain_antitone_gen`, `group_diminishing_gen`, `sub_pairwise_gen`: submodularity of
   `DGen L X g S = L (det (X + glue g S))` for ANY monotone multiplicative-to-additive
   map `L : ℝ → ℝ` on `(0, ∞)`.

The `Real.log` instantiation (`D := DGen Real.log`, `gain_antitone`, `group_diminishing`,
`sub_pairwise`) lives in `QOU/Transcendental/MassTheory/MTower/LogDetSubmodularReal.lean`,
leaving importers `Cushion.lean` and `CushionDrives.lean` 100% untainted. No `sorry`, no axiom.
-/

set_option linter.unusedSectionVars false

namespace QOU.MassTheory.MTower.LogDetSubmodular

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

theorem quad_nonneg {Y : Matrix n n ℝ} (hY : Y.PosSemidef) (x : n → ℝ) :
    0 ≤ x ⬝ᵥ (Y *ᵥ x) := by
  simpa using hY.dotProduct_mulVec_nonneg x

theorem dot_symm {Y : Matrix n n ℝ} (hY : Y.IsHermitian) (x y : n → ℝ) :
    x ⬝ᵥ (Y *ᵥ y) = y ⬝ᵥ (Y *ᵥ x) := by
  have hT : Yᵀ = Y := by
    have h := hY.eq
    rwa [conjTranspose_eq_transpose_of_trivial] at h
  have hv : x ᵥ* Y = Y *ᵥ x := by
    conv_lhs => rw [← hT]
    exact vecMul_transpose Y x
  rw [dotProduct_mulVec, hv, dotProduct_comm]

/-- **1. Variational bound.** -/
theorem variational_bound {Y : Matrix n n ℝ} (hY : Y.PosDef) (g x : n → ℝ) :
    2 * (g ⬝ᵥ x) - x ⬝ᵥ (Y *ᵥ x) ≤ g ⬝ᵥ (Y⁻¹ *ᵥ g) := by
  set y := Y⁻¹ *ᵥ g with hy
  have hYy : Y *ᵥ y = g := by
    rw [hy, mulVec_mulVec, mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hY.det_pos.ne'),
      one_mulVec]
  have h0 := quad_nonneg hY.posSemidef (x - y)
  have hs := dot_symm hY.isHermitian x y
  rw [mulVec_sub, dotProduct_sub, sub_dotProduct, sub_dotProduct, hYy] at h0
  rw [hYy] at hs
  have e1 : y ⬝ᵥ g = g ⬝ᵥ y := dotProduct_comm _ _
  have e2 : x ⬝ᵥ g = g ⬝ᵥ x := dotProduct_comm _ _
  linarith

/-- **2. The inverse is antitone along a direction.** -/
theorem inv_quad_antitone {Y H : Matrix n n ℝ} (hY : Y.PosDef) (hH : H.PosSemidef)
    (g : n → ℝ) : g ⬝ᵥ ((Y + H)⁻¹ *ᵥ g) ≤ g ⬝ᵥ (Y⁻¹ *ᵥ g) := by
  have hYH : (Y + H).PosDef := hY.add_posSemidef hH
  set x := (Y + H)⁻¹ *ᵥ g with hx
  have hx' : (Y + H) *ᵥ x = g := by
    rw [hx, mulVec_mulVec, mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hYH.det_pos.ne'), one_mulVec]
  have key : g ⬝ᵥ x = x ⬝ᵥ ((Y + H) *ᵥ x) := by rw [hx', dotProduct_comm]
  have hv := variational_bound hY g x
  have hHx := quad_nonneg hH x
  rw [add_mulVec, dotProduct_add] at key
  linarith

/-- **3. Rank-one determinant.** -/
theorem det_add_vecMulVec_self {Z : Matrix n n ℝ} (hZ : IsUnit Z.det) (g : n → ℝ) :
    det (Z + vecMulVec g g) = det Z * (1 + g ⬝ᵥ (Z⁻¹ *ᵥ g)) := by
  rw [vecMulVec_eq Unit, det_add_replicateCol_mul_replicateRow hZ]
  congr 1
  rw [Matrix.det_unique]
  simp only [add_apply (A := _), one_apply_eq, mul_apply, replicateRow_apply, replicateCol_apply,
    dotProduct, mulVec, Finset.mul_sum, Finset.sum_mul]
  congr 1
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => ?_))
  ring

/-- **4a. Multiplicative diminishing returns (`0` `Real.log`).** -/
theorem det_gain_antitone {Y H : Matrix n n ℝ} (hY : Y.PosDef) (hH : H.PosSemidef) (g : n → ℝ) :
    det (Y + H + vecMulVec g g) * det Y ≤ det (Y + vecMulVec g g) * det (Y + H) := by
  have hYH : (Y + H).PosDef := hY.add_posSemidef hH
  have dY := hY.det_pos
  have dYH := hYH.det_pos
  rw [det_add_vecMulVec_self (isUnit_iff_ne_zero.mpr dYH.ne') g,
    det_add_vecMulVec_self (isUnit_iff_ne_zero.mpr dY.ne') g]
  have h := inv_quad_antitone hY hH g
  have hprod : 0 < det Y * det (Y + H) := mul_pos dY dYH
  nlinarith

/-- **4b. Diminishing returns for any monotone log-homomorphism `L : ℝ → ℝ`.** -/
theorem gain_antitone_gen {L : ℝ → ℝ}
    (hL_mul : ∀ a b, 0 < a → 0 < b → L (a * b) = L a + L b)
    (hL_mono : ∀ a b, 0 < a → a ≤ b → L a ≤ L b)
    {Y H : Matrix n n ℝ} (hY : Y.PosDef) (hH : H.PosSemidef) (g : n → ℝ) :
    L (det (Y + H + vecMulVec g g)) - L (det (Y + H)) ≤
      L (det (Y + vecMulVec g g)) - L (det Y) := by
  have hYH : (Y + H).PosDef := hY.add_posSemidef hH
  have dY := hY.det_pos
  have dYH := hYH.det_pos
  have q1 := quad_nonneg hY.inv.posSemidef g
  have q2 := quad_nonneg hYH.inv.posSemidef g
  rw [det_add_vecMulVec_self (isUnit_iff_ne_zero.mpr dYH.ne') g,
    det_add_vecMulVec_self (isUnit_iff_ne_zero.mpr dY.ne') g,
    hL_mul _ _ dYH (by linarith), hL_mul _ _ dY (by linarith)]
  have h := inv_quad_antitone hY hH g
  have hLm := hL_mono (1 + g ⬝ᵥ ((Y + H)⁻¹ *ᵥ g)) (1 + g ⬝ᵥ (Y⁻¹ *ᵥ g)) (by linarith) (by linarith)
  linarith

variable {E : Type*} [DecidableEq E]

/-- The glue of an edge set: `Σ_{e∈S} g_e g_eᵀ`. -/
noncomputable def glue (g : E → n → ℝ) (S : Finset E) : Matrix n n ℝ :=
  ∑ e ∈ S, vecMulVec (g e) (g e)

theorem glue_psd (g : E → n → ℝ) (S : Finset E) : (glue g S).PosSemidef := by
  unfold glue
  induction S using Finset.induction_on with
  | empty => simpa using PosSemidef.zero
  | insert a S ha ih =>
    rw [Finset.sum_insert ha]
    have h1 : (vecMulVec (g a) (g a)).PosSemidef := by
      simpa using posSemidef_vecMulVec_self_star (g a)
    exact h1.add ih

theorem glue_union (g : E → n → ℝ) {P Q : Finset E} (h : Disjoint P Q) :
    glue g (P ∪ Q) = glue g P + glue g Q := by
  unfold glue; rw [Finset.sum_union h]

theorem glue_insert (g : E → n → ℝ) {a : E} {S : Finset E} (ha : a ∉ S) :
    glue g (insert a S) = glue g S + vecMulVec (g a) (g a) := by
  unfold glue; rw [Finset.sum_insert ha, add_comm]

/-- Parameterized log-det set function `DGen L X g S = L (det (X + glue g S))`. -/
noncomputable def DGen (L : ℝ → ℝ) (X : Matrix n n ℝ) (g : E → n → ℝ) (S : Finset E) : ℝ :=
  L (det (X + glue g S))

/-- **5. Diminishing returns for a group of edges (`DGen L`).** -/
theorem group_diminishing_gen {L : ℝ → ℝ}
    (hL_mul : ∀ a b, 0 < a → 0 < b → L (a * b) = L a + L b)
    (hL_mono : ∀ a b, 0 < a → a ≤ b → L a ≤ L b)
    {X : Matrix n n ℝ} (hX : X.PosDef) (g : E → n → ℝ)
    (P Q : Finset E) (hPQ : Disjoint P Q) :
    DGen L X g (P ∪ Q) - DGen L X g Q ≤ DGen L X g P - DGen L X g ∅ := by
  induction P using Finset.induction_on with
  | empty => simp
  | insert a P ha ih =>
    have hPQ' : Disjoint P Q := Finset.disjoint_of_subset_left (Finset.subset_insert _ _) hPQ
    have haQ : a ∉ Q := Finset.disjoint_left.mp hPQ (Finset.mem_insert_self _ _)
    have haPQ : a ∉ P ∪ Q := by simp [ha, haQ]
    have step := gain_antitone_gen hL_mul hL_mono
      (hX.add_posSemidef (glue_psd g P)) (glue_psd g Q) (g a)
    have e1 : insert a P ∪ Q = insert a (P ∪ Q) := Finset.insert_union _ _ _
    have h1 : DGen L X g (insert a P ∪ Q) =
        L (det (X + glue g P + glue g Q + vecMulVec (g a) (g a))) := by
      rw [DGen, e1, glue_insert g haPQ, glue_union g hPQ']; congr 2; abel
    have h2 : DGen L X g (P ∪ Q) = L (det (X + glue g P + glue g Q)) := by
      rw [DGen, glue_union g hPQ']; congr 2; abel
    have h3 : DGen L X g (insert a P) = L (det (X + glue g P + vecMulVec (g a) (g a))) := by
      rw [DGen, glue_insert g ha]; congr 2; abel
    have h4 : DGen L X g P = L (det (X + glue g P)) := rfl
    have := ih hPQ'
    rw [h1, h2, h3, h4] at *
    linarith

/-- **6. Sub-pairwise for any positive glue (`DGen L`).** -/
theorem sub_pairwise_gen {L : ℝ → ℝ}
    (hL_mul : ∀ a b, 0 < a → 0 < b → L (a * b) = L a + L b)
    (hL_mono : ∀ a b, 0 < a → a ≤ b → L a ≤ L b)
    {ι : Type*} [DecidableEq ι] {X : Matrix n n ℝ} (hX : X.PosDef)
    (g : E → n → ℝ) (G : ι → Finset E) (pairs : Finset ι)
    (hdisj : ∀ p ∈ pairs, ∀ p' ∈ pairs, p ≠ p' → Disjoint (G p) (G p')) :
    DGen L X g (pairs.biUnion G) - DGen L X g ∅ ≤
      ∑ p ∈ pairs, (DGen L X g (G p) - DGen L X g ∅) := by
  induction pairs using Finset.induction_on with
  | empty => simp
  | insert p rest hp ih =>
    have hdisj' : ∀ a ∈ rest, ∀ b ∈ rest, a ≠ b → Disjoint (G a) (G b) := fun a ha b hb hab =>
      hdisj a (Finset.mem_insert_of_mem ha) b (Finset.mem_insert_of_mem hb) hab
    have hd : Disjoint (G p) (rest.biUnion G) := by
      rw [Finset.disjoint_biUnion_right]
      intro b hb
      exact hdisj p (Finset.mem_insert_self _ _) b (Finset.mem_insert_of_mem hb)
        (fun h => hp (h ▸ hb))
    have step := group_diminishing_gen hL_mul hL_mono hX g (G p) (rest.biUnion G) hd
    rw [Finset.biUnion_insert, Finset.sum_insert hp]
    have := ih hdisj'
    linarith

end QOU.MassTheory.MTower.LogDetSubmodular
