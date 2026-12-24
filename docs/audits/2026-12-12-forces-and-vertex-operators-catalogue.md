# Forces and vertex operators: a catalogue, with gaps (2026-12-12)

Owner, verbatim (2026-12-12): *"vertex operators <--> forces (e.g. weak vertex). do we have explicit catalogue? which are 'forces' in physics?"*

Scope (a): a survey. Nothing is wired, no row changes, no Derived claim, no measured value enters any proof.
The owner is a mathematician, so physics terms are explained in plain words in section 1.

## 0. The forces, derived in one table

Status labels are strict. **Derived** means a compiled sorry-free Lean statement with no open hypothesis class. Nothing below earns it as a *force*; the Lean pieces that exist are listed. **Conditional** means a Lean class with no instance; every Conditional cell names its class (checked 2026-12-19, bean qou-7764). **Reading** is an interpretation. **Imported** is taken from standard physics. **Gap** is missing. Physics values are recalled from memory, not re-fetched.

Plain-language key result: *in this model a force is a way two braided strands push on each other when one winds around the other. Every particle is a braid on three strands, so every pair winds three strands around three. Which way they push is set by the labels on the strands (charge, doublet, colour), and how far the push reaches is set by how many strands carry the bond.*

| Force | Mathematical definition (channel of the double braid) | Vertex word, true strand count | Pairs that interact | Coupling / weight | Range law and fall-off (κ = ln q₀ = 0.1043) | Status, PR, file | Physics value |
|---|---|---|---|---|---|---|---|
| **EM** | diagonal channel of the U(1) (Cartan) part: scalar q^{a·Q₁Q₂}, like repels, unlike attracts | photon γ = 1+φ₀σ₀+φ₁σ₁+φ₀₁σ₀σ₁⁻¹, **3 strands** (H₃) | every pair with Q₁Q₂ ≠ 0 (e, p, u, d; not ν) | tree prefactor q equals p₊ × dim product (PR 12534); exponent a **not fixed** | massless, r→1: infinite range; the 3D 1/r shape is imported from the classical lattice Green function | **Reading** for the force; photon word Lean-defined; coupling Conditional: class `AlphaEmTwoLoopBlochSchwingerClass` ([AlphaEmTwoLoopBlochSchwinger.lean](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/AlphaEmTwoLoopBlochSchwinger.lean)), pinned form `FormCPinned`, no instance. [§6d](#6d), [QOU/StandardModel/LeptonPhotonResponse.lean](../../folio/quantum-observable-universe/lean/QOU/StandardModel/LeptonPhotonResponse.lean) | α ≈ 1/137, range ∞, 1/r² force |
| **Weak** | exchange channel: off-diagonal h = q − q⁻¹ between the two T3 states of the rank-2 self-dual doublet, left-handed only | W: σ₀⁴ ∈ B₂ (2 strands); carrier T(3,5) (3 strands); vertex factor (1+o)⁻², o = tanh ln q | left-handed doublet partners (u_L d_L, ν_L e_L) | exchange h = 0.209 at q₀; vertex factor Conditional | **no contact range produced**: reaching m_W needs ~576 strands at fixed q₀ (negative) | **Conditional**: doublet [WeakDoubletTLBraid.lean](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/WeakDoubletTLBraid.lean) (PR 12550, sorry-free, rank 2 premise), vertex PR 12419: class `OneSidedVertexNormalised` (`TwoVertexOneSided` = k = 2) in [OneSidedVertexNormalisation.lean](../../folio/quantum-observable-universe/lean/QOU/Nuclear/OneSidedVertexNormalisation.lean), no instance. Range: **Gap** | G_F ≈ 1.17×10⁻⁵ GeV⁻², range ≈ 2×10⁻³ fm |
| **Strong** | colour channel of the rank-3 W: Casimir differences, q q̄ singlet −8/3, octet +1/3 | V = σ₀σ₁⁻¹; core V³ (6 letters, γγ-selected), gluon pair σ₀σ₀; proton/neutron 11 letters, **3 strands** | coloured pairs only | Casimir ratio −8:1 standard, imported; α_s **missing** | confinement; no 1/r from dispersion; Conditional k-strand bond λ̄_π/k | **Gap/Reading**: colour W is N34, not derived; core V³ [§6g](#6g) | α_s ≈ 0.1–0.3, confined |
| **Residual nuclear (pion exchange)** | bond of k crossing strands, each decaying e^{−r/λ̄_π}: g(x) = r^{−|x|}/(r−r⁻¹) | bond of k strands over the 3-strand nucleons | nucleon pairs | step length λ̄_π is an input | range λ̄_π/k; k=2 gives λ̄_π/2 ≈ 0.53 fm, matching two-pion exchange (coincidence, not proved) | **Conditional**: [StrandPairBondRange.lean](../../folio/quantum-observable-universe/lean/QOU/Nuclear/StrandPairBondRange.lean), class `CrossingStrandBondRangeHypothesis` ([CrossingStrandBondRange.lean](../../folio/quantum-observable-universe/lean/QOU/Nuclear/CrossingStrandBondRange.lean)), no instance; it is consistent, since `expDecay` in `Transcendental/Nuclear/CrossingStrandBondRangeReal.lean` builds a term over ℝ, and what stays open is that the nuclear bond is that term; Green function PR 13813 (not merged) | pion range ≈ 1.4 fm |
| **Gravity** | none: `def:graviton` is conjectural | none | all | missing | missing | **Gap** | G, range ∞ |

*Residual rows for completeness:* Coulomb between nuclei and the spin-orbit force are Conditional or open in the corpus (shell and l·s tests negative, PR 12145); not rows here.

## 0b. What is missing, and the route to derive it

Beans: milestone qou-bukc "Forces table complete", children qou-4eki, qou-7kxf, qou-fejz, qou-bnvr, qou-sof5, qou-27xx, qou-7764. "New free choices" counts inputs I would have to add; the goal is zero. Routes are proposals, not results.

| Cell | What is missing (one sentence) | Cheapest QOU object that could supply it | New free choices | First test |
|---|---|---|---|---|
| EM coupling and fall-off | The exponent a in q^{a·Q₁Q₂} is not fixed and 1/r is imported. | Chain Green function g(x) = r^{−|x|}/(r−r⁻¹) (PR 13813) with the hypercharge class; tree prefactor q = p₊ × dim product (PR 12534) | 1 (a), possibly 0 if the tree prefactor fixes it | Compare a from the tree prefactor with the hypercharge-weighted phase at q₀. Not run. |
| Weak vertex exponent and W/Z range | Why exponent 2, and no contact range from the dispersion. | Count of dimension-2 doublet lines per charged-current vertex (PR 12419 reading); a mass-scale input for the W | 1 for the exponent; the range needs a new scale (1 free choice) | Score a process with a different line count (2νββ, N=4), as noted in the vertex-average audit. Not run. |
| Strong coupling and gluon vertices | α_s and the colour monodromy are not derived from the rank-3 W (N34). | SM-36 audit matrix (PR 13817); Borromean core V³; colour Casimirs | 0 if the Casimirs follow from W, else 1 | Derive the q q̄ singlet/octet ratio −8:1 from W directly. Not run. |
| Pion/residual range | No instance of the bond-range hypothesis, and the step length λ̄_π is an input. | Chain Green function; `StrandPairBondRange.lean` | 1 (the step length) | Check that the k = 2 range λ̄_π/2 follows from the Green function, with k as strand count. Partly done in §6e. |
| Gravity | No vertex operator exists. | Kinematic-inertia class; Gibbs vertex state | unknown | Decide first whether a vertex operator is expected at all. |

**Preregistered first tests (not yet run, so no result is claimed):** (T1) the EM exponent a from the tree prefactor against the hypercharge phase; (T2) the colour singlet/octet ratio from W. Pass criterion for each: exact rational agreement, no fitting. Report negatives.

## Answer first

1. **Is there an explicit catalogue mapping forces to vertex operators? No.** Three partial catalogues exist, none is a force-by-force table.
   - `vertex-algebra-relations-catalogue.md` lists 25 *axiom* relations (QU-1 to QUO-4, C-1 to C-10). It is about the algebra, not about forces.
   - `predicted-spectra/force-knot-identification.md` and `brings-surface/cohomological-embedding.md` assign a **knot** to each force: identity (unknot), T(2,3) mass and EM, T(2,5) second generation, T(2,7) third generation, T(3,4) Hopf-squared and top, T(2,9) strong, T(3,5) weak. This is the nearest thing to a force catalogue. It is a table of knots, not of vertex operators with fall-off laws.
   - `2026-12-10-vertex-operator-tower-graph.md` (and `vertex-operator-path-action.ts`, `vertex-operator-kron-tower.ts`) show how a vertex operator acts on the Bratteli/Kron tower. They do not say which force a given mode is.
2. **Which are "forces" in physics?** Four fundamental interactions: gravity, electromagnetism (QED), the weak force, the strong force (QCD). The Higgs–Yukawa vertex is a coupling that gives mass, not a force in the usual sense (its exchange is a very weak force). Coulomb, nuclear pion exchange and spin-orbit are **effective** forces: they are derived from the four, not additional ones. Section 1.
3. **QOU coverage (section 2).** One force has an explicit vertex word (electromagnetism: the photon word). The weak force has a conditional one-sided vertex factor but no fall-off law. The strong force has a vertex word (σ₀σ₁⁻¹) but no gluon vertex catalogue. The residual nuclear force has a conditional Yukawa-type bond. Gravity has **no** vertex operator.

## 1. The physics table (what a physicist calls forces)

Plain words first. A **vertex** is one point where particles meet in a Feynman diagram: say, an electron emitting a photon. It corresponds to one term (a monomial of degree three or four) in the equations of motion. A **force** between two particles arises when one emits and the other absorbs a **mediator**; the mediator's mass fixes the range. A massless mediator gives a potential 1/r (force 1/r²); a mediator of mass m gives the **Yukawa potential** e^(−r/λ)/r with range λ = ħ/(mc). Confinement is the exceptional case: the mediators (gluons) are massless but interact with each other, and the potential between a quark and an antiquark grows linearly at large r.

Numbers below are recalled from the Particle Data Group review and standard textbooks (Peskin and Schroeder; Griffiths, *Introduction to Elementary Particles*). They were **not re-fetched** in this session; treat them as order-of-magnitude orientation, not as inputs to anything.

| Interaction | Vertex (what it looks like) | Mediator | Range | Coupling strength | Fall-off |
|---|---|---|---|---|---|
| QED | electron–electron–photon (e e γ), charge-weighted | photon, massless | infinite | α ≈ 1/137 at low energy, ≈ 1/128 at the Z mass | Coulomb 1/r (force 1/r²) |
| QCD | quark–quark–gluon (q q g); gluon triple (g g g); gluon quartic (g g g g) | 8 gluons, massless but confined | short in practice (confinement scale about 1 fm) | α_s ≈ 0.118 at the Z mass, large at about 1 GeV | roughly 1/r at short distance (asymptotic freedom), **linear** (string tension about 1 GeV/fm) at large r |
| Weak charged current | fermion–fermion'–W (left-handed only, V−A; CKM mixing between quark generations) | W⁺, W⁻, mass about 80.4 GeV | about 2.5×10⁻³ fm | g ≈ 0.65, α_W ≈ 1/30; at low energy the contact constant G_F ≈ 1.17×10⁻⁵ GeV⁻² | Yukawa with tiny range; at nuclear energies effectively a contact (delta-function) interaction |
| Weak neutral current | fermion–fermion–Z, vector and axial parts | Z, mass about 91.2 GeV | about 2.2×10⁻³ fm | g/cos θ_W, sin²θ_W ≈ 0.231 | same as charged current |
| Higgs–Yukawa | fermion–fermion–Higgs, strength y_f = √2 m_f / v | Higgs, mass about 125 GeV, v ≈ 246 GeV | about 1.6×10⁻³ fm | y_e ≈ 3×10⁻⁶, y_top ≈ 1; proportional to the fermion mass | Yukawa; spin-independent; negligible as a force |
| Gravity | effective graviton–matter vertex (spin 2) | graviton, massless, **not observed** | infinite | G_N; Gm_p²/(ħc) ≈ 6×10⁻³⁹ for two protons | Newton 1/r; not renormalisable, so only an effective theory |
| Effective: nuclear (residual strong) | nucleon–nucleon–pion (pion exchange); also σ, ω exchange | pion, mass about 139.6 MeV | λ̄_π = ħ/(m_π c) ≈ 1.41 fm; two-pion exchange about λ̄_π/2 | g_πNN²/4π ≈ 14 | Yukawa e^(−r/λ̄_π)/r, plus a repulsive core at about 0.5 fm |
| Effective: Coulomb in a nucleus | the QED vertex summed over proton pairs | photon | infinite | Z(Z−1) pairs times α | 1/r, folded with the charge distribution |
| Effective: spin-orbit | not a vertex: the relativistic mean-field shift of a nucleon in the nuclear potential | none (mean field) | nuclear size | about 0.1 of the oscillator spacing ħω, sign fixed to put the higher-j level lower | surface-peaked, derivative of the potential |

What is and is not a force: gravity, EM, weak and strong are fundamental. The rest of the table are consequences or couplings. The Higgs–Yukawa vertex matters for *mass* (it is how the muon differs from the electron in the Standard Model), not for forces between nucleons.

## 2. Mapping each force to a QOU vertex operator

Vertex operator in QOU: `def:vertex-operator`, modes a_m of Y(a,z), re-typed through the conditional expectation E_n (PR 13373, `QOU/QuantumObservableUniverses/VertexOperatorModes.lean`). Proved: `prop:vertex-operator-path-action` (modes act on every Bratteli path) and `prop:vertex-operator-kron-tower` (zero mode commutes with Kron elimination). Conjectured: `conj:vertex-operator-tower-graph`, tracking bean `qou-vtg1`. Status words: **Derived** (proved from the axioms, no input), **Conditional** (Lean class with no instance, or premise ruled by the owner), **Free** (a premise or an input, no derivation), **Gap** (nothing in the corpus).

| Force | QOU vertex object | Where | Status | Fall-off the corpus gives | Against the physical fall-off |
|---|---|---|---|---|---|
| QED electron–photon | Photon word γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹ in H₃(R,q); the chiral vertex is σ₀σ₁⁻¹; lepton response tr(e·γ(φ)) with electron e = σ₀σ₁σ₀ | `def:photon`, `QOU/Photon.lean`, `QOU/StandardModel/LeptonPhotonResponse.lean` (defines the response only; no g-factor identification, the normalising channel is open) | Derived as a definition; coupling α_EM Conditional (1/α = q[9]_q[10]_q tree plus Bloch–Schwinger term, `alpha-em-two-loop-bloch-schwinger`, conditional on an open Lean `sorry` for the Witten-κ Gram determinant) | No fall-off law stated for the photon vertex itself. 1/r enters only through the imported Maxwell kernel (Davies–Nix) | No derivation of 1/r from the vertex word. **Gap** |
| QED handed weight | The Form B/C tree prefactor q is exactly W_R, so the EM tree already carries one right-handed weight (k = 1) | `docs/audits/2026-12-06-vertex-average-strong-em-and-consumers.md` (PR 12534) | Conditional reading; the prefactor q is chosen in the corpus, not derived | n/a | n/a |
| Coulomb in a nucleus | Cell radius c = q₀², one γγ vertex V = σᵢσᵢ₊₁⁻¹ of two letters; Coulomb energy scales as 1/c (proved); pair count Z(Z−1) | `observations/coulomb-cell-fibre-steps`, `QOU/Nuclear/CoulombCellFibreSteps.lean`, `CoulombCellVertexNorm.lean`, `CoulombHeckePairWeight.lean` | Conditional (step count two is the hypothesis; value q₀² owner-ruled 2026-12-04) | 1/c scaling; 1/r from the Davies–Nix Maxwell comparison, imported | Matches the physical 1/r by construction of the comparison, not by derivation |
| Weak charged current | One-sided vertex W_R = qJ, W_L = q⁻¹J, o = h/[2] = tanh(ln q); scored factor (1+o)⁻² on Q; Gibbs state as vertex state (H_G); W⁺ = σ₀⁴ ∈ B₂ (closure T(2,4)) as the boson | `observations/one-sided-vertex-normalisation`, `QOU/Nuclear/OneSidedVertexNormalisation.lean` (class `TwoVertexOneSided`, no instance), `QOU/Nuclear/GibbsVertexState.lean`, `knots-particles-confinement/w-boson.md`; PR 12419 | Conditional. The exponent 2 is **not derived** (it reads as the number of doublet legs, hypothesis D1/D2/D3 of `2026-12-06-gibbs-state-as-vertex-state.md`); (1+o)⁻² worsens τ_n by about 2.1 % | None. No Yukawa range, no contact law | **Gap**: the corpus has a normalisation factor for the weak vertex, not a propagator. The physical range 1/m_W is not represented |
| Weak neutral current (Z) | Z = T(2,6) in the electroweak triplet (W T(2,4), Z T(2,6), H T(2,8)) from Hoefsmit multiplicities | `knots-particles-confinement/electroweak-higgs-torus-link-triplet*`, `ElectroweakBringSchwingerBridge.lean`, `ElectroweakTriangleAndWeinbergRG.lean` | Conditional (`conj:electroweak-higgs-torus-link-triplet`) | None | **Gap**: no separate neutral-current vertex word and no V/A split for the Z found |
| Higgs–Yukawa | Higgs = T(2,8) link; Higgs field = 4₁; muon/electron = Vol(4₁)/ħ_q²; Higgs vacuum idempotent e⊗e | `appendix-standard-model/cal2-higgs-knot-coupling`, `HiggsPlancherelAndSpectralTrace.lean`, `OqSU2HaarYukawaAndPodlesHiggs.lean` | Conditional on the q₀ pin; +211 ppb forward on m_μ at the proton pin | None | The Yukawa coupling is replaced by a volume, so it is a mass relation, not a vertex with a range. **Gap** as a vertex operator |
| QCD quark–gluon | Strong vertex V = σ₀σ₁⁻¹; Borromean core V³ = (σ₀σ₁⁻¹)³ has writhe 0 so the handed factor is exactly 1; gluon content read from the L₊, L₋ coefficients of the normal form of B₃ (+0.998·1 − 0.010σ₀ + 0.009σ₁ + 0.046L₊ − 0.044L₋); the model takes **no explicit gluon factors** (model A of `gluon-model-comparison`) | `appendix-knot-periodic-table/borromean-gluon-content`, `gluon-model-comparison`, vertex-average audit | Derived as words; role of L± unfixed (signed sum +0.002, no tolerance) | None for the vertex | **Gap**: no separate g g g or g g g g operators. Triple and quartic gluon vertices have no QOU object found |
| QCD coupling | `QOU/StandardModel/StrongCouplingBetaCascade.lean`: cleared two-loop β coefficients, asymptotic freedom for N_f = 0..8; α_s(M_Z) via m_p/[3]_{q₀} is the stated goal | Wave-6 sector 2 | Algebraic core only (the Lean states the β-function arithmetic; I did not confirm that α_s(M_Z) itself is derived) | n/a | Asymptotic freedom matches physics. Linear confinement: not checked, `observations/confinement-curvature-rank.md` and the confinement SDP exist but I did not read them |
| Residual strong (nuclear bond) | Bond carried by k crossing strands has amplitude (amp r)^k and range λ̄_π/k; production k = 2, range λ̄_π/2 = 0.707 fm; Gibbs vertex state (one bond per quark) | `QOU/Nuclear/StrandPairBondRange.lean`, `CrossingStrandBondRange`, `BondStrandDecay.lean` | Conditional on `CrossingStrandBondRangeHypothesis` (owner-ruled 2026-12-04, no instance); that a bond **is** two strands is production's rule (reading W6 says one port) | e^(−r/λ̄_π) per strand, so e^(−kr/λ̄_π) for k strands: **more strands, shorter range** | Single-strand range λ̄_π matches one-pion exchange; the two-strand range λ̄_π/2 equals the physical two-pion exchange range. This is a labelled coincidence of values, outside any proof. The Yukawa **shape** is a premise (the hypothesis class), not derived. The repulsive core: no object found |
| Spin-orbit | Shell term with ℓ·s coefficient C = −(q₀ − 1) in a folded-Yukawa well | `observations/folded-yukawa-shell-term`, `FoldedYukawaShellTerm.lean` | Conjecture, premise. The factor 2 relating (q₀−1)/2 to the corpus κ = q − 1 is underived (PR 12145) | None | Not a vertex in physics either; no gap in the sense of a missing operator |
| Gravity | `def:graviton`: an idempotent g in End(X⊗X) under P₊(r⊗r), orthogonal to the Higgs vacuum e⊗e. **Existence is a conjecture; no g is constructed.** G_q = α/(8 m_e) conditional on Catalan's constant; no Newton-constant comparison; the field equation Ric = T^(q) is postulated, not derived | `knots-particles-confinement/graviton.md`, `observations/gravity-emergent`, `gravity-spectral-prefactor`, `conj:gravitational-coupling-fefferman` | Conjecture / Gap | None | **No vertex operator.** The numerical value G cannot be compared at all |

## 3. Gaps, ranked

1. **Gravity**: no vertex operator and no coupling. Existence of the graviton idempotent is itself a conjecture.
2. **Weak force fall-off**: the corpus has the handed normalisation (1+o)⁻² and the Gibbs state, but no propagator. There is no statement that the weak vertex has range 1/m_W or becomes a contact interaction at nuclear energies. This is the single most relevant gap for the neutron and weak threads.
3. **QCD gluon self-couplings**: no triple or quartic gluon vertex. The nucleon word deliberately omits explicit gluon factors.
4. **Z (neutral current) and Higgs vertex** as vertex operators: they exist as knots, not as vertex words with a coupling.
5. **Electromagnetic 1/r**: not derived from the photon vertex; imported from Maxwell.
6. **Confinement (linear potential)**: not checked in this survey; the confinement SDP exists. Unverified here.
7. **Two weak objects**: `cohomological-embedding` assigns the *weak force* to T(3,5) and `w-boson` assigns the W *boson* to T(2,4). They may be different things (carrier knot of the force versus boson word), but no block says how they are related. Needs an owner or author sentence.
8. **Common law across forces**: the one general fall-off statement in the corpus is `StrandPairBondRange`: range λ/k for k strands. The owner's earlier remark (different vertex operators, different fall-offs, "we need all strands") is consistent with this and with the vertex-average rule (N legs give (1+o)⁻ᴺ), but nothing states the two together as a table of strand count versus force.

## 4. Corpus, KG-style list (one line per force, machine-readable)

```
force: EM        | vertex: photon word sigma0*sigma1^-1 | file: QOU/Photon.lean, LeptonPhotonResponse.lean | status: Derived(word), Conditional(alpha) | falloff: none stated
force: Coulomb   | vertex: gamma-gamma cell, c = q0^2    | file: CoulombCellFibreSteps.lean               | status: Conditional | falloff: 1/c scaling proved; 1/r imported
force: weak-CC   | vertex: one-sided W_R=qJ, (1+o)^-2    | file: OneSidedVertexNormalisation.lean         | status: Conditional | falloff: none
force: weak-NC   | vertex: Z = T(2,6)                    | file: electroweak-higgs-torus-link-triplet     | status: Conditional | falloff: none
force: Higgs     | vertex: H = T(2,8), 4_1 volume        | file: cal2-higgs-knot-coupling                 | status: Conditional | falloff: none
force: strong    | vertex: sigma0*sigma1^-1, V^3 writhe 0 | file: borromean-gluon-content, GibbsVertexState.lean | status: Derived(word) | falloff: none; no g-g-g
force: nuclear   | vertex: k-strand bond                 | file: StrandPairBondRange.lean                 | status: Conditional | falloff: e^(-k r/lambda_pi)
force: spin-orbit| not a vertex: C = -(q0-1)             | file: FoldedYukawaShellTerm.lean               | status: Conjecture | falloff: none
force: gravity   | vertex: none (def:graviton conjectural) | file: graviton.md                            | status: Gap | falloff: none
```

## 5. Negatives and limits

- The search was by grep over `docs/audits`, `folio/quantum-observable-universe` (content and `lean/QOU`) for vertex, force, graviton, Yukawa, gluon, Higgs, W/Z terms. `corpus_search` (MCP or CLI) was **not run**, so a vertex object written in other words may exist. The beans mount was not available, so beans were not searched.
- The physics table is from memory of the PDG and textbooks, not re-fetched. No external paper was ingested.
- I read heads of the cited files, not their proofs. Status labels come from the files' own words and the earlier audits; none was re-verified by compiling.
- "Spin-orbit ≈ 0.1 ħω" and "string tension ≈ 1 GeV/fm" are order-of-magnitude recollections.
- Not touched: the Lamb-shift thread and the weak and neutron threads' branches. Both were told by message rather than edited.

## 6. Weak force: the word sigma_0^4 versus the knot T(3,5) (owner: "Both, relate them")

Preregistration (written first): `computations/probes/weak_carrier_link/PREREGISTRATION.md`. Probe and output: same directory (sympy, exact; scope (a)). Both readings are kept.

| | W word sigma_0^4 in B_2 | weak carrier T(3,5) = (sigma_0 sigma_1)^5 in B_3 |
|---|---|---|
| closure | torus **link** T(2,4), 2 components, linking number 2 | torus **knot**, 1 component |
| crossings in the braid | 4 | 10 |
| braid index | 2 | 3 |
| Seifert genus | 1 | 4 |
| Alexander polynomial (from the Burau matrix) | proportional to t(t^2+1) up to a unit and a normalisation factor | numerator t^8 - t^7 + t^5 - t^4 + t^3 - t + 1, degree 8 = 2g |

Result (all preregistered predictions held): **the closure of sigma_0^4 is not T(3,5).** The component count (2 versus 1) is invariant under closure, plat closure and Markov moves, so no sequence of those moves identifies them. Decoys T(2,5) and T(3,4) differ from both (different Alexander polynomials). Putting sigma_0^4 into B_3 gives a 3-component link (the third strand is a split unknot), not T(3,5) either.

What relation does hold: both are torus links T(p,q); the first is the boson word of the weak doublet (genus 1), the second is the force-carrier knot of the genus-4 pair (T(2,9), T(3,5)), saturating (m-1)(k-1) = 2g with g = 4. They are different objects at different genus strata, as the particle (boson word) and the force operator (carrier knot). **I found no corpus statement of a map between them**, and this probe found none that is topological. Any link would have to come through the Hecke or Wedderburn side (for instance the shared Plancherel weights of H_3), which is untested here. Not claimed.

Negatives and limits: the Alexander polynomial printed by the probe carries a normalisation artifact (division by a cyclotomic factor); the numerators and the component counts are what the table relies on. The Jones polynomial was not computed. Whether the **Hecke traces** of the two words are related (the QOU-relevant relation) is untested.

### 6b. The Hecke / Wedderburn side (owner via coordinator: try the remaining route)

Preregistration: `computations/probes/weak_carrier_link/PREREGISTRATION_HECKE.md` (written first). Probe `probe_hecke.py`, output `probe_hecke.out.txt` (sympy, exact). Representation: the three irreps of H_3(q), (3), (2,1), (1^3), with the (2,1) block built from the Hecke and braid relations (the solver returns the real symmetric form). The convention-D Markov weights come out of the three Markov conditions: y_(1^3) = 0, y_(2,1) = q^2/(q^2+1)^2, y_(3) = (q^4+1)/(q^2+1)^2, consistent with z_D = q^3/(q^2+1).

| word | chi_(3) | chi_(2,1) | chi_(1^3) | tr_M (convention D) | value at q0 = 1.10997858 |
|---|---|---|---|---|---|
| sigma_0^4 (W word, T(2,4)) | q^4 | q^4 + q^-4 | q^-4 | (q^8+q^4-q^2+1) / (q^2(q^2+1)) | 1.30548 |
| (sigma_0 sigma_1)^5 (T(3,5)) | q^10 | **-1** | q^-10 | q^2(q^12+q^8-1) / (q^2+1)^2 | 1.18748 |
| decoy T(2,5) | q^5 | rational in q | -q^-5 | (q^10+q^6-q^4+q^2-1) / (q^3(q^2+1)) | 1.12145 |
| decoy T(3,4) | q^8 | -1 | q^-8 | q^2(q^10+q^6-1) / (q^2+1)^2 | 0.91725 |

Results against the predictions:
- **H1 held.** The characters differ in every irrep. Structure: Delta^2 = (sigma_0 sigma_1)^3 is central, equal to q^6, 1, q^-6 on (3), (2,1), (1^3) (proved in the output). So (sigma_0 sigma_1)^5 = Delta^2 (sigma_0 sigma_1)^2 acts on the (2,1) block as an order-3 element with eigenvalues the primitive cube roots of unity, trace -1, **independent of q**. The W word has trace q^4 + q^-4 there. No shared character.
- **H2 held.** tr_M differs as a rational function: the difference is -(q^2-q+1)(q^2+q+1)(q^12-q^10+q^8-q^6-q^4+q^2-1) / (q^2 (q^2+1)^2). No identity.
- **H3 (null coincidence).** The difference has exactly one real root above 1, q = 1.121498. It is **not** q0 (q0 = 1.109979, 1.04 % away). Nothing derives that root and nothing is wired to it.
- **Plancherel weights (the shared structure).** Both words are evaluated against the **same** weights (y_(3), y_(2,1), 0). The (1^3) block carries zero weight in both, so only the symmetric and the mixed block matter. In those blocks the W word has the nonconstant trace q^4+q^-4 and the T(3,5) word the constant -1.

Conclusion on the owner's "both, relate them": there is **no identity** (topological or through the H_3 characters or Markov trace) between the W word and the T(3,5) carrier. The only structural relation found is that they are two torus words, in B_2 and B_3, that live over the same H_3 irreps and the same convention-D weights, one acting as a quartic power in the (2,1) block and the other as an order-3 element there. Whether the corpus intends T(3,5) as the carrier of the force and sigma_0^4 as the boson is a statement of role, not of equality; the catalogue keeps both. Not done: the colored Jones polynomial (needs the higher irreps of H_n, n > 3), and Hecke traces in H_n for n > 3.

### 6c. The interaction matrix (owner: define a force by the braid relation, then find where it is non-trivial)

Status: **Conditional**. The definition is the owner's proposal, not a corpus ruling. Preregistration (first): `computations/probes/weak_carrier_link/PREREGISTRATION_MATRIX.md`. Probe `probe_matrix.py`, output `probe_matrix.out.txt` (sympy, exact; Littlewood–Richardson counts by brute force).

**Definition.** Particle A with m strands and particle B with k strands interact iff the bundle monodromy P = Δ²_{m+k}(Δ²_m)⁻¹(Δ²_k)⁻¹ (A going once around B) is not the identity on H_{m+k}(q). A channel is (μ, ν → λ) with λ in the Littlewood–Richardson product of μ (A's block) and ν (B's block). On it, P acts by the scalar q^{2(c(λ)−c(μ)−c(ν))}, c = content sum. (Δ² = q^{2c(λ)} on an irrep: proved for n = 3 in `probe_hecke.py`; the general-n formula is the standard Jucys–Murphy statement, taken here as input and not re-proved.)

**Strand counts used** (from the corpus words): quark, antiquark, neutrino: 1 (unknot strand); W: 2 (σ₀⁴); electron, positron: 3 (σ₀σ₁σ₀ and its mirror); photon: 3 (an element of H₃); proton, neutron: 3 (Borromean B₃). The antiparticle is the mirror word with dual weights (`def:antiparticle`).

Results (all four preregistered predictions held):
- **M1 held, and it is the main negative.** The matrix depends only on the strand counts (m, k) and on the blocks. It does not see charge, flavour or chirality weights. So **EM, strong and weak cannot be told apart by pure braid monodromy**: electron×quark and proton×proton have the same set of channel scalars as any other (3,1) or (3,3) pair. Forces must come from the **strand weights** (the K-lines and the Gibbs state), not from the braid alone.
- **M2 held.** Two single strands (1,1): channels q² (symmetric, λ = (2)) and q⁻² (antisymmetric, λ = (1,1)). At q₀: q² = 1.2321. Never trivial.
- **M4 held.** Among the particle types above, no pair is trivial: every pair has non-trivial channel scalars (some channels equal 1 for (1,3) and (3,3), but not all). The only trivial case is a placement gap of two or more idle strands (far-commutativity), which is about position, not particle type.
- **Channel sets:** (1,1): exponents {−2, 2}. (1,2) (quark with W): {−4, −2, 2, 4}. (1,3) (quark with electron, photon or nucleon): {−6,…,6}. (2,2) (W with W): {−8, −4, 0, 4, 8}. (3,3): {−18,…,18}. The exponent 0 occurs in (1,3), (2,2) and (3,3): at least one channel in which the pair does not see each other.
- **M3 held: the weights matter and separate two kinds of pair.** On V⊗V with weights ↑ and ↓ (σ with eigenvalues q, −1/q): σ² acts on ↑↑ and ↓↓ by q² (a pure phase); on ↑↓ the diagonal element is **1** and the off-diagonal element is **h = q − q⁻¹** (0.2091 at q₀), which swaps ↑↓ with ↓↑. So a like-weight pair interacts by a phase, an unlike pair interacts by an exchange amplitude. This is the first place a weight-dependent distinction appears (an exchange between unlike weights, as in charge exchange). Reading it as the weak or the pion exchange channel is a hypothesis; it is not shown here.

What this gives for the owner's question. A mathematical definition of a force as a non-trivial channel of the bundle monodromy is well-posed and computable. It gives a classification by strand counts, which is **too coarse** to separate EM from strong from weak. The next refinement is to carry the weights: an interaction matrix indexed by (particle, weight state), using the Gibbs state (`GibbsVertexState.lean`) for the weight of each block. Not done here. Also not done: the monodromy between a particle and its **antiparticle** (mirror word, dual strands): the mirrored crossings enter with the opposite sign, and I did not compute it; a sign flip q² ↔ q⁻² is the natural guess and is untested.

## 6d. Why charge, flavour and chirality were not in the interaction matrix, and where they are

**Why not.** The §6c matrix is the double braid on the Hecke algebra H_{m+k}. A Hecke element acts the same on weight spaces T3 = μ and −μ (Jimbo–Schur–Weyl; chiral-holonomy audit 2026-12-03, E1, 0 failures in 600 words). So the matrix cannot see charge or flavour by construction, and handedness only flips q to q⁻¹. This is a theorem about the matrix, not an oversight in the code.

**Where the labels live.**

| label | where | status |
|---|---|---|
| T3 (flavour inside a doublet) | weight of the rank-2 self-dual doublet V (PR 12550) | Conditional |
| charge Q = T3 + Y/2 | hypercharge, class `HyperchargeInputs` (2026-12-05-hypercharge-inputs), N42 chosen | Conditional, no instance |
| Cartan phase q^{4μ} | abelian, word-independent, the only mirror-odd and T3-odd quantity (chiral holonomy E2) | proved as weight-space fact |
| colour | rank-3 W (N34), not in the sl₂ monodromy | gap |
| chirality | handed vertex factor (1+o)⁻² (PR 12419, `TwoVertexOneSided`, no instance) | Conditional |

**Splice rule (hypothesis H, normalisation of the U(1) exponent not fixed):** pair scalar = Hecke weak part × q^{a·Q₁Q₂} × q^{(Casimir difference)}. Preregistered in `PREREGISTRATION_SPLICE.md`; output `probe_splice.out.txt`.

**Result (all preregistered expectations held).**
- EM-like (diagonal, long range) iff Q₁Q₂ ≠ 0, like repel and unlike attract. Neutrino pairs are EM-trivial.
- Weak-like (exchange h) only inside a left-handed doublet: u_L d_L and ν_L e_L. Right-handed pairs have none.
- Strong-like only for coloured pairs. Colour Casimir exponents: q q̄ singlet −8/3, octet +1/3 (ratio −8:1, the standard one-gluon ratio, imported); q q: sextet +2/3, antitriplet −4/3.
- Pairs split into the three classes as expected, so the classification works once the labels are put in by hand.

**Negatives.** (1) The split is *input*, not output: the labels were supplied, the braiding did not generate them. (2) The U(1) exponent a is undetermined. (3) The colour part uses standard SU(3) Casimirs, imported, because the colour monodromy is not derived from W (N34). (4) Antiparticles use the sign-flipped T3 and Q, Conditional on the self-duality of V. (5) Gibbs vertex-state weights not yet included.

## 6e. Range column from the dispersion table

Per-strand ratio r gives g(x) = r^{−|x|}/(r−r⁻¹) (PR 13813, reduced-mass thread, not merged); range = 1/ln r lattice steps. At q₀: ln q₀ = 0.10434, so k strands give 9.58/k steps (k=1: 9.58, 2: 4.79, 3: 3.20, 4: 2.40). The strong residual range λ̄_π/k is Conditional (`StrandPairBondRange.lean`). Photon: r→1, infinite range; the 3D 1/r shape is imported from the classical lattice Green function. Weak W/Z contact: **not produced**. Reaching the W/Z to pion mass ratio (~576) would take about 576 strands at fixed q₀, so the dispersion gives no contact range without a new input. The physical step length is also an input. See `probe_weights_range.out.txt`.

## 6f. Open: full γγ braid words in the tower

The owner asked for the full braid words in the tower from γγ production. The matrix above still uses strand-count shortcuts (1, 2, 3). Next: take the γγ-selected words (bean qou-ales; `gammaGamma_length_even`) and redo the matrix with their true strand counts. Not done yet.

## 6g. Full γγ words in the tower (replaces the strand-count shortcuts of §6c)

Preregistered in `PREREGISTRATION_FULLWORDS.md`; probe `probe_fullwords.py`, output `probe_fullwords.out.txt`. Words from `qbeta_one_sided_weak_vertex_probe.py`: core V³ = [σ₀,σ₁⁻¹]×3 (the γγ core, 6 letters), quark letters u = σ_g, d = σ_g⁻¹, mixed σ_g − h/2, gluon pair σ₀σ₀. Proton and neutron are 11 letters; the electron is σ₀σ₁σ₀; positron its inverse; photon 1+σ₀+σ₁+σ₀σ₁⁻¹.

**F1 held, and it changes the picture.** Every particle word lives on **3 strands (H₃)**. A quark or neutrino is a *letter inside* a 3-strand word, not a strand of its own. So the earlier (1,1), (1,2) rows have no full-word counterpart; every pair is (3,3). (Corrects the 1/2/3 strand counts of §6c, which are marked superseded.)

Block traces at q₀ on the irreps (3), (2,1), (1³):

| word | (3) | (2,1) | (1³) |
|---|---|---|---|
| core V³ | 1.0000 | 1.9942 | 1.0000 |
| electron | 1.3676 | 0 | −0.7312 |
| positron (inverse) | 0.7312 | 0 | −1.3676 |
| photon | 4.2200 | 1.3744 | 0.1982 |
| proton | 1.3825 | −0.2806 | −0.7392 |
| neutron | 1.1221 | −0.3720 | −0.9108 |

The proton (1³) value −0.7392 agrees with the figure already recorded for `nuc11_interleaved`.

**Findings.**
- Particle and antiparticle (electron and positron) swap the (3) and (1³) amplitudes (1.3676 against 0.7312). That is the mirror q ↔ q⁻¹ seen block by block. The (2,1) trace is 0 for both, but the block is not empty (Frobenius norm √2).
- Proton and neutron differ on every block (differences 0.260, 0.091, 0.172), so flavour *is* visible in block amplitudes, even though the block-pair channel exponents are the same for both words (F5: the exponents depend only on which block pairs are populated). The earlier "charge-blind" negative therefore splits: blind in the exponents, not blind in the amplitudes.
- Channel exponents 2(c(ν)−c(λ)−c(μ)) per block pair: (3)(3): {−6, −2, 6, 18}; (3)(2,1): {−6, 0, 4, 12}; (3)(1³): {−6, 6}; (2,1)(2,1): {−10, −6, 0, 6, 10}; (2,1)(1³): {−12, −4, 0, 6}; (1³)(1³): {−18, −6, 2, 6}.

**Limits.** The Littlewood–Richardson table in the probe is typed by hand and its dimensions were not machine-checked. The photon φ-coefficients were set to 1 (no physical meaning). The y-weight of (1³) is 0 under convention D, so the (1³) amplitudes drop out of any Markov-weighted quantity. Words for the W boson and neutrino are not γγ-selected in the corpus (only the core, quark letters and gluon pair are), so they are not included. Only the 6-letter core is ruled by γγ; the other five letters are census-derived (owner ruling, bean qou-99qc, open).

## 6h. The full-strand matrix, summarised under the table

All particle words are 3-strand H₃ elements, so every pair is (3,3) with the block-pair exponents of §6g. Particle and antiparticle swap the (3) and (1³) amplitudes; proton and neutron differ on every block. The three-way split into EM, weak and strong classes (§6d) is a labelling on top of this and is **input, not output**.
