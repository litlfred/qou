import QOU.Transcendental.MassTheory.BorromeanVolumeCatalan.RegularIdealOctahedronVolume

/-!
# `BorromeanVolumeCatalan`, step 3 of 7: `vol_B3_eq_8_catalan`

Split from `QOU.Transcendental.MassTheory.BorromeanVolumeCatalan` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanVolumeCatalan.lean`.

Archimedean step: T1 vol_B3_eq_8_catalan
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open Real

/-- **Adams 1985**: The Borromean rings complement `𝓑₃` admits a complete
    hyperbolic structure that decomposes into 2 regular ideal octahedra.

    Total volume = 2 · 4G = 8G.

    This is the categorical identity behind the production literal
    `vol_borromean ≈ 7.32772475341775` in
    `computations/_li_2_q_util.vol_density_borromean`
    (where `mp.catalan ≈ 0.9159655942` is used).

    The narrative reference was the conjecture
    `geom-universality` (retired; record docs/audits/2026-10-11-retired-label-records.md §E); this leg supplies the missing
    Lean identity.

    **Theorem** (was previously an axiom; discharged 2026-06-07).
    `vol_B3` is now defined upstream as the *symbolic* product
    `8 · catalan_G` (in `HyperbolicVolumeTranscendence.lean`),
    superseding the former 15-dps SnapPy literal
    `7.32772475341775`. With the symbolic definition, the
    Adams 1985 identity collapses to `rfl`: there is no longer
    a literal-vs-exact mismatch to bridge.

    The historical reason this was an axiom (a finite decimal
    cannot equal the exact transcendental `8 · G`) no longer
    applies; the SnapPy decimal moved to `KnotRegistry`'s
    data-catalog field while the categorical `vol_B3` carries
    the exact value.

    -- Ref: [adams1985hyperbolic] Adams, C. C. (1985), "The noncompact hyperbolic
            3-manifold of minimum volume", Proc. Amer. Math. Soc. 100,
            601-606. DOI: 10.2307/2045438. The Borromean complement
            decomposes into 2 regular ideal octahedra, each of volume 4G
            (Lobachevsky-Catalan identity), so Vol(𝓑₃) = 8·G. -/
theorem vol_B3_eq_8_catalan : vol_B3 = 8 * catalan_G := rfl

end QOU.Archimedean
