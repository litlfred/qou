/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.BostConnes.Division
import MathlibExt.BostConnes.HeckeAlgebra
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.GroupTheory.GroupAction.Quotient

/-!
# The affine group of `ℚ` and its action on `ℚ/ℤ × ℚ₊`

`AffineQ` is the group `P_ℚ⁺` of matrices `(1 b; 0 a)` with `a > 0`. It acts on `ℚ/ℤ × ℚ₊` by
`(b, a) • (β, α) = (bα + β, aα)`. The action is transitive, and the stabiliser of `(0, 1)` is the
group `P_ℤ⁺` of the matrices with `a = 1` and `b` an integer, so `ℚ/ℤ × ℚ₊` is the space of cosets
`P_ℚ⁺/P_ℤ⁺` (`cosetEquiv`). The inverse of the second coordinate is a weight for the
action.
-/

namespace BostConnes

/-- The positive rationals. -/
abbrev PosQ : Type := {q : ℚ // 0 < q}

/-- The matrix `(1 b; 0 a)` with `a > 0`. -/
@[ext] structure AffineQ where
  /-- The upper right entry. -/
  b : ℚ
  /-- The lower right entry. -/
  a : PosQ

namespace AffineQ

instance : Mul AffineQ := ⟨fun g h => ⟨h.b + g.b * h.a, g.a * h.a⟩⟩
instance : One AffineQ := ⟨⟨0, 1⟩⟩
instance : Inv AffineQ := ⟨fun g => ⟨-(g.b * (g.a⁻¹ : PosQ)), g.a⁻¹⟩⟩

theorem mul_def (g h : AffineQ) : g * h = ⟨h.b + g.b * h.a, g.a * h.a⟩ := rfl
theorem one_def : (1 : AffineQ) = ⟨0, 1⟩ := rfl
theorem inv_def (g : AffineQ) : g⁻¹ = ⟨-(g.b * (g.a⁻¹ : PosQ)), g.a⁻¹⟩ := rfl

instance : Group AffineQ where
  mul_assoc g h l := by
    simp only [mul_def, mk.injEq, mul_assoc, and_true, Positive.val_mul]
    ring
  one_mul g := by simp [mul_def, one_def]
  mul_one g := by simp [mul_def, one_def]
  inv_mul_cancel g := by
    simp only [mul_def, inv_def, one_def, mk.injEq, inv_mul_cancel, and_true]
    have : ((g.a⁻¹ : PosQ) : ℚ) * g.a = 1 := by
      rw [← Positive.val_mul, inv_mul_cancel]; rfl
    linear_combination (-g.b) * this

/-- The group `P_ℤ⁺`: `a = 1` and `b ∈ ℤ`. -/
def integral : Subgroup AffineQ where
  carrier := {g | g.a = 1 ∧ ∃ z : ℤ, g.b = z}
  mul_mem' := by
    rintro g h ⟨hg, z, hz⟩ ⟨hh, y, hy⟩
    exact ⟨by rw [mul_def, hg, hh, one_mul], y + z, by simp [mul_def, hh, hz, hy]⟩
  one_mem' := ⟨rfl, 0, by simp [one_def]⟩
  inv_mem' := by
    rintro g ⟨hg, z, hz⟩
    exact ⟨by rw [inv_def, hg, inv_one], -z, by simp [inv_def, hg, hz]⟩

end AffineQ

/-- The coset space `ℚ/ℤ × ℚ₊`. -/
abbrev CosetSpace : Type := QmodZ × PosQ

instance : MulAction AffineQ CosetSpace where
  smul g x := (((g.b * x.2 : ℚ) : QmodZ) + x.1, g.a * x.2)
  one_smul x := by
    change (((0 * x.2 : ℚ) : QmodZ) + x.1, 1 * x.2) = x
    simp
  mul_smul g h x := by
    change ((((h.b + g.b * h.a) * x.2 : ℚ) : QmodZ) + x.1, g.a * h.a * x.2) =
      (((g.b * (h.a * x.2 : PosQ) : ℚ) : QmodZ) + (((h.b * x.2 : ℚ) : QmodZ) + x.1),
        g.a * (h.a * x.2))
    refine Prod.ext ?_ (mul_assoc _ _ _)
    change (((h.b + g.b * h.a) * x.2 : ℚ) : QmodZ) + x.1 = _
    rw [← add_assoc, ← QuotientAddGroup.mk_add]
    congr 2
    rw [Positive.val_mul]
    ring

theorem smul_def (g : AffineQ) (x : CosetSpace) :
    g • x = (((g.b * x.2 : ℚ) : QmodZ) + x.1, g.a * x.2) := rfl

/-- The base point, the coset of `P_ℤ⁺`. -/
def base : CosetSpace := (0, 1)

theorem exists_smul_base (x : CosetSpace) : ∃ g : AffineQ, g • base = x := by
  obtain ⟨β, α⟩ := x
  obtain ⟨q, rfl⟩ := QuotientAddGroup.mk_surjective β
  refine ⟨⟨q, α⟩, ?_⟩
  rw [smul_def]
  refine Prod.ext ?_ (mul_one α)
  change ((q * ((1 : PosQ) : ℚ) : ℚ) : QmodZ) + 0 = (q : QmodZ)
  simp

theorem stabilizer_base : MulAction.stabilizer AffineQ base = AffineQ.integral := by
  ext g
  rw [MulAction.mem_stabilizer_iff, smul_def, base, Prod.mk.injEq, mul_one, add_zero]
  change _ ↔ g.a = 1 ∧ ∃ z : ℤ, g.b = z
  have h : ((g.b * ((1 : PosQ) : ℚ) : ℚ) : QmodZ) = 0 ↔ ∃ z : ℤ, g.b = z := by
    rw [QuotientAddGroup.eq_zero_iff]
    have h1 : g.b * ((1 : PosQ) : ℚ) = g.b := mul_one _
    rw [h1]
    exact ⟨fun ⟨z, hz⟩ => ⟨z, hz.symm⟩, fun ⟨z, hz⟩ => ⟨z, hz.symm⟩⟩
  rw [h]
  exact and_comm

/-- **`ℚ/ℤ × ℚ₊` is `P_ℚ⁺/P_ℤ⁺`**, compatibly with the action. -/
noncomputable def cosetEquiv : AffineQ ⧸ AffineQ.integral ≃ CosetSpace :=
  Equiv.ofBijective
    (Quotient.lift (fun g : AffineQ => g • base) fun g h hgh => by
      have : g⁻¹ * h ∈ MulAction.stabilizer AffineQ base := by
        rw [stabilizer_base]; exact QuotientGroup.leftRel_apply.mp hgh
      rw [MulAction.mem_stabilizer_iff, mul_smul, inv_smul_eq_iff] at this
      exact this.symm)
    ⟨by
      rintro ⟨g⟩ ⟨h⟩ hgh
      refine Quotient.sound (QuotientGroup.leftRel_apply.mpr ?_)
      rw [← stabilizer_base, MulAction.mem_stabilizer_iff, mul_smul, inv_smul_eq_iff]
      exact Eq.symm hgh,
    fun x => let ⟨g, hg⟩ := exists_smul_base x; ⟨(g : AffineQ ⧸ AffineQ.integral), hg⟩⟩

theorem cosetEquiv_smul (g : AffineQ) (c : AffineQ ⧸ AffineQ.integral) :
    cosetEquiv (g • c) = g • cosetEquiv c := by
  obtain ⟨h, rfl⟩ := QuotientGroup.mk_surjective c
  exact mul_smul g h base

/-- The inverse of the second coordinate, as a weight. -/
def wt (x : CosetSpace) : ℚ := (x.2 : ℚ)⁻¹

theorem isWeight : IsWeight AffineQ wt fun g => (g.a : ℚ)⁻¹ where
  isUnit x := (inv_ne_zero x.2.2.ne').isUnit
  smul g x := by
    rw [wt, smul_def, wt, ← mul_inv]
    exact congrArg _ (Positive.val_mul _ _)

end BostConnes
