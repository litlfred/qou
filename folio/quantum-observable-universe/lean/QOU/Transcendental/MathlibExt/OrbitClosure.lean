import MathlibExt.Electrical.OrbitDensity
import QOU.Transcendental.MathlibExt.PlanarPairing

/-!
# Corollary 4.7 of Lam–Pylyavskyy

The orbit of the response matrix `L₀` of the empty network under the nonnegative part of the electrical
group is dense in the set `P(n + 1)` of the response matrices of circular planar networks. The matrices
have entries in an ordered commutative ring in which the positive elements are units, with the order
topology; for the real numbers this is the statement of the source.

The drawing of a network in the half plane is used only for the fact that two disjoint sets of edges do
not join interlaced pairs of boundary vertices (`eq_of_interlaced_arcs`). The rest of the proof is
algebraic (`exists_near_orbit`).

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Corollary 4.7. [lam-pylyavskyy2015]

Archimedean step: T3 `MathlibExt.Electrical.Response.corollary_4_7`.
-/

namespace MathlibExt.Electrical.Response

open ExpBraid Cells Filter Topology

/-- **Corollary 4.7 of Lam–Pylyavskyy.** For every response matrix `L` of a circular planar network there
are elements `g ε` of the nonnegative part of the electrical group on `2n` generators such that all
entries of `g ε L₀` and `L` differ by less than `ε`, for every `ε > 0`. So `g ε L₀` converges to `L` as
`ε` decreases to `0`.

Cited result: arxiv-1103.3475v3#corollary:4.7. -/
theorem corollary_4_7 {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [TopologicalSpace K] [OrderTopology K] {n : ℕ} (hpos : ∀ a : K, 0 < a → IsUnit a)
    {W : Type*} [AddCommGroup W] [Module K W] {ω : LinearMap.BilinForm K W} {hω : ω.IsAlt}
    {x : Fin (2 * n) → W} {act : MulAction (nonnegPart (expGen hω x)) (planarResponse K n)}
    (hact : IsElectricalAction (Nat.le_succ _) hω x act) (L : planarResponse K n) :
    ∃ g : K → nonnegPart (expGen hω x),
      (∀ ε, 0 < ε → ∀ i j,
        |(act.smul (g ε) (emptyResponse K n)).1 (unitVec K j) i - L.1 (unitVec K j) i| < ε) ∧
      Tendsto (fun ε i j => (act.smul (g ε) (emptyResponse K n)).1 (unitVec K j) i) (𝓝[>] 0)
        (𝓝 fun i j => L.1 (unitVec K j) i) := by
  obtain ⟨L, V, E, _, _, _, N, ⟨D⟩, hw, hL⟩ := L
  have hN : IsNoncrossing N := fun S f h1 h2 a b c d hab hbc hcd h3 h4 =>
    eq_of_interlaced_arcs (fun e => (D.arc e).continuous) D.pos_injective D.pos_nonneg D.arc_zero D.arc_one
      (fun e s hs => (D.arc_interior e s hs).le) D.arc_ne_pos D.arc_disjoint h1 h2
      (a := (a : ℕ)) (b := (b : ℕ)) (c := (c : ℕ)) (d := (d : ℕ)) (by exact_mod_cast hab)
      (by exact_mod_cast hbc) (by exact_mod_cast hcd) (D.pos_bd a) (D.pos_bd b) (D.pos_bd c) (D.pos_bd d)
      h3 h4
  have key : ∀ ε : K, ∃ g : nonnegPart (expGen hω x), 0 < ε → ∀ i j,
      |(act.smul g (emptyResponse K n)).1 (unitVec K j) i - L (unitVec K j) i| < ε := fun ε => by
    by_cases hε : 0 < ε
    · obtain ⟨g, hg⟩ := exists_near_orbit hpos hact D hN hw hL hε
      exact ⟨g, fun _ => hg⟩
    · exact ⟨1, fun h => absurd h hε⟩
  choose g hg using key
  refine ⟨g, hg, tendsto_pi_nhds.mpr fun i => tendsto_pi_nhds.mpr fun j => ?_⟩
  refine LinearOrderedAddCommGroup.tendsto_nhds.mpr fun δ hδ => ?_
  filter_upwards [Ioo_mem_nhdsGT hδ] with ε hε
  exact (hg ε hε.1 i j).trans hε.2

end MathlibExt.Electrical.Response
