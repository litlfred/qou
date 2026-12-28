import QOU.EightfoldWay.SymSquareHolonomyIsRealType

/-!
# QOU.Eightfold.KnotHolonomySelfDualRoutes — the symmetric-square route

The conclusion holds without any of the hypotheses below, over every nonzero commutative ring:
`MathlibExt.SymSq.exists_symm_invariant_form_of_rank_two`, which `prop:knot-holonomy-self-dual-routes`
cites. This file keeps the argument through Frobenius–Schur types. The symmetric square of a
representation through `SL(2)` is self-dual, and a self-dual three-dimensional candidate whose
simples have self-dual Frobenius–Schur type cannot pass the `Sym²` gate.

* `src : Rep → Prop` picks out the representations that factor through `SL(2)`; the hypothesis
  `hsrc` says each of them is self-dual (the invariant alternating form). It is scoped to `src`,
  not to every representation, so that self-duality of `Sym² V` is derived from `hsrc` and
  `SymSquareDualCompatible` (`SymSquareHolonomyIsRealType.symSquare_selfDual_of_selfDual`) and is
  not assumed.
* `hread`, the **FS reading**, is a hypothesis on the candidate `Sym² V` alone (for `src V`): if
  the candidate is self-dual, each simple occurring in it has self-dual (real or quaternionic)
  Frobenius–Schur type. It holds when the candidate is irreducible, for example `Sym²` of a
  Zariski-dense `SL(2)` holonomy; it is carried, not derived, because `ρ ≅ ρ*` and a
  Frobenius–Schur label are different assertions (`U ⊕ U*` with `U` complex is self-dual).
* With `QuaternionicEvenDim`, the companion's `selfDual_candidate_not_three` excludes dimension
  three for a passing candidate.

An earlier version also had an amphichiral-holonomy route; it was withdrawn because mirroring
gives `conj(ρ_K) ≅ ρ_K ∘ h_*`, not `ρ_K` (see `rem:knot-holonomy-amphichiral-route-fails`).

Every geometric and representation-theoretic input is a named hypothesis; the theorem proves
only how they compose. No ring and no archimedean content.

-- Ref: [fulton-harris1991] §11 (`SL(2)` self-duality; Frobenius–Schur types).
-/

namespace QOU.Eightfold.KnotHolonomySelfDualRoutes

open QOU.Eightfold.Sym2GateFSTrichotomy
open QOU.Eightfold.SymSquareHolonomyIsRealType

variable {Rep : Type*}

/-- **The symmetric square of an `SL(2)` representation fails the gate at dimension three.**

Each representation `W` carries a decomposition model: the occurring simples `S W`, their
Frobenius–Schur types `fs W`, multiplicities `m W`, dual indices `dualIdx W` and dimensions
`d W`. For every `V` with `src V`, if `Sym² V` passes the gate its dimension is not `3`. -/
theorem knot_holonomy_self_dual_routes
    {sym dual : Rep → Rep} {iso : Rep → Rep → Prop} (src : Rep → Prop)
    (S : Rep → Finset ℕ) (fs : Rep → ℕ → FSType) (m dualIdx d : Rep → ℕ → ℕ)
    (hsrc : ∀ V, src V → IsSelfDual dual iso V)
    (hc : SymSquareDualCompatible sym dual iso)
    (hread : ∀ V, src V → IsSelfDual dual iso (sym V) →
      ∀ i ∈ S (sym V), (fs (sym V) i).SelfDual)
    (hq : ∀ V, src V → QuaternionicEvenDim (S (sym V)) (fs (sym V)) (d (sym V))) :
    ∀ V, src V → Passes (S (sym V)) (fs (sym V)) (m (sym V)) (dualIdx (sym V)) →
        dimOf (S (sym V)) (m (sym V)) (d (sym V)) ≠ 3 := by
  intro V hV hgate
  exact selfDual_candidate_not_three hgate (hq V hV)
    (hread V hV (symSquare_selfDual_of_selfDual hc (hsrc V hV)))

end QOU.Eightfold.KnotHolonomySelfDualRoutes
