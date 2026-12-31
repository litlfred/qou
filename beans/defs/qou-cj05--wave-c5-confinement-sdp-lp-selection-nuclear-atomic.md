---
# qou-cj05
$schema: bean/1.0.0
title: 'Wave C5: Confinement, SDP/LP Selection, & Nuclear / Atomic Structure Conjectures (16 blocks)'
status: todo
type: task
priority: high
created_at: 2026-11-19T19:55:00Z
updated_at: 2026-12-31T15:48:36Z
parent: qou-cj90
targets:
    - 'conj:active-set-trace-concentration'
    - 'conj:confinement-nf-structure-forcing'
    - 'conj:canonical-knot-id-sdp'
    - 'conj:psd-trace-orthogonality'
    - 'conj:kashaev-density-equals-sdp-multiplicity'
    - 'conj:q-integer-mass-formula'
    - 'conj:reeb-linking-cwf-normalization'
    - 'conj:z-eq-n-rho-correction'
    - 'conj:wigner-su4-from-spin-isospin'
    - 'conj:isospin-from-canonical-bowtie'
    - 'conj:double-magic-delta-i-bound'
    - 'conj:magic-numbers-bring'
    - 'conj:magic-numbers-from-q'
---

Attack the 16 confinement, SDP/LP selection, and nuclear/atomic shell conjectures: `conj:active-set-trace-concentration`, `conj:confinement-nf-structure-forcing`, `conj:atom-braid-exterior-algebra`, `conj:canonical-knot-id-sdp`, `conj:psd-trace-orthogonality`, `conj:kashaev-density-equals-sdp-multiplicity`, `conj:q-integer-mass-formula`, `conj:reeb-linking-cwf-normalization`, `conj:z-eq-n-rho-correction`, `conj:wigner-su4-from-spin-isospin`, `conj:spin-from-so3-fiber`, `conj:isospin-from-canonical-bowtie`, `conj:diagrammatic-double-magic-lr-fusion`, `conj:double-magic-delta-i-bound`, `conj:magic-numbers-bring`, `conj:magic-numbers-from-q`.



2026-12-11 (owner card "Apply all", worker R1): the benchmark paragraph of conj:confinement-nf-structure-forcing moved to rem:confinement-nf-structure-forcing-benchmark; the free-carrier Lean class ConfinementNfStructureForcing and its only consumer WedderburnCatalanConfinementBridge were retired to fsh-guts. Remaining work: define NF shift, active LP set and duality gap on real compound braids, then state and prove or refute.

Status spelling only (2026-12-23): `open` is not a status that the bean tools know, so this bean was in no list of open work. It is now `todo`, which means the same. Nothing about the work was judged.

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

Status note; not closed (a 16-block wave). On main: conj:psd-trace-orthogonality is now prop:psd-trace-orthogonality, with lean ref QOU.MassTheory.NucleusTraceOrthogonality.nucleus_traceOrthogonal and validation leanok, in folio/meqou-standard-model/mass-archimedean-realisation/conj-psd-trace-orthogonality.ts. The other targets are unchanged by this sweep's check (conj-label promotions on origin/main 8238b4b1a4).
