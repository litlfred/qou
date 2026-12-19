# The n–p conditional: problem statements, attacks and prior art (2026-12-18)

Owner brief 2026-12-18 14:08Z: send a sibling for each SM conditional, state the problem in physics terms and in at least two mathematical terms, catalogue the attempts, launch agents on the tractable attacks, run a deep literature search, ingest and attack. The PR follows the owner card "Draft PR: Lean, audit, refs" (15:36Z).
Thread "Close the n–p splitting conditional". Scope (a): nothing is wired and no scored row moves. CODATA appears only as a comparison target. The working files are in the project folder `np-conditional-2026-12-18/`: preregistrations (each written before its probe), probes and notes. The project doc "Δm_np conditional: problem, attacks and prior art" carries the full catalogue.

## The conditional

The row `delta_m_np` (and `m_n`, `q_beta_free_neutron`) is 1.276089 MeV (−1.33 %), conditional on `conj:decay-energy-scale` (C3), `conj:weak-amplitude-weight-trace` and `conj:bridge-a-factorizable-action`:

    (m_n − m_p)/m_e = (q − q⁻¹)(t/3) · [2]²/m_rw · 1/(1 − ħ²) = −P(q)(q² + 1)/(3q³(2q − 1)),   t = 3 − (q − q⁻¹)⁴[3].

## Results

| attack | verdict | Lean (ring-first, no sorry; axioms ⊆ {propext, Classical.choice, Quot.sound}) |
|---|---|---|
| A1 tower pairing | The self-pairing T is **forced, given positivity**: in an ordered ring, an additive involution with a·a* ≥ 0 is the identity. Bar fails this, with (q − 1)(q⁻¹ − 1) < 0 for q > 0, q ≠ 1. The Galois pairing has self-weight −ħ² and is not a full tower. Algebra alone allows both pairings, because the Markov trace is bar-equivariant on H₃. | `QOU.Nuclear.NPSelfPairingForced` (11 theorems) |
| A2 premise N | A definite-charge functional factors through one weight sector (`sector_support`). Θ = Δ·F·ρ commutes with σ₀ and σ₁, swaps W_μ and W_−μ, and inverts K. A tracial functional on any algebra with a full set of matrix units is the sum of its corner values, and a unital one has corner value 1/dim (`NPSectorTracialState`, stated over a bare ring); on End(W) this is c·trace (`OpenStrandTraceUniqueness.tracial_eq_smul_trace`), and a unital one is tr/3. **Open owner choice:** K⊗³ in the observable or in the density. The corpus's Markov = Haar/KMS state puts K in the density (Bichon–De Rijdt–Vaes eq. 1.1, Prop 2.10). Conditioned on charge, it gives split 0. | `NPPremiseNSuperselection`, `NPChargeSymmetryTheta`, `NPSectorTracialState` |
| A3 electron count | The skein split [4]/q³ = m_rw + q⁻⁴[2]² makes [2]² the free two-unknot channel. Uniform per-state axioms give 4 (K1); the 12-07 quantum-dimension ruling gives [2]² (K2). [4] is the achiral electron mass, not a count. So [2]² is a choice (the owner's 12-07 ruling), not forced. | `NPElectronCountHabiro` |
| A4 Habiro norm | T⁻¹ = 1 − ħ² lies in Ẑ[q]. T = q²/(2q − 1) lies in no Habiro ring, since N(2ζ_ℓ − 1) = 2^ℓ − 1. 1/(3 − [2]) is excluded too. Neither T nor T⁻¹ is a GSWZ norm f·τf. Habiro membership does not single out the tower, which is in tension with A1. | `NPElectronCountHabiro` |
| A5 Bridge A | `aetherFactorizable` is now an `instance`, with no resolution conflicts. For every signed 3-strand word w there is x ∈ TL₃ with `lv 2 x = monodromyInf w`, ρ_p x = w(A) and ρ_n x = w(B) (`nucleon_on_aether`, `borromean_on_aether`). This is the label only; the number does not change. | `QOU.MassTheory.NucleonAetherLink`; `BridgeAAetherInstance` |
| A7 second order | No source found for the u² remainder (3/2 in the cell against ≈ 2.73 back-solved). | — |

## Prior art added

`folio/references/`: gasser-rusetsky-scimemi2003, koelink1996lectures, mathas-soriano2006, itoh2015-q-schur-weyl, geer-patureau-mirand-virelizier2011, belkale-fakhruddin-mukhopadhyay2023, toledano-laredo2000, etingof-geer2006, brochier-jordan-snyder2018, wick-wightman-wigner1952.
Each title, author list and identifier comes from the arXiv abstract page, opened 2026-12-18. Wick–Wightman–Wigner is the exception: it was read through lecture notes, and its issue and DOI are unverified. Licences were not checked, so these are light ingests.
These are cited from `conj:decay-energy-scale`, `conj:weak-amplitude-weight-trace`, `rem:np-split-galois-pairing` (also GSWZ 2024 and Bichon–De Rijdt–Vaes, already in the corpus) and `conj:bridge-a-factorizable-action`.
Not added (unverified here): Bezrukavnikov–Finkelberg–Schechtman, Beilinson–Drinfeld *Chiral Algebras*, Lurie *Higher Algebra*.

## Open for the owner

1. Where K⊗³ sits: observable, density, or the mixed reading as a named choice (card in the thread).
2. Whether "the action's n-body sector is the aether tower" (Bridge A's real content) is pursued (Ward/Sugawara route).
3. The second-order remainder needs a new ingredient; no candidate is known.
