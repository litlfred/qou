---
# qou-mmcr
$schema: bean/1.0.0
title: 'Prove that the restricted partitions form the crystal component of the empty partition'
status: in-progress
type: task
priority: normal
created_at: 2026-12-23T19:40:00Z
updated_at: 2026-12-23T19:40:00Z
parent: qou-pcit
targets:
    - 'conj:root-of-unity-mtc-truncation'
---
Owner direction, 2026-12-22 21:59Z, verbatim: "No exceptions. Do everything as general as possible".

Issue #18503. conj:root-of-unity-mtc-truncation (item 1) and conj:crystal-graph-realization cite the crystal structure on the e-restricted partitions. Proved in Lean for every e >= 2 and e = infinity (MathlibExt/MisraMiwa): the good-node operators are partial inverses (Signature, Maya), strings and weights (Strings), and the restricted partitions are the component of the empty partition (Partition: reach_iff). BraidKnotOctonion/MurphyCrystal links this to the simple modules of the Hecke algebra.

Open: that this component is Kashiwara's B(Lambda_0). Route: the q-Fock space, its lattice at q = 0 (Misra-Miwa), and uniqueness of crystal bases. Claimed by thread "Prove all temporarily approved results".
