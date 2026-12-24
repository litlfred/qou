# Dropping aether antipode axiom 5, S ∘ S = id: downstream impact (2026-12-05)

Owner, 2026-12-05 01:29Z (`cmsg_01CLiYvjTLE97k3bqmy2GDQMEFN156HGw4W1dhbNZ5KqYF`): *"What about
dropping that axiom (after you do a full analysis of the downstream impact).. Instead of making that
split, you leave it as a remark for now unless there's something that we actually benefit from it"*.

## Literature

- Taft/Sweedler `H₄`: `S²(a) = G a G`, so `S²(X) = −X` (Lean: `QOU.LiftingDescent.Sweedler.antipode_sq_eq_conj`, PR 11646).
- `O_q(SU(2))`, `U_q`, `u_q(𝔰𝔩₂)` at `q ≠ ±1`: `S²` is conjugation by a grouplike (Kassel, *Quantum Groups*, VII; Radford's `S⁴` formula).
- `S² = id` for commutative or cocommutative Hopf algebras (Sweedler 1969, Prop. 4.0.1).
- Collins–Duncan, arXiv:1905.00797: two comultiplications, `S(a) = Σ Λ₁ λ(aΛ₂)` (Lean: `QOU.Core.RadfordAntipode.antipode_eq_integral_formula`, PR 11646).

## Every use of the axiom (full search of the tree, `antipode_involutive`)

| Where | Kind | Change |
|---|---|---|
| `QOU/Core/CategoricalFoundations.lean` `FrobeniusHopfData` | the axiom | field removed; `AntipodeInvolutive`, `AntipodeSqIso` added as predicates |
| `quantum-universes/frobenius-hopf-substrate.lean` `FrobeniusHopfAether` | the axiom (twin) | field removed |
| `QOU/Core/FunctorialQOUModelsAndNaturality.lean` `HopfHaarData` | the axiom (ring-free twin) | field removed, two uses dropped |
| `FrobeniusHopfData.toTwistedPivotal`, `FrobeniusHopfAether.toTwistedPivotal` | consumer | now takes `S²` invertible; pivotal automorphism `:= S²` (strictly more general: equals `𝟙` when `S² = 𝟙`) |
| `QuantumUniverse.toTwisted`, `SemisimpleBlockData.toTwisted`, `GradedFrobeniusHopf.toTwisted` | consumers of the above | take the same hypothesis; no callers elsewhere |
| `fiber_adjoint_involution_exists` (+ `_of_leftInverse`) | consumer | takes `S ∘ S = 𝟙` as hypothesis `hS` |
| Z2, trivial, nilpotent/non-field, `M₂` Cartan, matrix (`ChenMultiplicativeIntegralBridge`) models | instances | each keeps `S ∘ S = 𝟙` as a named theorem `…_antipode_involutive`; same proof |
| `AntipodeIndependence.lean:265`, `MirrorFrobeniusFromAntipode.lean:15` | docstring mentions | unchanged (historical) |
| `def:frobenius-hopf-aether` prose | definition | `S ∘ S = id` removed from the display; one sentence on which antipodes square to the identity |
| `prop:fiber-adjoint-involution` prose | none | its involution is the traceless part of a rank-1 projector on `V`, not `S`; only the Lean witness pinned `τ_Ad := S` |

No theorem used the axiom in a proof. The only consumers repackaged it: the twisted embedding and the fibre-adjoint witness.

## What is lost

- The fibre-adjoint Lean witness (`τ_Ad := S`) is now conditional on `S² = 𝟙`.
- The embedding of a quantum universe into the twisted one needs `S²` invertible. I expect this to follow from the remaining axioms (anti-multiplicativity and `λ ∘ S = λ` give `(S ⊗ S) ≫ β ≫ ev = ev`, and `ev` is a perfect pairing), but that lemma is not proved here.

## What is gained, honestly

- One axiom with no consumer is gone, and the definition no longer asserts something false for every `q ≠ ±1` quantum group.
- **By itself the drop admits no new `q ≠ 1` model.** Two other things still exclude `H₄` and the root-of-unity quantum groups: the kept axiom `λ ∘ S = λ` (fails on `H₄`: `λ(GX) = 1`, `λ(S(GX)) = 0`), and the single `Δ` used as both Hopf and Frobenius coproduct (`FrobeniusBialgebraCollapse`).

## The Collins–Duncan split

Recorded as a remark (`rem:frobenius-hopf-two-coproducts`), not adopted. The one concrete benefit it would bring: it would make `S` determined by `(λ, Λ)`, which the current definition lost on 2026-09-15 (`S` is constrained, not determined). That is an axiom change and stays the owner's call.
