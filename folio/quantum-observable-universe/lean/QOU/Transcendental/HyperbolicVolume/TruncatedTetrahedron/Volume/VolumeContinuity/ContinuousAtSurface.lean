import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.VolumeContinuity.Defs

/-!
# The volume is continuous up to dihedral angle zero: `continuousAt_surface`

A step of `VolumeContinuity.lean`.

Archimedean step: T3 continuousAt_surface
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology TruncatedChain QOU.Archimedean.FiveTermProof

variable {x : Fin 6 → ℝ}

/-- A surface sum of continuous terms is continuous. -/
theorem continuousAt_surface {X : Type*} [TopologicalSpace X] {t : X}
    {F : Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → X → ℝ}
    (H : ∀ a b c, Tame a b c → ContinuousAt (F a b c) t) : ContinuousAt (surface F) t := by
  have h2 : ∀ {f : X → ℝ}, ContinuousAt f t → ContinuousAt (2 * f) t := fun h =>
    continuousAt_const.mul h
  have hx : ∀ a b c d e f, Tame a b c ∧ Tame a c d ∧ Tame a d e ∧ Tame a e f →
      ContinuousAt (hexagon F a b c d e f) t := fun a b c d e f h =>
    (((H _ _ _ h.1).add (H _ _ _ h.2.1)).add (H _ _ _ h.2.2.1)).add (H _ _ _ h.2.2.2)
  have hq : ∀ a b c d, Tame a b c ∧ Tame a c d → ContinuousAt (quad F a b c d) t :=
    fun a b c d h => (H _ _ _ h.1).add (H _ _ _ h.2)
  exact
    (((((((H (0, 1) (0, 2) (0, 3) (by decide)).add (H (1, 0) (1, 3) (1, 2) (by decide))).add (H
      (2, 3) (2, 0) (2, 1) (by decide))).add (H (3, 2) (3, 1) (3, 0) (by decide))).neg.sub ((((H
      (1, 0) (2, 0) (3, 0) (by decide)).add (H (0, 1) (3, 1) (2, 1) (by decide))).add (H (3, 2)
      (0, 2) (1, 2) (by decide))).add (H (2, 3) (1, 3) (0, 3) (by decide)))).add (h2 ((((hx (1,
      2) (2, 1) (2, 3) (3, 2) (3, 1) (1, 3) (by decide)).sub (hx (0, 2) (2, 0) (2, 3) (3, 2) (3,
      0) (0, 3) (by decide))).add (hx (0, 1) (1, 0) (1, 3) (3, 1) (3, 0) (0, 3) (by decide))).sub
      (hx (0, 1) (1, 0) (1, 2) (2, 1) (2, 0) (0, 2) (by decide))))).add ((((((hq (0, 2) (2, 0)
      (3, 0) (0, 3) (by decide)).sub (hq (0, 1) (1, 0) (3, 0) (0, 3) (by decide))).add (hq (0, 1)
      (1, 0) (2, 0) (0, 2) (by decide))).add (((hq (1, 3) (3, 1) (2, 1) (1, 2) (by decide)).sub
      (hq (1, 0) (0, 1) (2, 1) (1, 2) (by decide))).add (hq (1, 0) (0, 1) (3, 1) (1, 3) (by
      decide)))).add (((hq (2, 0) (0, 2) (1, 2) (2, 1) (by decide)).sub (hq (2, 3) (3, 2) (1, 2)
      (2, 1) (by decide))).add (hq (2, 3) (3, 2) (0, 2) (2, 0) (by decide)))).add (((hq (3, 1)
      (1, 3) (0, 3) (3, 0) (by decide)).sub (hq (3, 2) (2, 3) (0, 3) (3, 0) (by decide))).add (hq
      (3, 2) (2, 3) (1, 3) (3, 1) (by decide)))))

end QOU.HyperbolicVolume.TruncatedTetrahedron
