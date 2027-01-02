# Typed conjecture carriers, wave C1 (2026-12-15)

Owner card 2026-12-14 23:54Z, option *"Typed Prop + non-vacuity witness"* (row in
[`owner-rulings.md`](../coordination/owner-rulings.md)). Bean `qou-cj01`; issue #14496; PR #14498.

**What each row does.** A carrier is "stated on the corpus objects" when a `def … : Prop`
names the corpus's own definitions (algebra, trace, words, partition function) instead of a
caller's parameters. A non-vacuity witness is a datum on which the same predicate fails, and
where possible one on which it holds. No `.md`, kind, `lean.ref` or number changes in this wave.
Where the corpus already proves or refutes the typed statement, the kind is the owner's call.

## Literature

Each typed statement below transcribes a result or conjecture the block already cites; no new
claim is introduced. The refutations reuse `MarkovTraceSymmetries` (Jones 1987 Markov
uniqueness; the mirror and `cpt` computations there), the Langlands item reuses
`HeckeLanglandsDual` (Iwahori–Hecke presentation, Kassel 1995 conventions), and the cyclotomic
boundary reuses `CyclotomicBoundaryCertified`.

## Rows

| block | typed statement (file) | on the corpus objects | non-vacuity witness |
|---|---|---|---|
| `conj:p-from-braid-mirror` | `PFromBraidMirrorStatement a s t` (`nuclear-interactions/p-from-braid-mirror.lean`) | **refuted** for `a = q − q⁻¹ ≠ 0` (`σ₀`: `z` vs `z − a`) | holds at `a = 0` |
| `conj:cpt-d6-d7-d8-closure` | `CPTClosureStatement a s t` (`nuclear-interactions/cpt-d6-d7-d8-closure.lean`) | **refuted** for `a ≠ 0` | holds at `a = 0` |
| `conj:lqg-entropy-qdim-partition-pole` | `LQGEntropyQDimPartitionPoleStatement` (`gravity-spacetime/lqg-entropy-qdim-partition-pole.lean`) | item 1 **proved** for every `q > 1`; item 3 (Bekenstein–Hawking match) is a physical identification, not stated | fails for zero weights |
| `conj:quantum-langlands-dual` | `QuantumLanglandsDualItem1Statement K q n` (`lean/QOU/Core/QuantumLanglandsDual.lean`) | item 1 **proved** (`n ≥ 1`, `q + 1 ≠ 0`, `q ≠ q⁻¹`); items 2, 3 open | fails at `n = 0` |
| `conj:c-from-color-flavor-swap` | `CFromColorFlavorSwapStatement W` (`lean/QOU/BraidsAndKnots/CFromColorFlavorSwap.lean`) | open; stated for a weight tensor, because the tensor of `conj:inter-nucleon-channel-color-tube` is itself open | holds for the uniform tensor; fails for a normalised skewed tensor |
| `conj:cyclotomic-boundary-at-keystone` | `CyclotomicBoundaryStatement` (`lean/QOU/MassTheory/CyclotomicBoundaryStatement.lean`), on `CyclotomicBoundaryCertified.D` in `ℚ(q)` | open for all `n`; **proved at each `2 ≤ n ≤ 9`** (`cyclotomicBoundaryAt_of_le_nine`); `P₁₀ … P₂₀` are certified on main but not tied to `D` in Lean | `P₄` cyclotomic, `P₆` not |
| `conj:type-b-folding-cpt` | the fold `heckeFold K q n : σ_i ↦ σ_{n−1−i}` on `IwahoriHecke K q n`, involutive, with `IsFoldStable` / `IsFoldMoved` (`nuclear-interactions/type-b-folding-cpt.lean`) | the missing object is built; the conjectural content (fixed algebra = Lusztig's quasisplit type-`B` Hecke algebra, the C·P·T reading) needs a type-`B` Hecke algebra and is not stated | `σ_i + σ_{n−1−i}` is stable |

## Carriers that cannot yet be stated on corpus objects

| block | carrier | what must exist first |
|---|---|---|
| `conj:quantum-langlands-dual` item 3 | `QuantumLanglandsDual` | a two-parameter type-`B` Hecke algebra |
| `conj:type-b-folding-cpt` | `TypeBFoldingCpt` (caller algebra, balanced quadratic) | a type-`B` Hecke algebra (the fold is now built, above); the class uses the balanced quadratic, the corpus algebra the unbalanced one (2026-12-28: the class has an instance on the balanced algebra, and Hecke algebras with unequal parameters exist as `QOU.IwahoriHecke.Generic.GenericHecke`) |
| `conj:symmetric-crystal-pair-production` | `SymmetricCrystalPairProduction` over `CrystalGraphRealization` | a Kashiwara crystal on Hecke normal forms. Note: read literally on `H_n(q)`, "every normal form is bar-invariant" fails already for `σ_i ↦ σ_i⁻¹` |
| `conj:kazhdan-lusztig-classical-limit` | over `HeckeAnyonicSubstrate`, `CrystalGraphRealization` | a Kazhdan–Lusztig basis of `H_n(q)` and of `ℤ[S_n]` |
| `conj:lusztig-canonical-basis-q-eq-1` | dependent on the KL class | the same |
| `conj:graded-baer-star-Hq` | over an abstract `Hq` with `InvolutiveStar` | the Frobenius–Hopf aether convolution algebra with its depth filtration |
| `conj:categorical-linking-operation` | over abstract `LinkingData` | the aether `A` as a concrete object with braiding and trace |
| `conj:reidemeister-mass-invariance` | over `KnotDiagram` (a writhe counter) | bare mass and binding energy as functions on diagrams; the class is already two-sided (writhe model satisfies it, constants fail it). The file also carries `borromeanVolume : ℝ := 7.32772`, a decimal literal, not touched here |
| `conj:reverse-limit-q-to-infinity` | `lean.ref` is the proved boundary intertwining `evalAtInfty_comp_polyToInvPolyEquiv` | a statement of "same combinatorial invariants, inverted q-character orderings" needs the crystal above |

## Out of scope: now propositions with proofs

`prop:explicit-central-idempotent`, `prop:brunnian-property-of-borromean`,
`prop:t-from-trace-cyclicity` (`MarkovTraceSymmetries.markov_reverse`),
`prop:block-multiplicativity-v-free`.

## Verification

`lean`-direct exit 0 on every changed file, `#print axioms` on each new theorem:
`propext`, `Classical.choice`, `Quot.sound` only.
