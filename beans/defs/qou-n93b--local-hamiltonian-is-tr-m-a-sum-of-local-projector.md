---
# qou-n93b
title: 'Local Hamiltonian: is tr_M a sum of local projector terms that reproduces the per-generator volumes?'
status: in-progress
type: task
priority: normal
tags:
    - graph-theory
created_at: 2026-11-29T22:54:38Z
updated_at: 2026-11-29T22:54:38Z
parent: qou-tpzf
---

Owner card 2026-11-29 22:50Z ("b+c lite, then d"). Follow-on from qou-g2ph. The physics reading is speculative [S] and stays out of proofs.

**Question.** The selection LP and the mass formula use the linear cost tr_M(x). Is there a local Hamiltonian H = Σ_e h_e (a sum of local projectors, one per crossing slot or hinge, e.g. TL idempotents e_i or the Wedderburn projectors of H_2 at each slot) such that tr_M(H x) reproduces the per-generator volumes V̂_i that feed the tower formula (prop:mass-endomorphism-tower), for Z = 1–118? If so, "tr_M is the energy" is replaced by "the energy is the expectation of a sum of local terms", which is the [S] bridge qou-g2ph left open.

**Known state of the inputs (read 22:58Z).**
- pyhecke `atom.atom_per_generator_volumes` uses hard-coded H_3 Wedderburn weights at every A, which is a known bug (docs/audits/2026-05-25-h3-vs-h3a-legacy-bug-audit.md, bean qou-2tuv). No weight scheme is known-good: normalized_plancherel sits at the Φ_q pole, and jones_wenzl weights do not sum to 1.
- The canonical H_{3A} route (computations/mass_at_3A_proper.py) runs over p(3A) partitions and fails for 3A ≳ 35, so Z = 1–118 cannot use it.
- So "reproduce the V̂_i for Z = 1–118" has no trustworthy target past light nuclei. The first step is to fix a target.

**Plan.**
1. Pick the target: light nuclei A ≤ 11 (3A ≤ 33) on the canonical H_{3A} route, where it runs.
2. Candidate local terms: h_i = Wedderburn projectors of the slot-i H_2 (two per slot), and TL e_i. Fit nothing: the test is whether V̂_i is an exact linear image of the local expectations, with coefficients fixed by the algebra.
3. Report where it matches and where it fails, and why.

**Done when.** Either an exact identity V̂_i = Σ c_k tr_M(h_k x) with algebra-fixed c_k on the light nuclei, or a counterexample with the reason.
