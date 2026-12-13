# Forces and vertex operators: the catalogue filled, with a completeness audit (2026-12-13)

Owner, verbatim (2026-12-13): *"Fill up that catalog and make sure there's nothing missing."*

Scope (a): a survey plus two exact probes. Nothing is wired, no row changes, no Derived claim, no measured value enters any proof or
any computation. This extends [`2026-12-12-forces-and-vertex-operators-catalogue.md`](2026-12-12-forces-and-vertex-operators-catalogue.md)
(PR 13815, not merged; this document is stacked on it). Where the two differ, this one is newer. Plain words first, because the owner is a
mathematician: a **vertex** is one point where particles meet in a Feynman diagram, and it corresponds to one term of the Lagrangian; a
**force** between two particles is a vertex pair plus a range law.

## 0. Basis, status words and limits

**Status words (strict, as in the catalogue).** **Derived**: a compiled sorry-free Lean statement with no open hypothesis class. **Conditional**:
a Lean class with no instance, or a premise the owner ruled. **Reading**: an interpretation. **Imported**: taken from standard physics.
**Gap**: nothing in the corpus. **Nothing in this document earns Derived as a force.** Where a Lean theorem proves an algebraic fact, the row says
exactly which fact.

**What was read.** The catalogue (all of it), the SM-36 synopsis (`introduction/intro-sm-completeness-synopsis.md` on `main`), the SM term ledger
(PR 14055, `docs/audits/2026-12-13-sm-term-ledger.md`), the `ACCURACY.md` scorecard lines on `main`, and the heads (docstrings and statement lists, not proofs) of the Lean files named
in the tables. `corpus_search` (MCP and CLI) was **not run** and the beans mount was **not available** in this container, so a vertex object written in other words, or a bean body, may
exist that this audit missed (negative scope: I searched file heads by name and grep; I did not search by meaning).

**Physics values** (last column) are recalled from the Particle Data Group review and standard textbooks (Peskin and Schroeder; Griffiths), **not re-fetched**, and are
for comparison only. They are order-of-magnitude orientation.

**Strand count.** "True strand count" below means the braid index of the word. Per catalogue section 6g, every *particle* word (electron, photon, nucleon) lives on
**3 strands (H₃)**; a quark or neutrino is a letter inside such a word, not a strand. The boson carriers are torus links whose braid index is `min(p,q)` for `T(p,q)`
(Murasugi), so T(2,4) (W), T(2,6) (Z), T(2,8) (Higgs) are 2-strand words σ₀⁴, σ₀⁶, σ₀⁸ in B₂, and T(3,5) is a 3-strand word. This is a fact about the knots; whether the
corpus intends the knot as the boson, or the carrier of the force, is a role question (catalogue section 3, item 7, section 6b), unresolved.

## 1. The master table: every interaction vertex type

Vertex types are the standard list for the Standard Model in unitary gauge (no ghosts, no Goldstones; Peskin and Schroeder, Appendix A), recalled not fetched: 4 fermion–gauge,
3 triple-gauge, 5 quartic-gauge, 7 scalar. That is **19 vertex types**. The first four columns define the row; the QOU columns follow.

### 1a. Fermion–gauge vertices (4)

| Vertex | Mathematical definition (channel) | Vertex word, strand count | Pairs that interact | Coupling / weight | Range law | Status | Lean file or class | Physics (comparison only) |
|---|---|---|---|---|---|---|---|---|
| **f f γ** (EM) | diagonal Cartan (U(1)) channel of the double braid, scalar q^{a·Q₁Q₂} | photon γ = 1+φ₀σ₀+φ₁σ₁+φ₀₁σ₀σ₁⁻¹ ∈ H₃, **3 strands**; chiral letter σ₀σ₁⁻¹ | Q₁Q₂ ≠ 0 (e, p, u, d; not ν) | tree q[9]_q[10]_q = p₊·[2][9][10] (one fused vertex, k = 1, identity proved: `VertexAverageIdentities.lean`); α_EM Conditional (Form B −2.38σ); **exponent a undetermined (T1, section 4)** | massless, r→1, infinite; 3D 1/r shape imported (classical lattice Green function) | **Reading** (force); photon word Lean-defined; α Conditional | `QOU/Photon.lean`, `StandardModel/LeptonPhotonResponse.lean`, `StandardModel/TwoPhotonExchange.lean`, `Nuclear/VertexAverageIdentities.lean` | α ≈ 1/137, range ∞, force 1/r² |
| **f f′ W** (charged weak) | exchange channel: off-diagonal h = q − q⁻¹ between the two T₃ states of the rank-2 self-dual doublet, left-handed only | W: σ₀⁴ ∈ B₂ (**2 strands**, T(2,4)); carrier T(3,5) (**3 strands**, braid index 3); vertex factor (1+o)⁻², o = tanh ln q | left-handed doublet partners (u_L d_L, ν_L e_L) | exchange h = 0.209 at q₀; vertex factor exponent 2 underived; g not derived | **no contact range produced** (needs ~576 strands at fixed q₀: negative, section 6e of the catalogue) | **Conditional**; range **Gap** | `BraidsAndKnots/WeakDoubletTLBraid.lean` (PR 12550), `Nuclear/OneSidedVertexNormalisation.lean` (class `TwoVertexOneSided`, no instance), `StandardModel/WeakDecayKMSPassivityAndCouplings.lean` | g ≈ 0.65, G_F ≈ 1.17×10⁻⁵ GeV⁻², range ≈ 2×10⁻³ fm |
| **f f Z** (neutral weak) | diagonal channel of the weak triplet, vector and axial parts | Z = T(2,6): σ₀⁶ ∈ B₂ (**2 strands**). **No separate neutral-current vertex word found, and no V/A split for Z found** | all fermions | sin²θ_W: tree 3/8 given N12 and N34 (Derived given those choices); running to M_Z Conditional (−1.94σ) | none stated (contact range not produced, as for W) | **Conditional** (`conj:electroweak-higgs-torus-link-triplet`); vertex word and range **Gap** | `StandardModel/ElectroweakTriangleAndWeinbergRG.lean`, `ElectroweakBringSchwingerBridge.lean`, `TorusLinkElectroweakSchurRatio.lean` | g/cosθ_W, sin²θ_W ≈ 0.231, range ≈ 2×10⁻³ fm |
| **q q g** (strong) | colour channel of the rank-3 W: Casimir differences | V = σ₀σ₁⁻¹; Borromean core V³ = (σ₀σ₁⁻¹)³ (6 letters, γγ-selected, writhe 0, handed factor exactly 1); nucleon 11 letters on **3 strands**; gluon pair σ₀σ₀ (2 letters inside the 3-strand word) | coloured pairs only | Casimir exponents q q̄ singlet −8/3, octet +1/3: **follows from n = dim W = 3 and the SU(n) quotient (T2, section 4), no longer merely imported**; α_s Conditional (upward two-loop RG) | confinement; no 1/r from the dispersion; Conditional k-strand bond λ̄_π/k for the residual force | **Reading** (force); colour W is N34, a chosen axiom datum | `StandardModel/StrongCouplingBetaCascade.lean`, `ColourBridge.lean`, `ColourStrandCount.lean`, `ColourTripletCommutant.lean`, `Su3Su2U1Z6GroupAndCommutant.lean` | α_s ≈ 0.118 at M_Z, large at ~1 GeV; confined |

### 1b. Triple and quartic gauge self-couplings (8)

| Vertex | Definition | Vertex word, strand count | Pairs | Coupling | Range | Status | Lean | Physics |
|---|---|---|---|---|---|---|---|---|
| **γγγ, γγZ…** (photon self-coupling) | none at tree level (abelian) | none; photon exchange **forces neutrality**: γ(φ)γ(ψ) = V³ and commuting give φ₀ = φ₁ = ψ₀ = ψ₁ = 0 and q²(φ₀₁+ψ₀₁) = (q²−1)² | none | n/a | n/a | the algebraic identity is **Lean-proved** (`exchange_forces_neutral`, 0 sorry); that this *means* no photon self-coupling is a **Reading** | `StandardModel/TwoPhotonExchange.lean` | none at tree level (light-by-light only via loops) |
| **W W γ, W W Z** | non-abelian part of the SU(2)_L curvature (row 2, YM[2]) | **none**; only the knots W, Z | W± with γ, Z | none | none | **Gap** (row 2 itself: fibre rank 2 Derived, continuum action Conditional) | none found for su(2) structure constants (`Su2Generators.lean` is the binary dihedral group, a different object) | g_WWγ = e |
| **W W W W, W W γ γ, W W γ Z, W W Z Z** (4 quartics) | quadratic in the structure constants of row 2 | none | | none | none | **Gap** | none | derived from the triple coupling in the SM |
| **g g g** | cubic term of the SU(3) curvature, f^{abc} | none as a braid word. The coefficient tensor f^{abc}, d^{abc} is Lean-proved: antisymmetry of f, symmetry of d, Jacobi (bean qou-t3zb, "math-only core", 0 sorry) | gluons | α_s (above) | confined | tensor **Derived as mathematics of SU(3)**; QOU vertex word **Gap**; that W carries an SU(3) action is N34 | `StandardModel/Su3StructureConstants.lean` | α_s |
| **g g g g** | quadratic in f^{abc} | none | gluons | α_s² | confined | **Gap** (same tensor) | `StandardModel/Su3StructureConstants.lean` (tensor only) | α_s² |

### 1c. Scalar (Higgs) vertices (7) and the second doublet

| Vertex | Definition | Vertex word, strand count | Pairs | Coupling | Range | Status | Lean | Physics |
|---|---|---|---|---|---|---|---|---|
| **f f H** (Yukawa), three families | spin-independent scalar exchange; the Yukawa coupling is replaced by a volume ratio (m_μ/m_e = Vol(4₁)/ħ_q²) | H = T(2,8): σ₀⁸ ∈ B₂ (**2 strands**); Higgs field 4₁; Higgs vacuum idempotent e⊗e | all massive fermions | y_f ∝ m_f. m_e: CAL-1 input. m_τ/m_e Derived given N5, N46. m_μ Conditional (+211 ppb at the proton pin). Quark masses Conditional. | Yukawa; none stated | **Conditional**; as a **vertex operator: Gap** (it is a mass relation, not a vertex with a range) | `StandardModel/HiggsPlancherelAndSpectralTrace.lean`, `OqSU2HaarYukawaAndPodlesHiggs.lean`, `TypeBMuonEquipartitionDischarge.lean`, `BringA4SeesawPMNS.lean` | y_e ≈ 3×10⁻⁶, y_t ≈ 1, range ≈ 1.6×10⁻³ fm |
| **H H H** (cubic self-coupling) | from the Higgs potential (row 22/23: μ², λ) | none | H | λ via the spin-1 Plancherel ratio and a two-loop RG: m_H +0.43σ (Conditional); prefactor Open | none | **Conditional** (coupling), vertex word **Gap** | `StandardModel/HiggsPlancherelAndSpectralTrace.lean` | λ ≈ 0.13 |
| **H H H H** (quartic) | row 23 (quartic λ) | none | H | as above | none | **Conditional**, vertex word **Gap** | same | |
| **H W W, H Z Z** | covariant kinetic term of the Higgs (row 21) | none | H with W, Z | tree ρ = 1 stated as custodial W(A₃) symmetry (SM-36 synopsis) | none | **Gap** as a vertex word; the symmetric (3)-idempotent is the row-21 object (Conditional torus-link triplet) | `StandardModel/HiggsPlancherelAndSpectralTrace.lean`, `ElectroweakVevGaps.lean` | g m_W |
| **H H W W, H H Z Z** | same term, second order | none | | | | **Gap** | | |
| **Second doublet H₂** (rows 28, 29, beyond SM) | (2,1)-hook idempotent kinetic term and the (3)↔(2,1) portal | none | H, H₂ | M_{H₂} threshold Conditional; portal δk Derived as an identity | scalar exchange, range not stated | rows 28, 29: slope shift proved; threshold Conditional; portal feeds the muon (Conditional) | `StandardModel/TypeBFoldingChiralityObstruction.lean`, `TypeBMuonEquipartitionDischarge.lean`, `TwoStageWeinbergThresholdRG.lean` | no SM counterpart |

### 1d. Flavour, neutrino and CP vertices (the gaps named in the request)

| Vertex | Definition | Vertex word, strand count | Pairs | Coupling | Range | Status | Lean | Physics |
|---|---|---|---|---|---|---|---|---|
| **CKM flavour-changing charged current** (u_i d_j W) | charged-current vertex dressed by a generation overlap matrix | W vertex as above; generation label is **not a strand** | quark doublets of different generations | skew-Cayley CKM scored; three-generation premise `EquivariantGenerationBridge` unproved (null-homology premise on Σ₄) | as W | **Conditional** | `StandardModel/BringGenerationSplitAndCKMTexture.lean`, `ElectroweakTriangleAndWeinbergRG.lean`, `ComplexSkewCayleyJarlskog.lean` | |V_ud| ≈ 0.974, θ_C ≈ 13° |
| **Flavour-changing neutral currents** | absent at tree level in the SM (GIM mechanism) | **none**: needs the Z vertex word, which does not exist | | | | **Gap** (cannot even state the tree-level absence in the corpus) | none found | suppressed; rare decays only |
| **Neutrino charged current** (ν_L ℓ W) | left-handed doublet vertex with unknot letter ν | ν = unknot letter inside a 3-strand word (Vol 0, tree mass 0); W vertex as above | ν_L, ℓ_L | m_ν1 = 0 Derived given N5; PMNS Conditional (`conj:bring-a4-seesaw-pmns-weinberg-lock`) | as W | **Conditional** | `StandardModel/NeutrinoUnknotSweedlerLift.lean`, `NeutrinoUnknotSweedlerMassLift.lean`, `BringA4SeesawPMNS.lean` | |
| **Neutrino neutral current** (ν ν Z) | as the f f Z row | none | ν ν | none | none | **Gap** | none found | |
| **Dirac neutrino Yukawa, Majorana mass** | row 27 Y[0,0] (ν_R Yukawa, Type-I seesaw); row 30 K[2;(0,0)] (Weinberg d = 5, Δ L ≠ 0) | none | ν_L, ν_R | uniqueness of the d = 5 operator proved (flat d ≤ 4 exhaustion); M_R threshold Conditional; m_ν₂,₃ +0.80 %, +1.92σ | contact (d = 5) | **Conditional** | `StandardModel/BringA4SeesawPMNS.lean`, `WeinbergOperatorRgAndChiralQuarkRatio.lean` | m_ν ≈ 0.05 eV |
| **θ_QCD, CP violation** | row 4 YM[3, θ] | none | | θ̄_tree = 0 for the skew-Cayley form (Conditional); loop bound unproved | n/a | **Conditional** | `StandardModel/StrongCPNearestNeighborSU3.lean`, `ThetaQcdFramingCp.lean` | θ̄ < 10⁻¹⁰ |

### 1e. Effective and residual forces, gravity, beyond-SM rows

| Force | Definition | Vertex word, strand count | Pairs | Coupling | Range law | Status | Lean | Physics |
|---|---|---|---|---|---|---|---|---|
| **Nuclear (pion exchange)** | bond of k crossing strands, each decaying e^{−r/λ̄_π}: g(x) = r^{−\|x\|}/(r−r⁻¹) | k-strand bond over the 3-strand nucleons | nucleon pairs | step length λ̄_π is an input | λ̄_π/k; k = 2 gives 0.53 fm (coincidence with two-pion exchange, not proved) | **Conditional** | `Nuclear/StrandPairBondRange.lean` (`CrossingStrandBondRangeHypothesis`, no instance), `BondStrandDecay.lean` | range ≈ 1.4 fm |
| **Coulomb in a nucleus** | the f f γ vertex summed over proton pairs; cell radius c = q₀², one γγ vertex of two letters | σᵢσᵢ₊₁⁻¹ | proton pairs, Z(Z−1) | 1/c scaling proved; step count two is the hypothesis | 1/r imported from the Maxwell comparison | **Conditional** | `Nuclear/CoulombCellFibreSteps.lean`, `CoulombCellVertexNorm.lean`, `CoulombHeckePairWeight.lean` | Z(Z−1)α/r |
| **Spin-orbit** | shell term C = −(q₀−1) in a folded-Yukawa well | not a vertex | nucleon in mean field | factor 2 relative to the corpus κ = q−1 underived (PR 12145) | surface-peaked | **Conditional** (conjecture premise) | `Nuclear/FoldedYukawaShellTerm.lean` | ~0.1 ħω |
| **Three-nucleon force** (row 32 K[3;A₃]) | arity-3 Möbius cumulant on the tetrahedral cell | none beyond the cell | nucleon triples | cumulant and G-parity proved; scale Conditional | cell scale | **Conditional** | `StandardModel/MiyazawaMagneticMecAndTwoStageBottomRG.lean`, `TransferChannelAndQuantumPressureCalculus.lean` | Miyazawa 2π exchange |
| **Pati–Salam contact** (row 31 K[2;(3,2)]) | colour–weak Schur complement, d = 6 | none | quark–lepton | Sweedler mean and Δ(3B) = 0 proved; scale Conditional | contact | **Conditional** | `StandardModel/PostLandingSmClassDischarges.lean` | M ≳ 10⁶ GeV |
| **Gravity** (rows 33–35) | `def:graviton` is conjectural: an idempotent g in End(X⊗X) under P₊(r⊗r), orthogonal to e⊗e; rows 33–35 are the Regge hinge deficit, quantum-pressure gradient and chiral quantum pressure | **none**; no g constructed | all | missing; G_q = α/(8 m_e) conditional on Catalan's constant; no Newton-constant comparison | missing | **Gap** (rows 33–35: positivity and identities proved, continuum Open) | `StandardModel/TransferChannelAndQuantumPressureCalculus.lean` (calculus only) | G, range ∞ |
| **Balanced-writhe neutral knots** (row 36) | closed zero-net-writhe braids in ker ρ_{G_SM} | e.g. 4₁ = (1,−1,1,−1) | gauge-silent; couple only to rows 33, 34 | open dichotomy | n/a | **Gap** | zero-instance `PhysicsSmCompletenessAgainstQouQuestion` | |

### 1f. What exists on main for each vertex row (static check, 2026-12-13)

Method: `git grep` over `origin/main` for each row, then per file the counts of `sorry` (docstring mentions excluded by reading each hit), `axiom`, `class`, `instance`, `theorem`. **Compilation was not re-run here** (no Lean cache in this container); "working" below means sorry-free and axiom-free by reading, not a fresh `lean` exit 0. "Scored" means the file name appears in `ACCURACY.md`.

| Vertex row | What exists (Lean under `QOU/`) | Class, instance | Working? |
|---|---|---|---|
| f f γ | photon word σ₀σ₁⁻¹; `StandardModel/PhotonVertexConjugacyGauge` (14 theorems, one conjugacy class); `TwoPhotonExchange` | 1 class (`exchange_forces_neutral` hypothesis), no instance | **Yes**, sorry-free; not named in ACCURACY.md |
| f f′ W | `BraidsAndKnots/WeakDoubletTLBraid`, `WeakDoubletFlatRank`, `WeakDoubletChannelRankConstant`; weak vertex factor `Nuclear/OneSidedVertexNormalisation` | `OneSidedVertexNormalised`, **no instance** (Conditional) | Doublet files **yes**, sorry-free; the factor is a conditional comparison column, exponent 2 underived |
| f f Z | `wBosonWord`-style knot `zBosonWord` T(2,6) in `Particles/Words`; `WeakDecayKMSPassivityAndCouplings` | 2 classes, no instance | Knot **yes** (writhe 6, `decide`); no vertex word |
| q q g | gluon pair σ₀σ₀, V³ core; `Su3StructureConstants` (11 theorems) ; `StrongCouplingBetaCascade` | none | **Yes** for the tensor, no fused word |
| W W γ, W W Z | only the knots `wBosonWord` T(2,4), `zBosonWord`; weak-triplet file `knots-particles-confinement/electroweak-triplet-far-commuting-minimal` not yet read | none | **No vertex** |
| g g g, g g g g | `Su3StructureConstants` (tensor only) | none | Tensor yes, no word |
| W W W W, W W γ γ, W W γ Z, W W Z Z | nothing | none | **No** |
| f f H | `BringGenerationSplitAndCKMTexture` (3 classes, 9 instances, sorry-free); Yukawa bridge in `appendix-standard-model/heavy-quark-pendleton-ross-georgi-jarlskog` | classes with instances | Texture **yes**; no vertex word |
| H H H, H H H H | `StandardModel/HiggsPlancherelAndSpectralTrace` (1 class), `HiggsSelfConjugacyTest` (6 theorems, sorry-free), `higgsBosonWord` T(2,8) | 1 class, no instance | Test **yes**; class unproved; no vertex word |
| H W W, H Z Z, H H W W, H H Z Z | `ElectroweakVevFixedPointDecomposition` (1 class, 13 theorems, cited 9 times in ACCURACY.md), `ElectroweakConditionalDischarge` (3 classes) | no instance | Statements **conditional**; no vertex word |
| γ–Z mixing | `Core/ElectroweakBosonThresholdsAndWeinberg` (Weinberg angle as a number) | none | Number only, no vertex |
| FCNC | CKM texture in `BringGenerationSplitAndCKMTexture` | with instances | Texture yes, no flavour-changing vertex |
| ν ν Z, Dirac/Majorana | `BringA4SeesawPMNS` (3 classes), `NeutrinoUnknotSweedlerLift` (1 class) | none instantiated | Conditional; not working as a vertex |

So the working, unconditional objects are the **photon word and its conjugacy class, the su(3) structure tensor, the weak doublet braid and rank files, the W, Z and Higgs knots, the CKM texture and the Higgs self-conjugacy test**. Everything that would turn a knot or tensor into a *vertex* is either a class with no instance or absent.


## 2. Range law, the only general fall-off statement

One statement in the corpus covers more than one force: a bond carried by k crossing strands has amplitude (amp r)^k and range λ/k (`StrandPairBondRange`). At q₀, ln q₀ = 0.10434, so
k = 1, 2, 3, 4 strands give 9.58, 4.79, 3.20, 2.40 lattice steps (catalogue section 6e). Photon: r → 1, range infinite. W and Z: no contact range. This is a strand-count versus range
law for the **residual** force only; the weak and EM rows carry no range law of their own. Stated as a table it is the closest the corpus comes to "a table of strand count versus force".

## 3. Completeness audit

### 3a. Against the Standard Model interaction terms (27 operator rows)

Every operator row of the SM-36 synopsis (rows 1–27) and where it appears here. "Vertex word" means a braid word for the vertex exists.

| SM-27 rows | Term | Rows of this catalogue | Vertex word? | Hole |
|---|---|---|---|---|
| 1 YM[1] | U(1)_Y curvature | f f γ, f f Z, γ self | photon word only | none for the abelian part; the γ–Z mixing has no object |
| 2 YM[2] | SU(2)_L curvature | f f′ W, f f Z, WWγ, WWZ, four quartics | W and Z as knots; no self-coupling word | **WWγ, WWZ and the four quartics have no row's worth of content** (Gap) |
| 3 YM[3] | SU(3) curvature | q q g, ggg, gggg | V = σ₀σ₁⁻¹ and σ₀σ₀ | **ggg and gggg: tensor only** (Su3StructureConstants), no word |
| 4 YM[3,θ] | θ term | θ_QCD | none | Conditional |
| 5–10 ψ kinetic | fermion propagation | not a force | | none |
| 11–13 J[3] | colour currents | q q g | yes | α_s Conditional |
| 14–15 J[2] | weak currents | f f′ W, f f Z, CKM, PMNS | W vertex | **Z current and V/A split: Gap** |
| 16–20 J[1] | hypercharge currents | f f γ, f f Z | photon word | none for γ |
| 21 H[(3);0] | Higgs kinetic | H W W, H Z Z, H H W W, H H Z Z | none | **Gap** (four vertices) |
| 22 H[(3);2] | Higgs mass term | H H H (after symmetry breaking) | none | Conditional coupling, **vertex Gap** |
| 23 H[(3);4] | Higgs quartic | H H H H, H H H | none | same |
| 24–26 Y | charged-lepton, up, down Yukawa | f f H (three families), CKM | none | vertex-operator **Gap** (mass relation only) |
| 27 Y[0,0] | ν_R Yukawa, seesaw | Dirac and Majorana neutrino | none | Conditional |

**Result.** Every one of the 27 terms now has at least one catalogue row. Of the **19 SM vertex types** (4 fermion-gauge, 3 triple-gauge, 5 quartic-gauge, 7 scalar), **1** has a vertex word
(f f γ), **1** has a partial one (q q g: the chiral letter and the gluon pair, no fused word), and **17 have none**: f f′ W, f f Z, W W γ, W W Z, g g g, the five quartics (W W W W, W W γ γ, W W γ Z, W W Z Z, g g g g),
and the seven scalar vertices (f f H, H H H, H H H H, H W W, H Z Z, H H W W, H H Z Z). Knots (not vertex words) exist for W, Z and H.

**Rows with no vertex word (the "nothing missing" check, for owner decision):** the 17 above, plus three QOU-side holes that the SM list does not carry as separate vertex types:
γ–Z mixing, flavour-changing (FCNC) vertices, and ν ν Z. That is 20 entries; each has a row in section 1 marked Gap or tensor-only.

### 3b. Against the vertex graph

The sibling thread "Enumerate SM terms from vertex graph" is enumerating the vertex classes allowed by the γγ-generated words, the vertex operators and the braid relations (owner,
2026-12-13: *"These generate the higher actions"*, *"we just need the braid relations"*). Its output was **not available when this was written**; I sent it a request for the class list.
Interim, from what the corpus already proves: the four reduced neutral two-crossing words σ₀σ₁⁻¹, σ₁⁻¹σ₀, σ₁σ₀⁻¹, σ₀⁻¹σ₁ are **one conjugacy class** (`PhotonVertexConjugacyGauge.lean`, using only the braid relation and
the half twist Δ = σ₀σ₁σ₀ which conjugates σ₀ ↔ σ₁), so the chiral vertex is a single class, not four. Any class the sibling lists that is not in section 1 is a new row; when its list lands,
this document is extended by a table with one line per class and a "row in section 1" column.

### 3c. Residual gaps the check found that the request did not list

- **γ–Z mixing** (the weak-mixing rotation) has no object; sin²θ_W is a number, not a vertex.
- **Z and W couplings to the Higgs** and the custodial relation ρ = 1 are stated as a symmetry (W(A₃)), not as a vertex.
- **Antiparticle vertices**: the mirror word with dual weights (`def:antiparticle`); the T₃ and Q sign flip is Conditional on the self-duality of V (catalogue section 6d, negative 4). The monodromy between a particle and its own antiparticle is not computed.
- **Two weak objects**: the W boson σ₀⁴ (T(2,4)) and the carrier T(3,5) have no identity (probes 6a, 6b); the roles are unrelated in the corpus.
- **Confinement (linear potential)** is unchecked here; the confinement SDP exists.
- **Beans and the KG** could not be read in this container (no `beans` mount), so no bean body was searched.

## 4. The two preregistered tests (T1, T2), run

Preregistration (written first): `computations/probes/forces_catalogue_gaps/PREREGISTRATION.md`. Exact rational arithmetic only; no float; output files beside the scripts.

**T2, colour singlet/octet ratio from W: POSITIVE, Conditional on N34.** Using the U(n) quadratic Casimir `C_U(a) = ½ Σ aᵢ(aᵢ + n + 1 − 2i)` and the SU(n) quotient
`C = C_U − |a|²/(2n)`, with n = dim W = 3: fundamental 4/3, adjoint 3, so the q q̄ singlet exponent is **−8/3**, the octet **+1/3**, ratio **−8**. For every n from 2 to 7 the ratio is −(n²−1) exactly, so
it depends only on n = dim W. The q q channels (sextet +2/3, antitriplet −4/3) agree with the catalogue, and the content-sum exponent c(λ) of section 6c differs from the SU(3) exponent by the
constant −1/n on V⊗V. **So −8:1 is no longer imported: it follows from n = 3 and the SU quotient.** Limit, stated before the run and held: it does **not** derive that W carries a GL(3) / SU(3) action; that is
N34 (an axiom datum, E1, no live route). The row's status stays Reading; the "imported" tag becomes "follows from n = 3". Not Derived. Probe `t2_colour_casimir_ratio.py`, output `t2_colour_casimir_ratio.out.txt`.

**T1, EM exponent a: NEGATIVE (scope a).** Three readings give a = 1 (tree prefactor per fused vertex), a = 8 (Cartan phase per unit T₃T₃), a = 2 (per unit hh): they disagree, and replacing T₃ by Q in the Cartan rule
gives non-integer exponents (u u: 32/9, u d: −16/9) that nothing ties to the tree prefactor. The obstruction is the identification of electric charge with a Cartan weight, which is the Conditional class `HyperchargeInputs`
(no instance). This is not a refutation of any ingredient; it says the tree prefactor does not fix a. Probe `t1_em_exponent.py`, output `t1_em_exponent.out.txt`. Issue and PR per the standing rule; no row changed.

## 5. What this changes in the catalogue, and what does not

- The catalogue's "Strong coupling" row: Casimir ratio −8:1 moves from Imported to "follows from n = dim W = 3 and the SU quotient" (Conditional on N34); α_s stays Gap/Conditional.
- The EM row: a stays undetermined; T1 closes the tree-prefactor route (negative).
- New rows: Z, WWγ/WWZ and the quartics, g g g and g g g g (tensor Lean-proved, word Gap), the seven scalar vertices, CKM, FCNC, neutrino charged and neutral current, Dirac/Majorana, θ, three-nucleon, Pati–Salam, rows 28–36.
- **Unchanged:** no Gap becomes Derived; no value is wired; the Lean for the Gaps (gravity, Z word, scalar vertices) does not exist and none was written, because the catalogue asked for a catalogue, and a Lean class stating a Gap's content needs the owner's go (AGENTS.md, ask before changing content).

## 6. Negatives and limits

- Search was by file heads and grep over `docs/audits`, `lean/QOU/StandardModel` and `Nuclear`, plus the SM-36 synopsis and the PR 14055 ledger; `corpus_search` not run; the beans mount unavailable.
- The 19-vertex list and all physics values are from memory of Peskin and Schroeder and the PDG, not re-fetched.
- I read Lean heads (docstrings and theorem names), not proofs, and did not compile anything; status words come from the files' own words, the SM-36 table and the PR 14055 ledger.
- The strand counts for W, Z, H follow from the torus-knot braid index `min(p,q)` applied to the corpus's knot assignments, not from a corpus statement that each is the 2-strand word; the corpus states σ₀⁴ for W only.
- The vertex-graph enumeration is pending (section 3b).
