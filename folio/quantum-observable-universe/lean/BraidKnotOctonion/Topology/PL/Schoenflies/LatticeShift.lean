/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.SimplexBoundary

set_option autoImplicit false

/-!
# The shift by a minimum of maxima of affine functions

Each continuous piecewise-linear function to the line is a minimum of maxima of affine functions
`g x = minᵢ maxⱼ b i j x`. If each `b i j` changes slowly in the direction `w` (its linear part has a value
`> -1` at `w`), then `x ↦ x + g x • w` is a piecewise-linear homeomorphism (`latticeEquiv`).

The inverse is explicit: the number `t = g x` with `y = x + t • w` is the same minimum of maxima of the
functions `b i j y / (1 + (b i j).linear w)`. This is because the sign of `b i j (y - t • w) - t` is the sign of
`b i j y / (1 + (b i j).linear w) - t`.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]
variable {ι κ : Type*} [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ]

/-- `minᵢ maxⱼ b i j x`. -/
def lattice (b : ι → κ → E →ᵃ[𝕜] 𝕜) (x : E) : 𝕜 :=
  Finset.univ.inf' Finset.univ_nonempty fun i => Finset.univ.sup' Finset.univ_nonempty fun j => b i j x

omit [IsStrictOrderedRing 𝕜] in
/-- The value is determined by the signs of the differences. -/
lemma lattice_eq_iff (b : ι → κ → E →ᵃ[𝕜] 𝕜) (x : E) (t : 𝕜) :
    lattice b x = t ↔ (∀ i, ∃ j, t ≤ b i j x) ∧ ∃ i, ∀ j, b i j x ≤ t := by
  have h1 : t ≤ lattice b x ↔ ∀ i, ∃ j, t ≤ b i j x := by
    simp [lattice, Finset.le_inf'_iff, Finset.le_sup'_iff]
  have h2 : lattice b x ≤ t ↔ ∃ i, ∀ j, b i j x ≤ t := by
    simp [lattice, Finset.inf'_le_iff, Finset.sup'_le_iff]
  rw [← h1, ← h2]
  exact ⟨fun h => ⟨h.ge, h.le⟩, fun h => le_antisymm h.2 h.1⟩

lemma isPL_lattice (b : ι → κ → E →ᵃ[𝕜] 𝕜) : IsPL 𝕜 (lattice b) := by
  have hsup : ∀ i (s : Finset κ) (hs : s.Nonempty), IsPL 𝕜 fun x => s.sup' hs fun j => b i j x := by
    intro i s hs
    induction hs using Finset.Nonempty.cons_induction with
    | singleton a => simpa using IsPL.affine 𝕜 (b i a)
    | cons a s ha hs ih =>
      simp only [Finset.sup'_cons hs]
      exact (IsPL.affine 𝕜 (b i a)).max ih
  have hinf : ∀ (s : Finset ι) (hs : s.Nonempty), IsPL 𝕜 fun x =>
      s.inf' hs fun i => Finset.univ.sup' Finset.univ_nonempty fun j => b i j x := by
    intro s hs
    induction hs using Finset.Nonempty.cons_induction with
    | singleton a => simpa using hsup a _ Finset.univ_nonempty
    | cons a s ha hs ih =>
      simp only [Finset.inf'_cons hs]
      exact (hsup a _ Finset.univ_nonempty).min ih
  exact hinf _ _

/-- The functions of the inverse. -/
def latticeInv (b : ι → κ → E →ᵃ[𝕜] 𝕜) (w : E) (i : ι) (j : κ) : E →ᵃ[𝕜] 𝕜 :=
  (1 + (b i j).linear w)⁻¹ • b i j

variable {b : ι → κ → E →ᵃ[𝕜] 𝕜} {w : E} (hw : ∀ i j, -1 < (b i j).linear w)

include hw in
omit [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ] in
lemma latticeInv_sign (y : E) (t : 𝕜) (i : ι) (j : κ) :
    (t ≤ latticeInv b w i j y ↔ t ≤ b i j (y - t • w)) ∧
      (latticeInv b w i j y ≤ t ↔ b i j (y - t • w) ≤ t) := by
  have hp : 0 < 1 + (b i j).linear w := by linarith [hw i j]
  have e : latticeInv b w i j y = b i j y / (1 + (b i j).linear w) := by
    simp only [latticeInv, AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul, div_eq_inv_mul]
  have e' : b i j (y - t • w) = b i j y - t * (b i j).linear w := by
    have := (b i j).map_vadd y (-(t • w))
    simp only [vadd_eq_add, map_neg, map_smul, smul_eq_mul] at this
    rw [sub_eq_neg_add, this]; ring
  rw [e, e', le_div_iff₀ hp, div_le_iff₀ hp]
  constructor <;> constructor <;> intro h <;> linarith

include hw in
lemma lattice_sub (y : E) : lattice b (y - lattice (latticeInv b w) y • w) = lattice (latticeInv b w) y := by
  obtain ⟨h1, i, h2⟩ := (lattice_eq_iff (latticeInv b w) y _).1 rfl
  exact (lattice_eq_iff _ _ _).2 ⟨fun i => (h1 i).imp fun j h => (latticeInv_sign hw y _ i j).1.1 h,
    i, fun j => (latticeInv_sign hw y _ i j).2.1 (h2 j)⟩

include hw in
lemma lattice_add (x : E) : lattice (latticeInv b w) (x + lattice b x • w) = lattice b x := by
  obtain ⟨h1, i, h2⟩ := (lattice_eq_iff b x _).1 rfl
  exact (lattice_eq_iff _ _ _).2 ⟨fun i => (h1 i).imp fun j h =>
    (latticeInv_sign hw _ _ i j).1.2 (by rwa [add_sub_cancel_right]),
    i, fun j => (latticeInv_sign hw _ _ i j).2.2 (by rw [add_sub_cancel_right]; exact h2 j)⟩

/-- **The shift by a minimum of maxima is a bijection.** -/
def latticeEquiv : E ≃ E where
  toFun x := x + lattice b x • w
  invFun y := y - lattice (latticeInv b w) y • w
  left_inv x := by simp only [lattice_add hw, add_sub_cancel_right]
  right_inv y := by simp only [lattice_sub hw, sub_add_cancel]

lemma latticeEquiv_apply (x : E) : latticeEquiv hw x = x + lattice b x • w := rfl

/-- **It is a piecewise-linear homeomorphism.** -/
theorem isPLHomeo_latticeEquiv : IsPLHomeo 𝕜 (latticeEquiv hw) :=
  ⟨(IsPL.id 𝕜).add ((isPL_lattice b).smul_const w), (IsPL.id 𝕜).sub ((isPL_lattice (latticeInv b w)).smul_const w)⟩

end QOU.MathlibExt.PL
