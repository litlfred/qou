/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Quaternion
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.GeodesicHermitianForm — geodesic planes of `H³` as Hermitian forms, ring-first

In upper half-space, with a point written as the quaternion `w = z + t j`, every geodesic
plane is the zero set of a function

  `F_H(w) = A · N(w) + 2 · Re(β̄ w) + D`,   `N(w) = |z|² + t²`,

for a *Hermitian form* `H = (A, β, D)` (`A, D` scalars, `β` horizontal): a hemisphere
`A ≠ 0` (centre `−β/A`) or a vertical plane `A = 0`. The two open half-spaces are
`F_H > 0` and `F_H < 0`. This is the classical correspondence between geodesic planes and
Hermitian matrices `[[A, β], [β̄, D]]` [ratcliffe] §4.4, [beardon1983] §4.

**The transformation law** (`eval_mobius`): for `g = [[a, b], [c, d]]` with horizontal
entries and `u = a w + b`, `v = c w + d`,

  `A · N(u) + 2 Re(β̄ u v̄) + D · N(v) = F_{H'}(w)`,   `H' = g* H g`,

i.e. `A' = A N(a) + 2 Re(β̄ a c̄) + D N(c)`, `β' = A ā b + ā β d + c̄ β̄ b + D c̄ d`,
`D' = A N(b) + 2 Re(β̄ b d̄) + D N(d)`. With `eval_mul_normSq`
(`F_H(u v⁻¹) · N(v) = A N(u) + 2 Re(β̄ u v̄) + D N(v)`), this says that the Möbius map
`w ↦ (a w + b)(c w + d)⁻¹` pulls `F_H` back to `F_{H'}` times the factor `N(c w + d)`.
Over an ordered ring that factor is positive, so **Möbius maps carry geodesic planes to
geodesic planes and each open half-space to an open half-space** (`sign_eval_mobius`).

Everything is over a commutative ring `R` and the quaternions `ℍ[R]`; horizontality
(`j`- and `k`-components zero) is a hypothesis. No matrix, no field, no real number.

This is the algebraic input of the face step of Poincaré's polyhedron theorem: the face of
an ideal tetrahedron is a piece of a geodesic plane, and a face pairing carries it, and the
side the tetrahedron is on, to a geodesic plane and a side.

-- Ref: [ratcliffe] §4.4 (Möbius transformations of upper half-space; spheres and planes)
-- Ref: [beardon1983] §4.1–4.3 (the Poincaré extension; Hermitian matrices and circles)
-/

namespace QOU.Core.GeodesicHermitianForm

open Quaternion

variable {R : Type*} [CommRing R]

/-- A quaternion is horizontal when its `j`- and `k`-components vanish (a complex number). -/
def Horiz (q : ℍ[R]) : Prop := q.imJ = 0 ∧ q.imK = 0

/-- A Hermitian form `[[A, β], [β̄, D]]`, with `β` a quaternion (horizontal in use). -/
structure HermForm (R : Type*) [CommRing R] where
  /-- The coefficient of `N(w)`. -/
  A : R
  /-- The off-diagonal entry. -/
  β : ℍ[R]
  /-- The constant term. -/
  D : R

namespace HermForm

/-- The function `F_H(w) = A N(w) + 2 Re(β̄ w) + D` whose zero set is the geodesic plane. -/
def eval (H : HermForm R) (w : ℍ[R]) : R :=
  H.A * normSq w + 2 * (star H.β * w).re + H.D

/-- The right-hand side of the transformation law, in the numerator and denominator
`u = a w + b`, `v = c w + d`. -/
def evalPair (H : HermForm R) (u v : ℍ[R]) : R :=
  H.A * normSq u + 2 * (star H.β * u * star v).re + H.D * normSq v

/-- The pulled-back form `g* H g` for `g = [[a, b], [c, d]]`. -/
def pull (H : HermForm R) (a b c d : ℍ[R]) : HermForm R where
  A := H.A * normSq a + 2 * (star H.β * a * star c).re + H.D * normSq c
  β := H.A • (star a * b) + star a * H.β * d + star c * star H.β * b + H.D • (star c * d)
  D := H.A * normSq b + 2 * (star H.β * b * star d).re + H.D * normSq d

/-- **`F_H(w') · N(v) = A N(u) + 2 Re(β̄ u v̄) + D N(v)` whenever `w' v = u`** — the
Möbius image `w' = u v⁻¹`, written without an inverse. -/
theorem eval_mul_normSq (H : HermForm R) {w' u v : ℍ[R]} (h : w' * v = u) :
    H.eval w' * normSq v = H.evalPair u v := by
  subst h
  have hv := self_mul_star v
  have hre : (star H.β * (w' * v) * star v).re = normSq v * (star H.β * w').re := by
    rw [← mul_assoc, mul_assoc _ v, hv]
    simp [mul_comm]
  simp only [eval, evalPair, map_mul, hre]
  ring

/-- **The transformation law.** For horizontal `a, b, c, d, β` and `w` with no
`k`-component (a point of `H³`), `A N(aw+b) + 2 Re(β̄ (aw+b) (cw+d)‾) + D N(cw+d)` is
`F_{g*Hg}(w)`. -/
theorem evalPair_mobius (H : HermForm R) {a b c d w : ℍ[R]} (ha : Horiz a) (hb : Horiz b)
    (hc : Horiz c) (hd : Horiz d) (hβ : Horiz H.β) (hw : w.imK = 0) :
    H.evalPair (a * w + b) (c * w + d) = (H.pull a b c d).eval w := by
  obtain ⟨A, β, D⟩ := H
  obtain ⟨a0, a1, a2, a3⟩ := a
  obtain ⟨b0, b1, b2, b3⟩ := b
  obtain ⟨c0, c1, c2, c3⟩ := c
  obtain ⟨d0, d1, d2, d3⟩ := d
  obtain ⟨β0, β1, β2, β3⟩ := β
  obtain ⟨w0, w1, w2, w3⟩ := w
  simp only [Horiz] at ha hb hc hd hβ
  obtain ⟨rfl, rfl⟩ := ha
  obtain ⟨rfl, rfl⟩ := hb
  obtain ⟨rfl, rfl⟩ := hc
  obtain ⟨rfl, rfl⟩ := hd
  obtain ⟨rfl, rfl⟩ := hβ
  simp only at hw
  subst hw
  simp only [evalPair, eval, pull, normSq_def', re_mul, imI_mul, imJ_mul, imK_mul, re_add,
    imI_add, imJ_add, imK_add, re_star, imI_star, imJ_star, imK_star, re_smul, imI_smul,
    imJ_smul, imK_smul, smul_eq_mul]
  ring

/-- **Möbius pull-back of a geodesic-plane form**: if `w' · (c w + d) = a w + b` (that is,
`w'` is the Möbius image of `w`), then `F_H(w') · N(c w + d) = F_{g*Hg}(w)`. -/
theorem eval_mobius (H : HermForm R) {a b c d w w' : ℍ[R]} (ha : Horiz a) (hb : Horiz b)
    (hc : Horiz c) (hd : Horiz d) (hβ : Horiz H.β) (hw : w.imK = 0)
    (h : w' * (c * w + d) = a * w + b) :
    H.eval w' * normSq (c * w + d) = (H.pull a b c d).eval w := by
  rw [eval_mul_normSq H h, evalPair_mobius H ha hb hc hd hβ hw]

/-- The pulled-back off-diagonal entry is horizontal. -/
theorem horiz_pull_β (H : HermForm R) {a b c d : ℍ[R]} (ha : Horiz a) (hb : Horiz b)
    (hc : Horiz c) (hd : Horiz d) (hβ : Horiz H.β) : Horiz (H.pull a b c d).β := by
  obtain ⟨A, β, D⟩ := H
  obtain ⟨a0, a1, a2, a3⟩ := a
  obtain ⟨b0, b1, b2, b3⟩ := b
  obtain ⟨c0, c1, c2, c3⟩ := c
  obtain ⟨d0, d1, d2, d3⟩ := d
  obtain ⟨β0, β1, β2, β3⟩ := β
  simp only [Horiz] at ha hb hc hd hβ ⊢
  obtain ⟨rfl, rfl⟩ := ha
  obtain ⟨rfl, rfl⟩ := hb
  obtain ⟨rfl, rfl⟩ := hc
  obtain ⟨rfl, rfl⟩ := hd
  obtain ⟨rfl, rfl⟩ := hβ
  constructor <;>
  simp only [pull, imJ_add, imK_add, imJ_mul, imK_mul, re_star, imI_star, imJ_star, imK_star,
    imJ_smul, imK_smul, re_mul, imI_mul, smul_eq_mul] <;> ring

section Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Möbius maps carry each open half-space of a geodesic plane to an open half-space**:
with `N(c w + d) > 0`, `F_H(w') > 0` exactly when `F_{g*Hg}(w) > 0`. -/
theorem pos_eval_mobius_iff (H : HermForm R) {a b c d w w' : ℍ[R]} (ha : Horiz a)
    (hb : Horiz b) (hc : Horiz c) (hd : Horiz d) (hβ : Horiz H.β) (hw : w.imK = 0)
    (h : w' * (c * w + d) = a * w + b) (hN : 0 < normSq (c * w + d)) :
    0 < H.eval w' ↔ 0 < (H.pull a b c d).eval w := by
  rw [← eval_mobius H ha hb hc hd hβ hw h]
  exact (mul_pos_iff_of_pos_right hN).symm

/-- The same for the negative half-space. -/
theorem neg_eval_mobius_iff (H : HermForm R) {a b c d w w' : ℍ[R]} (ha : Horiz a)
    (hb : Horiz b) (hc : Horiz c) (hd : Horiz d) (hβ : Horiz H.β) (hw : w.imK = 0)
    (h : w' * (c * w + d) = a * w + b) (hN : 0 < normSq (c * w + d)) :
    H.eval w' < 0 ↔ (H.pull a b c d).eval w < 0 := by
  rw [← eval_mobius H ha hb hc hd hβ hw h]
  constructor
  · intro h1; exact mul_neg_of_neg_of_pos h1 hN
  · intro h1; by_contra h2; push_neg at h2; exact absurd h1 (not_lt.mpr (mul_nonneg h2 hN.le))

/-- **Möbius maps carry geodesic planes to geodesic planes**: `F_H(w') = 0` exactly when
`F_{g*Hg}(w) = 0`. -/
theorem eval_mobius_eq_zero_iff (H : HermForm R) {a b c d w w' : ℍ[R]} (ha : Horiz a)
    (hb : Horiz b) (hc : Horiz c) (hd : Horiz d) (hβ : Horiz H.β) (hw : w.imK = 0)
    (h : w' * (c * w + d) = a * w + b) (hN : 0 < normSq (c * w + d)) :
    H.eval w' = 0 ↔ (H.pull a b c d).eval w = 0 := by
  rw [← eval_mobius H ha hb hc hd hβ hw h, mul_eq_zero, or_iff_left hN.ne']

end Ordered

end HermForm

end QOU.Core.GeodesicHermitianForm
