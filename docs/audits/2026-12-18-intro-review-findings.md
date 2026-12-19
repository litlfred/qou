# Intro review findings, 2026-12-18

Owner request (21:25Z): review every chapter and section overview against the
section-overview framework (`skills/local/section-overview.md`). Ten reviewers
covered all Vol I and Vol II chapters; about 400 intro and chapter-thread blocks
were rewritten. The old intros most often (a) listed topics with no
dependencies, (b) overstated status (conjectures called proved), or (c)
described blocks that had moved to other sections. Those are fixed in the
intros. The problems below are in **non-intro** content and are left for
follow-up; each needs a separate PR (math content changes need the owner's tap).

## Status and claims
- `prop:categorical-lagrangian-unique` is stated as proved but its proof uses `conj:categorical-dirac-operator-unique`.
- `prop:emergence-to-quantum-flat` asserts $G_q \cong \mathrm{SU}_q(2)$, stronger than `thm:su2-emergence` ($G \subseteq \mathrm{SU}(2)$, rank two conditional).
- `prop:quantum-observable-universe-exists` proves 4 of 5 conditions; measurability only in a remark; axiom 3(b) (Noetherian) untreated.
- `def:categorical-lagrangian` (dynamics-of-the-vacuum) assumes a QOU although the chapter is pre-observability.
- `rem:nucleon-from-photons-summary` says "Confinement is derived"; `conj:four-term-pair-nucleon` is a conjecture.
- `rem:knot-particle-correspondence-hadron-reading` title says "bijection"; `prop:knot-particle-correspondence` proves none exists.
- `rem:co2-double-bond-symmetry`, `rem:ch4-tetrahedral-symmetry`: geometry presented as derived; the selections are conjectures.
- `prop:torus-knot-generators`: "genus > 4 cannot embed" is a modelling hypothesis stated as fact.
- `def:unit-particle-state`: uniqueness and generation asserted without proof.
- `conj:plancherel-term-7-formulation` proof says "the proposition is a definition"; `conj:gs-graded-markov-trace-existence` labelled "Theorem" inside a conjecture; `prop:full-pole-structure-mass-trace` contradictory authorNotes.
- `rem:q-beta-c3-hopf-three-fold-markov` (a remark) says "This proposition proves".
- `b1-torus-knot-rows-theorem` says "Every torus-knot row holds" while the subsection holds only conjectures.
- `q-bkm-criterion` asserts finiteness via `conj:q-ns-wellposedness`.
- `prop:frobenius-gram-matrix`, `conj:binding-qbeta-complex-volume` carry status `failed`.
- appendix-standard-model: status disagrees between `sm-params-*` blocks, `sm-params-intro` and `sm-results-index`; `sm-params-theta-qcd` vs `thm:nearest-neighbor-complex-cayley-su3` ($\bar\theta_{\rm tree}=0$).
- `def:borromean-baryon` calls the baryon a hadron; `def:hadron` says Borromean nucleons fail its stability condition.

## Consistency
- Sign of the loop value: `prop:loop-parameter-lift` and `rem:q-chiral-root-of-vacuum-loop` use $d = -(q+q^{-1})$ / $t^2+dt+1$; `def:aether-parameter`, `prop:hecke-relations-from-braiding` use $\delta = q+q^{-1}$.
- `def:crossing-energy` ($w\cosh\lambda + d\sinh\lambda$) vs `def:coulomb-charge` ($n_+q - n_-q^{-1}$); both defined in Vol II but used in Vol I `sec:crossing-energy` (forward dependency).
- Electron as trefoil in `def:molecular-braid`, `prop:shell-filling-rule`, `rem:carbon-valence`, `rem:organic-chain-taxonomy`; ruling: electron $\sigma_0\sigma_1\sigma_0$, Hopf-link closure.
- `bring-algebraic-substructure-intro` gives $y^2 = x^5 - x$; the definition is $y^2 = x^5 - 1$.
- `color-fibration-elliptic-intro` calls the T-duality $q \leftrightarrow q^{-1}$; the block proves $X \leftrightarrow z$.
- `rem:mass-table-z1-20` uses the Kashaev volume-density reading that `rem:kashaev-volume-density` marks superseded.
- `tm-interaction-completeness` counts pair creation as $\pm\Delta_\beta$ (total 7) while its table says no $2\times2$ form; truncated sentence "Third, the trivial process makes".
- Links to the wrong term: several molecular blocks link "molecular braid" to `#benzene-molecular-braid`.

## Structure
- Section titles no longer matching their blocks (after moves): mass-theory `sec:mass-formula-derivation-commutative-chirality-vanishes`, `sec:wenzl-weights-temperley-lieb-radical`, `sec:markov-gram-positivity-connes-obstruction`, `sec:frobenius-norm-collapse-magic-shell-resolvent`, `sec:linear-chain-bond-count-palindromic-closure`, `sec:spectral-sequence-chirality-confinement`, `sec:hoefsmit-convergence-construction-per-partition-k`, `sec:reeb-complement-cocentre-descent`, `sec:alpha-k-procedure-atom-word-mass`; QOU `sec:q-special-functions-exp-log`, `sec:dq-squared`; eightfold `sec:a2-root-system`; Bring "Descartes condition: leptons and chirality"; stochastic `sec:pilot-wave-scope`, `sec:bar-leibniz-c5-bratteli-walks`; information-theory `sec:toffoli-reversible-automata-reeb-turing`, `sec:golden-julia-dynamics`; fluid `sec:ns-approaches`, `sec:turbulence-acoustics`.
- Second "intro" blocks mid-section, stale: `rigid-monoidal-intro`, `knot-fundamental-groups-intro`, `qbeta-formalize-first-gates-intro`, `six-term-crystal-isospin-chirality-option-e-isospin-intro`, `hecke-chi-closed-forms-chi-per-irrep-intro`, `physical-regimes-intro`, `q-ns-regularity-intro` (calls a conjecture "Theorem"), `classical-limit-intro`, `classical-limit-implications-intro`, `surreal-survives-breaks-intro`, `archimedean-lifting-intro`. Paired intros in fluid and information-theory sections could merge.
- Proofs far from statements: `prf:q-heat-equation-exists/unique`, `prf:q-dilogarithm-unique-sketch`, `prf:spectral-sequence-collapse`, `prf:confinement-categorical`, `thm:qu-to-qou` and `prop:brane-boundary` proofs, several mass-theory proofs in Compléments.
- Use before definition: `def:information-bandwidth` uses $\eta_q$ before `def:operational-entropy`; `def:standard-part-functor` used before its section.
- Unplaced blocks: `def:virtual-subword`, `prop:bond-order-le-three` (files exist, no manifest lists them).
- Relative `.md` links instead of labels: `level-selection-not-linear`, `conj:magic-A-binding-formula`, `rem:q-beta-categorical-precision-ladder-context`, `conj:q-beta-c-k-recursion-from-habiro-q-difference`, `prf:qbeta-z-recursion-to-ck-recursion-bridge`.
- Outros not reviewed (outside scope): `outro-climax-volume-mass`, `outro-organic-chemistry`, `outro-molecular-construction`, `outro-mass-theory`.

## Voice and empirical content
- Internal history in non-intro blocks: "Former named choice N46/N68" (`conj:fibre-polynomial-growth`, `lem:volume-from-rigidity`, `thm:su2-emergence`, `conj:fundamental-object-simple`), "former N9", "formerly an exact computation", "previously asserted", bean ids, "earlier frozen value", "Archived values", "Historical volume matching".
- Empirical numbers in Vol I mathematical statements: `prop:q-gaussian-obstruction-at-q0` ($q_0 \approx 1.10998$), `planck-computation`, `q-heat-kernel-computational-fallback`, `grothendieck-period-proton-pin-bridge`, item 5 of `prop:tetrahedral-simplicial-network-saturation` (magic numbers), `rem:q-beta-gamma-gamma-canonical-derivation` ("empirically validated").
- Comparisons with measurement still in Vol I/II notes (CODATA tables in mass-endomorphism notes): candidates for Volume III.
