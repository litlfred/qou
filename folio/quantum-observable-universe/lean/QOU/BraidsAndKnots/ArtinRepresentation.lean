/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.Algebra.Group.End
import Mathlib.Tactic.Group
import HeckeTemperleyLieb.BraidGroup

/-!
# The Artin representation `B_{n+1} → Aut(F_{n+1})`

`σᵢ` acts on the free group on `x₀, …, xₙ` by

    xᵢ ↦ xᵢ xᵢ₊₁ xᵢ⁻¹,   xᵢ₊₁ ↦ xᵢ,   xⱼ ↦ xⱼ (j ≠ i, i + 1),

with inverse `xᵢ ↦ xᵢ₊₁`, `xᵢ₊₁ ↦ xᵢ₊₁⁻¹ xᵢ xᵢ₊₁`. These automorphisms satisfy the braid
relations (`fwd_braid`, `fwd_far`), so they define `artinRep n : BraidGroup n →* MulAut F`
(`artinRep_σ`).

Faithfulness (Artin 1925) is bean `qou-ar3f`, and is not proved here.

-- Ref: [artin1925] E. Artin, *Theorie der Zöpfe*, Abh. Math. Sem. Hamburg 4 (1925) 47–72.
-/

namespace QOU.BraidsAndKnots.ArtinRepresentation

open FreeGroup

variable {n : ℕ}

/-- The free group on `n + 1` letters. -/
abbrev F (n : ℕ) := FreeGroup (Fin (n + 1))

/-- `x j`. -/
abbrev x (j : Fin (n + 1)) : F n := FreeGroup.of j

/-- The image of `x j` under `σᵢ`. -/
def fwdGen (i : Fin n) (j : Fin (n + 1)) : F n :=
  if j = i.castSucc then x i.castSucc * x i.succ * (x i.castSucc)⁻¹
  else if j = i.succ then x i.castSucc
  else x j

/-- The image of `x j` under `σᵢ⁻¹`. -/
def bwdGen (i : Fin n) (j : Fin (n + 1)) : F n :=
  if j = i.castSucc then x i.succ
  else if j = i.succ then (x i.succ)⁻¹ * x i.castSucc * x i.succ
  else x j

/-- `σᵢ` as an endomorphism. -/
def fwd (i : Fin n) : F n →* F n := FreeGroup.lift (fwdGen i)
/-- `σᵢ⁻¹` as an endomorphism. -/
def bwd (i : Fin n) : F n →* F n := FreeGroup.lift (bwdGen i)

theorem castSucc_ne_succ (i : Fin n) : i.castSucc ≠ i.succ := by
  intro h; have := congrArg Fin.val h; simp at this

@[simp] theorem fwd_castSucc (i : Fin n) :
    fwd i (x i.castSucc) = x i.castSucc * x i.succ * (x i.castSucc)⁻¹ := by
  simp [fwd, fwdGen]
@[simp] theorem fwd_succ (i : Fin n) : fwd i (x i.succ) = x i.castSucc := by
  simp [fwd, fwdGen, (castSucc_ne_succ i).symm]
theorem fwd_other (i : Fin n) {j : Fin (n + 1)} (h1 : j ≠ i.castSucc) (h2 : j ≠ i.succ) :
    fwd i (x j) = x j := by simp [fwd, fwdGen, h1, h2]
@[simp] theorem bwd_castSucc (i : Fin n) : bwd i (x i.castSucc) = x i.succ := by
  simp [bwd, bwdGen]
@[simp] theorem bwd_succ (i : Fin n) :
    bwd i (x i.succ) = (x i.succ)⁻¹ * x i.castSucc * x i.succ := by
  simp [bwd, bwdGen, (castSucc_ne_succ i).symm]
theorem bwd_other (i : Fin n) {j : Fin (n + 1)} (h1 : j ≠ i.castSucc) (h2 : j ≠ i.succ) :
    bwd i (x j) = x j := by simp [bwd, bwdGen, h1, h2]

theorem cases3 (i : Fin n) (j : Fin (n + 1)) :
    j = i.castSucc ∨ j = i.succ ∨ (j ≠ i.castSucc ∧ j ≠ i.succ) := by
  by_cases h1 : j = i.castSucc
  · exact Or.inl h1
  · by_cases h2 : j = i.succ
    · exact Or.inr (Or.inl h2)
    · exact Or.inr (Or.inr ⟨h1, h2⟩)

theorem bwd_fwd (i : Fin n) : (bwd i).comp (fwd i) = MonoidHom.id _ := by
  apply FreeGroup.ext_hom; intro j
  rcases cases3 i j with rfl | rfl | ⟨h1, h2⟩
  · simp; group
  · simp
  · simp [fwd_other i h1 h2, bwd_other i h1 h2]

theorem fwd_bwd (i : Fin n) : (fwd i).comp (bwd i) = MonoidHom.id _ := by
  apply FreeGroup.ext_hom; intro j
  rcases cases3 i j with rfl | rfl | ⟨h1, h2⟩
  · simp
  · simp; group
  · simp [fwd_other i h1 h2, bwd_other i h1 h2]

/-- `σᵢ` as an automorphism. -/
def aut (i : Fin n) : MulAut (F n) where
  toFun := fwd i
  invFun := bwd i
  left_inv w := by simpa using DFunLike.congr_fun (bwd_fwd i) w
  right_inv w := by simpa using DFunLike.congr_fun (fwd_bwd i) w
  map_mul' := map_mul _

@[simp] theorem aut_apply (i : Fin n) (w : F n) : aut i w = fwd i w := rfl

theorem fwd_x (i : Fin n) (k : Fin (n + 1)) : fwd i (x k) = fwdGen i k :=
  FreeGroup.lift_apply_of

theorem fwdGen_a {i : Fin n} {k : Fin (n + 1)} (h : (k : ℕ) = i) :
    fwdGen i k = x i.castSucc * x i.succ * (x i.castSucc)⁻¹ := by
  rw [fwdGen, if_pos (Fin.ext (by simpa using h))]
theorem fwdGen_b {i : Fin n} {k : Fin (n + 1)} (h : (k : ℕ) = i + 1) :
    fwdGen i k = x i.castSucc := by
  rw [fwdGen, if_neg (by intro e; rw [e] at h; simp at h), if_pos (Fin.ext (by simpa using h))]
theorem fwdGen_c {i : Fin n} {k : Fin (n + 1)} (h1 : (k : ℕ) ≠ i) (h2 : (k : ℕ) ≠ i + 1) :
    fwdGen i k = x k := by
  rw [fwdGen, if_neg (by intro e; rw [e] at h1; simp at h1),
    if_neg (by intro e; rw [e] at h2; simp at h2)]

/-- **Distant generators commute.** -/
theorem fwd_far (i j : Fin n) (h : (i : ℕ) + 1 < j) :
    (fwd i).comp (fwd j) = (fwd j).comp (fwd i) := by
  apply FreeGroup.ext_hom; intro k
  simp only [MonoidHom.comp_apply]
  by_cases k1 : (k : ℕ) = i <;> by_cases k2 : (k : ℕ) = i + 1 <;>
    by_cases k3 : (k : ℕ) = j <;> by_cases k4 : (k : ℕ) = j + 1 <;>
    simp (disch := first | omega | (simp only [Fin.coe_castSucc, Fin.val_succ]; done) | (simp only [Fin.coe_castSucc, Fin.val_succ] at *; omega))
      only [fwd_x, fwdGen_a, fwdGen_b, fwdGen_c, _root_.map_mul, _root_.map_inv] <;> (try omega)

/-- **Adjacent generators braid.** -/
theorem fwd_braid (i j : Fin n) (h : (i : ℕ) + 1 = j) :
    (fwd i).comp ((fwd j).comp (fwd i)) = (fwd j).comp ((fwd i).comp (fwd j)) := by
  apply FreeGroup.ext_hom; intro k
  have e : j.castSucc = i.succ := by ext; simp; omega
  simp only [MonoidHom.comp_apply]
  by_cases k1 : (k : ℕ) = i <;> by_cases k2 : (k : ℕ) = i + 1 <;>
    by_cases k4 : (k : ℕ) = i + 2 <;>
    simp (disch := first | omega | (simp only [Fin.coe_castSucc, Fin.val_succ]; done) | (simp only [Fin.coe_castSucc, Fin.val_succ] at *; omega))
      only [e, fwd_x, fwdGen_a, fwdGen_b, fwdGen_c, _root_.map_mul, _root_.map_inv] <;>
    (try omega) <;> group

theorem aut_far (i j : Fin n) (h : (i : ℕ) + 2 ≤ j) : aut i * aut j = aut j * aut i := by
  ext w; exact DFunLike.congr_fun (fwd_far i j (by omega)) w

theorem aut_braid (i j : Fin n) (h : (i : ℕ) + 1 = j) :
    aut i * aut j * aut i = aut j * aut i * aut j := by
  ext w; exact DFunLike.congr_fun (fwd_braid i j h) w

open QOU.MathlibExt.Braid in
theorem aut_relators : ∀ r ∈ braidRelators n, FreeGroup.lift (aut (n := n)) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, hi, rfl⟩)
  · simp only [_root_.map_mul, _root_.map_inv, FreeGroup.lift_apply_of]
    rw [aut_far i j hij]; group
  · simp only [_root_.map_mul, _root_.map_inv, FreeGroup.lift_apply_of]
    rw [aut_braid i ⟨(i : ℕ) + 1, hi⟩ rfl, mul_inv_cancel]

open QOU.MathlibExt.Braid in
/-- **The Artin representation** `B_{n+1} → Aut(F_{n+1})`. -/
def artinRep (n : ℕ) : BraidGroup n →* MulAut (F n) :=
  PresentedGroup.toGroup (aut_relators (n := n))

open QOU.MathlibExt.Braid in
@[simp] theorem artinRep_σ (i : Fin n) : artinRep n (σ i) = aut i :=
  PresentedGroup.toGroup.of _

end QOU.BraidsAndKnots.ArtinRepresentation
