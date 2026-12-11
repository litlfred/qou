# Narrative↔Lean drain, 2026-12-11: blocks needing an owner decision

Source: the fail-drain agents (`agent:fail-drain-2026-12-11`) on PR #13512. Each fixed
block in their batches was committed with a fresh verdict. The blocks below could not be
fixed without changing a statement, kind or label, or without a Lean project. They are
grouped by the decision they need. Each line gives the drain agent's reason and its
suggested fix.

Groups for the owner card:
1. **Conjectures with empty Lean** (free fields, self-assumption, or the objects are
   undefined): retire the vacuous encoding to fsh-guts and leave the conjecture with a
   formalisation bean, or build the infrastructure first.
2. **Proved blocks resting on a classical cited theorem** (Alexander, Markov, Jimbo,
   Hoefsmit, Jones, Bolza, Wedderburn, Thurston, Murasugi): mark them `provedIn` with a
   Lean bean.
3. **False, refuted or deprecated**: retire to fsh-guts.
4. **Statements needing a hypothesis, a narrower scope, or a kind change**: apply each
   suggested restatement.
5. **Lean projects** (statement fine, formalisation large): open beans.

## Per-batch findings (verbatim from the drain agents, condensed)

## f2 (mass-theory) owner decisions
alpha-k-categorical-closure: Lean asserts the opposite of the md; it carries a CODATA value. Restate without the measured comparison, or retire the Lean class.
averaging-resonance-rule: thm with no proof; its default instance contradicts the md (tritium). Demote to conj, or write a proof.
bring-residue-resolvent: prop with no proof; the Lean is trivial. Demote, or give the algebraic identification.
cl3-zeta5-geometric-realization: an open question, not a conjecture; the carrier is trivial. Make it precise per bean, or recast as a remark.
confinement-nf-structure-forcing: free carrier; an empirical paragraph sits in the statement.
conj-atom-braid-exterior-algebra: FALSE as stated (a one-generator subalgebra is commutative). Restate as a dimension/filtration claim.
conj-canonical-knot-id-sdp: selects knots by AME within 0.5% (selection against the target). Retire (audit M1).
conj-psd-trace-orthogonality: vacuous carrier; the objects are undefined.
conj-rho-k-pair-gen-canonical-form: measured value in the statement. Restate as a closed form over Q(q), or retire.
conj-rho-prefactor-structural: refuted by its own Lean. Mark refuted, or retire.
crossing-graded-mass-expansion: GS masses undefined.
crystal-basis-resolves-mass-tower-open-problems: arbitrary Props; cite BK/Lecouvey as provedIn.
curvature-rank-gb-stratification: the carrier assumes its claim; its own proof md says it doesn't establish it.
depth-stratified-frobenius-reciprocity: a measured variance ranking in the statement.
force-carrier-intertwining-correspondence: "dominant" is imprecise (qou-tm3c).
frobenius-antipode-unifies-chirality-and-tower: split into a lemma (proved obstruction) + a remark.
gb-depth-period-correspondence: opaque types; keep as conj, Lean stub + bean.
geom-yekutieli-alignment: an inner Proposition sits inside the conj; ref namespace mismatch.
graded-hecke-energy-truncation-bound: inconsistent carrier (no instance possible).
## f3 (mass-theory) owner decisions — pattern: conjectures with vacuous Lean (free fields / undefined objects)
deprecated + audit says retire: jet-filtered-knot-factor, joint-galois-braid-action (false), lepton-mass-tower-canonical (has a True stub), magic-A-binding-formula, mass-categorical-descent
vacuous, objects undefined: gs-graded-markov-trace-existence (also headed "Theorem"; statement suspect), gs-spectral-decomposition-existence, gs-spectral-sum-finite, jet-convergence-classical-limit, jet-tower-uniform-delta-max, knot-mass-formula-unified, mass-coefficient-shadow-price, mass-tower-coefficient-stratification
hecke-mass-trace: |tr| contradicts def:mass-identity (no abs). Owner picks the reading.
hecke-monodromy-step-two: repoint to KZMonodromyTowerLevel with a caveat?
hoefsmit-scattering-pipeline: state stage 1 against the Hoefsmit Lean, or make it a remark; also a Proposition heading inside a conj.
joint-tower-sdp-confinement: not a conjecture; change kind.
knot-factor-frobenius-pairing: the md should state the proved braid-level half; the empirical E0 binding goes to a remark.
lifted-crossing-locality: a global trivial instance; false as a crossing change.
lr-coefficient-hecke: provedIn needs a Lean bean.
## f0 owner decisions
Bloch/K3/period infrastructure missing: b1-figure-8-row-theorem, b1-soft-sharpness-theorem, b1-torus-knot-rows-theorem, depth-2-identification-bloch-suslin, b1-hyperbolic-rows-theorem (self-assuming "theorem"s)
SurrealQOU missing: casimir-epsilon-vacuum (real formula as a class field), classical-limit-stpart, vacuum-epsilon, infinitesimal-frobenius, infinitesimal-observability
jones-birthday: Hoefsmit tableau depth missing
os-reflection-positivity-from-reeb, wenzl-positivity-implies-substrate-positivity: free Prop carriers
vertex-is-exceptional-divisor, defect-legendrian-knot: trivially true predicates
inter-nucleon-channel-color-tube: W is undefined
klein-bring-icosahedral-bridge: fake discharge instance (KB = Unit); the EM-coset sub-claim is FALSE (S5 is not in PGL2(C)). Retire the instance; restate with A5 in PGL2(C) or cite Klein 1884.
coxeter-geometric-representation: needs a fresh re-review (fail is stale)
## p2 owner decisions (proved-kind blocks whose statement needs changing)
sw-period-residue-sum: provedIn (residue theorem) + bean; formalise the algebraic side lemmas
mobius-energy: add the limit-under-integral hypothesis (L) to the statement
photon-threading-mass: no proof; conj+bean or remark (owner card 2026-12-07 pending)
vacuum-state: existence only for A = O(G); narrow the statement
weak-equiv-invariance: add hypotheses A = O(G), coface via prolongation, tau positive; tau used for two things
qbeta-toroidal-harmonics-basis: prop with no proved step -> conj + bean
spectral-sequence-collapse: conj+bean or provedIn
topological-mass-cat-descended: restate (bean tmdsc)
commutative-chirality-vanishes: conditional on the Phi3 limit, or conj
canonical-closure-torus-chain: conj+bean (the omega proof is vacuous)
too big (need Lean projects): x5-bring-weight-identification, toffoli-lp-stability-proof, content-genfun-palindromic, universal-braid-branching, alpha-shift-torus-knot-proof, confinement-nf-partial-proof (provedIn Schrijver?)
## f1 owner decisions
FALSE, retire: orbital-fourier-decomposition, orbital-space-normal-bundle
reeb-bundle-complement-equals-volume: its hypothesis was retired -> retire or restate
topological-charge-quantization: thm: label on a conjecture kind; trivial predicate
vertex-algebra-jet-relations, vertex-algebra-relations: narrow to observability, or a bean for the presentation
gravity-trace-equation-dim3: scope note or provedIn+bean
cosimplicial-crossed-groupoid, global-gluing, jet-prolongation-C, qu-to-qou: provedIn Yekutieli + bean, or conj
categorical-chain-convergence-mechanisms: move IsMarkovTrace + the split law into a library module
chirality-from-frobenius-self-pairing, volume-tower-decomposition: props with no proof -> conj + bean
cs-evaluation-faithfulness: toy inhabitant makes it look settled
gb-spectral-sequence: provedIn+bean or narrow
stale fails needing re-review: shadow-price-continuity, coxeter-geometric-representation
## p1 (brings-surface) owner decisions
needs bean (Lean project): hyperelliptic-z5-classification (provedIn Bolza; ref namespace wrong), bring-trefoil-cinquefoil-channel (cyclotomic Galois), color-elliptic, brings-smoothness-resolution, photon-filtration-depth-bounds (cite iwahori1964)
stored-field Lean (never derived): bring-spectral-sunset-selection, complexified-cartan-modular-double-hitchin, descartes, descartes-knot-eigenbasis, embeddability-closure, generation-completeness (field contradicts narrative), mi-sw-abelianisation, mi-sw-abelianisation-cartan, brings-is-qou (q=1 only)
## p0 (braids-and-knots) owner decisions
provedIn + bean: alexander-theorem, markov-theorem (birman1974), feynman-eigenbasis-decomposition, knot-eigenbasis-complete (jimbo1986), hoefsmit-seminormal-form (hoefsmit1974; or narrow to (2,1)), trace-locality-meets-gs-nonlocality (jones1987), bring-cone-reeb-quaternionic-twist (+ header fix)
q-casimir-unique: statement inconsistent (equal, not a scalar multiple) - fix (qou-n2un)
Lean projects: q-casimir-exists, trm-hopf-sigma1-sq-closed-form (next b candidate), bring-discrete-sunset, bring-orbifold-signatures, bring-reflection-parity
## p3 (mass-theory) owner decisions
add hypothesis: mtower-pairing-telescope (tau nondegenerate on every S_k); operator-selection-lp ("identically zero" may be false; state >= 0 with an iff); em-spectral-completeness (narrow to TL-generated categories)
conj+bean: operator-valued-combiner-convergence, qbeta-c4-from-c3-c8-product-identity (conditional), knot-indexed-convolution-grid, frobenius-self-duality-forces-lp-dual-extraction, full-pole-structure-mass-trace, gb-residue-spectral-sum, habiro-residue-sum-equivalence, lr-tensor-character-bridge
kind change: plancherel-term-7-formulation -> definition
provedIn+bean: piece-a-specht-character-trace part 2 (jucys1974, sagan2001), exterior-square-borromean
Lean projects: macdonald-hook-telescope (Z_n := 0 makes it vacuous), q-rogers-pentagon-archimedean, mtower-radial-trace-log, mtower-nucleon-colour-recurrence-and-jtp
## p4 owner decisions
statement defects: transfer-matrix-identities (ring Z[1/2][q] for (ii)), symbolic-character-table (most of it is probe-only -> computation remark), weak-spectral-completeness (item 4 is sympy -> remark), vol-through-tau (add the computation-rule hypothesis; "no other route" -> remark), wigner-coefficient-derivation (missing step -> conj), transfer-matrix-level-independence (part 2 depends on a conj -> conditional)
citation-only (provedIn; the Lean ref is a wrapper): schur-weyl-mass-decomposition, skein-generation, thurston-volume-additivity, three-parameters-wedderburn, box-braid-irreducibility
not encoded: topological-mass-formula-algebraic, skein-polynomial-transfer-matrix, wenzl-bridge-applicability-qou, categorical-archimedean-bridge + main-commutative-diagram (superseded variants in the md)
