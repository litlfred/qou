# Typed conjecture carriers, wave C4 (2026-12-15)

Owner card 2026-12-14 23:54Z, option *"Typed Prop + non-vacuity witness"* (row in
[`owner-rulings.md`](../coordination/owner-rulings.md)). Bean `qou-cj04`; issue #14523. Earlier
waves: [C1](2026-12-15-typed-carriers-wave-c1.md), [C2](2026-12-15-typed-carriers-wave-c2.md),
[C3](2026-12-15-typed-carriers-wave-c3.md).

**Outcome: no C4 carrier can yet be stated on corpus objects, and no Lean changes.** The rows
fall into two groups.

- **Physical identifications (six rows).** The carrier equates a derived quantity with a
  measured or calibrated one (a mass, a binding energy, a Q-value, `E₀` from CODATA). A
  measured value may not enter a formal statement (owner ruling; `qou-qa-gates`), so these
  have no typed `Prop` on the measured side at all. What *can* be typed is the derived side,
  once it is defined. The comparison with experiment stays a preregistered probe, not a
  theorem.
- **Missing definitions (the rest).** The derived objects the carrier names are caller data.

## Literature

No new claim. The torus-link row restates classical facts (the crossing number of `T(2, n)`
is `n`, for `n ≥ 2`). The Markov-trace object named below is the
Ocneanu trace (Jones 1987).

## Physical identifications

| block | carrier | measured or calibrated side | derived side, still to be defined |
|---|---|---|---|
| `conj:proton-borromean-assembly` | `ProtonBorromeanAssembly R` (caller `mMu`, `mE`, `fBor`, `protonMass`) | `m_p`, `m_μ` (CAL-2), `m_e` (CAL-1) | `F_Bor(q₀)` as a definition; then `2·(m_μ F_Bor − 6 m_e)` is a derived prediction |
| `conj:binding-qbeta-complex-volume` | `ComplexVolumeMatch K` (caller `trDefect`, `measured_volume`) | `𝔙_obs = 𝔈_bind + i 𝔔_β` | the convolution defect `tr_M((Π_free − 1)∘𝓜)(K)` (`fibreDefect` is defined, its argument is not) |
| `conj:rho-k-pair-gen-canonical-form` | `PairGenCanonical`, a `Prop` that already contains `physMass K` with a 1% tolerance | the measured pair-generation masses | nothing further. This carrier puts the target inside a `Prop`; `physMass` is an `opaque` stand-in (default `0`), so the `Prop` mentions the measured masses by name only. Flagged for the owner, not changed here |
| `conj:alpha-k-categorical-closure` | `AlphaKCategoricalClosure q` (caller `resummation`, `Fgeom`, `E0_framework`, `E0_codata`) | `E₀^(cal)` (CODATA) | the categorical `α_k` family (`alphaKStratumWeight` gives the per-stratum weights, not `α_k`) |
| `conj:lepton-mass-tower-canonical` | `lepton_mass_ratio` over `LeptonMassRatioConjecture q` (caller `muon_ratio`, `tau_ratio`) | `m_μ/m_e`, `m_τ/m_e` | the categorical formula `F_ℓ(q)` (caller fields) |
| `conj:lepton-tower-h-n-plus-1-branching` | `lepton_xi q`: a definition (ratios of `br_n q`) | the lepton mass ratios | nothing; the derived side is defined. The conjecture is its agreement with the measured ratios, which is a probe |

## Missing definitions

| block | carrier | what must exist first |
|---|---|---|
| `conj:mass-endomorphism` | `MassEndomorphism R β` (caller `q`, `N`, `z`, `tr_transient`, `tr_descended`, `vol_identity`) | the brane-level coordinates `z_i(β)` (solutions of the gluing equations), `Vol(K_β)`, and the transient and descended trace components as functions of `β` |
| `conj:whipple-rotation-intertwining` | over a caller `WindingLadderData M` | the concrete winding ladder with its rotation (`ChannelIndexedLadder` is a second structure, also caller-supplied) |
| `conj:rho-prefactor-structural` | `RhoPrefactorStructural Z N q` (caller `rho`, `d_lambda_star`) | the SDP multiplicity `ρ(Z, N, q)` and the dominant Young diagram `argmax_λ |y_λ(q) χ_λ(T_w)|` as definitions (the latter needs characters of `H_{3A}(q)`) |
| `conj:crossing-graded-mass-expansion` | `CrossingGradedMassExpansion K` (caller crossing count, depth, coefficients, mass) | the graded coefficients `m^{(n)}_GB` of an atomic braid |
| `conj:lifted-crossing-locality` | `LiftedCrossingLocality K C` (caller masses and local factors; the instance `canonical` collapses it) | the lifted Gröbner–Shirshov mass of a crossing subset |
| `conj:electroweak-higgs-torus-link-triplet` | `EWHiggsTorusLinkTriplet` (caller `crossings`) | the mathematical part is classical (`T(2,4)`, `T(2,6)`, `T(2,8)` have crossing numbers 4, 6, 8); the rest identifies particles with links, which is a modelling assignment, not a statement to prove |
| `conj:staircase-ew-residual` | `StaircaseEWResidual q scale` over a caller algebra `A` | a Hoefsmit (seminormal) representation of the staircase partition `ρ_k` (`HoefsmitRepresentation` has no instance), for every `k`. The intended `scale k = q^{1/(2k−1)}` is a fractional power, so a ring-first statement needs the `(2k−1)`-th root as an adjoined element |

## Out of scope in this wave

- `conj:knot-factor-frobenius-pairing`: the `lean.ref` is the definition `markovKnotFactor`, already built on the corpus trace `heckeMarkovTrace`.
- `prop:weak-spectral-completeness`: a theorem.
- `conj:mass-volume-factorization`: retired to fsh-guts on the owner's card of 2026-12-07 (bean `qou-z4ti`).
