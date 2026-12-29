/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.QSpiralClock

/-!
# Content-Block Formalisation: `prop:huygens-clock-q-spiral`

Packages `QOU.Core.QSpiralClock` (`0 sorry`, standard axioms, generic `[CommRing R]`):
the centre of curvature of the `q`-spiral at `p` is `a·J p`, and the similarity `a·J`
commutes with the spiral generator `A = a·I + J`, so the evolute is the same spiral.

-- Ref: [huygens1673] C. Huygens, Horologium Oscillatorium (1673), Pars III.
-- Ref: [bernoulli1692] Jac. Bernoulli, Acta Eruditorum (May 1692), 207–213.
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open QOU.Core.QSpiralClock

/-- **The `q`-spiral is its own evolute up to a similarity (`prop:huygens-clock-q-spiral`).** -/
theorem huygens_clock_q_spiral {R : Type*} [CommRing R] (a : R) (p : R × R) :
    (dot p (gen a p) = a * dot p p ∧ cross p (gen a p) = dot p p ∧
        dot (gen a p) (gen a p) = (1 + a ^ 2) * dot p p) ∧
      cross (gen a p) (gen a (gen a p)) = dot (gen a p) (gen a p) ∧
      (cross (gen a p) (gen a (gen a p)) • (sim a p - p) =
          dot (gen a p) (gen a p) • J (gen a p) ∧ sim a p = p + J (gen a p) ∧
        (IsLeftRegular (dot (gen a p) (gen a p)) → ∀ e : R × R,
          cross (gen a p) (gen a (gen a p)) • (e - p) =
            dot (gen a p) (gen a p) • J (gen a p) → e = sim a p)) ∧
      gen a (sim a p) = sim a (gen a p) ∧
      sim 0 p = 0 :=
  ⟨⟨spiral_dot a p, spiral_cross a p, spiral_speed_sq a p⟩, spiral_curvature_cross a p,
    ⟨spiral_centre_of_curvature a p, spiral_centre_eq_add_normal a p,
      fun hreg e he => spiral_centre_unique a p e hreg he⟩,
    spiral_generator_comm_similarity a p, circle_evolute_is_pole p⟩

end QOU.QuantumNetworks
