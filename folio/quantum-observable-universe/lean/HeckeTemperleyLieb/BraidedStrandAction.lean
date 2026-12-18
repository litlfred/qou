import HeckeTemperleyLieb.BraidGroup
import HeckeTemperleyLieb.HeckeBraidedMonoidalCategory
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Endomorphism
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.FinCases

/-!
# Strand tracking for braid words: the permutation shadow and the action in any braided category

Issue #11236, survey row B3 (`docs/audits/2026-12-04-strand-tracking-and-braided-laws-literature.md`).

Joyal and Street showed that the braid category is the free braided monoidal category on one
object (`joyal1993`, Theorem 2.5). Two consequences are proved here, both by pure algebra.

1. **Which strand ends where.** `braidPerm n : BraidGroup n →* Equiv.Perm (Fin (n + 1))` sends
   `σᵢ` to the transposition of strands `i` and `i + 1`. It is the image of a braid in the
   symmetric category, and it is what "this strand lights up at that position" means for a word.
   Its kernel is the pure braid group.
2. **The three-strand action in any braided category.** For every object `X` of every braided
   monoidal category `C`, `braidAut3 X : BraidGroup 2 →* Aut (X ⊗ (X ⊗ X))` sends `σ₀` to the
   braiding of the first two factors (conjugated by the associator) and `σ₁` to the braiding of the
   last two. The braid relation is Mathlib's `BraidedCategory.yang_baxter`, which follows from the
   hexagon axioms. So a three-strand identity among braid words holds in every braided category,
   `HeckeCat R q` and the Drinfeld category included.

**Scope.** The general-`n` statement (Joyal–Street freeness) is not proved here. Only the
three-strand action is; extending to `X^{⊗(n+1)}` needs a choice of bracketing of the tensor power
and the coherence theorem.

-- Ref: [joyal1993] Theorem 2.5 (the braid category is free braided monoidal on one object)
-/

namespace QOU.HeckeTemperleyLieb.BraidedStrandAction

open CategoryTheory MonoidalCategory QOU.MathlibExt.Braid

/-! ## 1. The permutation shadow -/

/-- The transposition of adjacent strands `i` and `i + 1`, as a function of the generator. -/
def adjSwap {n : ℕ} (i : Fin n) : Equiv.Perm (Fin (n + 1)) :=
  Equiv.swap i.castSucc i.succ

theorem adjSwap_relators (n : ℕ) :
    ∀ r ∈ braidRelators n, FreeGroup.lift (adjSwap (n := n)) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
    ext x
    simp only [adjSwap, Equiv.Perm.coe_mul, Function.comp_apply, Equiv.swap_apply_def]
    split_ifs <;> simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ] at * <;> omega
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one]
    simp only [adjSwap]
    have e1 : (⟨(i : ℕ) + 1, h⟩ : Fin n).castSucc = i.succ := Fin.ext (by simp)
    rw [e1]
    set u := i.castSucc
    set v := i.succ
    set w := (⟨(i : ℕ) + 1, h⟩ : Fin n).succ
    have huv : u ≠ v := by simp [u, v, Fin.ext_iff]
    have huw : u ≠ w := by simp [u, w, Fin.ext_iff]; omega
    have hwv : w ≠ v := by simp [w, v, Fin.ext_iff]
    have hwu : w ≠ u := huw.symm
    have hL : Equiv.swap u v * Equiv.swap v w * Equiv.swap u v = Equiv.swap u w := by
      rw [Equiv.swap_comm u v, Equiv.swap_comm v w]
      exact Equiv.swap_mul_swap_mul_swap hwv hwu
    have hR : Equiv.swap v w * Equiv.swap u v * Equiv.swap v w = Equiv.swap w u :=
      Equiv.swap_mul_swap_mul_swap huv huw
    rw [hL, hR, Equiv.swap_comm]

/-- **Which strand ends where.** The image of a braid in the symmetric group on its strands. -/
def braidPerm (n : ℕ) : BraidGroup n →* Equiv.Perm (Fin (n + 1)) :=
  PresentedGroup.toGroup (adjSwap_relators n)

@[simp] theorem braidPerm_σ {n : ℕ} (i : Fin n) :
    braidPerm n (σ i) = Equiv.swap i.castSucc i.succ :=
  PresentedGroup.toGroup.of _

/-- A braid is **pure** when every strand ends where it started. -/
def IsPure {n : ℕ} (β : BraidGroup n) : Prop := braidPerm n β = 1

/-- The Borromean word `(σ₀σ₁⁻¹)³` of the corpus is a pure braid: its three strands each close up
on themselves, so its closure is a three-component link. -/
theorem borromean_isPure : IsPure ((σ (0 : Fin 2) * (σ (1 : Fin 2))⁻¹) ^ 3) := by
  unfold IsPure
  simp only [map_pow, map_mul, map_inv, braidPerm_σ]
  ext x
  fin_cases x <;> rfl

/-- A single crossing is not pure: it exchanges the two strands it involves. -/
theorem σ_not_isPure {n : ℕ} (i : Fin n) : ¬ IsPure (σ i) := by
  unfold IsPure
  rw [braidPerm_σ]
  intro h
  have := congrArg (fun e : Equiv.Perm (Fin (n + 1)) => e i.castSucc) h
  simp only [Equiv.swap_apply_left, Equiv.Perm.coe_one, id_eq] at this
  have hv := congrArg Fin.val this
  simp only [Fin.val_succ, Fin.coe_castSucc] at hv
  omega

/-! ## 2. The three-strand action in any braided monoidal category -/

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]

/-- Crossing of the first two factors of `X ⊗ (X ⊗ X)`. -/
noncomputable def cross₀ (X : C) : X ⊗ (X ⊗ X) ≅ X ⊗ (X ⊗ X) :=
  (α_ X X X).symm ≪≫ whiskerRightIso (β_ X X) X ≪≫ α_ X X X

/-- Crossing of the last two factors of `X ⊗ (X ⊗ X)`. -/
noncomputable def cross₁ (X : C) : X ⊗ (X ⊗ X) ≅ X ⊗ (X ⊗ X) :=
  whiskerLeftIso X (β_ X X)

/-- The braid relation for the two crossings, from the hexagon axioms (`yang_baxter`). -/
theorem cross_braid (X : C) :
    (cross₀ X).hom ≫ (cross₁ X).hom ≫ (cross₀ X).hom =
      (cross₁ X).hom ≫ (cross₀ X).hom ≫ (cross₁ X).hom := by
  simp only [cross₀, cross₁, Iso.trans_hom, Iso.symm_hom, whiskerRightIso_hom,
    whiskerLeftIso_hom, Category.assoc]
  exact BraidedCategory.yang_baxter X X X

/-- The generator assignment `σ₀ ↦ cross₀`, `σ₁ ↦ cross₁` into the automorphism group. -/
noncomputable def crossGen (X : C) : Fin 2 → Aut (X ⊗ (X ⊗ X))
  | 0 => .of (cross₀ X)
  | 1 => .of (cross₁ X)

theorem crossGen_relators (X : C) :
    ∀ r ∈ braidRelators 2, FreeGroup.lift (crossGen X) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · exfalso; have := j.isLt; omega
  · have hi : i = 0 := by ext; simp at h ⊢; omega
    subst hi
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one]
    show crossGen X 0 * crossGen X 1 * crossGen X 0 = crossGen X 1 * crossGen X 0 * crossGen X 1
    apply Aut.ext
    apply Iso.ext
    simp only [crossGen, Aut.mul_asIso, Iso.trans_hom, Category.assoc]
    exact cross_braid X

/-- **Three strands, any braided category.** Every braid on three strands acts on `X ⊗ (X ⊗ X)`,
for every object `X` of every braided monoidal category. -/
noncomputable def braidAut3 (X : C) : BraidGroup 2 →* Aut (X ⊗ (X ⊗ X)) :=
  PresentedGroup.toGroup (crossGen_relators X)

@[simp] theorem braidAut3_σ₀ (X : C) : braidAut3 X (σ 0) = .of (cross₀ X) :=
  PresentedGroup.toGroup.of _

@[simp] theorem braidAut3_σ₁ (X : C) : braidAut3 X (σ 1) = .of (cross₁ X) :=
  PresentedGroup.toGroup.of _

/-- The instance in the corpus's proved braided Hecke category: three Hecke strands. -/
noncomputable example (R : Type) [CommRing R] (q : Rˣ) :
    BraidGroup 2 →* Aut ((⟨1⟩ : _root_.HeckeTemperleyLieb.HeckeBraidedMonoidalCategory.HeckeCat R q) ⊗ (⟨1⟩ ⊗ ⟨1⟩)) :=
  braidAut3 _

end QOU.HeckeTemperleyLieb.BraidedStrandAction
