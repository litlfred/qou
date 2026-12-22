# The Noetherian cleave: what holds in every model, what needs condition 3(b) (2026-12-18)

Owner, thread "Find what is tractable in the N table", 18:51Z: "scan to see if noetherian vs not is a good cleave for pullback of other results"; 18:55Z: "do the cleave".

## Why the cleave is clean
Bichon (`bichon2003`): for every n ≥ 2 and every E ∈ GLₙ with tr(E⁻¹Eᵀ) = −(q + q⁻¹), there is a fibre functor of rank n on the same monoidal category Rep U_q(sl₂). Condition 3(b) (the vacuum ring R⟨τ(V)⟩/(τ(η)) is Noetherian) holds only at n = 2 (`zhang1998`, `walton-wang2016`). So:

- **Every model (pulls back):** any statement made inside C, before τ, is invariant under monoidal equivalence. It holds for all n, Noetherian or not. Examples: Temperley–Lieb fusion; quantum dimension [2]_q; the Axiom 5a facts (`FibreRankTwoAndE0Closure` §1, "0 fibre-rank hypothesis"); Markov selection z = q³/(q²+1) on TL_n([2]_q); colour weights w_k = τ(P_k); Hecke and Ocneanu weights; braid representations on Hom spaces; link invariants.
- **Needs 3(b):** any statement that uses rank_R, tr_R on fibres, classical exterior counts C(n, 2), or growth of the coend. Examples: rank τ(V_k) = k + 1; C(n, 2) = 1 (volume from rigidity, SU(2) emergence rank); the weak doublet; equal-weight fibre traces 1/dim W_s and the Koide 2/3; unitarity at rank two; GKdim of the coend = 3.

## What this PR re-points
- Register (`intro-named-choices.md`): the derived-table row that bundled the Markov parameter and colour weights with the Koide quotient and 1/dim W_s is split. The first two rest on the axioms and the Ocneanu–Jones trace; the last two rest on 3(b). The other derived-table rows that listed N46 now list condition 3(b).
- Blocks that said "given N46" now say "given the Noetherian vacuum ring (condition 3(b), former N46)": why-b3, genus-filtration-derivation-chain, eightfold-open-problems (2), flavoured-quantum-observable-universe, intro-classification, intro-key-results, h3-markov-wenzl-weights-context, aether-coend-growth-and-tl-trace, emergence-intro, su2-emergence, su2-emergence-volume-determinant, volume-from-rigidity, volume-from-rigidity-proof, transcription-fibre-rank-two, quantum-universe-axiom-motivation.
- `conj:fibre-polynomial-growth` gets a status paragraph: derived from 3(b); its heading reads "Former named choice N46".

## Lean
Keyword scan (`FibreRanks|PolyBounded|_of_growth|natRank_eq_two|exteriorSquareDim|…`) finds 28 files. Of those, the following carry the n = 2 hypothesis and can now cite 3(b): VolumeConstraintForcesFibreTwo, FibreGrowthWeakPremises, FibreRankGrowth, FibreRankGrowthDischarge, FibreRankTwoAndE0Closure (§2), VacuumRingCupHilbert, CategoricalFoundations, FlavourVolumeForcesDimThree, SU2EmergenceRankForced, TranscriptionFibreRankTwo, VolumeForm, VolumeFormDegree, volume_from_rigidity, SelfDualSectorConfinement, ConstituentStrandFibreGrowthAndFatComplex, PostLandingSmClassDischarges. The hits in MathlibExt and InformationTheory are a different `PolyBounded` (complexity growth) and are not on either side. The 57 files under `QOU/PreTranscription/` are on the every-model side by construction. No Lean is changed by the cleave. Adding the field to `QuantumObservableUniverse` is a follow-up.

## Not done
The sweep of pre-τ (quantum-universe) blocks into the vacuum-ring formalism, which the owner asked for at 18:49Z, is a separate pass.
