# Which level does each definition need?

2026-12-29. Epic qou-x2v3. Checker: `scripts/axiom-level-audit.py`. Data: `definition-level-verdicts.json`, one entry for each of the 394 definitions and identifications.

The owner asked whether the pullback of the photon to an operator on the category works for every definition, and which definitions need the observability axioms. This file sorts them. It changes no definition.

**How it was read.** For most pages the reader judged the opening of the statement (about 430 characters) and the `uses` list. The pages below marked as able to move earlier, or as carrying unused axioms, were read further, but not all in full. An entry is one reader's verdict, not a proof, and it expires when the page changes.

## Counts

| Level | as worded | earliest |
|---|---|---|
| braid | 25 | 25 |
| category | 6 | 13 |
| duals | 12 | 11 |
| strands | 3 | 7 |
| aether | 35 | 33 |
| ring | 125 | 128 |
| observability | 2 | 2 |
| transcription | 63 | 56 |
| geometry | 55 | 55 |
| input | 37 | 35 |
| classical | 31 | 29 |

## What needs observability

The names are the ones Carl adopted on 2026-12-29 (tap at 09:49Z; the definition is reworded in PR 21520). Noether: N0 Noether's vacuum axiom (before: 3(b)), N1 No hidden symmetry (3(a)). Wigner: W0 Antiparticles (axiom 1, duals), W1 Detectability (axiom 2, Haar), W2 Antisymmetry (the volume half of axiom 5), W3 Chirality (its chirality half). The Chern-class axiom (axiom 4) leaves the definition and becomes a condition on a bundle realisation. Until the pages are reworded they still carry the old numbers.

Axiom N1 says that the adjoint object has no invariant state. Axiom N0 says that the vacuum algebra is Noetherian, which bounds the rank by two. The flavoured universe repeats them for colour and gets rank three.

- **State the axioms:** `def:flavoured-quantum-observable-universe`, `def:quantum-observable-universe`.
- **Use axiom N1:** `def:categorical-mordell-weil` (in the statement about Ad(A)), `def:ns-regular-qou` (as an open hypothesis in the text), `def:q-navier-stokes` (in a closing comment only).
- **Use axiom N0 directly:** `def:quantum-gauge-group`.
- **Need it only through rank two** (SU_q(2), its torus, weights, the projective line), 58 definitions: `def:sign-sequence-of-braid`, `def:feynman-trace-collapse`, `def:q-casimir`, `def:q-angular-momentum`, `def:covariant-q-laplacian`, `def:quantum-plane-covariant-action`, `def:constituent-magnetic-moment`, `def:observable-mtc`, `def:vortex-q-rotor`, `def:aeon-adjacency`, `def:aeon-boundary`, `def:aeon`, `def:cmb-boundary-datum`, `def:cmb-functor`, `def:horizon-functor`, `def:observable-subcategory`, `def:alpha-particle`, `def:deuteron`, `def:helion`, `def:localized-hadron`, `def:nuclide`, `def:triton`, `def:classical-limit-obstruction`, `def:localized-knot`, `def:mass-tower-su-q2-valued`, `def:neutron-proton-mass-splitting`, `def:bundle-initial-conditions`, `def:bundle-isotopy-equivalence`, `def:torsion-knot-flow`, `def:spatial-realization-functor`, `def:nucleon-pair-isospin-channel`, `def:categorical-meson`, `def:categorical-neutron`, `def:categorical-proton`, `def:decay-functional-weight-trace`, `def:down-quark`, `def:kaon`, `def:labelled-mass-trace`, `def:nuclear-isospin`, `def:pion`, `def:quark`, `def:sector-labelled-mass`, `def:stable-nucleus`, `def:strange-quark`, `def:up-quark`, `def:w-boson`, `def:categorical-reeb`, `def:contact-affine-chart`, `def:fermion-boson-decomposition`, `def:filtered-dynamical-slice`, `def:maximal-torus`, `def:projective-line-object`, `def:quantum-flatness`, `def:reeb-thermal-circle`, `def:reeb-time-loop`, `def:weight-decomposition`, `def:gibbs-weight`, `def:vertex-factor`.
- **Need it only through rank three:** `def:categorical-meson`, `def:gluon`, `def:labelled-mass-trace`, `def:fixed-strand-q-ilp`.
- **None:** the other 328.

## Can live earlier than they are worded

| Definition | now | earliest | why |
|---|---|---|---|
| `def:recursive-atom-atlas` | input | ring | the index q0 can be any unit q |
| `def:sign-sequence-of-braid` | transcription | ring | only the two-row Hecke block is used; SU_q(2) just names V |
| `def:feynman-trace-collapse` | transcription | ring | a weighted sum of traces over two-row Hecke blocks |
| `def:van-der-waals-hopf-channel` | ring | category | an idempotent made from one crossing, once q + q^-1 is a unit |
| `def:q-normal` | classical | category | T - T^-1 needs an invertible endomorphism in an additive category, not a vector space |
| `def:mass-tower-su-q2-valued` | transcription | ring | the ring is a polynomial ring in one variable with its Chebyshev basis |
| `def:sorting-color-energy-gap` | input | ring | the gap q + q^-1 holds at every unit q; the number at q0 is an example |
| `def:categorical-meson` | transcription | strands | the colour singlet is the cup of W with its dual. The electric charges stay in tau |
| `def:gluon` | transcription | strands | carrier of the colour strand W: the part of the pair with no vacuum. The weights of the eight gluons stay in tau |
| `def:labelled-mass-trace` | transcription | strands | the closed diagram exists in any category with labelled strands and duals. Reading a flavour weight stays in tau |
| `def:photon` | ring | category | natural operator on three copies of any object (PR 21378) |
| `def:w-boson` | transcription | strands | the triplet is the carrier of the weak strand V. The split into W+, W- and the neutral third weak state stays in tau |
| `def:wave-step` | ring | category | built from the identity and two crossings; natural on three copies |
| `def:quantum-su2` | classical | ring | generators and relations over any commutative ring with q - q^-1 a unit |
| `def:chern-character` | aether | category | the aether A is not used; any additive category |
| `def:grothendieck-group-of-a-qou` | aether | category | the aether A is not used; any additive category |
| `def:involutive-structure` | duals | category | duals are not used in the four conditions |

## Assume the whole observable universe without using its observability axioms

`def:archimedean-condition`, `def:leray-profile`, `def:braid-inertial-mass`, `def:phase-transition-boundary`, `def:brane-boundary`, `def:direct-limit-algebra`, `def:motivic-galois-character`, `def:recursive-brane-tower`, `def:yekutieli-triple`, `def:mass-identity-C`, `def:mass-identity`, `def:hecke-mass-element`, `def:double-slit-q-phase`, `def:information-theoretic-time`, `def:q-navier-stokes`, `def:quantum-entropy`, `def:quantum-pressure`, `def:quantum-temperature`, `def:q-yang-mills-levi`, `def:categorical-hamiltonian`, `def:categorical-instanton`, `def:categorical-q-lie-bracket`, `def:commutative-qou`, `def:dequantised-action`, `def:observation`, `def:q-harmonic-form`, `def:q-heat-equation`, `def:reeb-bundle`, `def:aether-line-bundle`, `def:vertex-operator`.

Some of these may still use W0 (duals), W1 (Haar), W2 or W3 (volume form and chirality). What each needs should be settled when its page is reworded.
