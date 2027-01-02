---
# qou-cj07
$schema: bean/1.0.0
title: 'Wave C7: Atomic / Molecular Spectra, Chemistry, Fluid, & Information Conjectures (14 blocks)'
status: todo
type: task
priority: high
created_at: 2026-11-19T19:55:00Z
updated_at: 2027-01-02T10:15:00Z
parent: qou-cj90
targets:
    - 'conj:bohr-radius-categorical'
    - 'conj:e-hartree-categorical-derivation'
    - 'conj:hydrogen-shell-writhe'
    - 'conj:schwinger-measure-computational-time'
    - 'conj:h2s-angle-s3-braid-holonomy'
    - 'conj:palindromicity-orbital-type'
    - 'conj:shell-closure-nf-term-count'
    - 'conj:shell-space-is-self-square'
    - 'conj:q-aubin-lions'
    - 'conj:critical-exponent'
    - 'conj:dispersion-suppression-scale'
    - 'conj:quantum-computational-universality'
    - 'conj:q-harmonic-flow'
    - 'conj:wigner-axiom'
---

Attack the 14 atomic/molecular spectra, chemistry, fluid, and information conjectures: `conj:bohr-radius-categorical`, `conj:e-hartree-categorical-derivation`, `conj:hydrogen-shell-writhe`, `conj:schwinger-measure-computational-time`, `conj:h2s-angle-s3-braid-holonomy`, `conj:palindromicity-orbital-type`, `conj:shell-closure-nf-term-count`, `conj:shell-space-is-self-square`, `conj:q-aubin-lions`, `conj:critical-exponent`, `conj:dispersion-suppression-scale`, `conj:quantum-computational-universality`, `conj:q-harmonic-flow`, `conj:wigner-axiom`.

Status spelling only (2026-12-23): `open` is not a status that the bean tools know, so this bean was in no list of open work. It is now `todo`, which means the same. Nothing about the work was judged.

**2027-01-01, PR #22490 (draft):** `conj:shell-closure-nf-term-count` was false; on the owner's card its statement is now "exactly (ceil(Z/2)+1)! terms". Proved in Lean: the upper bound for every Z and every commutative ring, and equality at Z = 5 and 6. Computed for Z <= 12. Open beyond, so this bean stays open.

**2027-01-01, PR #22492 (draft):** `conj:palindromicity-orbital-type` is false, disproved in Lean at Z = 5 and 6 (histogram 1,3,5,6,5,3,1 over Z[q,1/q]). The histogram is symmetric whenever the term count is the largest possible. Restate or retire waits for the owner: `docs/audits/2027-01-01-palindromicity-orbital-type-false.md` on that branch.

**2027-01-01, PR #22492 (draft, head 416a8c766c):** on the owner's card the palindromicity conjecture becomes `prop:palindromicity-orbital-type`, proved in Lean; review and checks pass. Two sentences of the approved text were false and have corrected versions in the draft, which wait for the owner's yes. The term-count conjecture is still open, so this bean stays open.

**2027-01-01, ready to merge:** #22465 (01bb16cc1c), #22490 (3fe162d086), #22492 (eabf710938), in that order after #22464. The owner approved the corrected sentences. Main b095547ddb is merged in; the independent check passed on #22490 and #22492 before that merge and their Lean changes are unchanged since; the strangler check is clean on all three. The term-count conjecture is still open, so this bean stays open.

## 2027-01-01T18:30Z — claimed and sorted (thread "5₂ Kashaev: algebraic route and horn split")
e-hartree-categorical-derivation → remark (reading). Full list: /mnt/project-files/b9cj-prs-2027-01-01/three-groups-verdicts.md. Relabel PR waits on Carl's card.

**2027-01-01, landed:** #22464, #22465, #22490 and #22492 are on main (last merge commit ce56402c5e). Still open: equality in the term-count conjecture `conj:shell-closure-nf-term-count` for every Z (proved upper bound for every Z; equality proved at Z = 5 and 6, computed for Z <= 12). This bean stays open.

## 2027-01-02 (thread "Settle the particle and molecule conjectures", PR 22796)
Term count: for a fixed number of electrons the count is exact for all but finitely many crossing powers (Lean `finite_exceptional_powers`); equality computed for Z <= 14. Open: equality for every Z. `conj:dispersion-suppression-scale` becomes a remark and `conj:h2s-angle-s3-braid-holonomy` goes to the Recycle Bin.
