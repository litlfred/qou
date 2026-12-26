import QOU.EightfoldWay.SymSquareHolonomyIsRealType
import QOU.EightfoldWay.AmphichiralHolonomyIsSelfDual

/-!
# QOU.Eightfold.KnotHolonomySelfDualRoutes — both self-dual routes, composed

The statement of `prop:knot-holonomy-self-dual-routes` in one theorem. Two ways of building a
three-dimensional representation from a knot complement are self-dual, and a self-dual
three-dimensional candidate cannot pass the `Sym²` gate:

1. **The symmetric square of the holonomy.** From `SelfDualSource` (every representation
   through `SL(2)` is self-dual, by the invariant alternating form) and
   `SymSquareDualCompatible` (`Sym²` commutes with duals and respects isomorphism),
   `SymSquareHolonomyIsRealType.induced_is_selfDual` makes `Sym² V` self-dual for every `V`.
2. **The holonomy of an amphichiral knot.** From `MirrorConjugate` (the dual of the
   holonomy of `K` is the holonomy of its mirror) and `mirror K = K`,
   `AmphichiralHolonomyIsSelfDual.selfDual_of_amphichiral` makes `hol K` self-dual.

In both cases the passage from "the representation is self-dual" to "each simple occurring in
it has self-dual (real or quaternionic) Frobenius–Schur type" is the hypothesis `hread`, the
**FS reading**; it holds for an irreducible representation, and it is carried, not derived,
because `ρ ≅ ρ*` and a Frobenius–Schur label are different assertions. With
`QuaternionicEvenDim` (a quaternionic simple has even dimension), the companion's
`selfDual_candidate_not_three` then excludes dimension three for a passing candidate.

Every geometric and representation-theoretic input is a named hypothesis; the theorem proves
only how they compose. No ring and no archimedean content.

-- Ref: [fulton-harris1991] §11 (`SL(2)` self-duality; Frobenius–Schur types).
-/

namespace QOU.Eightfold.KnotHolonomySelfDualRoutes

open QOU.Eightfold.Sym2GateFSTrichotomy
open QOU.Eightfold.SymSquareHolonomyIsRealType
open QOU.Eightfold.AmphichiralHolonomyIsSelfDual

variable {Knot Rep : Type*}

/-- **Both self-dual knot-holonomy routes fail the gate at dimension three.**

Each representation `W` carries a decomposition model: the occurring simples `S W`, their
Frobenius–Schur types `fs W`, multiplicities `m W`, dual indices `dualIdx W` and dimensions
`d W`. Under the named inputs, (i) for every `V`, if `Sym² V` passes the gate its dimension is
not `3`, and (ii) for every amphichiral `K`, if the holonomy of `K` passes the gate its dimension
is not `3`. -/
theorem knot_holonomy_self_dual_routes
    {sym dual : Rep → Rep} {iso : Rep → Rep → Prop}
    {mirror : Knot → Knot} {hol : Knot → Rep}
    (S : Rep → Finset ℕ) (fs : Rep → ℕ → FSType) (m dualIdx d : Rep → ℕ → ℕ)
    (hsrc : SelfDualSource dual iso)
    (hc : SymSquareDualCompatible sym dual iso)
    (hmc : MirrorConjugate mirror hol dual iso)
    (hread : ∀ W, IsSelfDual dual iso W → ∀ i ∈ S W, (fs W i).SelfDual)
    (hq : ∀ W, QuaternionicEvenDim (S W) (fs W) (d W)) :
    (∀ V, Passes (S (sym V)) (fs (sym V)) (m (sym V)) (dualIdx (sym V)) →
        dimOf (S (sym V)) (m (sym V)) (d (sym V)) ≠ 3) ∧
    (∀ K, Amphichiral mirror K →
        Passes (S (hol K)) (fs (hol K)) (m (hol K)) (dualIdx (hol K)) →
        dimOf (S (hol K)) (m (hol K)) (d (hol K)) ≠ 3) := by
  refine ⟨fun V hgate => ?_, fun K hK hgate => ?_⟩
  · exact SymSquareHolonomyIsRealType.selfDual_candidate_not_three hgate (hq _)
      (hread _ (induced_is_selfDual hsrc hc V))
  · exact AmphichiralHolonomyIsSelfDual.selfDual_candidate_not_three hgate (hq _)
      (hread _ (selfDual_of_amphichiral hmc hK))

end QOU.Eightfold.KnotHolonomySelfDualRoutes
