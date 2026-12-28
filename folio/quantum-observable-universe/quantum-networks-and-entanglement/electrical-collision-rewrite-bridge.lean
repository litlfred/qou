/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Electrical.ElectricalCollisionSaddle
import QOU.MassTheory.MTower.CushionDrives

/-!
# Content-Block Formalisation: `prop:electrical-collision-rewrite-bridge`

Conjunction witness packaging the four parts of `prop:electrical-collision-rewrite-bridge`
from `ToricConicOpt.ElectricalCollisionSaddle` over arbitrary commutative rings and ordered fields,
and the positive-definite port-resistance clauses of item 3 (convexity, antitonicity,
`D(3) ≤ 2 D(2)`, `D(4) ≤ 3 D(2)`, rank-one Sherman–Morrison drop, `α / β ≤ R(0)`) from
`QOU.MassTheory.MTower.Cushion` / `CushionDrives` over `ℝ`, where positive definiteness lives.
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open ToricConicOpt.ElectricalCollisionSaddle

/-- **Elastic Kron invariance, Thomson bridge localization, and rebound forces from inward
compliance saturation (`prop:electrical-collision-rewrite-bridge`).** -/
theorem electrical_collision_rewrite_bridge :
    -- Item 1, network form: eliminating the star vertex recovers the triangle conductances
    -- in the Kron-reduced terminal network.
    (∀ {V : Type*} [Fintype V] [DecidableEq V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : MathlibExt.Electrical.Network V K) (hL : N.Liouville) (hN : N.Connected)
       (u : V) (hS : (Finset.univ.erase u).Nonempty)
       {a b c : (Finset.univ.erase u : Finset V)}
       (_hab : a ≠ b) (_hbc : b ≠ c) (_hca : c ≠ a)
       {x y z : K} (_hx : 0 < x) (_hy : 0 < y) (_hz : 0 < z)
       (_hua : N.c u a = (x * y + y * z + z * x) / y)
       (_hub : N.c u b = (x * y + y * z + z * x) / z)
       (_huc : N.c u c = (x * y + y * z + z * x) / x)
       (_hother : ∀ w, w ≠ (a : V) → w ≠ b → w ≠ c → N.c u w = 0),
       (N.kron hL hS hN).c a b = N.c a b + x ∧
         (N.kron hL hS hN).c b c = N.c b c + y ∧
         (N.kron hL hS hN).c c a = N.c c a + z) ∧
    (∀ {K : Type*} [CommRing K] {x y z : K},
      IsUnit x → IsUnit y → IsUnit z → IsUnit (x * y + y * z + z * x) →
      let s := x * y + y * z + z * x
      let ga := s * Ring.inverse y
      let gb := s * Ring.inverse z
      let gc := s * Ring.inverse x
      let d := ga + gb + gc
      ga * gb * Ring.inverse d = x ∧ gb * gc * Ring.inverse d = y ∧
        gc * ga * Ring.inverse d = z ∧
        MathlibExt.Electrical.Cited.kennellyYDelta gc ga gb = (x, y, z)) ∧
    (∀ {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
       (u : (Matrix n n R)ˣ) (W : Matrix n n R),
      Matrix.trace ((u : Matrix n n R) * W * (↑u⁻¹ : Matrix n n R)) = Matrix.trace W) ∧
    (∀ (p s : List SignedCrossing) (i j : ℕ) (b : Bool),
      writhe (p ++ [⟨i, true⟩, ⟨i, false⟩] ++ s) = writhe (p ++ s) ∧
        writhe (p ++ [⟨i, b⟩, ⟨j, b⟩, ⟨i, b⟩] ++ s) =
          writhe (p ++ [⟨j, b⟩, ⟨i, b⟩, ⟨j, b⟩] ++ s) ∧
        writhe (p ++ [⟨i, b⟩] ++ s) = writhe (p ++ s) + crossingSign ⟨i, b⟩ ∧
        (crossingSign ⟨i, b⟩ = 1 ∨ crossingSign ⟨i, b⟩ = -1) ∧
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
        (0 < restitutionSq E_cm 0 dH_int ∧ restitutionSq E_cm 0 dH_int < 1)) ∧
    -- Supplementary clauses: series and signed-parallel cancellation (item 1).
    ((∀ {K : Type*} [Field K] {c : K}, (2 : K) ≠ 0 → c ≠ 0 →
        (2 * c) * (2 * c) / (2 * c + 2 * c) = c) ∧
      (∀ {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
         {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
         (N : MathlibExt.Electrical.Network V K) (_hN : N.Connected) (_hloop : ∀ x, N.c x x = 0)
         (a b : V),
         N.subdiv.effRes (Sum.inl a) (Sum.inl b) = N.effRes a b) ∧
      (∀ {V : Type*} [Fintype V] [DecidableEq V] {R : Type*} [CommRing R]
         (N : RingCondNet V R) (δ : V → V → R)
         (hδ : ∀ x y, δ x y = δ y x) (φ : V → R) (x y : V),
         (signedParallelCancel N δ hδ).current φ x y = N.current φ x y ∧
           (signedParallelCancel N δ hδ).lap φ x = N.lap φ x)) ∧
    -- Thomson localization (item 2).
    (∀ {V : Type*} [Fintype V] [DecidableEq V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : MathlibExt.Electrical.Network V K) (φ : V → K) {u v : V}, 0 < N.c u v →
       ((1 / 2 : K) * N.c u v * (φ u - φ v) ^ 2 = 0 ↔ N.current φ u v = 0) ∧
         (N.current φ u v = 0 ↔ φ u = φ v)) ∧
    -- Item 3: grazing value and strong convexity of the effective potential.
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {ρ κ α β : K},
      0 < ρ → 0 < κ → 0 < α → 0 < β →
      reboundForce ρ κ α β 0 = -(κ * α) ∧
      (∀ {y₁ y₂ : K}, 0 ≤ y₁ → 0 ≤ y₂ →
        effCollisionPotential ρ κ α β y₂ - effCollisionPotential ρ κ α β y₁ -
            reboundForce ρ κ α β y₁ * (y₂ - y₁) =
          (y₂ - y₁) ^ 2 * (ρ / 2 + κ * α * β / ((1 + β * y₁) ^ 2 * (1 + β * y₂))) ∧
        (ρ / 2) * (y₂ - y₁) ^ 2 ≤
          effCollisionPotential ρ κ α β y₂ - effCollisionPotential ρ κ α β y₁ -
            reboundForce ρ κ α β y₁ * (y₂ - y₁))) ∧
    -- Item 3: port resistance `R(y) = eᵀ(M + yC)⁻¹e` of positive-definite subnetworks.
    (∀ {n : Type*} [Fintype n] [DecidableEq n] (M C : Matrix n n ℝ) (e : n → ℝ),
      M.PosDef → C.PosSemidef →
      (∀ {y₁ y₂ t : ℝ}, 0 ≤ y₁ → 0 ≤ y₂ → 0 ≤ t → t ≤ 1 →
        QOU.MassTheory.MTower.Cushion.R M C e (t * y₁ + (1 - t) * y₂) ≤
          t * QOU.MassTheory.MTower.Cushion.R M C e y₁ +
            (1 - t) * QOU.MassTheory.MTower.Cushion.R M C e y₂) ∧
      (∀ {y₁ y₂ : ℝ}, 0 ≤ y₁ → y₁ ≤ y₂ →
        QOU.MassTheory.MTower.Cushion.R M C e y₂ ≤ QOU.MassTheory.MTower.Cushion.R M C e y₁) ∧
      (∀ {c : ℝ}, 0 ≤ c →
        QOU.MassTheory.MTower.Cushion.dropOne (QOU.MassTheory.MTower.Cushion.R M C e 0)
            (QOU.MassTheory.MTower.Cushion.R M C e (3 * c)) 3 ≤
          2 * QOU.MassTheory.MTower.Cushion.dropOne (QOU.MassTheory.MTower.Cushion.R M C e 0)
            (QOU.MassTheory.MTower.Cushion.R M C e (2 * c)) 2 ∧
        QOU.MassTheory.MTower.Cushion.dropOne (QOU.MassTheory.MTower.Cushion.R M C e 0)
            (QOU.MassTheory.MTower.Cushion.R M C e (4 * c)) 4 ≤
          3 * QOU.MassTheory.MTower.Cushion.dropOne (QOU.MassTheory.MTower.Cushion.R M C e 0)
            (QOU.MassTheory.MTower.Cushion.R M C e (2 * c)) 2)) ∧
    (∀ {n : Type*} [Fintype n] [DecidableEq n] (M : Matrix n n ℝ) (e g : n → ℝ),
      M.PosDef →
      (∀ {y : ℝ}, 0 ≤ y →
        QOU.MassTheory.MTower.Cushion.R M (Matrix.vecMulVec g g) e 0 -
            QOU.MassTheory.MTower.Cushion.R M (Matrix.vecMulVec g g) e y =
          cushionDrop ((g ⬝ᵥ (M⁻¹.mulVec e)) ^ 2) (g ⬝ᵥ (M⁻¹.mulVec g)) y) ∧
      (0 < g ⬝ᵥ (M⁻¹.mulVec g) →
        (g ⬝ᵥ (M⁻¹.mulVec e)) ^ 2 / (g ⬝ᵥ (M⁻¹.mulVec g)) ≤
          QOU.MassTheory.MTower.Cushion.R M (Matrix.vecMulVec g g) e 0)) := by
  refine ⟨fun N hL hN u hS _ _ _ hab hbc hca _ _ _ hx hy hz hua hub huc hother =>
    kron_r3_star_to_triangle_exact N hL hN u hS hab hbc hca hx hy hz hua hub huc hother, ?_⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, series_and_signed_parallel_r2_exact,
    fun N φ _ _ hc => thomson_edge_power_zero_iff_current_zero N φ hc, ?_, ?_, ?_⟩
  · intro K _ x y z hx hy hz hs
    exact kennelly_star_triangle_r3_exact hx hy hz hs
  · intro R _ n _ _ u W
    exact conjugation_preserves_trace.2 u W
  · intro p s i j b
    have hw := writhe_invariant_r2_r3 p s i j b
    refine ⟨hw.1, hw.2.2.1, ?_, ?_, hw.2.2.2⟩
    · rw [writhe_append, writhe_append, writhe_append]
      simp [writhe]
      ring
    · cases b <;> simp [crossingSign]
  · intro V _ _ K _ _ _ N u v huv dc φ
    have h1 := dirichlet_rank_one_edge_perturbation_ring N huv dc φ
    linear_combination (1 / 2 : K) * h1
  · intro K _ _ _ ρ κ α β hρ hκ hα hβ
    have hr := rebound_force_scalar_mode hρ hκ hα hβ
    exact ⟨hr.1, hr.2.1.2, hr.2.2.2⟩
  · intro K _ _ _ E_cm dH_int hE hdH_pos hdH_lt
    exact restitution_regimes_from_unitarity hE hdH_pos hdH_lt

  · intro K _ _ _ ρ κ α β hρ hκ hα hβ
    have hr := rebound_force_scalar_mode hρ hκ hα hβ
    exact ⟨hr.2.1.1, hr.2.2.1⟩
  · intro n _ _ M C e hM hC
    exact ⟨fun h₁ h₂ ht0 ht1 => QOU.MassTheory.MTower.Cushion.resolvent_convex hM hC e h₁ h₂ ht0 ht1,
      fun h₁ h₁₂ => QOU.MassTheory.MTower.Cushion.R_antitone hM hC e h₁ h₁₂,
      fun hc => QOU.MassTheory.MTower.Cushion.cushion_oneport_nogo hM hC e hc⟩
  · intro n _ _ M e g hM
    refine ⟨fun hy => ?_, fun hβ => ?_⟩
    · rw [QOU.MassTheory.MTower.Cushion.sherman_morrison_R hM e g hy, cushionDrop]
      ring
    · have hcs := QOU.MassTheory.MTower.Cushion.cauchy_schwarz_inv hM e g
      have h0 : QOU.MassTheory.MTower.Cushion.R M (Matrix.vecMulVec g g) e 0 =
          e ⬝ᵥ (M⁻¹.mulVec e) := by
        simp [QOU.MassTheory.MTower.Cushion.R]
      rw [h0, div_le_iff₀ hβ]
      exact hcs

end QOU.QuantumNetworks

