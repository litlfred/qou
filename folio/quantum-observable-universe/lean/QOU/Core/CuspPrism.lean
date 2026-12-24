/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.EdgeWedge

/-!
# QOU.Core.CuspPrism — high up, an ideal tetrahedron at `∞` is a prism

Put an ideal vertex of a tetrahedron at `∞`. The three faces through `∞` are vertical
planes (`A = 0`): their forms read `F(z + t j) = 2 Re(β̄ z) + D`, independent of the height
`t` (`eval_emb_of_A_zero`). The face opposite `∞` is a hemisphere (`A > 0`), and completing
the square,

  `A · F(z + t j) = |A z + β|² + A² t² − |β|² + A D`,

so it is positive at every point of height `t` once `A² t² > |β|² − A D`, whatever `z` is
(`hemiFace_pos_high`). Hence, above that height, the tetrahedron is exactly the vertical
prism over its base triangle: a point is in it iff its horizontal part satisfies the three
vertical-face conditions (`mem_halfSpaces_high_iff`). This is the second part of the cusp step
(milestone P3) of Poincaré's polyhedron theorem: a horoball at the cusp meets each
tetrahedron there in a prism. Ring-first over `ℝ`, no division.

-- Ref: [thurston1978] Ch. 4 (horoball neighbourhoods of a cusp); [ratcliffe] §10.4
-/

namespace QOU.Core.CuspPrism

open QOU.Core.GeodesicHermitianForm QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianMobius
open QOU.Core.EdgeWedge Quaternion

/-- A form with `A = 0` (a vertical plane) does not see the height. -/
theorem eval_emb_of_A_zero (H : HermForm ℝ) (hβ : Horiz H.β) (hA : H.A = 0) (p : Fin 3 → ℝ) :
    H.eval (emb p) = 2 * (H.β.re * p 0 + H.β.imI * p 1) + H.D := by
  rw [eval_emb_expand, hA, hβ.1]
  ring

/-- **The hemisphere face is positive high up**, uniformly in the horizontal position. -/
theorem hemiFace_pos_high (H : HermForm ℝ) (hβ : Horiz H.β) (hA : 0 < H.A) {p : Fin 3 → ℝ}
    (ht : H.β.re ^ 2 + H.β.imI ^ 2 - H.A * H.D < H.A ^ 2 * p 2 ^ 2) :
    0 < H.eval (emb p) := by
  have hsq : H.A * H.eval (emb p) = (H.A * p 0 + H.β.re) ^ 2 + (H.A * p 1 + H.β.imI) ^ 2 +
      (H.A ^ 2 * p 2 ^ 2 - (H.β.re ^ 2 + H.β.imI ^ 2 - H.A * H.D)) := by
    rw [eval_emb_expand, hβ.1]
    ring
  have hpos : 0 < H.A * H.eval (emb p) := by
    rw [hsq]
    have h1 := sq_nonneg (H.A * p 0 + H.β.re)
    have h2 := sq_nonneg (H.A * p 1 + H.β.imI)
    linarith
  exact pos_of_mul_pos_right hpos hA.le

/-- **High up, the tetrahedron is the prism over its base.** If the faces other than `a` are
vertical and face `a` is a hemisphere, then at any height `t > T ≥ 0` with
`A_a² T² > |β_a|² − A_a D_a`, a point lies in the tetrahedron iff its horizontal part
satisfies the vertical-face conditions. -/
theorem mem_halfSpaces_high_iff (H : Fin 4 → HermForm ℝ) (hβ : ∀ k, Horiz (H k).β) (a : Fin 4)
    (hA : ∀ k, k ≠ a → (H k).A = 0) (hAa : 0 < (H a).A) {T : ℝ} (hT : 0 ≤ T)
    (hTa : (H a).β.re ^ 2 + (H a).β.imI ^ 2 - (H a).A * (H a).D < (H a).A ^ 2 * T ^ 2)
    {p : Fin 3 → ℝ} (hp : T < p 2) :
    p ∈ halfSpaces H ↔ ∀ k, k ≠ a → 0 < 2 * ((H k).β.re * p 0 + (H k).β.imI * p 1) + (H k).D := by
  have hp0 : 0 < p 2 := lt_of_le_of_lt hT hp
  have hhemi : 0 < (H a).eval (emb p) := by
    refine hemiFace_pos_high _ (hβ a) hAa (lt_of_lt_of_le hTa ?_)
    have : T ^ 2 ≤ p 2 ^ 2 := pow_le_pow_left₀ hT hp.le 2
    exact mul_le_mul_of_nonneg_left this (sq_nonneg _)
  constructor
  · rintro ⟨-, hk⟩ k hka
    rw [← eval_emb_of_A_zero _ (hβ k) (hA k hka)]
    exact hk k
  · intro h
    refine ⟨hp0, fun k => ?_⟩
    by_cases hka : k = a
    · subst hka; exact hhemi
    · rw [eval_emb_of_A_zero _ (hβ k) (hA k hka)]
      exact h k hka

/-- **A tetrahedron with a vertex at `∞`**: if its face forms have boundary values positive
multiples of its side functions and it is oriented, the three faces through `∞` are vertical
(`A = 0`) and the opposite face is a hemisphere (`A > 0`). So `mem_halfSpaces_high_iff`
applies to it. -/
theorem cuspFaces_A {W : Fin 4 → ℂ × ℂ} {a : Fin 4} {μ : ℂ} (hμ : μ ≠ 0)
    (ha : W a = μ • ((1 : ℂ), (0 : ℂ))) {o : ℝ} (ho : o ≠ 0)
    (hor : QOU.Core.IdealFaceForm.orient4 W = (o : ℂ) * Complex.I)
    {H : Fin 4 → HermForm ℝ} (hβ : ∀ m, Horiz (H m).β) {c : Fin 4 → ℝ} (hc : ∀ m, 0 < c m)
    (hrel : ∀ m x, (c m : ℂ) * ((QOU.Core.IdealTetSideForms.qb (H m) x : ℝ) : ℂ) =
      QOU.Core.IdealFaceForm.side W m x) :
    (∀ k, k ≠ a → (H k).A = 0) ∧ 0 < (H a).A :=
  ⟨fun k hka => edgeFace_A (hβ k) (hc k) (hrel k) (Ne.symm hka) ha hμ,
    farFace_A_pos (hβ a) (hc a) (hrel a) hor ho ha⟩

end QOU.Core.CuspPrism
