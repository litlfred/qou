import Mathlib.Algebra.Group.Commute.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Abel

/-!
# The residues of the four-point KZ system and the infinitesimal pure-braid relations

The algebraic half of `QOU/Transcendental/BraidsAndKnots/KZ4.lean`, moved out of the
transcendental boundary by the per-theorem strangler (owner 2026-12-04, bean `qou-tnz5`).

* `Res R`: five elements `t₁₂, t₁₃, t₂₃, t₂₄, t₃₄` of a ring `R`, with `T₁₂₃ = t₁₂ + t₁₃ + t₂₃`
  and `T₂₃₄ = t₂₃ + t₂₄ + t₃₄`;
* `Res.Rel`: the six infinitesimal pure-braid (Kohno) relations
  `[t₁₂, t₃₄] = [t₁₃, t₂₄] = 0`, `[t₁₂, t₁₃ + t₂₃] = [t₂₃, t₁₂ + t₁₃] = 0`,
  `[t₂₃, t₂₄ + t₃₄] = [t₂₄, t₂₃ + t₃₄] = 0`;
* `Rel.c1` … `Rel.c5`: the five consecutive commutations of the boundary residues
  `t₁₂, T₁₂₃, t₂₃, T₂₃₄, t₃₄` (the corners of the triangle `0 < x < y < 1`).

These hold in any ring. The KZ connection built from them, and its flatness on the real
triangle, stay in `KZ4.lean`. Names are unchanged (namespace `QOU.KZ.KZ4`).

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

namespace QOU.KZ.KZ4

variable {R : Type*} [Ring R]

/-- The five residues of the four-point KZ system with poles at `0, x, y, 1`. -/
structure Res (R : Type*) where
  t12 : R
  t13 : R
  t23 : R
  t24 : R
  t34 : R

namespace Res

variable (t : Res R)

/-- `T₁₂₃ = t₁₂ + t₁₃ + t₂₃`. -/
def T123 : R := t.t12 + t.t13 + t.t23

/-- `T₂₃₄ = t₂₃ + t₂₄ + t₃₄`. -/
def T234 : R := t.t23 + t.t24 + t.t34

/-- The infinitesimal pure-braid relations needed for flatness. -/
structure Rel : Prop where
  r1 : Commute t.t12 t.t34
  r2 : Commute t.t13 t.t24
  r3 : Commute t.t12 (t.t13 + t.t23)
  r4 : Commute t.t23 (t.t12 + t.t13)
  r5 : Commute t.t23 (t.t24 + t.t34)
  r6 : Commute t.t24 (t.t23 + t.t34)

variable {t}

theorem Rel.c1 (h : t.Rel) : Commute t.t12 t.T123 := by
  unfold T123; rw [add_assoc]; exact (Commute.refl _).add_right h.r3

theorem Rel.c2 (h : t.Rel) : Commute t.T123 t.t23 := by
  unfold T123; exact h.r4.symm.add_left (Commute.refl _)

theorem Rel.c3 (h : t.Rel) : Commute t.t23 t.T234 := by
  unfold T234; rw [add_assoc]; exact (Commute.refl _).add_right h.r5

theorem Rel.c4 (h : t.Rel) : Commute t.T234 t.t34 := by
  have h5 := h.r5.eq
  have h6 := h.r6.eq
  simp only [mul_add, add_mul] at h5 h6
  unfold T234 Commute SemiconjBy
  simp only [mul_add, add_mul]
  calc t.t23 * t.t34 + t.t24 * t.t34 + t.t34 * t.t34
      = (t.t23 * t.t24 + t.t23 * t.t34) + (t.t24 * t.t23 + t.t24 * t.t34)
          - t.t23 * t.t24 - t.t24 * t.t23 + t.t34 * t.t34 := by abel
    _ = (t.t24 * t.t23 + t.t34 * t.t23) + (t.t23 * t.t24 + t.t34 * t.t24)
          - t.t23 * t.t24 - t.t24 * t.t23 + t.t34 * t.t34 := by rw [h5, h6]
    _ = _ := by abel

theorem Rel.c5 (h : t.Rel) : Commute t.t34 t.t12 := h.r1.symm

end Res

end QOU.KZ.KZ4
