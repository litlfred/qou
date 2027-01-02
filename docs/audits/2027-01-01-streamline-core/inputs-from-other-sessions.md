# Proposals received from other sessions

Recorded so that the chapter proposals use them. Except where a decision is named, none is decided. Each is checked against the pages before it enters a chapter proposal.

Literature checked: not applicable, an editorial list.

## Torus knots (session of #22610, 2027-01-01)

Decision as relayed by that session: owner's tap 2027-01-01 21:43:55Z, *"A Name the assumption (Recommended)"*. The two torus knots of genus four set the electromagnetic coupling as an assumption; formula and numbers stay; *"The force readings elsewhere go."*

- Link to `prop:torus-knot-generators` in place of `prop:torus-embeddable-complete` and `prop:torus-knot-genus-four-unique`, once #22610 is merged.
- Proposed for speculations: `unmapped-torus-knots`, `torus-knot-prime-powers`, `torus-knot-generators-interpretation`, the T(2,9), T(3,4) and T(3,5) parts of `force-knot-identification`, `knot-particle-generation` with its table and consequences, `linking-operations`, `generation-completeness`, `embeddability-closure`, `knot-formula-table`.
- To move or cut: `mass-from-generators`. To drop a dependency only: `def:neutrino-knot`.
- Open: moving the theorem to the Foundations volume, and its lemmas `genus_le_of_form_restricts` and `standard_form_restricts_iff` to MathlibContrib.
- Corrected wording, not approved by the owner: commit `64396e2eb1`.
- Not for this list, waiting for their own card: the W, Z and Higgs page, and the beta-decay pages with T(3,5) in a formula.

## Solitons (session of `claude/solitons-by-sector-2026-12-31`, 2027-01-01)

All waiting for the owner.

- `conj:fibre-polynomial-growth`: keep, shorten, relabel as a proposition; items 2, 3 and 5 to MathlibContrib.
- `conj:fibre-preserves-fpdim`: one sentence in the page above; the general statement to MathlibContrib. It has its own card.
- `conj:vertex-is-exceptional-divisor`: keep item 3 as a cited proposition; items 1 and 2, with `rem:vertex-localisation-model-scope`, to speculations.
- Keep and correct: `ex:instanton`, `ex:self-dual-curvature`, `rem:c-aether-via-levi`, `rem:brings-qou-axiom-map`. Shorten: `ex:calabi-yau`, `rem:brings-qou-4tuple`. The corrected text is in sections 7 and 11 of `docs/audits/2026-12-31-solitons-by-sector.md` on that branch.

## Lean that may move to MathlibContrib later (session session_01EucfRoSYFE3Skf39znbgGW, 2027-01-01)

A proposal, not decided, from main at 750f032f55c. That session named 70 modules in six later batches (quantum SL(k), tableaux and Schur-Weyl, Hecke, Markov trace, Temperley-Lieb, braids). No page cites a file of its first batch. Another 661 files might move later and are not matched. That a file can move says nothing about whether its page is core.

Matched here to 79 pages through `lean.ref`:

- **Needed by the core claims (22), so the page stays:** `prop:hoefsmit-seminormal-form`, `def:strand-degree`, `prop:strand-degree-properties`, `def:strand-sector`, `prop:sector-independence`, `def:exterior-states`, `prop:raising-maps`, `prop:two-eigenvalue-strand`, `def:observable-mtc`, `prop:observable-mtc-modular`, `prop:bn-mtc-action`, `def:recursive-brane-tower`, `prop:content-scaling-correspondence`, `prop:hecke-three-strand-wedderburn`, `prop:temperley-lieb-comodule-maps`, `prop:quantum-gauge-group-maximal-torus`, `prop:haar-modular-automorphism-pivotal`, `prop:fusion-rule-semisimple`, `prop:r-matrix-braiding-structure`, `thm:markov-trace-ring-level`, `prop:hecke-separable-quantum-integers`, `def:universal-frame`.
- **Not needed (57), candidates for a short statement once the Lean has moved:** `alg:q-beta-chirality-jet-evaluation`, `prop:jimbo-braiding-commutes-with-coproducts`, `prop:hecke-no-scalar-commutation`, `prop:coxeter-strong-exchange`, `prop:coxeter-parabolic-transversal`, `prop:coxeter-tits-residue-collapse`, `prop:coxeter-geometric-representation`, `prop:tau-assignment-tower-square`, `prop:temperley-lieb-sum-open-xxz-chain`, `prop:tl-loop-weight-cocycle`, `prop:matrix-coefficient-coproducts`, `prop:oq-su2-coend`, `prop:murphy-basis`, `prop:hecke-single-generator-polynomial-reduction`, `thm:markov-trace-generator-ordered-factorisation`, `prop:hecke-braid-three-faithful`, `prop:exceptional-algebras-level-k`, `prop:exceptional-algebras-local-modules`, `prop:commutative-algebras-away-from-roots`, `prop:type-d-algebra-local-modules`, `prop:primitive-braid-rep-conductor-seven`, `prop:observable-mtc-verlinde`, `prop:classical-closure-order`, `conj:hecke-monodromy-step-two`, `prop:markov-pair-z2`, `prop:knot-indexed-convolution-grid-hoefsmit`, `prop:link-complement-first-homology`, `def:markov-axiom-recursive-ascent`, `prop:atom-braid-word-commutative`, `prop:markov-prefactor-resummation`, `thm:hecke-level-one-klr`, `thm:graded-hecke-energy-degree-bound`, `prop:crystal-isospin-degeneracy`, `prop:categorical-mass-markov-framing-invariance`, `thm:markov-trace-product`, `prop:shell-closure-normal-form`, `prop:hoefsmit-V21-cos-symmetrization`, `prop:embedding-independence`, `prop:quantum-peter-weyl-casimir`, `prop:oq-su2-little-q-jacobi-basis`, `prop:hecke-braid-inversion-markov-trace-law`, `prop:hecke-jucys-murphy-central-spectrum`, `prop:full-twist-two-row-isospin`, `def:reeb-reflection-positivity`, `prop:haar-state-thermal-reflection-positivity`, `prop:electrical-braid-relation`, `prop:oq-su2-pbw-basis`, `prop:oq-su2-hopf-bijective-antipode`, `prop:oq-su2-star-bialgebra`, `prop:oq-su2-haar-functional`, `prop:oq-su2-cosemisimple-averaging`, `prop:oq-su2-haar-positive`, `thm:markov-trace-ring-level-unique`, `prop:positive-trace-real-parameter`, `lem:oq-su2-twisted-derivation-relations`, `prop:oq-su2-cartan-functional-unique`, `prop:oq-su2-points-jump-at-one`.

## The flavour audit (bean qou-flv1)

Its rule: up and down quarks both carry positive crossings, and a proton next to a neutron takes the average of a crossing and its inverse. It names pages to keep with a correction, 33 to shorten and 90 for the Recycle Bin, and asks which pages stay, so that it writes corrected text only for those.

- *Knots, particles, confinement*: I told it which pages stay in the proposal. One difference is left for the owner: `def:inter-nucleon-channel-color-tube` and its reading, speculations here, Recycle Bin there.
- *Habiro completion and Plancherel measure*: its advice is followed. `def:canonical-braid-interface-composition` stays, shortened, with one of its three tables; four blocks go to the Recycle Bin.

## Flavour audit, second message (2027-01-01)

Proposals of the session for bean qou-flv1. The owner has not approved the texts.

- `prop:hoefsmit-V21-cos-symmetrization` and `prop:pn-averaging-uniqueness` are not touched by the corrected rule. The second could give the reason for the average of a mixed pair: it is the only constant average unchanged under q ↦ q⁻¹. That this invariance is required is an assumption, as the page says.
- `def:canonical-braid-interface-composition`: in table 1 the row (n,n) becomes σ with content (1, 0). The sentence on asymmetric counts becomes "The two like pairs carry the same generator σ, so a trace sees only n_pp + n_nn and n_pn, and exchanging Z and N changes nothing in the interfaces." The paragraph on the ³He anomaly goes.
- `rem:quarks-borromean-picture`: up and down quarks are the same unknot with the same positive crossings and differ in their flavour weight, +½ and −½.
- `inter-nucleon-channel-color-tube`: proposed for the Recycle Bin, because its content is a sign by flavour pair, and with like pairs equal that split is 0.

### Wording for the first chapter, knots-particles-confinement (not approved by the owner)

To be used when the shortened texts are written. Only the changed passages.

- `def:nucleon-hecke-element`: 𝔑 = B₃ · C(s₁₂;σ₀) · C(s₁₃;σ₀) · C(s₂₃;σ₁), with s_ij = + if the two flavours are equal and 0 if not. "So two quarks of equal flavour cross by σ_k, and an up and a down quark carry the average of σ_k and σ_k⁻¹. The average is a choice. Exchanging up and down everywhere does not change the element."
- `ex:nucleon-hecke-element-examples`: the proton is unchanged; the last factor of the neutron becomes σ₁ (was σ₁ − h). Add: "The proton and the neutron have the same kinds of letters, one σ and two averages. The elements differ only because the equal pair stands at a different place."
- `tbl:atomic-braid-table1-data`, row nn: σ, c = 1, d = 0, "strong repulsion". The text of the definition stays.
- `categorical-proton-properties`, step 2: "Two quarks of equal flavour cross by σ_k. An up and a down quark carry the average σ_k − ½h." The sentence on the asymmetry of the u/d crossing goes.
- `categorical-neutron-properties`: these go: "stronger −h shifts", the traces 0.4083 and 0.415, the neutron row of the table, and the 1.293 MeV splitting with its reason. In the charge paragraph only the sum ⅔ − ⅓ − ⅓ = 0 stays, followed by "The quark charges are those of the flavour weight, Q = f + B/2."
- `intro-atom-isotope-words`: nn ↦ σ, or the paragraph goes if the colour-tube definition leaves.
- `rem:typed-crossing-operator-motivation` merges into its definition: "The type is a choice of letter. It is not the flavour of a quark: up and down quarks both carry positive crossings and differ in their flavour weight. Reversing every crossing of a word gives the antiparticle."
