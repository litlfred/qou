/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.Electrical.ConstructiveStrataClassification

/-!
# Content-Block Formalisation: `prop:electrical-network-constructive-strata`

Packages the four constructive base-ring strata of discrete electrical network theory from
`MathlibExt.Electrical.ConstructiveStrataClassification` (`0 sorry`, `0` custom axioms,
`0` `ℝ`/`ℂ` imports):

1. **Stratum 1 (`[CommRing R]` and `Rˣ`):** Kirchhoff's voltage law over `[AddCommGroup G]`,
   division-free Star–Mesh elimination `clearedStarMesh_lap`, unit-invertible Kennelly `Δ ↔ Y`
   reciprocity `kennelly_units_commRing`, and the computable Kirchhoff cofactor polynomial
   `kirchhoffTreePoly` + adjugate dipole potential `clearedPot` solving
   `N.lap (clearedPot N r a b) x = kirchhoffTreePoly N r * unitSrcRing a b x` at every vertex.
2. **Stratum 2 (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`):** doubled Green identity,
   division-free Dirichlet Cauchy–Schwarz, cleared-denominator Rayleigh monotonicity
   `d * (φ' a - φ' b) ≤ d' * (φ a - φ b)`, and cleared collision turnaround & hysteresis release.
3. **Stratum 3 (`[Field K] [LinearOrder K] [IsStrictOrderedRing K]`):** nonvanishing of
   `kirchhoffTreePoly` and exact equality `effResComp (ringNetOfNetwork N) r a b = N.effRes a b`
   between computable Cramer/adjugate effective resistance and harmonic-existence `Network.effRes`.
4. **Stratum 4 census (`discrete_electrical_needs_zero_real_completion`):** Dedekind/Archimedean
   real completion is confined to the infinite-exhaustion real-limit bridge.

-- Ref: [biggs1993] N. Biggs, Algebraic Graph Theory, 2nd ed. (1993), Ch. 4 & 6.
-- Ref: [doyle-snell1984] P. G. Doyle, J. L. Snell, Random Walks and Electric Networks (1984).
-- Ref: [weyl1923] H. Weyl, Rev. Mat. Hisp.-Amer. 5 (1923) 153–164.
-- Ref: [lyons-peres2016] R. Lyons, Y. Peres, Probability on Trees and Networks (2016), Ch. 2 & 9.
-- Ref: [kennelly1899] A. E. Kennelly, Elec. World Eng. 34 (1899) 413–414.
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open Finset MathlibExt.Electrical MathlibExt.Electrical.ConstructiveStrata

/-- **Algebraic and constructive strata of discrete electrical networks
(`prop:electrical-network-constructive-strata`).** -/
theorem electrical_network_constructive_strata.{u} :
    ((∀ {V G : Type u} [AddCommGroup G] (φ : V → G) (p : ℕ → V) (n : ℕ),
        p n = p 0 → ∑ k ∈ range n, (φ (p k) - φ (p (k + 1))) = 0) ∧
      (∀ {V R : Type u} [Fintype V] [DecidableEq V] [CommRing R]
         (c : V → V → R) (v : V) (ψ : V → R),
        degree c v * ψ v = ∑ y ∈ univ.erase v, c v y * ψ y →
        ∀ x : V,
          ∑ y ∈ univ.erase v, clearedStarMesh c v x y * (ψ x - ψ y) =
            degree c v * ∑ y, c x y * (ψ x - ψ y))) ∧
    ((∀ {R : Type u} [CommRing R] (ux uy uz us : Rˣ),
        (us : R) = (ux : R) * (uy : R) + (uy : R) * (uz : R) + (uz : R) * (ux : R) →
        ((us : R) * (↑uy⁻¹ : R) + (us : R) * (↑uz⁻¹ : R) + (us : R) * (↑ux⁻¹ : R)) *
            ((ux : R) * (uy : R) * (uz : R) * (↑us⁻¹ : R) ^ 2) = 1 ∧
          ((us : R) * (↑uy⁻¹ : R)) * ((us : R) * (↑uz⁻¹ : R)) *
            ((ux : R) * (uy : R) * (uz : R) * (↑us⁻¹ : R) ^ 2) = (ux : R)) ∧
      (∀ {V R : Type u} [Fintype V] [DecidableEq V] [CommRing R]
         (N : RingNet V R) (r a b x : V),
        N.lap (clearedPot N r a b) x = kirchhoffTreePoly N r * unitSrcRing a b x) ∧
      (∀ {V R : Type u} [Fintype V] [DecidableEq V] [CommRing R]
         (N : RingNet V R) (r : V) (u : Rˣ),
        (u : R) = kirchhoffTreePoly N r →
        ∀ a b : V,
          N.lap (fun y => (↑u⁻¹ : R) * clearedPot N r a b y) = unitSrcRing a b ∧
          ((↑u⁻¹ : R) * clearedPot N r a b a - (↑u⁻¹ : R) * clearedPot N r a b b) =
            effResUnit N r u a b)) ∧
    ((∀ {V R : Type u} [Fintype V] [DecidableEq V]
         [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
         (N N' : OrdRingNetwork V R) (φ ψ φ' : V → R) (d d' : R) (a b : V),
        2 * (∑ x, φ x * N.toRingNet.lap φ x) = ∑ x, ∑ y, N.c x y * (φ x - φ y) ^ 2 ∧
        (∑ x, ψ x * N.toRingNet.lap φ x) ^ 2 ≤
          (∑ x, φ x * N.toRingNet.lap φ x) * (∑ x, ψ x * N.toRingNet.lap ψ x) ∧
        ((∀ x y, N.c x y ≤ N'.c x y) → 0 < d → 0 < d' →
          N.toRingNet.lap φ = (fun x => d * unitSrcRing a b x) →
          N'.toRingNet.lap φ' = (fun x => d' * unitSrcRing a b x) →
          d * (φ' a - φ' b) ≤ d' * (φ a - φ b))) ∧
      (∀ {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
         {ρ κ α β κ_in κ_out D_sat : R},
        0 < κ → 0 < α → 0 ≤ β → κ_out < κ_in → 0 < D_sat →
        clearedReboundForce ρ κ α β 0 < 0 ∧
        (∀ {y : R}, 0 ≤ y → κ * α < ρ * y → 0 < clearedReboundForce ρ κ α β y) ∧
        0 < (κ_in - κ_out) * D_sat)) ∧
    ((∀ {V K : Type u} [Fintype V] [DecidableEq V]
         [Field K] [LinearOrder K] [IsStrictOrderedRing K]
         (N : Network V K),
        N.Liouville → ∀ r a b : V,
          kirchhoffTreePoly (ringNetOfNetwork N) r ≠ 0 ∧
          effResComp (ringNetOfNetwork N) r a b = N.effRes a b) ∧
      (∀ m : ElectricalModule,
        m ≠ .realLimits ↔ (electricalModuleStratum m).1 ≠ .realArchimedeanBridge)) ∧
    -- Supplementary clauses of items 1 and 2: Laplacian sum, tree polynomial on `K₂` and `K₃`,
    -- energy positivity, and harmonic constancy on connected networks.
    ((∀ {V R : Type u} [Fintype V] [DecidableEq V] [CommRing R] (N : RingNet V R) (φ : V → R),
        ∑ x, N.lap φ x = 0) ∧
      (∀ {R : Type u} [CommRing R] (c : R),
        let N : RingNet Bool R :=
          { c := fun x y => if x = y then 0 else c
            symm := fun x y => by cases x <;> cases y <;> rfl }
        kirchhoffTreePoly N false = c) ∧
      (∀ {R : Type u} [CommRing R] (x y z : R),
        let c3 : Fin 3 → Fin 3 → R
          | 0, 1 => x | 1, 0 => x
          | 1, 2 => y | 2, 1 => y
          | 0, 2 => z | 2, 0 => z
          | _, _ => 0
        let N : RingNet (Fin 3) R :=
          { c := c3
            symm := fun i j => by fin_cases i <;> fin_cases j <;> rfl }
        kirchhoffTreePoly N 2 = x * y + y * z + z * x) ∧
      (∀ {V R : Type u} [Fintype V] [DecidableEq V]
         [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
         (N : OrdRingNetwork V R) (φ : V → R),
        0 ≤ ∑ x, φ x * N.toRingNet.lap φ x ∧
        (N.Connected → N.toRingNet.lap φ = 0 → ∀ x y : V, φ x = φ y))) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, discrete_electrical_needs_zero_real_completion⟩,
    ⟨fun N φ => N.sum_lap φ, fun c => kirchhoffTreePoly_K2 c,
      fun x y z => kirchhoffTreePoly_K3_eq_kennelly_sum x y z, ?_⟩⟩
  · intro V G _ φ p n hp
    exact kvl_closed_walk_ring φ p n hp
  · intro V R _ _ _ c v ψ hψ x
    exact clearedStarMesh_lap c v ψ hψ x
  · intro R _ ux uy uz us hs
    exact kennelly_units_commRing ux uy uz us hs
  · intro V R _ _ _ N r a b x
    exact lap_clearedPot_eq_treePoly_unitSrc N r a b x
  · intro V R _ _ _ N r u hu a b
    exact effResUnit_spec N r u hu a b
  · intro V R _ _ _ _ _ N N' φ ψ φ' d d' a b
    refine ⟨N.doubledEnergy_eq_sum_sq φ, N.cauchy_schwarz_dirichlet_ordRing φ ψ, ?_⟩
    intro hc hd hd' hφ hφ'
    exact OrdRingNetwork.rayleigh_cleared_ordRing hc hd hd' hφ hφ'
  · intro R _ _ _ ρ κ α β κ_in κ_out D_sat hκ hα hβ hdrop hD
    have h := cleared_rebound_turnaround_and_hysteresis_ordRing (ρ := ρ) hκ hα hβ hdrop hD
    exact ⟨h.1.2, h.2.1, h.2.2⟩
  · intro V K _ _ _ _ _ N hL r a b
    exact ⟨kirchhoffTreePoly_ne_zero_of_liouville N hL r, effResComp_eq_effRes N hL r a b⟩
  · intro V R _ _ _ _ _ N φ
    exact ⟨N.energy_nonneg_ordRing φ, fun hN hφ x y => N.liouville_of_connected_ordRing hN φ hφ x y⟩

end QOU.QuantumNetworks

