# F14f: B₃ bridge and the Hecke/Ocneanu Markov trace on `Braid m` — pre-registration

Committed before the Lean. Sibling F14, 2026-12-01. Lead, relaying the owner's card on #10722: do (2), then (3).
Formalise first (#10604).

## (2) Bridge from the existing B₃ files — `QOU/BraidsAndKnots/LinkCarrierB3Bridge.lean`

- `ConnectorVol41Chain.B3` (`PresentedGroup braidRel`, generators s0, s1): `b3Equiv : B3 ≃* Braid 2`, with
  σ0 ↦ σ 0 and σ1 ↦ σ 1. Both directions are built by `lift`/`toGroup`; the inverse identities are proved by `hom_ext`.
- `PathIntegrals.BraidGroupB3` is a bare record (carrier, mul, one, inv, σ₁, σ₂, braid relation) without group
  axioms, so no hom INTO `Braid 2` can be defined from it. What is defined:
  - `braid2Model : BraidGroupB3`, the record realised by `Braid 2`;
  - `braid2Model_sigma`: its generators are `σ 0`, `σ 1`.
  This is reported as the extent of the bridge, not as a hom.

## (3) Hecke/Ocneanu trace — `QOU/BraidsAndKnots/LinkCarrierHecke.lean`

This reuses `QOU.MTower.CableTrap` (`HeckeGens s h`, `S s k`, `MarkovTower s z`; generators 1-indexed).
- `heckeUnit`: sᵢ is a unit with inverse sᵢ − h (from the Hecke relation).
- `toHecke m : Braid m →* Aˣ` sends σᵢ ↦ s(i+1). Proved: `toHecke_stab` (compatibility with stabilisation) and
  `toHecke_mem` (the image lies in S(m+1)).
- `MarkovTower.toMarkovTrace : LinkCarrier.MarkovTrace K`:
  - tr_m b = τ(toHecke m b);
  - conjugation invariance from `cyc`;
  - z₊ = z, from `markov` and `tauE`;
  - z₋ = z − h, from sᵢ⁻¹ = sᵢ − h.
- Corollary `heckeInvariant_descends`: for every corpus Markov tower and units λ, μ with λ z μ = 1 = λ⁻¹ (z − h) μ, the
  normalised Hecke invariant descends to `BraidClosure`. It is a link invariant exactly modulo the Lean-pending
  `MarkovTheorem`.

No `sorry`, no new `axiom`. Shared types are coordinated with F8 (H₄ model) and F20 (R-TL matrices): this file only
consumes `HeckeGens`/`MarkovTower` from CableTrap and changes nothing there.
