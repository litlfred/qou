# Typed conjecture carriers, wave C2 (2026-12-15)

Owner card 2026-12-14 23:54Z, option *"Typed Prop + non-vacuity witness"* (row in
[`owner-rulings.md`](../coordination/owner-rulings.md)). Bean `qou-cj02`; issue #14516. Wave C1 is in
[`2026-12-15-typed-carriers-wave-c1.md`](2026-12-15-typed-carriers-wave-c1.md), which also
says what "stated on the corpus objects" and "non-vacuity witness" mean here.

No `.md`, kind, `lean.ref` or number changes in this wave. Witnesses are kept out of `QOU/Transcendental/` so the per-theorem strangler does not grow; only definitions were added there. Where the corpus already proves the
typed statement, the kind is the owner's call.

## Literature

The surreal rows restate what the blocks already cite: Robinson's ultrapower (Robinson 1966)
as the model where limit transfer holds, and Berarducci–Mantova (JEMS 2018) for `𝐍𝐨` as the
intended model. The trilog row is the `K = 5` case of the classical distribution relation for
`Cl₃` (Lewin 1981, §7), the block's own citation; nothing new is claimed.

## Rows

| block | typed statement (file) | on the corpus objects | non-vacuity witness |
|---|---|---|---|
| `conj:surreal-limit-transfer` | `IsLimitTransfer ev`, `SurrealLimitTransferStatement K` (`lean/QOU/Observations/SurrealLimitTransfer.lean`) | **holds at `ℝ*`**: `surrealLimitTransferStatement_of_class` applied to the existing `surrealLimitTransferHyperreal` (`Hyperreal.ofSeq`); open at `𝐍𝐨`, which has no field structure in Mathlib | the zero map fails it in every `K` |
| `conj:classical-limit-stpart` | `HasStpartClassicalLimit K p c`, `ClassicalLimitStpartStatement K` (`lean/QOU/Observations/ClassicalLimitStpart.lean`), on `polySubstrateEval` at `q = 1 + ε` | **proved for every real polynomial quantity** in every `SurrealBase` (`classicalLimitStpartStatement_holds`); quantities outside `ℝ[q]` (Laurent polynomials such as `[n]_q`, power series) are not stated | fails at `c = p(1) + 1` |
| `conj:bring-trilog-depth-3-witness` | predicate `Cl3OrbitSumIs cl3 zeta3 N c` over a commutative ring (`lean/BraidKnotOctonion/BringTrilogDepth3Witness.lean`); statement `BringTrilogDepth3Statement` on `clausenCos3` and `riemannZeta 3` (`lean/QOU/Transcendental/BraidsAndKnots/Cl3Zeta5PslqIndependence.lean`) | open in Lean (the class carried `ζ(3)` and the four Clausen values as free reals). Route: `Σ_{k=1}^{4} cos(2πkm/5) = 5·[5∣m] − 1`, then reindex the multiples of 5 | holds at `N = 1, c = 0` for every input; fails at `N = 1, c = 1` whenever `ζ(3) ≠ 0` (Mathlib's non-vanishing of `ζ` on `Re s > 1` is not in the restored cache, so the corpus instance of that side is not compiled here) |
| `conj:dilogarithm-archimedean-limit` | `ArchimedeanLimit x` (`lean/QOU/Transcendental/MathlibExt/DilogarithmArchimedeanLimit.lean`) | already a predicate on the corpus objects `partialProductLocal` and `LiTwo`; no change | holds at `x = 0` (`archimedeanLimit_zero`, on main) |

## Carriers that cannot yet be stated on corpus objects

| block | carrier | what must exist first |
|---|---|---|
| `conj:archimedean-stpart` | `ArchimedeanIsStandardPart` | `IsCategoricalSurrealQOU` is an `opaque` predicate: a definition of a surreal ribbon/Frobenius QOU `(C, Θ, G, S)` over `K` |
| `conj:infinitesimal-frobenius` | `InfinitesimalFrobenius` | `QOU_FrobeniusPairing` is `opaque`: the Frobenius pairing of a surreal QOU as a definition |
| `conj:infinitesimal-observability` | `InfinitesimalObservability` | `QOU_ObservabilityNorm` is `opaque`: the same, for the observability norm |
| `conj:klein-bring-icosahedral-bridge` | over caller `G, P, act, KB, proj` (the instance on `Perm (Fin 5)` projects to `Unit`) | the `A₅` action on `ℙ¹(ℂ)` (Klein's icosahedral forms are in the file, the action is not) and the Seifert base `S²(2,3,5)` |
| `conj:bring-figure-eight-depth-2-witness` | over caller reals `figureEightVolume grouplikeStd` | `Vol(S³ ∖ 4₁)` and the depth-2 grouplike value `std(2 Im Li₂^q(e^{iπ/3}))` as definitions; the carrier also depends on `GBDepthPeriodCorrespondence`, a co-located stub |
| `conj:borromean-bloch-group-element` | over a caller `AddCommGroup B` and regulator | the Bloch group `B(ℂ)` with the five-term relation and the Bloch–Wigner regulator |
| `conj:wenzl-positivity-implies-aether-positivity` | `WenzlPositivityImpliesSubstratePositivity P Q` over two caller propositions (co-located sibling) | the aether C*-Frobenius positivity axiom as a definition; Gram-positivity of the Markov form at `q > 1` is partly on main (`MassTheory/Backing/MarkovGramStarPositive.lean`), the aether side is not |
| `conj:pachner-pentagon-borromean` | caller `Tri`, `stateSum`, `PachnerRelated` | ideal triangulations of `S³ ∖ 𝓑₃`, Pachner 2–3 moves, and the `Φ_q` state sum |

## Out of scope in this wave

- `conj:orbital-fourier-decomposition`, `conj:orbital-space-normal-bundle`: the `lean.ref` is a theorem, not a carrier.
- `conj:tetraplectic-askey-localisation`, `conj:tetraplectic-sw-localisation-bridge`: no `lean.ref`.
