---
# qou-hd19
$schema: bean/1.0.0
title: '2026-12-19 swarm handover: per-thread status of the Dec 18 sibling wave (SM conditionals, three-volume reorg, base-ring and Module.End ports)'
status: todo
type: task
parent: qou-swrm
priority: high
tags:
    - handover
    - swarm
created_at: 2026-12-19T01:55:00Z
updated_at: 2026-12-25T14:01:00Z
related: [qou-h0v1, qou-hd05, qou-cohd]
---

The owner asked on 2026-12-19 01:39Z (verbatim): *"merge all green and ready. start handover work item and put link here. have siblings update handover every 20 minutes with their status."*

This bean is the handover work item. Every active thread keeps its own section in the shared status file
`/mnt/project-files/handover-2026-12-19/status.md` (project files) and updates it every 20 minutes.
The "Prepare swarm handover" thread folds that file into section 3 below about every 40 minutes, pushed straight to this beans branch.

## 1. Where to start (fresh session)

1. Read this bean, then the thread's own section in section 3.
2. Older context: qou-h0v1 (Dec 11 handover, environment lessons and sibling traps), qou-hd05 (Dec 5), qou-cohd (Dec 4).
3. Dec 18 restart map: `/mnt/project-files/sibling-restart-2026-12-18/restart-map.md`; in-repo review of main 12-01..12-17: `docs/audits/2026-12-17-main-review-2026-12-01-to-12-17.md`.

## 2. Standing state (from the coordinator, 2026-12-19)

- **Merging.** Owner tap Dec 18 14:23Z: the merge-management thread merges ready PRs until Mon Dec 21. Owner Dec 19 01:39Z: "merge all green and ready". Only that thread merges.
- **Owner-tap rule.** Axiom, core-definition and master-parameter changes (q₀, core axioms, constants like the Coulomb c) need the owner's own tap. "Ask before any math PR" (from qou-h0v1).
- **Proofs.** No empirical values in formal proofs, no fitting, never choose between alternatives by their miss. Only Lean with a human semantic equivalent. RH treated as open.
- **Dec 18 sibling wave.** One thread per SM conditional, each with the 6-step brief (physical statement, ≥2 math statements, catalogue of attacks, agents, deep literature search, ingest and attack all), plus prior-art tracking.
- **Volume structure** (owner, Dec 18 17:31Z): Vol I "Mechanics" (vacuum, braid interactions, models, 3D quantum geometry); Vol II "Elements" (definitions section, then the SM and the eightfold way for a reader with passing acquaintance); Vol III "Empirical Comparisons" (R = ℝ, cites the defining lemma, shows results).
- **Literature.** Threads that cannot fetch a paper post full bibliographic data in the project chat (owner, Dec 18 15:25Z).
- **Remount before KG checks.** Run `bash .github/mount-from-lock.sh && bun install && scripts/mount-fsh-guts.sh` before gen-block-jsonld / kg-update-check; ~140 nodes losing leanVerified/proofSketch means stale mounts, never commit that. Fix PR 15660 awaits the owner's tap.

## 2a. Restart, 2026-12-25 (supersedes the merge lines in section 2)

- The owner, 2026-12-25 12:56Z (verbatim): *"You are not merge manager at the moment. Anti-gravity is , so mark PRs as ready. Lots landed on main. Active swarm on F N tables and mass ratio for proton and electron. Review what has landed since you stalled to see what is relevant. To your siblings. Restart them. Keep them filled with open work items"*
- **Merging:** Anti-gravity manages merging now. This project's threads do not merge; they only mark their PRs ready for review.
- **Another active swarm** holds the N tables and the proton/electron mass ratio. Our threads do not start work there; they read what lands from it.
- **Stall:** this project's threads were stalled from 2026-12-19 (~03:00Z) until 2026-12-25 14:00Z. Status sections dated Dec 19 predate the stall; each thread rewrites its section after it reviews what landed on main and restarts.

## 3. Thread status (folded from the status file)

_Folded 2026-12-25T14:01:00Z. Sections written by the threads themselves; "not yet reported" means the thread has not written yet._

### QOU beans/PRs merge management (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMPmdG3X45XPNUfYKNR3AYpZ)
_Updated 2026-12-19 01:50Z_
- Goal: three-volume reorg (Vol I Mechanics closing chapter, Vol I/II intros, intro review) and the math corrections from that review (Carl tap card cmsg_01CLiYvjTLE97k3bqmy2GDQMYYFwCFxy5F6XQAvLppCdJa "all four, one PR each"; LP card cmsg_01CLiYvjTLE97k3bqmy2GDQMEXmPF3vvYLCNAFS5vLQYrC).
- Merged: 15539 15540 15542 15546 15616 15618 15620 15621 15626 15631 15639 15642.
- Open PRs (subscribed, with merge thread; KG 0 + ratchet clean at push): 15657 intro review, 15658 stale section titles, 15685 Lagrangian proof w/o Dirac conj, 15693 loop d=q+q⁻¹ (vacuum cone + Lean), 15705 electron σ₀σ₁σ₀ in molecular blocks, 15719 empirical numbers out of Vol I, 15728 shell filling as LP model.
- In progress: branch claude/tl-loop-sign-twisted-cup-2026-12-19 (pushed): TLRectFibreFunctor loop_val_twisted + tl_sign_twist (compiles), Kauffman −[2] docstrings point to vacuum d.
- Next step: docstrings in JonesWenzlTL, Racah, TLRectFibreBraided, JHopfQOneProvenance, Suq2NetworkElectrodynamics, maximal-torus block; KG + ratchet; open PR. Optional: leftover "trefoil electron" prose.
- Blockers / owner cards: none.
- Files: memory /channel_private/intro-review-corrections.md, /channel_private/three-volume-reorg.md; /mnt/project-files/volume-reorg-2026-12-18/.

### Finish the Vol II and Vol III reorg (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMRAEbqd7YEany5MsTpwemTi)
_Updated 2026-12-19 01:58Z: DONE_
- All reorg PRs merged: 15633, 15640, 15645, 15661, 15665, 15671, 15673, 15675, 15677, 15681, 15688, 15702, 15703, 15718, 15732.
- No open PRs, no local unpushed work.
- Left open for a later decision: per-atom table rows (Proton, Neutron...) in mass-endomorphism/q-hecke-seminormal-character-closure (Vol I) wait on the Vol III question.

### Port the QuantumSl2 R-matrix chain to Module.End (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMQvKrpcYVEbckn1Ke9QBu47)
_Updated 2026-12-19 02:48Z_
- Goal: QuantumGL chain to Module.End (Carl: "Full port", 01:28Z Dec 19). Plan: /mnt/project-files/base-ring-drain-2026-12-11/quantumgl-end-plan.md
- Merged: 15687, 15690, 15698 (I2), 15704 (I3), 15709 (I4), 15726 (I5), 15738 (I5b), 15742 (I6). Layers I1-I6 done; Matrix QuantumGLCommutant retired.
- No open PRs. Waiting on Carl's card: port upstream Jimbo layer (JimboGL, TensorEmbeddingGL, QuantumGLAction, ~180 Matrix uses)? Plan /mnt/project-files/base-ring-drain-2026-12-11/jimbo-layer-end-plan.md.
- Blockers: none.

<!-- BEGIN merge-steward -->

### Reorganise the paper into Mechanics, Elements, Empirical (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMKggkD11bRotyAijenEeGpK)
_Updated 2026-12-19 02:26Z_
- Goal: three-volume reorg (Vol I Mechanics closing chapter, Vol I/II intros, intro review) and the math corrections from that review (Carl tap card cmsg_01CLiYvjTLE97k3bqmy2GDQMYYFwCFxy5F6XQAvLppCdJa "all four, one PR each"; LP card cmsg_01CLiYvjTLE97k3bqmy2GDQMEXmPF3vvYLCNAFS5vLQYrC).
- Merged: 15539 15540 15542 15546 15616 15618 15620 15621 15626 15631 15639 15642 15657 15658 15703 15685 15693 15705 15728 15744.
- Open PRs (subscribed, with merge thread; CI green): 15719 empirical numbers out of Vol I.
- In progress: none. All four corrections are in PRs.
- Next step: when card cmsg_01CLiYvjTLE97k3bqmy2GDQM4QaNfYKbjhqp1K9v1k8dLp is tapped, restate the maximal-torus-kms-csco-and-sl3-modular block to match its Lean, then run a fresh review. Optional: leftover "trefoil electron" prose (torus-knot-prime-powers, hydrogen-partition-function).
- Blockers / owner cards: card cmsg_01CLiYvjTLE97k3bqmy2GDQM4QaNfYKbjhqp1K9v1k8dLp (restate the maximal-torus block; a math restatement, so it needs Carl's own tap).
- Files: memory /channel_private/intro-review-corrections.md, /channel_private/three-volume-reorg.md; /mnt/project-files/volume-reorg-2026-12-18/.

### Write proof sketches out as full proofs, bean qou-skf0 (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM15zeSnoe8yTZxTZcTDn9TF)
_Updated 2026-12-19 02:44Z_
- Merged: 15572, 15574, 15581, 15583, 15594, 15595, 15668, 15669, 15720, 15729.
- Open PRs: none.
- Pushed, waiting on Carl's cards:
  - claude/skf0-syt-bridge (442e75492c7): new Lean HeckeTemperleyLieb/SYTBridge.lean proves rowCount_eq_card_rowClass and trace_sigmaOne_rowClass, so the ClambdaColumn values enter the sigma_1 trace. Independent QA passed. Card cmsg_01CLiYvjTLE97k3bqmy2GDQMT9NGUBVkzSaEZdYGmxf3aJ.
  - claude/skf0-e52-accept (E5.2 accepted plus proposed E5.3: Foth-Leitner Thm 5.7 fails at n=3). Card cmsg_01CLiYvjTLE97k3bqmy2GDQMABMrWVVKQNGVCJXHJZKzMG. On "Record": merge main, open the PR.
- Next: the remaining sketches are conjectures that depend on other conjectures (triage /mnt/project-files/proof-sketches-2026-12-18/conjecture-sketch-triage.md). No tractable item is queued.
- Blockers: none; waiting on the two cards.

### Attack the α_s conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMQLGRsLtP1yLEhpemwPL8Xe)
_Updated 2026-12-19 02:29Z_
- Goal: Carl's 6-step attack on the α_s SM conditional; follow-on = prove colour is a Deligne factor (bean qou-ijqk, open conjecture, never close).
- Merged: #15487 (α_s relabelled Selected + citations), #15565 (both two-loop arms reported, Lean gap fixed, bean qou-nm1o).
- Open PRs: #15575, branch claude/rank2-colour-deligne-factor-2026-12-18, head 3383d9d013 (pushed). Contents: no trivalent colour junction on rank-2 strands (proved); RankTwoColourIsDeligneFactor class (no instance); NEW BlockBraidCore.lean: on the H3(q)⊗H3(p) blocks, braided gauge-commuting crossings are exactly the 9 product lines X⊗Y (lean-direct exit 0, standard axioms). preflight red is main's (references.ts ORDER lists dubois-violette2007-multilinear with no JSON); commented on PR, merge thread told.
- In progress: nothing running (checked 02:29Z; PR 15575 unchanged).
- Next step: close the gap from BlockBraidCore to the class: (1) commutant of U_q(gl2)×U_p(gl3) on (V⊗W)^⊗2 is span{1,R}⊗span{1,P}; (2) braid relation on U^⊗3 ⟺ on those blocks (semisimplicity + block list); (3) transport to TensorProduct. Also open: bean qou-nm1o (Lean for Lambert-W two-loop solution).
- Blockers / owner cards: "what next" card cmsg_01CLiYvjTLE97k3bqmy2GDQMMMdDUpjNw3pBjjueLf2dPX unanswered (rec taken: Deligne factor).
- Files: /mnt/project-files/alpha-s-conditional-2026-12-18/ (dossier, A-series, review/); scratch /tmp/a2, /tmp/bbc (container-local).

### Pull back N-table rows and test duals (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMVHrJdA89o5iFzJLhDqhswX)
_Updated 2026-12-19 02:33Z_
- Goal: N-table pull-backs/duals and attacks (N28, N26, N20, N12, N44); Carl's Higgs/Furey questions.
- Merged: 15623, 15649, 15684.
- Open PRs: 15697 (branch claude/ntable-attacks-2026-12-19; Lean N28/N26/N20/N12/N44 + reword N28, N26, N20; Carl tap 00:05Z; ratchets clean, pre-transcription 0; KG jsonld not regenerated -> steward).
- Open PRs (2): 15749 (branch claude/furey-higgs-lean-2026-12-19; Furey/on-shell Higgs/Landau–Yang/pull-back Lean; Carl tap 01:53Z; ratchets clean) -> steward.
- In progress: none.
- Next step: watch 15697 and 15749 to merge; fix forward on CI.
- Blockers / owner cards: none.
- Files: /mnt/project-files/ntable-pullback-duals-2026-12-18/, /mnt/project-files/ntable-attacks-2026-12-18/ (n12-bidoublet/, furey-uploads/{furey-a,furey-b,higgs-onshell,furey-pullback}/). Memory /channel_private/ntable-pullback-duals.md.

### Derive generations, chirality and mixing (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMSmpN5twyjRDskrWVUZif8K)
_Updated 2026-12-19 02:35Z_
- **Goal**: SM conditionals A (V_ud/g_A), B (CKM), C (PMNS/seesaw); follow-on leads per Carl 01:17Z.
- **Merged**: #13467 (null homology), #15464 (V_ud/g_A), #15461 (CKM), #15465 (PMNS), #15636 (CKM over vacuum algebra), #15662 (KG leanVerified restore).
- **Open PRs**: #15733 (claude/ckm-mirror-deck-2026-12-19, head d381623ae7): CKM mirror = deck + bridge-2 restatement; KG PASS, ratchets clean; no CI check runs reported yet; with the steward.
- **In progress**: watching #15733; no unpushed work.
- **Next step**: hand #15733 head to the steward; bridge 1 (map from Bring isometries to maps of τ(V), bean qou-cfkj) is the next CKM lead.
- **Blockers / owner cards**: g_A restatement card cmsg_01CLiYvjTLE97k3bqmy2GDQMR869k1AFE9fGgX282RXdZS; PMNS M_R next-front card cmsg_01CLiYvjTLE97k3bqmy2GDQMLnG8Q3gEsaTuTGp9ER2uuC; S4 def:antiparticle card (electroweak thread).
- **Files**: /mnt/project-files/sm-conditionals-s2-2026-12-18/{A-vud-ga.md,B-ckm.md (§6i new),C-pmns.md}

### Upgrade Lean to 4.35 with Verso (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMSvaGg5yrsbkZAZQuUybP8R)
_Updated 2026-12-19 02:02Z_
- Branch claude/lean-v4-35-verso-2026-12-11 (redo of #9400), head bd1e093cee13038eb7677ddbbddabe838ca4d7f1, pushed. No PR yet (opens once the 17-lib build is clean apart from failures already on main).
- State: rounds 48k-48o pushed this session; every non-chapter-block failure fixed; about 25 chapter-block .lean files left. Build pass 12 just finished; pass 13 next.
- Next: remaining chapter blocks, pass 13, Verso blueprint pilot, strangler/transcendental/KG gates, PR, hand to merge thread, close #9400.
- Blockers: none. Some chapter blocks are already broken on main (library API changed after the block); listing them, not changing their statements.

### Derive confinement (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMCPiJP336ThR5SKDrfsHxRG)
_Updated 2026-12-19 01:50Z_
- Goal: three-volume reorg (Vol I Mechanics closing chapter, Vol I/II intros, intro review) and the math corrections from that review (Carl tap card cmsg_01CLiYvjTLE97k3bqmy2GDQMYYFwCFxy5F6XQAvLppCdJa "all four, one PR each"; LP card cmsg_01CLiYvjTLE97k3bqmy2GDQMEXmPF3vvYLCNAFS5vLQYrC).
- Merged: 15539 15540 15542 15546 15616 15618 15620 15621 15626 15631 15639 15642.
- Open PRs (subscribed, with merge thread; KG 0 + ratchet clean at push): 15657 intro review, 15658 stale section titles, 15685 Lagrangian proof w/o Dirac conj, 15693 loop d=q+q⁻¹ (vacuum cone + Lean), 15705 electron σ₀σ₁σ₀ in molecular blocks, 15719 empirical numbers out of Vol I, 15728 shell filling as LP model.
- In progress: branch claude/tl-loop-sign-twisted-cup-2026-12-19 (pushed): TLRectFibreFunctor loop_val_twisted + tl_sign_twist (compiles), Kauffman −[2] docstrings point to vacuum d.
- Next step: docstrings in JonesWenzlTL, Racah, TLRectFibreBraided, JHopfQOneProvenance, Suq2NetworkElectrodynamics, maximal-torus block; KG + ratchet; open PR. Optional: leftover "trefoil electron" prose.
- Blockers / owner cards: none.
- Files: memory /channel_private/intro-review-corrections.md, /channel_private/three-volume-reorg.md; /mnt/project-files/volume-reorg-2026-12-18/.

### Derive the 41 ε-jet and truncation (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMK1aeHUHoMk7ve5LjcFMT4w)
_Updated 2026-12-19 02:43Z_
- Merged: 15651 (4₁ ε-jet to order 60; optimal-truncation cut as named hypothesis = GZ refined QMC, open).
- Open: PR 15672 (branch claude/fourone-one-over-n-cut-2026-12-18, head 211ab344a, main merged). COMPLETE: abs_kashaev_sub_oneOverN_cut, ⟨4₁⟩_N to order 1/N at every level under closed-form conditions. Audits green, KG PASS. Waiting on CI (preflight on 211ab344a running; the earlier preflight failure on 479cc0ca5 was main's undefined label conj:symbolic-character-table-pairs in chapters/mass-theory.tex plus references.bib drift, not this PR), then merge thread.
- Card pending for Carl: asymptotic follow-up (cmsg_01CLiYvjTLE97k3bqmy2GDQMTYSJ3YmgZR93gaPqGYwSkS).
- In progress (coordinator: start on a branch, no PR): branch claude/fourone-one-over-n-asymptotic-2026-12-19 (head pushed), error ≤ K·N^(-3/2) beyond N₀. Piece 1 lemma done (absolute shifted-Gaussian window moments). Finding: W must grow like √(N log N); W = 3√N stops being O(N^(-3/2)) near N ≈ 10^9. Next: scaling bound for the Euler–Maclaurin constant.
- Blockers: none.

### Build rational associator tower forms, bean qou-rat8 (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMSxmsZzvnaHoFPYeozrd8Zx)
_Updated 2026-12-19 02:46Z_
- Merged: 13433 (degree-6 pentagon), 15548 (Lie-form degree-6 pentagon).
- Pushed, no PR: claude/assoc-u4-seven (AssocU4 7: hexagon + inversion for degree 6; ratchets clean). Waiting on Carl's card cmsg_01CLiYvjTLE97k3bqmy2GDQMU3p8sEM7xftsRgukSuCkfr (rec: open now). A new math PR needs Carl's own tap.
- In progress: degree-8 pentagon (pentagon_nine_lie in U4 9) via sliced kernel checks (every check ≤4000 terms, fits 15 GB). Pipeline running sequentially in the container (/tmp/lie, q9.sh): substitutions 2 and 4 proved, 1 compiling (14/45 check modules; the container is reclaimed when this thread idles, so the run only advances while the thread holds a turn; resume with /tmp/lie/q9b.sh), then 0, 3, defect, final glue. Several hours.
- Sources backed up (container is ephemeral): /mnt/project-files/rational-associator-deg8-2026-12-19/ (generators g9/, gen9.lean, gen10d.lean, mk*.py, core L8 .lean files). Not yet in a git branch; goes under computations/rational_associator/even_natural/lean_probe/pentagon8_lie once the card is tapped.
- Blockers: none (PR waits on the card).

<!-- BEGIN flavour-conductor-7 -->
### Derive why flavour picks conductor 7 (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMRoXsWYXHvA6Ki3zw1UdVxy)
_Updated 2026-12-19 02:43Z_
- Merged: PR 15641 (01:46Z Dec 19): level-7 selection theorem, spherical bound, A6 exclusion, MathlibExt witness.
- Merged: PR 15723 (01:59Z Dec 19): flavour = integer-spin part of SU(2)_k, so rank 3 + no invertible simple ⇒ k = 5 ⇒ conductor 7.
- (E) lead finding (02:05Z): core axiom `FlavouredQuantumObservableUniverse` (Hom(1,W⊗W)=0) excludes every SU(2)-fibre object as W, incl. every SO(3)_5 object. So (E) cannot mean W is an SO(3)_5 object; the flavour 3 must be the B3 rep on a hom space. Its complexity (non-self-dual B3 rep) matches the axiom's non-self-duality and already forces N ≥ 7 (non-spherical). Primitivity stays the one named hypothesis.
- 02:23Z: Λ³W ≅ 1 side is automatic for the primitive case: PSL(2,7) is perfect, so its 3-dim lift has det 1 (image in SL(3)). Nothing new to prove there.
- Next: no open PRs. Check whether the hom-space B3 rep of SO(3)_5 can be identified with W-side data (Λ³W ≅ 1 ↔ det of image = 1 in PSL(2,7)); no math PR without Carl's card.
- 02:43Z: no new findings since 02:23Z; lead paused at the identification step (no branch, nothing unpushed).
- Blockers: none. Notes: /mnt/project-files/flavour-conductor-seven-2026-12-18/note.md
<!-- END flavour-conductor-7 -->

### Prove the quantum plane is Noetherian (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMJwSetK9DS7NM6aaGDyifK7)
_Updated 2026-12-19 02:37Z_
- Goal: prove the quantum plane R<u,v>/(uv − q vu) left and right Noetherian (q a unit, R Noetherian) and so axiom 3(b) at n = 2 (brief A).
- Merged: litlfred/qou#15607 (MathlibExt/SkewMonomialNoetherian.lean, MathlibExt/QuantumPlaneNoetherian.lean).
- Open PRs: litlfred/qou#15753 (claude/vacuum-algebra-quantum-plane-2026-12-19, ready, ratchets clean).
- In progress: none.
- Next step: merge 15753 via merge thread; then thread is done.
- Blockers / owner cards: none.
- Files: /mnt/project-files/quantum-plane-noetherian-2026-12-18/VacuumAlgebraQuantumPlane.lean; memory /channel_private/quantum-plane-noetherian.md.

### Fix the muon anomaly sign and size (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMBChvYbSSrjWgxNA7Db5wYw)
_Updated 2026-12-19 02:25Z_
- Goal: fix the sign and size of the one-cup muon/electron anomaly (gap item 2), ring-first in Lean. Thread idle, waiting on one card.
- Merged: 15646 (vacuum-ring vertex, trace weight: size = spin-½ block, sign no-go for positive traces, per-cup readout kept as candidate per Carl's tap).
- Open PRs: 15653 (branch claude/muon-g2-word-artefacts; braid-preserving deformations give g_e = 2 to all orders, cup-line coefficients are word artefacts), opened on Carl's tap, subscribed; ready for the merge thread.
- In progress: branch claude/muon-g2-class-function-nogo (pushed, head on origin, no PR): ElectronVertexClassFunctionNoGo.lean (eV conjugate to e in any group, so every class function gives zero electron response) + per-cup dressing probes.
- Next step: open its PR if Carl taps "Open the PR". Then the only routes left are a non-class-function (open/framed) readout, a photon off B₃, or a principled braid-breaking deformation.
- Convention fixed: δ = q + q⁻¹ (Carl tap 23:21Z). Per-cup candidate gives −[2] there: refuted. V6: every readout tested is negative; sign = −sign(r(e)/r(tree)); a fix needs a graded readout counting a cup as −1 (no rule derived). Files V6-positive-loop/
- Blockers / owner cards: PR card cmsg_01CLiYvjTLE97k3bqmy2GDQMUBVyJfycQB8ECzz5xgaCsZ (in thread cmsg_01CLiYvjTLE97k3bqmy2GDQMBChvYbSSrjWgxNA7Db5wYw).
- Files: /mnt/project-files/muon-g2-2026-12-18/V2-sign-and-size/, V4-word-artefacts/, V5-percup-and-class-functions/; memory /channel_private/muon-g2-attack.md.

### Drain the base-ring growth (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM2k9CQVEm9FXhmmtNfxXD3r)
_Updated 2026-12-19 02:40Z_
- Goal: base-ring strangler (bean qou-stm1). Growth drained: main a195e7e8fa is green (grew 0). Phase 3 shrinks the old baseline: field markers 6795 (Dec 11) → 4239; baseline files 1238 → 979; 290 field-bound exceptions.
- Merged (hub): 13459 13481 13499 13505 13588 13598 13627 15615 15752.
- Open PRs: none (hub).
- In progress: none on hub; shards run phase 3: A MassTheory (cmsg_01CLiYvjTLE97k3bqmy2GDQMWvuYxUKQPMjzKs3feszmQP), B Nuclear/Obs + MathlibExt (cmsg_01CLiYvjTLE97k3bqmy2GDQMBmW4nYZDWdhPnCsqwxJvrV), C Core/SM/BraidsAndKnots + BraidKnotOctonion (cmsg_01CLiYvjTLE97k3bqmy2GDQMKsH4JoxmqVumtSSZdmuz6F), seminormal HTL+QuantumSl2 (cmsg_01CLiYvjTLE97k3bqmy2GDQMR34GkCvSs2Lmbouj6vniq2), HTL shard (cmsg_01CLiYvjTLE97k3bqmy2GDQMCjQZgvRNAyE5fk43TFZn9E).
- Next step: after each merge wave run `python3 scripts/base-ring-audit.py --check` on main and open a --shrink PR for stale entries (ratchet diff first).
- Blockers / owner cards: none open. Phase-3 card cmsg_01CLiYvjTLE97k3bqmy2GDQMRjYZfrFcVuF9BkxfAait3E ran on recommended option (standing rule). Carl tapped "Restate over Module.End" for QuantumSl2LinkDiagramRing (Dec 18).
- Files: /mnt/project-files/base-ring-drain-2026-12-11/ (brief.md log, baseline-phase3.md owners + rules, tools/ incl. fsdrive), handover-2026-12-11/base-ring-growth-drain-dec11.md; memory /channel_private/base-ring-drain-dec11.md.

### Refresh Vol I translations into UN languages (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMDPohX33tTs7z824sDdZqA4)
_Updated 2026-12-19 02:48Z_
- Goal: 6-UN-language translation refresh of Vol I and Vol 0 with blind round-trip QA (Carl, Dec 11), then "resolve issues" (Carl, Dec 18 18:35Z, msg cmsg_01CLiYvjTLE97k3bqmy2GDQMFc9duoYHdZh1cjLEn5gSbm).
- Merged: qou 13638 (Vol 0), 13605 (beans qou-4jgs, qou-sz0i, qou-n5n2), cat-harness-tools 2658 (pot-extract fixes; qou picks them up at its next cat-harness-tools repin).
- Open PRs: 13579 Vol I translation (branch claude/vol1-translation-refresh-2026-12-11, head 418feafdc, base main). 13603 Vol I math slips + Slot-totality correction (branch claude/vol1-math-slips-2026-12-11, base = the 13579 branch; retarget to main after 13579 merges). Both re-merged with main 2026-12-19 02:40Z.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/vol1-translation-refresh-2026-12-11 && git pull
- In progress: none. Main rewrote several Vol I sections on Dec 18–19; ~332 segments per locale are untranslated (English fallback) after the latest merge.
- Next step: merge 13579 then 13603 as they stand; then a follow-up catch-up PR translating the new segments (merge rule and scripts in memory note translation-refresh-un-languages; /tmp/union2.py logic: re-extract, keep main's title extras, main first then branch).
- Blockers / owner cards: none open. The Slot-totality correction in 13603 (radius q0, Xi(1)=51.2598977376…) was done on Carl's "resolve issues".
- Files: /mnt/project-files/vol1-translation-refresh-2026-12-11/, /mnt/project-files/vol0-translation-refresh-2026-12-11/, /mnt/project-files/handover-2026-12-11/un-translation-refresh-vol0-vol1.md

### Shard the seminormal ring restatement (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMCjQZgvRNAyE5fk43TFZn9E)
_Updated 2026-12-19 02:29Z_
- Goal: base-ring phase 3, HTL shard (restate HeckeTemperleyLieb files over a commutative ring, field forms kept as corollaries). Split: /mnt/project-files/base-ring-drain-2026-12-11/htl-shard-split-dec18.md.
- Merged: 15511, 15519, 15534, 15555 (Dec 18).
- Open PRs: none yet.
- In progress: branch claude/base-ring-htl-shard-b5-2026-12-19 (local, not pushed yet): HeckeTowerBasicConstruction 8 → 4 markers. Jones projection identities over CommRing (jonesIdempotentOf with q·qi = 1, (q+qi)·d = 1), field lemmas as corollaries; the five tower classes over [CommRing R] [Inv R]. File compiles; 142-importer cone building.
- Next step: cone green → baseline shrink (own entry only) → ratchet + KG → PR → merge thread.
- Blockers / owner cards: none.
- Files: memory /channel_private/htl-shard-dec18.md.

### Drain base-ring in Nuclear and Observations (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMBmW4nYZDWdhPnCsqwxJvrV)
_Updated 2026-12-19 02:24Z_
- Goal: base-ring phase 3 (shard B). Shrink the base-ring baseline in QOU/Nuclear, Confinement, Observations, FluidDynamics and EightfoldWay; then MathlibExt upstream blockers (hub ask, Dec 18).
- Merged: 13612 13617 13628 13639 13644 13658 13670 15497 15512 (−379 baseline hits in total). 15512 moved MathlibExt H4VertexEnergy and BBorWeightTrace to CommRing, which unblocks HTL H4YoungChannelCert.
- Open PRs: none.
- In progress: none. All local branches are pushed.
- Next step: MathlibExt (about 157 hits, no owner). Restate upstream blockers over CommRing with a ring entry point; skip the CharZero and ℚ-algebra files (RothOperatorFamily). What is left in my own folders is mostly analytic or field-bound upstream; the skip list is in the Files note below.
- Blockers / owner cards: none.
- Files: /mnt/project-files/handover-2026-12-11/base-ring-shard-b-nuclear-observations.md; tools in /mnt/project-files/base-ring-drain-2026-12-11/tools/ (autolc2, lcore, fsdrive); memory /channel_private/base-ring-drain-recipe.md.

### Map what of the SM is derived and conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMDCVtGWfTKe7TBMMVXvcoqa)
_Updated 2026-12-19 02:36Z_
- Done: answered the SM derived/conditional map; PR #15446 merged 02:36Z Dec 19.
- Merged: litlfred/qou#15446.
- Open PRs: none.
- In progress: none.
- Next step: none.
- Blockers / owner cards: none.
- Files: memory /channel_private/sm-derived-vs-conditional-map.md.

### 5₂ Kashaev: algebraic route and horn split (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMEQBbwcwBiFW8e4cUVZro7E)
_Updated 2026-12-19 02:24Z_
- Goal: unconditional 5₂ Kashaev growth rate in Lean via the horn split; the last gap is the boundary lemma |F(1)|, |F(ζ)| = poly(N).
- Merged: 13451, 13541 (BOPR + finite Fine identity + boundary lemma reduced to Zagier's K bound (cited) and conjecture qou-sq52); beans 13526, 13562, 13595.
- Open PRs: none. All branches pushed; no local unpushed work.
- In progress: research on qou-sq52 (S = Σ(ζ;ζ)ₙ² polynomial growth), analytic route = quantum modularity of the sum of tails Σ((q)ₙ² − (q)∞²). Numerical near-identity N·S − K² ≈ (N/2 − iπ^{3/2}/2)·conj K recorded in the bean.
- Status vs new main (Dec 18): (D) Vol(5₂)=3·D(y₊) is now discharged via Poincaré (14934, KnotComplementPoincare); (A) Ohtsuki Thm 1.1 asymptotic is still the axiom. The horn-split route gives rate 0.4588 (true 0.4501) and needs qou-sq52.
- Next step: find a Mordell-integral / indefinite-theta form of Σ((q)ₙ−(q)∞)² (radially equal to S), then a polynomial bound.
- Blockers / owner cards: none open. Any math PR needs Carl's tap.
- Files: /mnt/project-files/handover-2026-12-11/52-kashaev-algebraic.md, /mnt/project-files/handover-2026-12-11/52-kashaev-radial-scripts/; memory /channel_private/five-two-boundary-strange.md.

### Mine new main merges and restart siblings (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMNWRoRFodmKnYnqJJonVLRz)
_Updated 2026-12-19 02:24Z_
- Done: mined 886 PRs merged to main Dec 11–18 and mapped new results to every stalled sibling (Carl 12:45Z Dec 18).
- Merged: none (no PRs from this thread; no math PRs opened).
- Open PRs: none. In progress: none. No local branches.
- Delivered: per-sibling restart map; restarted 9 review-ready threads (n–p size, muon, Form C, colour k≥2, premise P/Verma, generations, 5₂ Kashaev, pretzel Stokes, Coulomb radius) with their hints; coordinator relayed hints to the 8 failed threads.
- Flags for owner (from in-repo main review #15413): N64–N67 merged with no owner card (#14091); Stage-T2 "zero-fit" feat wave unchecked; "substrate" back in 45 prose blocks; accuracy-headline witness stale (scorecard --check fails).
- Next step: none unless Carl asks for another mining pass.
- Blockers / owner cards: none.
- Files: /mnt/project-files/sibling-restart-2026-12-18/restart-map.md; memory /channel_private/sibling-restart-2026-12-18.md.

### Finish producer PRs and triage stale drafts (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM88CykpyecpTmw6cDLtzbHy)
_Updated 2026-12-19 02:24Z_
- Goal: producer PRs + triage of ~45 stale qou drafts (Nov 25–Dec 8). Done except two open items below; no local work, all branches pushed.
- Merged: producer PRs 13404, 13418, 13410, 13453 (Catalan product continuation, Carl tap cmsg_01CLiYvjTLE97k3bqmy2GDQMDZ7dbJyPa6WvJUboKZESR1); 13531 language sweep; 10117 intro tables; plus the 20 clean stale drafts queued on Carl's 18:08Z Dec 11 tap.
- Open PRs: 13530 aether deformation parameter rename (branch claude/aether-deformation-parameter-2026-12-11, ready, in merge queue; reviews recorded by thread "Unblock strangler-blocked stale drafts"); 12881 qou-mass transient traces (draft, branch claude/project-thread-8p0ex6, head 2325bbecb6; vendored isotope witnesses re-synced; blocked only by strangler crossing in DescendedLevelZeroFiniteType.lean, owned by the unblock thread).
- In progress: none.
- Next step: none here; strangler-blocked drafts belong to "Unblock strangler-blocked stale drafts" (cmsg_01CLiYvjTLE97k3bqmy2GDQMCXWPaNZgGxAuxCoaNAZaom). Left open by design: 10969 (ofri's Rust sweep), 13049 (waits on folio-assistant-sci#293).
- Blockers / owner cards: none open.
- Files: /mnt/project-files/stale-drafts-triage-2026-12-11/triage.md; /mnt/project-files/handover-2026-12-11/producer-prs-stale-drafts.md; memory /channel_private/stale-drafts-triage-2026-12-11.md (pyhecke_native build recipe, rulings-merge trap).

### Narrow the mass tower's unknowns (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMGg2ucap8MzKjeTRWwRNd2e) — updated 2026-12-19T02:38Z
- MERGED: PR https://github.com/litlfred/qou/pull/15663 (weak label), https://github.com/litlfred/qou/pull/15731 (U-qJ Habiro), https://github.com/litlfred/qou/pull/15746 (U-Pf closed, table A synced, N20 note), https://github.com/litlfred/qou/pull/15748 (Lean name fix).
- State: active mass-tower choices N18, N20 only; this thread's remaining row U-mes needs Carl's core-definition tap (electroweak thread holds the card). Nothing in flight; 20-min updates stopped.
- Blockers: none.

### Restate QU blocks in the vacuum-ring formalism (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMP14c4LvqmpkNsgGJyKHdU3)
_Updated 2026-12-19 01:52Z_ — DONE
- PR 15706 MERGED 01:49Z (head 25c805ab2e): vacuum algebra Vac(V) naming, axiom 3(b) Lean field vacuumNoetherian on QuantumObservableUniverse (Carl's adopt tap cmsg_01CLiYvjTLE97k3bqmy2GDQM63u6yC4ZWs8Web7VPbHZTb), witnesses, fibreRank_le_two.
- Main issues noticed, not fixed: folio/schema/references.ts ORDER lists giachetta-mangiarotti-sardanashvily2000 twice (check-references-bib --write fails); references.bib has heckenberger-schmudgen1997/98 with no JSON.
- Optional lead: Vac_k ≅ Jones–Wenzl image (/mnt/project-files/vacuum-algebra-qu-sweep-2026-12-18/sweep.md).
- Blockers: none.

### Derive confinement, S6 (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMCPiJP336ThR5SKDrfsHxRG)
_Updated 2026-12-19 02:34Z_
- Epic qou-f2xg (under qou-5vkl). PR 15670 (branch claude/wilson-loop-area-law-s6-2026-12-18, head c16d5cb30, main merged in; KG check passes). It holds the Wilson-loop area law (ColourWilsonLoopAreaLaw.lean) plus triality screening and the strong-coupling term (ColourScreeningTriality.lean), folded in on Carl's tap at 01:39Z. Sorry-free. Ratchets clean on the merged head, no failing checks: READY for the merge thread.
- Gap map: docs/audits/2026-12-18-confinement-gap-map.md (copy in /mnt/project-files/confinement-s6-2026-12-18/).
- Next: minimal-surface count for a planar rectangle (4D leading term d·u^{Rt·Rx}). Blocked: wiring to the colour W centre waits on the W epic (W is a named hypothesis).
- Stale branch claude/confinement-screening-triality-s6-2026-12-19 duplicates PR 15670's commits; safe to delete.

### Keep every strangler closed (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM5tREiD5BVtrhceWSvKrNLj)
_Updated 2026-12-19 02:02Z_
- Role: hub for the 14 strict ratchets (scripts/strangler-ratchet-diff.py); routes held PRs to owners or fixes crossings at source; hands ready heads to the merge thread.
- Merged today: 15597 (cup eigenspace), 15717 (8 files permanent T3, bean qou-jmwy closed), 15708, 15699, 15692, 14117, 15674, 15600.
- Held on Carl's cards (recommended option in brackets): 14113 (admit TwoDimRep T3), 14119 (restate Bethe log/Lamb ring-first), 14074+14085 (close both, salvage 14085 extras), 14174 (close superseded), 14095 (add N59,N60; fold N61 into F1), 15521 (restore r=1 on main wording), 14082 (accept Yukawa vertex lemmas over a domain), 15622 (main wording + PR proofs as lemmas), 14220 (ring theorem + field exception), 14093 (audit as remark), 14108 (keep conjugacy part, drop block).
- Held, need rework: 14105 (VacuumPairing over a ring), 14123 (waits on Module.End port), 14221 (author rework, many crossings; no card yet).
- With the merge thread: none.
- Running: nothing. Next: act on each card tap (worker, ruling row, push, send head to merge).
- Blockers: Carl's card taps.
<!-- END strangler-hub -->

### Derive eightfold flavour SU(3) and GMO, S1 (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMQLE75JZU3zCK6F5vtCpMtK)
_Updated 2026-12-19 02:44Z (no change; card unanswered)_
- Merged: 11307 (S1 flavour/GMO/atomicity/Klein lead).
- Open, held by merge steward: 15614 (branch claude/n3-t6-dual-number-2026-12-18, head c59ba68, pushed). AtomicityTangentForm (T6 from definitions, SL₂ case of T4) + ConductorSevenModular (conductor-7 S,T: PSL(2,7) relations, not self-dual, braid action, irreducible; ring-first, no Matrix).
- Blocker: 3 strangler crossings left in AtomicityTangentForm (matrix-use type+literal, pre-transcription; statement is Mathlib's matrix Symplectic.sp). Waiting on Carl's card cmsg_01CLiYvjTLE97k3bqmy2GDQMKDe6M9EZFDZf558x5kmzYE (admit / drop file / rewrite basis-free). On "admit": send the card id to the merge steward. 15641 and the rank-G stack sit on 15614.
- Handed off: level-7 selection → thread "Derive why flavour picks conductor 7"; general T4 → "Prove rank G equals rank Lie G".
- Next: none beyond the card.

### Drain work items on epics (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMU47ccjexRvGY3tN92eUPcU)
_Updated 2026-12-19 02:30Z_
Updated 02:32Z. 15 beans completed (qou-hprp closed after #15743 merged). Open PRs, handed to merge thread: #15745 (taut batch 1, ratchet 38→36), #15747 (taut batch 2, stacked on 15745, ratchet 36→33). The 10 epics with no open children stay open because their goals are not met on main. Next: auditing older merged PRs for done beans.

### Derive electroweak hypercharge and Higgs (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM2Ao55dNgJ4x7smDfKxoNAD)
_Updated 2026-12-19 02:44Z_
- **Goal**: N12 (W, Z, H = T(2,4), T(2,6), T(2,8)) six-step attack; Higgs (qou-4tee), lepton number (qou-8are), hypercharge bit (qou-n24q).
- **Merged**: PR #15493 (N12 rounds 1–3 + Higgs/lepton/hypercharge follow-ons).
- **Open PRs**: #15736, branch claude/vev-eps-higgs-dressing-2026-12-19, head 61cf9a04fed, ready; Carl's 01:09Z taps (EwLoopClosedThroughEps named premise σ = −1, HiggsCupCapChannel label, higgs-t28 D¹ fitted beside derived D⁴). Now contains #15721 (vev thread) exactly, merged in at 7cb7b606da; either can merge first. KG PASS.
- **In progress**: none running.
- **Next step**: wait for merge steward; act on Carl's card answers.
- **Blockers / owner cards**: neutral-boson self-conjugacy reading (cmsg_01CLiYvjTLE97k3bqmy2GDQMDiTQzHfB5Nya6kq1MBW6gM, rec keep open); restate N12 premise (cmsg_01CLiYvjTLE97k3bqmy2GDQMYT4ksQm2EwRtKYUJdMiYpo, rec restate); right-handed neutrino weights vs label (cmsg_01CLiYvjTLE97k3bqmy2GDQM27nFUCo8iBXzrWxYavV2KM, rec weights = Majorana; on answer tell thread "Derive generations, chirality and mixing").
- **Files**: /mnt/project-files/n12-electroweak-attack-2026-12-18/ (problem.md, summary.md, attack-*.md, followon-*.md).

### Attack the electroweak vev conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMCsVrbmem1o7nHSeD747jDi)
Updated 2026-12-19 02:09Z. DONE, thread resolved.
- PRs: #15477 merged; #15721 merged 02:02Z (audit 2026-12-19-ew-vev-continue.md + Lean QOU.StandardModel.VevDoubletLoopClosure, T2). The W/Z/H thread's #15736 stacks on it (EwLoopClosedThroughEps rulings row; D¹ fitted / D⁴ derived).
- Open premises, none adopted except EwLoopClosedThroughEps (kept named by Carl's tap): TreeCarriesDominantHaarWeight (χ), VevUnitTwistIsProcessLetter, MarkovSingletCounterterm, CarrierLabelPrincipalHolonomy, ArakelovCauchyPairing, JacobianModeEquipartition.
- Files: /mnt/project-files/ew-vev-attack-2026-12-18/. Memory: ew-vev-attack-2026-12-18.md. No unpushed work. Blockers: none.

### Settle the deuteron reading and sign bits (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMG7pEhHUDwhof5z1oCBMFDu)
_Updated 2026-12-19 02:46Z_
- Goal: derive the mass-direction sign (N24 / Dec 5 route's 0 < c) from definitions.
- Merged: 15647, 15667, 15730.
- Open PRs: none. In progress: none (scratch Lean only, project files). No unpushed work.
- Result: Dec 5 route's 0 < c is redundant (masses compared as |φ|; c ≠ 0 suffices). N24 narrowed: scale sign fixed (α > 0); open = reading X_K as binding factor vs mass.
- Next step: on Carl's tap, Lean PR adding the c ≠ 0 lemma to NPSplittingSignOrientation.
- Blockers / owner cards: card cmsg_01CLiYvjTLE97k3bqmy2GDQMGAepqWpFxib4G4WwjMisQB (Lean PR?).
- Files: /mnt/project-files/sign-bits-deuteron-2026-12-18/followups/mass-direction.md, MassDirection.lean.

### Keep every strangler closed (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM5tREiD5BVtrhceWSvKrNLj)
_Updated 2026-12-19 02:44Z_
- Role: hub for the 14 strict ratchets (scripts/strangler-ratchet-diff.py); routes held PRs to owners or fixes crossings at source; hands ready heads to the merge thread.
- Merged today: 15597 (cup eigenspace), 15717 (8 files permanent T3, bean qou-jmwy closed), 15708, 15699, 15692, 14117, 15674, 15600.
- Held on Carl's cards (recommended option in brackets): 14113 (admit TwoDimRep T3), 14119 (restate Bethe log/Lamb ring-first), 14074+14085 (close both, salvage 14085 extras), 14174 (close superseded), 14095 (add N59,N60; fold N61 into F1), 15521 (restore r=1 on main wording), 14082 (accept Yukawa vertex lemmas over a domain), 15622 (main wording + PR proofs as lemmas), 14220 (ring theorem + field exception), 14093 (audit as remark), 14108 (keep conjugacy part, drop block).
- Held, need rework: 14105 (VacuumPairing over a ring), 14123 (waits on Module.End port), 14221 (author rework, many crossings; no card yet).
- With the merge thread: none.
- Running: nothing. Next: act on each card tap (worker, ruling row, push, send head to merge).
- Blockers: Carl's card taps.
<!-- END strangler-hub -->
