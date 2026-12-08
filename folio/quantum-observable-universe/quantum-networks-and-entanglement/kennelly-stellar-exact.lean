/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.Electrical.StellarRefinement
import MathlibExt.Electrical.StellarAll
import MathlibExt.Electrical.SeriesSubdivision
import QOU.BraidsAndKnots.StellarTetrahedron
import QOU.BringsSurface.BlockConeIdempotents
import QOU.BringsSurface.GluedSphereKnotsTransfer

/-!
# Content-Block Formalisation: `prop:kennelly-stellar-exact`

One statement for the six items of the block, each discharged by the library lemma that proves
it: Kennelly's identity and the single-triangle step (`kennelly`, `stellar_exact`), the stellar
refinement of every triangle (`stellar_connected`, `stellarAll_exact`, `stellarAll_effRes`),
series subdivision (`subdiv_connected`, `subdiv_exact`, `subdiv_effRes`), the tetrahedron
(`stellar_tet_exact`, `refined_positive`, `star_mesh_equal`, and `kron_erase_equal_star` below
for the star with `n` equal legs), the edge split that is not exact
(`elim_pos`, `edge_split_not_exact`) and the cell count (`clique_one_new`, `fine_cells_le`).
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open Finset MathlibExt.Electrical MathlibExt.Electrical.Network

/-- **The star with `n` equal legs.** If `u` is joined with conductance `w > 0` to each of the `n`
vertices of a set `C` (its corners) and to nothing else, eliminating `u` (`kron_erase`) adds
`w · w / (n w) = w / n` between every two corners. -/
theorem kron_erase_equal_star {V : Type*} [Fintype V] [DecidableEq V]
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (N : Network V K) (hL : N.Liouville) (hN : N.Connected) (u : V)
    (hS : (univ.erase u).Nonempty) (C : Finset V) (huC : u ∉ C) (hC : C.Nonempty) {w : K}
    (hw : 0 < w) (hstar : ∀ y, y ≠ u → N.c u y = if y ∈ C then w else 0)
    (a b : (univ.erase u : Finset V)) (ha : (a : V) ∈ C) (hb : (b : V) ∈ C) (hab : a ≠ b) :
    (N.kron hL hS hN).c a b = N.c a b + w / (C.card : K) := by
  have hCsub : C ⊆ univ.erase u := fun y hy => mem_erase.2 ⟨fun h => huC (h ▸ hy), mem_univ y⟩
  have hdeg : ∑ y ∈ univ.erase u, N.c u y = (C.card : K) * w := by
    rw [Finset.sum_congr rfl (fun y hy => hstar y (mem_erase.1 hy).1), ← sum_filter,
      Finset.filter_mem_eq_inter, Finset.inter_eq_right.2 hCsub, sum_const, nsmul_eq_mul]
  have hn : (0 : K) < (C.card : K) := by exact_mod_cast hC.card_pos
  have hd : 0 < ∑ y ∈ univ.erase u, N.c u y := by rw [hdeg]; positivity
  have hau : N.c a u = w := by
    rw [N.symm, hstar a (mem_erase.1 a.2).1, if_pos ha]
  have hub : N.c u b = w := by rw [hstar b (mem_erase.1 b.2).1, if_pos hb]
  rw [N.kron_erase hL hN u hS hd a b hab, hdeg, hau, hub]
  field_simp

/-- **Kron-exact refinements (`prop:kennelly-stellar-exact`), items 1–6.** -/
theorem kennelly_stellar_exact_full :
    -- Item 1: Kennelly's identity, and the single-vertex step it gives.
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {x y z s : K},
      x ≠ 0 → y ≠ 0 → z ≠ 0 → s = x * y + y * z + z * x → s ≠ 0 →
        (s / y) * (s / z) / (s / y + s / z + s / x) = x) ∧
    (∀ {V : Type*} [Fintype V] [DecidableEq V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) (hL : N.Liouville) (hN : N.Connected) (u : V)
       (hS : (univ.erase u).Nonempty) {a b c : (univ.erase u : Finset V)},
      a ≠ b → (b : V) ≠ c → (a : V) ≠ c → ∀ {x y z : K}, 0 < x → 0 < y → 0 < z →
      N.c u a = (x * y + y * z + z * x) / y →
      N.c u b = (x * y + y * z + z * x) / z →
      N.c u c = (x * y + y * z + z * x) / x →
      (∀ w, w ≠ (a : V) → w ≠ b → w ≠ c → N.c u w = 0) →
        (N.kron hL hS hN).c a b = N.c a b + x) ∧
    -- Item 2: stellar refinement of every triangle is connected and Kron-exact.
    (∀ {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) (T : Finset (V × V × V)) (w : V × V × V → K)
       (_hT : ∀ t ∈ T, Distinct3 t) (hw : ∀ t ∈ T, 0 < w t)
       (hfit : ∀ a b, a ≠ b → share T w a b ≤ N.c a b),
      N.Connected → (∀ x, N.c x x = 0) →
      ∃ hS : (N.stellar T w hw hfit).Connected,
        (∀ x y : V, ((N.stellar T w hw hfit).kron
            ((N.stellar T w hw hfit).liouville_of_connected hS) (oldT_nonempty T) hS).c
            (oldTEquiv T x) (oldTEquiv T y) = N.c x y) ∧
        ∀ a b : V, (N.stellar T w hw hfit).effRes (Sum.inl a) (Sum.inl b) = N.effRes a b) ∧
    -- Item 3: series subdivision is connected and Kron-exact.
    (∀ {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] (N : Network V K),
      N.Connected → (∀ x, N.c x x = 0) →
      ∃ hS : N.subdiv.Connected,
        (∀ x y : V, (N.subdiv.kron (N.subdiv.liouville_of_connected hS) N.old_nonempty hS).c
            (N.oldEquiv x) (N.oldEquiv y) = N.c x y) ∧
        ∀ a b : V, N.subdiv.effRes (Sum.inl a) (Sum.inl b) = N.effRes a b) ∧
    -- Item 4: the tetrahedron, positivity, and the star with `n` equal legs.
    (∀ {K : Type*} [CommRing K] (g w : K), IsUnit w → IsUnit (4 : K) →
      QOU.QTetrahedron.Stellar.kronCentroid (QOU.QTetrahedron.Stellar.lapRefined g w) =
        QOU.QTetrahedron.Stellar.lapK4 g) ∧
    (∀ {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (g w : K),
      IsUnit (4 : K) → w < 4 * g → 0 < g - w * Ring.inverse 4) ∧
    (∀ {K : Type*} [CommRing K] (w : K) (n : ℕ), IsUnit w →
      w * w * Ring.inverse ((n : K) * w) = w * Ring.inverse (n : K)) ∧
    (∀ {V : Type*} [Fintype V] [DecidableEq V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) (hL : N.Liouville) (hN : N.Connected) (u : V)
       (hS : (univ.erase u).Nonempty) (C : Finset V), u ∉ C → C.Nonempty → ∀ {w : K}, 0 < w →
       (∀ y, y ≠ u → N.c u y = if y ∈ C then w else 0) →
       ∀ (a b : (univ.erase u : Finset V)), (a : V) ∈ C → (b : V) ∈ C → a ≠ b →
        (N.kron hL hS hN).c a b = N.c a b + w / (C.card : K)) ∧
    -- Item 5: over `ℝ`, an edge split between non-adjacent apexes is not Kron-exact.
    (∀ {V : Type*} [Fintype V] [DecidableEq V] {N : V → V → ℝ},
      QOU.Brings.FillIn.Nonneg N → ∀ {a b p : V}, a ≠ p → b ≠ p → N a b = 0 →
        0 < N p a → 0 < N p b →
        0 < QOU.Brings.FillIn.elim p N a b ∧ QOU.Brings.FillIn.elim p N a b ≠ N a b) ∧
    -- Item 6: the cell count.
    (∀ {α : Type*} [DecidableEq α] (adj : α → α → Prop) (s M : Finset α),
      (∀ a ∈ s, ∀ b ∈ s, a ≠ b → adj a b) → (∀ a ∈ M, ∀ b ∈ M, a ≠ b → ¬ adj a b) →
        (s ∩ M).card ≤ 1) ∧
    (∀ {τ σ : Type*} [DecidableEq σ] (tets : Finset τ) (tris : Finset σ) (face : τ → σ),
      (∀ t ∈ tets, face t ∈ tris) → (∀ s ∈ tris, (tets.filter fun t => face t = s).card ≤ 2) →
        tets.card ≤ 2 * tris.card) := by
  refine ⟨fun hx hy hz hsd hs => kennelly hx hy hz hsd hs,
    fun N hL hN u hS _ _ _ hab hbc hac _ _ _ hx hy hz hua hub huc hother =>
      N.stellar_exact hL hN u hS hab hbc hac hx hy hz hua hub huc hother,
    fun N T w hT hw hfit hN hloop =>
      ⟨N.stellar_connected T w hw hfit hN, N.stellarAll_exact T w hT hw hfit hN hloop,
        N.stellarAll_effRes T w hT hw hfit hN hloop⟩,
    fun N hN hloop => ⟨N.subdiv_connected hN, N.subdiv_exact hN hloop, N.subdiv_effRes hN hloop⟩,
    fun g w hw h4 => QOU.QTetrahedron.Stellar.stellar_tet_exact g w hw h4,
    fun g w h4 hwg => QOU.QTetrahedron.Stellar.refined_positive g w h4 hwg,
    fun w n hw => QOU.QTetrahedron.Stellar.star_mesh_equal w n hw,
    fun N hL hN u hS C huC hC _ hw hstar a b ha hb hab =>
      kron_erase_equal_star N hL hN u hS C huC hC hw hstar a b ha hb hab,
    fun h _ _ _ ha hb h0 hpa hpb =>
      ⟨QOU.Brings.FillIn.elim_pos h ha hb hpa hpb,
        QOU.Brings.BlockConeIdempotents.edge_split_not_exact h ha hb h0 hpa hpb⟩,
    fun adj s M hc hi => QOU.Brings.GluedSphere.clique_one_new adj s M hc hi,
    fun tets tris face hf hfib => QOU.Brings.GluedSphere.fine_cells_le tets tris face hf hfib⟩

end QOU.QuantumNetworks
