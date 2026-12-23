import MathlibExt.Electrical.OrbitDensity
import QOU.Transcendental.MathlibExt.PlanarPairing

/-!
# Corollary 4.7 of Lam–Pylyavskyy

The orbit of the response matrix `L₀` of the empty network under the nonnegative part of the electrical
group is dense in the set `P(n + 1)` of the response matrices of circular planar networks. The matrices
have entries in an ordered commutative ring in which the positive elements are units.

The drawing of a network in the half plane is used only for the fact that two disjoint sets of edges do
not join interlaced pairs of boundary vertices (`Drawing.isNoncrossing`). The rest of the proof is
algebraic (`exists_near_orbit`).

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Corollary 4.7. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.Response

open ExpBraid Cells

variable {K : Type*} [CommRing K] {n : ℕ}

omit [CommRing K] in
theorem Drawing.isNoncrossing {V E : Type*} {N : Net K (Fin (n + 1)) V E} (D : Drawing N) : IsNoncrossing N :=
  fun _ _ h1 h2 _ _ _ _ hab hbc hcd h3 h4 => D.not_interlaced h1 h2 hab hbc hcd h3 h4

/-- **Corollary 4.7 of Lam–Pylyavskyy.** Every response matrix `L` of a circular planar network is a limit
of elements `g L₀` with `g` in the nonnegative part of the electrical group on `2n` generators: for every
`ε > 0` there is a `g` such that all entries of `g L₀` and `L` differ by less than `ε`.

Cited result: arxiv-1103.3475v3#corollary:4.7. -/
theorem corollary_4_7 [LinearOrder K] [IsStrictOrderedRing K] (hpos : ∀ a : K, 0 < a → IsUnit a)
    {W : Type*} [AddCommGroup W] [Module K W] {ω : LinearMap.BilinForm K W} {hω : ω.IsAlt}
    {x : Fin (2 * n) → W} {act : MulAction (nonnegPart (expGen hω x)) (planarResponse K n)}
    (hact : IsElectricalAction (Nat.le_succ _) hω x act) (L : planarResponse K n) {ε : K} (hε : 0 < ε) :
    ∃ g : nonnegPart (expGen hω x), ∀ i j,
      |(act.smul g (emptyResponse K n)).1 (unitVec K j) i - L.1 (unitVec K j) i| < ε := by
  obtain ⟨L, V, E, _, _, _, N, ⟨D⟩, hw, hL⟩ := L
  exact exists_near_orbit hpos hact D D.isNoncrossing hw hL hε

end MathlibExt.Electrical.Response
