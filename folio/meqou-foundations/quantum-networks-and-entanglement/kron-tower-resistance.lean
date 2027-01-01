/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.Electrical.RefinementTower
import MathlibExt.Electrical.SeriesSubdivision
import MathlibExt.Electrical.StellarTower
import MathlibExt.Electrical.Exhaustion
import MathlibExt.Electrical.RealLimits
import MathlibExt.Electrical.Harmonic

/-!
# Content-Block Formalisation: `prop:kron-tower-resistance`

One statement for the four items of the block, each discharged by the library lemma that proves
it: constancy of effective resistance up a Kron-exact tower (`effRes_tower`), existence of the
series-subdivision and stellar towers (`Level.towerExact`, `share_le_half`, `refineT_distinct`,
`refine_sidesPos`, `stellar_connected`, `stellar_loop`, `TriLevel.towerExact`), the free and wired
limits (`RF_antitone`, `RW_monotone`, `RW_le_RF_all`, `wiredLimit_isCut`, `freeLimit_isCut`,
`wiredLimit_le_freeLimit`, `wiredLimit_le_freeLimit_real`) and the finite Royden decomposition
(`royden_split`, `royden_unique`, `royden_orthogonal`, `dirichlet_principle`,
`solutions_affine`, `harmonic_eq_of_boundary`).
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open Finset MathlibExt.Electrical MathlibExt.Electrical.Network

/-- **Towers of networks (`prop:kron-tower-resistance`), items 1–4.** -/
theorem kron_tower_resistance_full :
    -- Item 1: effective resistance is constant along a Kron-exact tower.
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {T : KronTower K} (X : T.Exact) (a b : T.V 0) (n : ℕ),
      (T.net n).effRes (X.ι n a) (X.ι n b) = (T.net 0).effRes a b) ∧
    -- Item 2: repeated series subdivision is a Kron-exact tower ...
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] (L : Level K),
      Nonempty L.tower.Exact) ∧
    -- ... and so is the stellar refinement with the share rule, which moves at most half of
    -- each side and returns a level satisfying the same hypotheses.
    (∀ {V : Type*} [Fintype V] [DecidableEq V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) (T : Finset (V × V × V)),
      (∀ a b, a ≠ b → share T (N.wRule T) a b ≤ N.c a b / 2) ∧
      ((∀ t ∈ T, Distinct3 t) → ∀ s ∈ refineT T, Distinct3 s) ∧
      ∀ (hs : N.SidesPos T),
        ((∀ t ∈ T, Distinct3 t) →
          (N.stellar T (N.wRule T) (N.wRule_pos T hs) (N.fit T)).SidesPos (refineT T)) ∧
        (N.Connected → (N.stellar T (N.wRule T) (N.wRule_pos T hs) (N.fit T)).Connected) ∧
        ∀ u, (N.stellar T (N.wRule T) (N.wRule_pos T hs) (N.fit T)).c u u = 0) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] (L : TriLevel K),
      Nonempty L.tower.Exact) ∧
    -- Item 3: free and wired limits.
    (∀ {W : Type*} [DecidableEq W] {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {G : InfNetwork W K} (E : Exhaustion G) {a b : W} (ha : a ∈ E.F 0) (hb : b ∈ E.F 0),
      (∀ n, (E.free n).Liouville) → (∀ n, (E.wired n).Liouville) →
        Antitone (E.RF ha hb) ∧ Monotone (E.RW ha hb) ∧ ∀ n m, E.RW ha hb n ≤ E.RF ha hb m) ∧
    (∀ {W : Type*} [DecidableEq W] {G : InfNetwork W ℚ} (E : Exhaustion G)
       {a b : W} (ha : a ∈ E.F 0) (hb : b ∈ E.F 0),
      (∀ n, (E.free n).Liouville) → (∀ n, (E.wired n).Liouville) →
        IsCut (E.wiredLimit ha hb) ∧ IsCut (E.freeLimit ha hb) ∧
          E.wiredLimit ha hb ⊆ E.freeLimit ha hb ∧
          (⨆ n, (E.RW ha hb n : ℝ)) ≤ ⨅ n, (E.RF ha hb n : ℝ)) ∧
    -- Item 4: the finite Royden decomposition and the Dirichlet principle.
    (∀ {V : Type*} [Fintype V] [DecidableEq V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) {S : Finset V} (hL : N.Liouville) (hS : S.Nonempty),
      (∀ φ : V → K, φ = (φ - N.hext hL hS φ) + N.hext hL hS φ ∧
          (∀ x ∈ S, (φ - N.hext hL hS φ) x = 0) ∧ N.HarmonicOff S (N.hext hL hS φ)) ∧
      (∀ {φ φ₀ h : V → K}, φ = φ₀ + h → (∀ x ∈ S, φ₀ x = 0) → N.HarmonicOff S h →
          h = N.hext hL hS φ) ∧
      (∀ {φ₀ h : V → K}, (∀ x ∈ S, φ₀ x = 0) → N.HarmonicOff S h →
          N.energy (φ₀ + h) = N.energy φ₀ + N.energy h) ∧
      (∀ φ : V → K, N.energy (N.hext hL hS φ) ≤ N.energy φ) ∧
      (∀ {J φ₁ : V → K}, (∀ x, x ∉ S → N.lap φ₁ x = J x) → ∀ φ : V → K,
          ((∀ x, x ∉ S → N.lap φ x = J x) ↔ N.HarmonicOff S (φ - φ₁))) ∧
      (∀ {h h' : V → K}, N.HarmonicOff S h → N.HarmonicOff S h' → (∀ x ∈ S, h x = h' x) →
          h = h')) := by
  refine ⟨fun X a b n => KronTower.effRes_tower X a b n,
    fun L => ⟨L.towerExact⟩,
    fun N T => ⟨fun a b hab => N.share_le_half T a b hab,
      fun hT => refineT_distinct T hT,
      fun hs => ⟨fun hT => N.refine_sidesPos T hT hs,
        fun hN => N.stellar_connected T _ _ _ hN,
        fun u => N.stellar_loop T hs u⟩⟩,
    fun L => ⟨L.towerExact⟩,
    by intro W _ K _ _ _ G E a b ha hb hF hW; exact ⟨E.RF_antitone ha hb hF hW, E.RW_monotone ha hb hF hW,
      E.RW_le_RF_all ha hb hF hW⟩,
    by intro W _ G E a b ha hb hF hW; exact ⟨E.wiredLimit_isCut ha hb hF hW, E.freeLimit_isCut ha hb hF hW,
      E.wiredLimit_le_freeLimit ha hb hF hW, E.wiredLimit_le_freeLimit_real ha hb hF hW⟩,
    by intro V _ _ K _ _ _ N S hL hS; exact ⟨fun φ => N.royden_split hL hS φ,
      fun hsum h0 hh => N.royden_unique hL hS hsum h0 hh,
      fun h0 hh => N.royden_orthogonal h0 hh,
      fun φ => N.dirichlet_principle hL hS φ,
      fun h₁ φ => N.solutions_affine h₁ φ,
      fun hh hh' hb => N.harmonic_eq_of_boundary hL hS hh hh' hb⟩⟩

end QOU.QuantumNetworks
