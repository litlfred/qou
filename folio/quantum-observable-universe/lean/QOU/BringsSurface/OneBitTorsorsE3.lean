import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# E3: the chiral bits are separate torsors (two structural facts)

Audit: `docs/audits/2026-12-13-one-bit-torsors-e3.md` (issue #14203). The Kummer-class
independence of the root bit (`d² − 4`), the colour bit (`−1`) and the ruling bit (`5`) is
`MathlibExt.QuadraticClassIndependence.quadraticClasses_independent`. This file adds:

* `no_equivariant_surjective_of_fixes`: if one group element fixes every point of `α` and moves
  some point of `β`, there is no equivariant surjection `α → β`. Applied to the group generated
  by the mirror `M` (braiding `c ↦ c⁻¹`) and duality `D` (`W ↦ W*`): `D` fixes the root bit and
  moves the colour bit, `M` does the opposite (computed on `U_q(sl₃)` in the E3 probe; the mirror
  half is `BringChiralityBits.hecke_mirror`). So neither bit is an equivariant image of the
  other.
* `mirror_lift_iff`: on the image of `B₃` in `SL(2)`, the elements of `SL(2, R)` that conjugate
  `S ↦ S⁻¹` and `T ↦ T⁻¹` (lifts of the mirror) are exactly `λ • J` with `λ² = −1`. So the set of
  lifts of the mirror is, as a set with its `±1` action, the set of square roots of `−1`: the
  colour bit's torsor, not the root bit's. This sharpens `BringChiralityBits.mirror_is_J` and
  its mod-5 remark (the mirror turns inner exactly when `√−1` is chosen). The mirror therefore
  carries two different torsors: its action on the Hecke root (class `d² − 4`) and its lifts to
  `SL(2)` (class `−1`).

Generic `CommRing`, sorry-free, no empirical input.
-/

namespace QOU.BringsSurface.OneBitTorsorsE3

/-- No equivariant surjection from a set on which `γ` acts trivially onto one where it does
not. -/
theorem no_equivariant_surjective_of_fixes {Γ α β : Type*} [Monoid Γ] [MulAction Γ α]
    [MulAction Γ β] (γ : Γ) (hα : ∀ a : α, γ • a = a) (b : β) (hb : γ • b ≠ b)
    (e : α → β) (he : ∀ (g : Γ) (a : α), e (g • a) = g • e a) : ¬ Function.Surjective e := by
  intro hs
  obtain ⟨a, rfl⟩ := hs b
  exact hb (by rw [← he, hα])

variable {R : Type*} [CommRing R]

/-- The standard generators of the image of `B₃` in `SL(2)` and the mirror conjugator, over any
commutative ring (base change of the integer matrices in `BringChiralityBits`). -/
def S : Matrix (Fin 2) (Fin 2) R := !![1, 1; 0, 1]
def T : Matrix (Fin 2) (Fin 2) R := !![1, 0; -1, 1]
def Sinv : Matrix (Fin 2) (Fin 2) R := !![1, -1; 0, 1]
def Tinv : Matrix (Fin 2) (Fin 2) R := !![1, 0; 1, 1]
def J : Matrix (Fin 2) (Fin 2) R := !![1, 0; 0, -1]

/-- **Lifts of the mirror to `SL(2, R)` are the square roots of `−1`.** -/
theorem mirror_lift_iff (g : Matrix (Fin 2) (Fin 2) R) :
    (g * S = Sinv * g ∧ g * T = Tinv * g ∧ g.det = 1) ↔
      ∃ l : R, l ^ 2 = -1 ∧ g = l • J := by
  constructor
  · rintro ⟨hS, hT, hd⟩
    have h00 := congrFun (congrFun hS 0) 1
    have h10 := congrFun (congrFun hS 0) 0
    have h11 := congrFun (congrFun hS 1) 1
    have k01 := congrFun (congrFun hT 0) 0
    simp [S, Sinv, T, Tinv, Matrix.mul_apply, Fin.sum_univ_two] at h00 h10 h11 k01
    rw [Matrix.det_fin_two] at hd
    have hb : g 0 1 = 0 := k01
    have hc : g 1 0 = 0 := h10
    have he : g 1 1 = - g 0 0 := by linear_combination h00
    refine ⟨g 0 0, ?_, ?_⟩
    · rw [hb, hc, he] at hd
      linear_combination -hd
    · ext i j
      fin_cases i <;> fin_cases j <;> simp [J, hb, hc, he]
  · rintro ⟨l, hl, rfl⟩
    refine ⟨?_, ?_, ?_⟩
    · ext i j; fin_cases i <;> fin_cases j <;> simp [S, Sinv, J, Matrix.mul_apply]
    · ext i j; fin_cases i <;> fin_cases j <;> simp [T, Tinv, J, Matrix.mul_apply]
    · rw [Matrix.det_fin_two]; simp [J]; linear_combination -hl

end QOU.BringsSurface.OneBitTorsorsE3
