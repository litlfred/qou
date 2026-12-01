/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.ElectricalCollisionSaddle

/-!
# Content-Block Formalisation: `prop:electrical-collision-rewrite-bridge`

Conjunction witness packaging the four parts of `prop:electrical-collision-rewrite-bridge`
from `ToricConicOpt.ElectricalCollisionSaddle` over arbitrary commutative rings and ordered fields.
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open ToricConicOpt.ElectricalCollisionSaddle

/-- **Elastic Kron invariance, Thomson bridge localization, and rebound forces from inward
compliance saturation (`prop:electrical-collision-rewrite-bridge`).** -/
theorem electrical_collision_rewrite_bridge :
    (∀ {K : Type*} [Field K] {x y z : K},
      x ≠ 0 → y ≠ 0 → z ≠ 0 → x * y + y * z + z * x ≠ 0 →
      let s := x * y + y * z + z * x
      let ga := s / y
      let gb := s / z
      let gc := s / x
      let d := ga + gb + gc
      ga * gb / d = x ∧ gb * gc / d = y ∧ gc * ga / d = z ∧
        MathlibExt.Electrical.Cited.kennellyYDelta gc ga gb = (x, y, z)) ∧
    (∀ {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
       (u : (Matrix n n R)ˣ) (W : Matrix n n R),
      Matrix.trace ((u : Matrix n n R) * W * (↑u⁻¹ : Matrix n n R)) = Matrix.trace W) ∧
    (∀ (p s : List SignedCrossing) (i j : ℕ) (b : Bool),
      writhe (p ++ [⟨i, true⟩, ⟨i, false⟩] ++ s) = writhe (p ++ s) ∧
        writhe (p ++ [⟨i, b⟩, ⟨j, b⟩, ⟨i, b⟩] ++ s) =
          writhe (p ++ [⟨j, b⟩, ⟨i, b⟩, ⟨j, b⟩] ++ s) ∧
        writhe (p ++ [⟨i, b⟩] ++ s) ≠ writhe (p ++ s)) ∧
    (∀ {V : Type*} [Fintype V] [DecidableEq V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : RingCondNet V K) {u v : V} (_huv : u ≠ v) (dc : K) (φ : V → K),
       (1 / 2 : K) * (∑ x, φ x * (perturbEdge N u v dc).lap φ x) -
           (1 / 2 : K) * (∑ x, φ x * N.lap φ x) =
         (1 / 2 : K) * dc * (φ u - φ v) ^ 2) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {ρ κ α β : K},
      0 < ρ → 0 < κ → 0 < α → 0 < β →
      (∀ {y : K}, 0 ≤ y → 0 ≤ cushionDrop α β y ∧ cushionDrop α β y < α / β) ∧
      reboundForce ρ κ α β 0 < 0 ∧
      (∀ {y : K}, 0 ≤ y → κ * α / ρ < y → 0 < reboundForce ρ κ α β y)) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {E_cm dH_int : K},
      0 < E_cm → 0 < dH_int → dH_int < E_cm →
      restitutionSq E_cm E_cm 0 = 0 ∧
        restitutionSq E_cm 0 0 = 1 ∧
        (0 < restitutionSq E_cm 0 dH_int ∧ restitutionSq E_cm 0 dH_int < 1)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro K _ x y z hx hy hz hs
    exact kennelly_star_triangle_r3_exact hx hy hz hs
  · intro R _ n _ _ u W
    exact conjugation_preserves_trace.2 u W
  · intro p s i j b
    have hw := writhe_invariant_r2_r3 p s i j b
    exact ⟨hw.1, hw.2.2.1, hw.2.2.2⟩
  · intro V _ _ K _ _ _ N u v huv dc φ
    have h1 := dirichlet_rank_one_edge_perturbation_ring N huv dc φ
    linear_combination (1 / 2 : K) * h1
  · intro K _ _ _ ρ κ α β hρ hκ hα hβ
    have hr := rebound_force_scalar_mode hρ hκ hα hβ
    exact ⟨hr.1, hr.2.1.2, hr.2.2.2⟩
  · intro K _ _ _ E_cm dH_int hE hdH_pos hdH_lt
    exact restitution_regimes_from_unitarity hE hdH_pos hdH_lt

end QOU.QuantumNetworks
