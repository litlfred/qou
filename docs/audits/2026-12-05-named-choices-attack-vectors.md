# Named choices: attack vectors and where the tower, Groebner, network and integral machinery is used (2026-12-05)

Owner, 2026-12-05 14:34Z: look at the structure around the remaining choices (su_q(2) blocks, eigenvectors and eigenspaces, duality, the Dirac operator, continuous and discrete change and step equations, relations on spectral parameters), and see for each where the tower, Groebner-basis, polynomial, electrical-network, invariant and integration results are used. Follows [the dependency audit](2026-12-05-named-choices-dependency-and-consolidation.md) (PR #11907, merged).

**How this was made.** Six read-only agents each took a group of the 24 active rows; a seventh surveyed the machinery. I did not re-run their computations. Items marked *checked* ran exact arithmetic in the agent's scratch space (sympy or Fractions, no float64); nothing here is Lean-checked unless it says so. The literature step was only partly done by the agents (they read the register and audits, not all of `library/`), so every "negative" below is scope (a): this construction alone fails. Nothing was derived.

## 1. What the attack found

| Choice | Result | Detail |
|---|---|---|
| N29 root ζ | Negative (b) for two routes; stays a choice | The grading `E→aE, F→a⁻¹F` is a Hopf automorphism for every `a ≠ 0`, and it commutes with the R-matrix, so neither Hopf compatibility nor braiding picks a root. ζ is the Reeb period on `L(Ω,1)`; nothing upstream fixes Ω. |
| N1 | Reading, new | In `H₃`, `span{1, σ₀, σ₁, σ₀σ₁⁻¹}` equals `H_{σ₀}·H_{σ₁}`, the Bruhat interval `[e, σ₀σ₁]` (rank 4, *checked*). The mirror order gives a different space. So N1 reduces to "each simple crossing at most once, in order 0 then 1"; the order is a chirality choice. Weights `qh`, `−q⁻¹h` are the roots of `x² − h²x − h²`, swapped by the bar involution. |
| N2 | Reading, new, one q | With the six photon parameters free and only `γ(φ)γ(ψ) = V³` imposed, the solutions at `q = 2` are exactly `φ₀=φ₁=ψ₀=ψ₁=0` and `{φ₀₁,ψ₀₁} = {qh, −q⁻¹h}` (*checked at one q*). So term-by-term neutrality comes out as a consequence there. To prove: over a domain with `h ≠ 0`, `h²+2 ≠ 0`, the factorisation forces the four coefficients to vanish (Groebner certificate over `ℚ(q)`). |
| N3 | Reading, new | `Vᵏ = aₖ + bₖV + cₖV²`; a product `(1+xV)(1+yV)` has constant coefficient 1, so it equals `Vᵏ` only if `aₖ = 1`. Computed `a₁ = a₂ = 0`, `a₃ = 1`, `a₄ = −h²`, `a₅…a₈` non-constant. So `k = 3` is the least exponent and then `x+y = h²`, `xy = −h²`. N3 becomes "the least word that is a two-photon bound state". |
| N5 | Negative (a) | `tr σ^{2g} = q^{2g}[3] + q^{−2g}` satisfies a second-order recurrence with roots `q^{±2}` and never truncates, so "1, 2, 3" is not forced. Choosing `q²` a primitive cube root to stop at 3 is selection against data, a fit. Pure 2-braids are `σ^{2k}`, so `lk = g ⇒ T(2,2g)` holds; why a lepton has two strands stays open. |
| N8 | Derived given `n = 1` | `B₁` is trivial, so any one-strand closure is the unknot and the trace of the empty word is 1. What stays chosen is the strand count. |
| N26 | Negative (a) as worded | Fails on the audit's own table (two 6-crossing links at `lk = 3`; the 3-chain for three components). Pure-braid replacement is a finite check. |
| N9 | Reading | `V` has weights `K = q^{±1}`, single-strand trace `[2]_q`. A baryon with pairwise `lk = 0` has mixed crossing signs, so "positive" in N9 must mean the weight orientation, not the crossing sign. |
| N13 | Reading, partial | The quantum trace of a ribbon category is functorial (`Tr_q(x⊗1) = [2]Tr_q(x)`), so the Markov property holds once the closed-diagram layer is chosen; N13 reduces to that layer choice. "Compatible with inclusion" alone leaves a Choquet simplex of traces (Negative a). Tool: Thoma/Wenzl extremal characters. |
| N32 | Negative (a) for dual weights; Reading | For `su_q(2)` the transpose braiding is the same matrix, so dual weights never produce `q → q⁻¹` (*checked*). `U_q(sl₂)` with opposite coproduct is `U_{q⁻¹}(sl₂)`, so N32 is equivalent to "antiparticles are objects of the reversed-braiding category". |
| N33 | Structural: the choice is the pivotal insertion | Weight-space traces of a `U_q`-linear braid are Weyl-symmetric, so the `T₃ = ±½` sector difference is exactly 0 without a weight-dependent insertion (*checked*). With the pivot `K^{⊗3}` the difference is `T·(q⁻⁵ − q⁻⁷)`. So N33 is exactly K versus K⁻¹, which the label ruling fixes. |
| N30 | Partly derived | `Hom(1, W^{⊗3})` is the `(1³)` sign channel with multiplicity 1, where each σ is the scalar `−q⁻¹`, giving `(−q⁻¹)^{n₊}(−q)^{n₋}`. What stays is "the hadron lies in `Hom(1,·)`", the same input as N34. |
| N31, N11 | Definition; stale | N31 is the closure class in the annular skein, a record of what is kept. N11 waits for the γγ redo (#7876). |
| N17 | Nothing new | Same content as PR #11733. |
| N18 | (b) on the whole-word alternative | `R̂ₖ` is multiplicative under ⊔ and #; a whole-word additive mass `F(R̂)` needs `F(ab) = F(a)+F(b)`, so `F = c ln`, but the slot functional is not a log (`f(1) ≠ 0`). On split unions N18 is a reading forced by cluster decomposition; the connected-sum part stays a choice. |
| N20 | Reading | N20 is exactly "the slot uses the antisymmetric Hecke channel" (eigenvalue `−q⁻¹`, factor `1 + xq⁻¹`); the symmetric channel gives the bosonic product with a pole at `x = q`. Nothing in the colour-k cable forces the channel. |
| N24, N25 | One observable for the sign | For `0 < x ≤ 1` and `f` strictly increasing, the sign of the defect is `σ·ε` (overall sign times orientation), so for the sign of binding N24 and N25 are one choice. Magnitudes differ by the theta factor. N25 vector: `q`-difference and bar duality are quasi-invariant and do not discriminate (Negative a); spectral parameter and Dirac untried. |
| N12 | Reading, one new lead | Tree factors `V₁, V₃, V₅, V₇` have dimensions `[2k]`; `T(2,2k)` has genus `k−1`, so the slots are genera 0 to 3. The window `0 < g < 4` equals the tree's factors minus the unit slot. Spectrum alone cannot pick `k ∈ {2,3,4}` (Negative a). |
| N15 | Derived for the V₁ factor only | The only tracial state on `M₂(ℂ)` is `Tr/2`, so `1/dim V₁ = ½` is forced once the V₁ factor is a unital tracial state. The mixed form `(Tr/2) ⊗ qTr` is not derived. |
| N28 | Reading | Contracting `R` with `e∧e` into a 4-form needs an SO(4)-invariant in `Λ²⊗Λ²`; that space is 2-dimensional (`ε` Palatini, `δ` Holst). So N28 shrinks to "a rank-4 frame exists, and `ε` rather than the Holst term". The discrete q-difference Dirac operator has no metric or `ε`, so it cannot produce the frame (Negative a). |
| N34 | Negative (b) for Hecke alone | The Hecke relation holds for any multiplicities, so rank is extra datum. `z_r = q^r/[r]` (*checked* `r=2` gives convention D), so one ruled trace cannot give both ranks 2 and 3. Stays an axiom. |
| N35, N36 | Derived for V | With `e = q − σ`, `e² = [2]e` is the Hecke relation; rank-one `Λ²V` gives `tr e = [2]`. So Temperley–Lieb follows from Hecke plus rank-one `Λ²V` (answers bean qou-x09d for V). For W the antisymmetric channel has dimension 3, so it fails. "Every pair" is untried (Dirac/Fock route). |
| N42 | Negative (b) for anomalies | Anomaly polynomials are homogeneous in Y, so they fix ratios, never the scale. N42 is a scale choice against `T₃`; irreducible unless a second anchor appears. |
| N40 | Selection; drop unless derived | `[3][4] = [2]·dim_q Sym²(rank 3)`, but equally `dim_q Λ²(ℂ⁴)·[2]`, so the reading does not single out `(3,4)` (Negative a). The Fermi channel forbids Sym² on matter, which would exclude the first reading. |

## 2. Where the tower, Groebner, polynomial, network and integral results are used

From a read-only survey; I did not open most proofs. Paths relative to `folio/quantum-observable-universe/lean/QOU/` (SM = `StandardModel`, MT = `MassTheory/MTower`, GS = `GrobnerShirshov`, MX = `MathlibExt/Electrical`).

| Choice | Tower | Groebner | Polynomials / invariants | Networks | Integration |
|---|---|---|---|---|---|
| N29 | none found | none | Reeb rotation blocks (cyclotomic condition) | none | Reeb step; Kashaev-type integral untried |
| N1, N2 | SM/PhotonBlockCharacters | GS/HeckeGSThree, SM/ParticleSPolyRelations | SM/PhotonWeightsForced | none | none |
| N3 | borromean-word-minimal | GS/HeckeGSThree (minimal-word search unused) | borromean-character-fibre | none | none |
| N5 | SM/EvenLeptonLadderS5Equivariance | none | SM/TorusFamilyTrace (Chebyshev-type recurrence) | none | none |
| N8, N26, N9 | MT/BraneTowerIsospinBlind | none | SM/QuarkHyperchargeFromDeterminant | none | SM/OqSU2HaarYukawaAndPodlesHiggs (Haar) |
| N13 | **strongest**: markov-trace-inductive-limit, MT/BratteliKron | GS/ElectricalTL, GS/HeckeChainNormalForm | MT/JonesWenzlBar | MX/LadderContinuedFraction (one rung = one Kron step), MT/KenyonChainKron | none |
| N12, N15 | hoefsmit-ew-cell-content | none | SM/TorusLinkElectroweakSchurRatio | none | none |
| N17, N18, N20 | MT/BratteliKron, MT/ColourFidelity | none | MassTheory/LevelSelectionLogarithmic | MX/Kron, MX/KronSchur (Kron reduction is local and additive) | MT/H4Integral |
| N24, N25 | MT/ColourFidelity, MT/ColourTailBound | none | MT/ChebyshevStates | MX/KronSchur (Schur complement as fidelity-like ratio, unverified) | none |
| N28 | none | none | palatini-trace-reversal | MX/CartanMaxwellContinuumLimit, MX/FacetStellarCotan | variational-equations |
| N34, N35, N36, N42 | SM/ColourBridge, SM/MatterHalfFromParity | GS/HeckeGS (not used for "every pair") | SM/HyperchargeWittClass | none | none |
| N30 to N33 | MT/ColourFidelity, SM/ColourSingletFramingPhase | none | SM/ChargeConjugationTrace | none | none |
| N40 | MT/JonesWenzlPaths | none | q-integers | MX/LadderContinuedFraction (unverified) | none |

Groebner results turn up only for N1 to N3, N13 and N35 to N36 (a possible use). Electrical-network results turn up only for N13, N17 to N25, N28 and N40. Every other cell above reads none found (the survey searched by name and did not open most proofs). Star-triangle equals braid relation R3 is `MX/StarTriangleDuality` (docs/audits/2026-12-01-electrical-collision-network-triage.md).

## 3. Most promising next steps

1. **N2 and N3 by a Groebner certificate over `ℚ(q)`.** Prove that `γ(φ)γ(ψ) = V³` forces `φ₀=φ₁=ψ₀=ψ₁=0` for generic q, then the least-exponent claim `a₁ = a₂ = 0`, `a₃ = 1`. Would turn two named choices into a theorem about two-photon bound states, given N1.
2. **N18 from tower plus Kron additivity.** `MX/Kron` is local and additive and `MX/LadderContinuedFraction` makes one rung one Kron step; tying Bratteli consistency to that might derive piece-locality on split unions.
3. **N15, N28 and N33 as small Lean statements:** tracial states on `Matrix (Fin n) (Fin n)` are `τ(1)/n · Tr`; `finrank` of the SO(4)-invariants in `Λ²⊗Λ²` is 2; `Tr_{wt μ}(ρβ) = Tr_{wt −μ}(ρβ)` for every `U_q`-linear β.

Not derived by any attack: N29, N5 (the count 1, 2, 3), N13's layer, N34, N42, N40.
