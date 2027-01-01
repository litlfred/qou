---
# qou-pcit
$schema: bean/1.0.0
title: 'EPIC: formalise in Lean every result proved by citation (provedIn)'
status: in-progress
type: epic
priority: high
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2027-01-01T05:18:00Z
related: [qou-h0v1, qou-rbib]
parent: qou-rtxm
targets:
    - 'prop:confinement-sdp'
    - 'prop:cartier-duality'
    - 'thm:buchberger-criterion'
    - 'thm:division'
    - 'prop:field-gs-criterion'
    - 'prop:field-normal-forms'
    - 'prop:alexander-theorem'
    - 'prop:closed-braid-connected-sum'
    - 'prop:connected-sum-multiplicativity'
    - 'lem:feynman-eigenbasis-decomposition'
    - 'prop:hoefsmit-seminormal-form'
    - 'prop:markov-theorem'
    - 'thm:hyperelliptic-z5-classification'
    - 'prop:quantum-weight-multiplicities'
    - 'prop:bn-mtc-action'
    - 'prop:reeb-turing-completeness-classical'
    - 'prop:toffoli-hadamard-universality'
    - 'prop:borromean-markov-trace-closed-form'
    - 'prop:chirality-writhe-ribbon-derivation'
    - 'prop:content-genfun-palindromic'
    - 'prop:drinfeld-kohno-theorem'
    - 'cor:hecke-length-limit-page-vanishing'
    - 'prop:spectral-sequence-collapse'
    - 'prop:universal-braid-branching'
    - 'prop:coloured-jones-q-holonomic'
    - 'prop:confinement-nf-partial-proof'
    - 'prop:exterior-square-borromean'
    - 'prop:jonquiere-cyclotomic-tate-rationality'
    - 'prop:jucys-murphy-central-elements-qou'
    - 'prop:lr-coefficient-hecke'
    - 'cor:lr-tensor-character-bridge'
    - 'prop:macdonald-hook-telescope'
    - 'prop:milnor-total-curvature-bridge'
    - 'lem:nucleon-borromean-topology'
    - 'lem:piece-a-specht-character-trace'
    - 'prop:plancherel-weight-boundedness'
    - 'prop:schur-weyl-mass-decomposition'
    - 'prop:skein-generation'
    - 'prop:three-parameters-wedderburn'
    - 'prop:thurston-volume-additivity'
    - 'prop:wedderburn-trace-identity'
    - 'prop:y-lambda-recipe-from-partition'
    - 'prop:box-braid-irreducibility'
    - 'prop:rj-canonical-inner-product'
    - 'thm:jones-markov-trace'
    - 'prop:q-gaussian-obstruction-at-q0'
    - 'prop:quantum-schur-weyl-duality'
    - 'prop:r-matrix-braiding-structure'
    - 'prop:spin-labels'
    - 'prop:su2-clebsch-gordan'
    - 'prop:sym2-adjoint-traceless-spin-two'
    - 'prop:coend-ribbon-functional'
    - 'lem:generator-choice'
---

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

Scan of main at 08df7223 (2026-12-11): 53 blocks carry `provedIn`. Each one gets a child bean here, except `prop:confinement-sdp`, which bean qou-yc05 (PSD cone strong duality under Slater) already covers. Blocks whose provedIn lands later (the #13419 drain stack: qou-vaxh, qou-n7c8) have their own beans.

Ten blocks' caveats said "Tracked in bean XXXX" for beans that were never filed (7vxl, 37dd, 1js9, yhwl, xa8x, ry2a, 07pq, 2820, x4wf, rzug). Their child beans take those ids.

## Children

- qou-u96i: `prop:cartier-duality` (dieudonne1973)
- qou-ipq8: `thm:buchberger-criterion` (leitnerpawloski2004)
- qou-drdu: `thm:division` (leitnerpawloski2004)
- qou-dl9v: `prop:field-gs-criterion` (li2002)
- qou-m94j: `prop:field-normal-forms` (li2002)
- qou-1js9: `prop:alexander-theorem` (alexander1923)
- qou-yhwl: `prop:closed-braid-connected-sum` (birman1974)
- qou-7vxl: `prop:connected-sum-multiplicativity` (lickorish1997)
- qou-gmi3: `lem:feynman-eigenbasis-decomposition` (jimbo1986)
- qou-mgib: `prop:hoefsmit-seminormal-form` (hoefsmit1974)
- qou-37dd: `prop:markov-theorem` (birman1974)
- qou-9dai: `thm:hyperelliptic-z5-classification` (bolza1887)
- qou-07pq: `prop:quantum-weight-multiplicities` (chari1994guide)
- qou-vunr: `prop:bn-mtc-action` (kassel1995)
- qou-oudp: `prop:reeb-turing-completeness-classical` (cardona2021)
- qou-xa8x: `prop:toffoli-hadamard-universality` (shi2002)
- qou-l4xj: `prop:borromean-markov-trace-closed-form` (murasugi1996)
- qou-uffu: `prop:chirality-writhe-ribbon-derivation` (mathas1999)
- qou-lh5i: `prop:content-genfun-palindromic` (stanley1999)
- qou-rzug: `prop:drinfeld-kohno-theorem` (kassel1995)
- qou-md0e: `cor:hecke-length-limit-page-vanishing` (weibel1994)
- qou-tjpl: `prop:spectral-sequence-collapse` (weibel1994)
- qou-qcs9: `prop:universal-braid-branching` (wenzl1988)
- qou-2820: `prop:coloured-jones-q-holonomic` (garoufalidis-le-2005)
- qou-r4a5: `prop:confinement-nf-partial-proof` (schrijver1986theory)
- qou-hjht: `prop:exterior-square-borromean` (fulton-harris1991)
- qou-egf3: `prop:jonquiere-cyclotomic-tate-rationality` (lewin1981)
- qou-x1ex: `prop:jucys-murphy-central-elements-qou` (mathas1999)
- qou-qpzc: `prop:lr-coefficient-hecke` (macdonald1995)
- qou-dk0e: `cor:lr-tensor-character-bridge` (geckpfeiffer2000)
- qou-xhe4: `prop:macdonald-hook-telescope` (wenzl1988)
- qou-x4wf: `prop:milnor-total-curvature-bridge` (milnor1950)
- qou-nsgm: `lem:nucleon-borromean-topology` (thurston1978)
- qou-qmji: `lem:piece-a-specht-character-trace` (jucys1974)
- qou-52pj: `prop:plancherel-weight-boundedness` (geckpfeiffer2000)
- qou-p48p: `prop:schur-weyl-mass-decomposition` (wenzl1988)
- qou-ynv6: `prop:skein-generation` (lickorish1997)
- qou-de2c: `prop:three-parameters-wedderburn` (geckpfeiffer2000)
- qou-730x: `prop:thurston-volume-additivity` (thurston1978)
- qou-kg13: `prop:wedderburn-trace-identity` (wenzl1988)
- qou-bfut: `prop:y-lambda-recipe-from-partition` (wenzl1988)
- qou-ff0m: `prop:box-braid-irreducibility` (murasugi1996)
- qou-8l68: `prop:rj-canonical-inner-product` (rosso-jones1993)
- qou-rvi0: `thm:jones-markov-trace` (jones1987)
- qou-1eiy: `prop:q-gaussian-obstruction-at-q0` (bozejko-speicher1991)
- qou-vfgm: `prop:quantum-schur-weyl-duality` (jimbo1986)
- qou-ai99: `prop:r-matrix-braiding-structure` (kassel1995)
- qou-wqvu: `prop:spin-labels` (kassel1995)
- qou-ry2a: `prop:su2-clebsch-gordan` (fulton-harris1991)
- qou-6k88: `prop:sym2-adjoint-traceless-spin-two` (fulton-harris1991)
- qou-6jw4: `prop:coend-ribbon-functional` (majid1995)
- qou-93to: `lem:generator-choice` (madlenerreinert1993)

## Done when

Every child is completed, and a re-scan of main finds no provedIn block without a Lean-formalisation bean.

## 2026-12-19 — bean hygiene (qou-w3yy)

Two files claimed id `qou-pcit` (both the same epic, filed 2026-12-11 and 2026-12-12 by different sessions; the children of both name `parent: qou-pcit`). Merged here: this file keeps the id and takes the second file's status (`in-progress`), priority (`high`) and parent (`qou-rtxm`; previously none). The second file is re-issued as `qou-pci2` (scrapped, pointing here). Its body, verbatim:

> Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Every block with `provedIn` carries a bean (`tracking: ["qou-xxxx"]`) that formalises the cited result in Lean, ring-first, no sorry.
> 
> Children: qou-vaxh, qou-eocf, qou-lxvm, qou-n7c8, and one bean per provedIn block that named none (filed 2026-12-12). Related: qou-mr0u, qou-rbib, qou-qy9v.

Open follow-up: both sessions filed per-block children, so some blocks have two child beans (e.g. `qou-37dd` and `qou-9aj2`, Markov theorem). Not merged here; reconcile through qou-bstl.

## Sub-Epic Organization (2027-01-01)

Per owner approval (`2027-01-01`, 2-3 level hierarchy & domain grouping), all flat direct open children remain open with exact IDs intact under thematic sub-epics:

| Sub-Epic | Open Children | Domain |
|---|---:|---|
| `qou-pcg1` | 26 | Cited Lean formalisation: One-theorem-per-page sweeps (elvo..elwo) |
| `qou-pcg2` | 18 | Cited Lean formalisation: Open page proofs & remarks (elwp..elxg) |
| `qou-pcg3` | 23 | Cited Lean formalisation: SU(2), Hecke, torus knots & surreals (elxh..elyd) |
| `qou-pcg4` | 6 | Cited Lean formalisation: Bring surface, hyperbolic volume & geometry |
| `qou-pcg5` | 8 | Cited Lean formalisation: Algebraic foundations, crystals, homology & number fields |

## Pass-2 Consolidation (2027-01-01, Owner Option B)

- Merged `qou-pddf` standing policy: citation-only conjecture classes are interim under §3b and stay tracked here until formalized in Lean (never axiomatized as proved).
- Merged `qou-d61a` (`formalise-literature-result` process): core BPMN workflows (`formalise-literature-result.bpmn`, `generalise-literature-result.bpmn`), `literature-verdict` schema/tests, `cited-result-audit` tools, skills, and 5-locale translations are shipped in `litlfred/folio-assistant-sci`; the 6 downstream FLR follow-up tasks (`qou-awow`, `qou-j5xf`, `qou-jje1`, `qou-trbh`, `qou-vlt7`, `qou-wm8a`) are preserved under `qou-pcg5`.
