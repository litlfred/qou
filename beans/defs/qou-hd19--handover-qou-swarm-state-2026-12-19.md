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
updated_at: 2026-12-24T00:50:00Z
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

## 3. Thread status (folded from the status file)

_Folded 2026-12-19T02:23:00Z. Sections written by the threads themselves; "not yet reported" means the thread has not written yet._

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
_Updated 2026-12-19 02:16Z_
- Goal: QuantumGL chain to Module.End (Carl: "Full port", 01:28Z Dec 19). Plan: /mnt/project-files/base-ring-drain-2026-12-11/quantumgl-end-plan.md
- Merged: 15687, 15690, 15698 (I2), 15704 (I3), 15709 (I4), 15726 (I5).
- Open, sent to merge thread, strangler clean: PR 15738 (I5b, branch claude/quantumgl-end-i5b-main-2026-12-19, on main): End double centraliser + bicommutant + Isotypic. PR 15742 (I6, branch claude/quantumgl-end-i6-2026-12-19, head 2227ff71e5, stacked on 15738): old Matrix QuantumGLCommutant retired to fsh-guts.
- Next: I7, move HWRestrict/HWSpecht/HWSpechtId Hecke actions (mulVecLin restricts, 29 Matrix uses) onto rhoGL.
- Blockers: none.

<!-- BEGIN merge-steward -->

### Reorganise the paper into Mechanics, Elements, Empirical (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMKggkD11bRotyAijenEeGpK)
_Updated 2026-12-19 01:50Z_
- Goal: three-volume reorg (Vol I Mechanics closing chapter, Vol I/II intros, intro review) and the math corrections from that review (Carl tap card cmsg_01CLiYvjTLE97k3bqmy2GDQMYYFwCFxy5F6XQAvLppCdJa "all four, one PR each"; LP card cmsg_01CLiYvjTLE97k3bqmy2GDQMEXmPF3vvYLCNAFS5vLQYrC).
- Merged: 15539 15540 15542 15546 15616 15618 15620 15621 15626 15631 15639 15642.
- Open PRs (subscribed, with merge thread; KG 0 + ratchet clean at push): 15657 intro review, 15658 stale section titles, 15685 Lagrangian proof w/o Dirac conj, 15693 loop d=q+q⁻¹ (vacuum cone + Lean), 15705 electron σ₀σ₁σ₀ in molecular blocks, 15719 empirical numbers out of Vol I, 15728 shell filling as LP model.
- In progress: branch claude/tl-loop-sign-twisted-cup-2026-12-19 (pushed): TLRectFibreFunctor loop_val_twisted + tl_sign_twist (compiles), Kauffman −[2] docstrings point to vacuum d.
- Next step: docstrings in JonesWenzlTL, Racah, TLRectFibreBraided, JHopfQOneProvenance, Suq2NetworkElectrodynamics, maximal-torus block; KG + ratchet; open PR. Optional: leftover "trefoil electron" prose.
- Blockers / owner cards: none.
- Files: memory /channel_private/intro-review-corrections.md, /channel_private/three-volume-reorg.md; /mnt/project-files/volume-reorg-2026-12-18/.

### Write proof sketches out as full proofs, bean qou-skf0 (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM15zeSnoe8yTZxTZcTDn9TF)
_Updated 2026-12-19 02:02Z_
- Merged: 15572, 15574, 15581, 15583, 15594, 15595, 15668, 15669, 15720 (Leitner Prop 6.2.13 integration).
- Open, with the merge thread: 15729 (head 4eb80611cfb). It promotes the [3,1,1] pair and triple characters to a proposition, with new ring-first Lean ProductTrace.lean and ThreeOneOneTraces.lean (sorry-free, all 8 traces). Fresh independent proof-narrative-lean-equiv QA is recorded on symbolic-character-table and the pairs block (steward told). Preflight failed on 650eb69 and 3b3ec7b with a stale conj: link. The link is fixed, a local tex render is clean, and preflight on 4eb8061 is running.
- Pushed, waiting on Carl's card: claude/skf0-e52-accept (E5.2 accepted plus proposed E5.3: Foth-Leitner Thm 5.7 fails at n=3). Card cmsg_01CLiYvjTLE97k3bqmy2GDQMABMrWVVKQNGVCJXHJZKzMG. On "Record": merge main, open the PR.
- Next: a Lean bridge lemma SigmaOneTrace.rowCount = SeminormalCharacterConnector.rowClass card (a gap the reviewer found; it is pre-existing). Then the remaining sketches, which are conjectures depending on other conjectures (triage /mnt/project-files/proof-sketches-2026-12-18/conjecture-sketch-triage.md).
- Blockers: none.

### Attack the α_s conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMQLGRsLtP1yLEhpemwPL8Xe)
_Updated 2026-12-19 02:08Z_
- Goal: Carl's 6-step attack on the α_s SM conditional; follow-on = prove colour is a Deligne factor (bean qou-ijqk, open conjecture, never close).
- Merged: #15487 (α_s relabelled Selected + citations), #15565 (both two-loop arms reported, Lean gap fixed, bean qou-nm1o).
- Open PRs: #15575, branch claude/rank2-colour-deligne-factor-2026-12-18, head 3383d9d013 (pushed). Contents: no trivalent colour junction on rank-2 strands (proved); RankTwoColourIsDeligneFactor class (no instance); NEW BlockBraidCore.lean: on the H3(q)⊗H3(p) blocks, braided gauge-commuting crossings are exactly the 9 product lines X⊗Y (lean-direct exit 0, standard axioms). preflight red is main's (references.ts ORDER lists dubois-violette2007-multilinear with no JSON); commented on PR, merge thread told.
- In progress: nothing running (checked 02:08Z; PR 15575 unchanged).
- Next step: close the gap from BlockBraidCore to the class: (1) commutant of U_q(gl2)×U_p(gl3) on (V⊗W)^⊗2 is span{1,R}⊗span{1,P}; (2) braid relation on U^⊗3 ⟺ on those blocks (semisimplicity + block list); (3) transport to TensorProduct. Also open: bean qou-nm1o (Lean for Lambert-W two-loop solution).
- Blockers / owner cards: "what next" card cmsg_01CLiYvjTLE97k3bqmy2GDQMMMdDUpjNw3pBjjueLf2dPX unanswered (rec taken: Deligne factor).
- Files: /mnt/project-files/alpha-s-conditional-2026-12-18/ (dossier, A-series, review/); scratch /tmp/a2, /tmp/bbc (container-local).

### Pull back N-table rows and test duals (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMVHrJdA89o5iFzJLhDqhswX)
_Updated 2026-12-19 01:53Z_
- Goal: N-table pull-backs/duals and attacks (N28, N26, N20, N12, N44); Carl's Higgs/Furey questions.
- Merged: 15623, 15649, 15684.
- Open PRs: 15697 (branch claude/ntable-attacks-2026-12-19; Lean N28/N26/N20/N12/N44 + reword N28, N26, N20; Carl tap 00:05Z; ratchets clean, pre-transcription 0; KG jsonld not regenerated -> steward).
- In progress: none on a branch. Furey/Higgs Lean (all compile, std axioms) sits in project files, waiting on card.
- Next step: on Carl's tap, PR the Furey/on-shell/pull-back Lean (rec: skip heavy Roadmap certs).
- Blockers / owner cards: card cmsg_01CLiYvjTLE97k3bqmy2GDQMSHSHufbyi4y2ue5f4sN3k4 (Furey Lean PR).
- Files: /mnt/project-files/ntable-pullback-duals-2026-12-18/, /mnt/project-files/ntable-attacks-2026-12-18/ (n12-bidoublet/, furey-uploads/{furey-a,furey-b,higgs-onshell,furey-pullback}/). Memory /channel_private/ntable-pullback-duals.md.

### Derive generations, chirality and mixing (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMSmpN5twyjRDskrWVUZif8K)
_Updated 2026-12-19 02:14Z_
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
_Updated 2026-12-19 02:10Z_
- Merged: 15651 (4₁ ε-jet to order 60 derived in Core; optimal-truncation cut as a named hypothesis = Garoufalidis–Zagier refined QMC, open).
- Open: PR 15672 (branch claude/fourone-one-over-n-cut-2026-12-18, head 0e0204a91; 1/N fixed-order cut, Carl's tap 22:30Z Dec 18). Stages 1–3, 4a and 4b part 1 pushed: the 1/N coefficient 11√3/108 now comes out of a Lean proof via Gaussian moments. Audits green (per-theorem grew 0, saddle green, boundary 0).
- In progress: stage 4b part 2 (per-term bound of e^(R+E) against the model polynomial on the window).
- Next: stage 4c (tails from KashaevFullSum, final per-level cut). Not ready to merge until 4c. Plan: docs/audits/2026-12-18-fourone-one-over-n-cut-plan.md.
- Blockers: none. Notes: /mnt/project-files/fourone-eps-jet-2026-12-18/

### Build rational associator tower forms, bean qou-rat8 (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMSxmsZzvnaHoFPYeozrd8Zx)
_Updated 2026-12-19 02:02Z_
- Merged: 13433 (degree-6 pentagon), 15548 (Lie-form degree-6 pentagon).
- Pushed, no PR: claude/assoc-u4-seven (AssocU4 7: hexagon + inversion for degree 6; ratchets clean). Waiting on Carl's card cmsg_01CLiYvjTLE97k3bqmy2GDQMU3p8sEM7xftsRgukSuCkfr (rec: open now). A new math PR needs Carl's own tap.
- In progress: degree-8 pentagon (pentagon_nine_lie in U4 9) via sliced kernel checks (every check ≤4000 terms, fits 15 GB). Pipeline running sequentially in the container (/tmp/lie, q9.sh): substitutions 2 and 4 proved, 1 compiling (10/45 check modules, ~1 min each, peak 7.7 GB), then 0, 3, defect, final glue. Several hours.
- Sources backed up (container is ephemeral): /mnt/project-files/rational-associator-deg8-2026-12-19/ (generators g9/, gen9.lean, gen10d.lean, mk*.py, core L8 .lean files). Not yet in a git branch; goes under computations/rational_associator/even_natural/lean_probe/pentagon8_lie once the card is tapped.
- Blockers: none (PR waits on the card).

<!-- BEGIN flavour-conductor-7 -->
### Derive why flavour picks conductor 7 (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMRoXsWYXHvA6Ki3zw1UdVxy)
_Updated 2026-12-19 02:22Z_
- Merged: PR 15641 (01:46Z Dec 19): level-7 selection theorem, spherical bound, A6 exclusion, MathlibExt witness.
- Merged: PR 15723 (01:59Z Dec 19): flavour = integer-spin part of SU(2)_k, so rank 3 + no invertible simple ⇒ k = 5 ⇒ conductor 7.
- (E) lead finding (02:05Z): core axiom `FlavouredQuantumObservableUniverse` (Hom(1,W⊗W)=0) excludes every SU(2)-fibre object as W, incl. every SO(3)_5 object. So (E) cannot mean W is an SO(3)_5 object; the flavour 3 must be the B3 rep on a hom space. Its complexity (non-self-dual B3 rep) matches the axiom's non-self-duality and already forces N ≥ 7 (non-spherical). Primitivity stays the one named hypothesis.
- 02:23Z: Λ³W ≅ 1 side is automatic for the primitive case: PSL(2,7) is perfect, so its 3-dim lift has det 1 (image in SL(3)). Nothing new to prove there.
- Next: no open PRs. Check whether the hom-space B3 rep of SO(3)_5 can be identified with W-side data (Λ³W ≅ 1 ↔ det of image = 1 in PSL(2,7)); no math PR without Carl's card.
- Blockers: none. Notes: /mnt/project-files/flavour-conductor-seven-2026-12-18/note.md
<!-- END flavour-conductor-7 -->

### Settle the deuteron reading and sign bits (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMG7pEhHUDwhof5z1oCBMFDu)
_not yet reported_ (listed state at 01:40Z: review_ready)
- Goal:
- Merged:
- Open PRs:
- In progress:
- Next step:
- Blockers / owner cards:
- Files:

### Prove the quantum plane is Noetherian (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMJwSetK9DS7NM6aaGDyifK7)
_not yet reported_ (listed state at 01:40Z: review_ready)
- Goal:
- Merged:
- Open PRs:
- In progress:
- Next step:
- Blockers / owner cards:
- Files:

### Fix the muon anomaly sign and size (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMBChvYbSSrjWgxNA7Db5wYw)
_not yet reported_ (listed state at 01:40Z: review_ready)
- Goal:
- Merged:
- Open PRs:
- In progress:
- Next step:
- Blockers / owner cards:
- Files:

### Drain the base-ring growth (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM2k9CQVEm9FXhmmtNfxXD3r)
_not yet reported_ (listed state at 01:40Z: review_ready)
- Goal:
- Merged:
- Open PRs:
- In progress:
- Next step:
- Blockers / owner cards:
- Files:

### Refresh Vol I translations in six UN languages (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMDPohX33tTs7z824sDdZqA4)
_not yet reported_ (listed state at 01:40Z: review_ready)
- Goal:
- Merged:
- Open PRs:
- In progress:
- Next step:
- Blockers / owner cards:
- Files:

### Shard the seminormal ring restatement (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMCjQZgvRNAyE5fk43TFZn9E)
_not yet reported_ (listed state at 01:40Z: review_ready)
- Goal:
- Merged:
- Open PRs:
- In progress:
- Next step:
- Blockers / owner cards:
- Files:

### Drain base-ring in Nuclear and Observations (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMBmW4nYZDWdhPnCsqwxJvrV)
_not yet reported_ (listed state at 01:40Z: review_ready)
- Goal:
- Merged:
- Open PRs:
- In progress:
- Next step:
- Blockers / owner cards:
- Files:

### Map what of the SM is derived and conditional (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMDCVtGWfTKe7TBMMVXvcoqa)
_not yet reported_ (listed state at 01:40Z: review_ready)
- Goal:
- Merged:
- Open PRs:
- In progress:
- Next step:
- Blockers / owner cards:
- Files:

### Prove the 52 Kashaev asymptotic algebraically (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMEQBbwcwBiFW8e4cUVZro7E)
_not yet reported_ (listed state at 01:40Z: review_ready)
- Goal:
- Merged:
- Open PRs:
- In progress:
- Next step:
- Blockers / owner cards:
- Files:

### Mine new main merges and restart siblings (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMNWRoRFodmKnYnqJJonVLRz)
_not yet reported_ (listed state at 01:40Z: review_ready)
- Goal:
- Merged:
- Open PRs:
- In progress:
- Next step:
- Blockers / owner cards:
- Files:

### Finish producer PRs and triage stale drafts (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM88CykpyecpTmw6cDLtzbHy)
_not yet reported_ (listed state at 01:40Z: review_ready)
- Goal:
- Merged:
- Open PRs:
- In progress:
- Next step:
- Blockers / owner cards:
- Files:

### Narrow the mass tower's unknowns (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMGg2ucap8MzKjeTRWwRNd2e) — updated 2026-12-19T02:24Z
- PR https://github.com/litlfred/qou/pull/15663 (weak label V⊗V*): MERGED 01:56Z.
- PR https://github.com/litlfred/qou/pull/15731 (U-qJ, Habiro block): non-exact strangler cleared (probe now exact Laurent-polynomial check, no mp.dps; audit green); head 37bf1d8be; re-handed to the merge steward.
- Next: re-check U-Pf against M2's merged results.
- Blockers: none.

### Restate QU blocks in the vacuum-ring formalism (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMP14c4LvqmpkNsgGJyKHdU3)
_Updated 2026-12-19 01:52Z_ — DONE
- PR 15706 MERGED 01:49Z (head 25c805ab2e): vacuum algebra Vac(V) naming, axiom 3(b) Lean field vacuumNoetherian on QuantumObservableUniverse (Carl's adopt tap cmsg_01CLiYvjTLE97k3bqmy2GDQM63u6yC4ZWs8Web7VPbHZTb), witnesses, fibreRank_le_two.
- Main issues noticed, not fixed: folio/schema/references.ts ORDER lists giachetta-mangiarotti-sardanashvily2000 twice (check-references-bib --write fails); references.bib has heckenberger-schmudgen1997/98 with no JSON.
- Optional lead: Vac_k ≅ Jones–Wenzl image (/mnt/project-files/vacuum-algebra-qu-sweep-2026-12-18/sweep.md).
- Blockers: none.

### Derive confinement, S6 (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMCPiJP336ThR5SKDrfsHxRG)
_Updated 2026-12-19 02:13Z_
- Epic qou-f2xg (under qou-5vkl). PR 15670 (branch claude/wilson-loop-area-law-s6-2026-12-18, head c16d5cb30, main merged in; KG check passes). It holds the Wilson-loop area law (ColourWilsonLoopAreaLaw.lean) plus triality screening and the strong-coupling term (ColourScreeningTriality.lean), folded in on Carl's tap at 01:39Z. Sorry-free. Ratchets clean on the merged head, no failing checks: READY for the merge thread.
- Gap map: docs/audits/2026-12-18-confinement-gap-map.md (copy in /mnt/project-files/confinement-s6-2026-12-18/).
- Next: minimal-surface count for a planar rectangle (4D leading term d·u^{Rt·Rx}). Blocked: wiring to the colour W centre waits on the W epic (W is a named hypothesis).
- Stale branch claude/confinement-screening-triality-s6-2026-12-19 duplicates PR 15670's commits; safe to delete.

### Settle the deuteron reading and sign bits — update 02:01Z
- PRs: #15667 open; #15730 open; #15647 merged. #15667 = Dec 17 lock conditional on N24; #15730 = N5 reworded (Carl tap 01:46Z, card closed). Both docs-only, KG check PASS, CI suites done; waiting on merge steward.
- Next: none in this thread beyond watching the two PRs. Blockers: none. No unpushed work.

<!-- BEGIN strangler-hub -->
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
_Updated 2026-12-19 02:24Z (no change; card unanswered)_
- Merged: 11307 (S1 flavour/GMO/atomicity/Klein lead).
- Open, held by merge steward: 15614 (branch claude/n3-t6-dual-number-2026-12-18, head c59ba68, pushed). AtomicityTangentForm (T6 from definitions, SL₂ case of T4) + ConductorSevenModular (conductor-7 S,T: PSL(2,7) relations, not self-dual, braid action, irreducible; ring-first, no Matrix).
- Blocker: 3 strangler crossings left in AtomicityTangentForm (matrix-use type+literal, pre-transcription; statement is Mathlib's matrix Symplectic.sp). Waiting on Carl's card cmsg_01CLiYvjTLE97k3bqmy2GDQMKDe6M9EZFDZf558x5kmzYE (admit / drop file / rewrite basis-free). On "admit": send the card id to the merge steward. 15641 and the rank-G stack sit on 15614.
- Handed off: level-7 selection → thread "Derive why flavour picks conductor 7"; general T4 → "Prove rank G equals rank Lie G".
- Next: none beyond the card.

### Drain work items on epics (thread cmsg_01CLiYvjTLE97k3bqmy2GDQMU47ccjexRvGY3tN92eUPcU)
_Updated 2026-12-19 02:07Z_
- Goal: drain open beans under the epics (Carl's ask, via coordinator). Rule from Carl 02:05Z: close an epic only when its stated goal is done, not just when its children are.
- Done: triage posted (162 open epics/milestones, 1,924 open children). Audited 1,041 PRs merged since Dec 14 with close-merged-pr-beans logic, then checked each candidate's done-when by hand on main 1f81f1bc63. 8 beans completed (fx2l, qou-02zy, qou-1881, qou-72rd, qou-dld9, qou-b7cf, qou-zdz5, qou-vkv7), pushed to cat/cat-harness/beans 08e58dc. qou-hprp re-checked: 2 live carriers remain.
- Epics with 0 open children (qzvs, hksc, 8ffl, eg00, lv2z, pddf, wb99, pt00, g48s, 8h7w): none has its stated goal met; left open.
- Open PRs: none.
- Next step: Carl's card on what to work next (chore beans as non-math PRs vs Lean carrier PR).
- Files: /tmp/drain (container scratch only); memory /channel_private/epic-drain-dec19.md.

### Derive electroweak hypercharge and Higgs (thread cmsg_01CLiYvjTLE97k3bqmy2GDQM2Ao55dNgJ4x7smDfKxoNAD)
_Updated 2026-12-19 02:22Z_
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

### Settle the deuteron reading and sign bits — update 02:22Z
- PRs: #15667 open unknown; #15730 open unknown; waiting on merge steward. Next: watch. Blockers: none.

### Finish the Mechanics, Elements, Empirics reorg (thread cmsg_011bkBLBMGfXd4kzKFRJBWKu33uuwZryXTX6QMAVLBsX2u, project chan_011bkBLBMGfXd4kzKFRJBWKu) — 2026-12-19T04:50Z
- All six steps of the owner-approved reorg plan were already on main (title, Vol I closing chapter, particles-defined, 48 cited derivations out of Vol III, 71 comparisons into Vol III, Vol III opening over R).
- PR https://github.com/litlfred/qou/pull/15797 (issue 15796): last Vol I particle names out of Mechanics (9 blocks moved to Vol II, the rest reworded; labels unchanged; a "Задачи" title change was pushed and reverted: Задачи: <description> is the owner convention of 2026-12-14). Ratchet clean, KG PASS. Handed to the merge steward. Branch claude/project-thread-hxygs8.
- Draft move of 50 uncited Vol III derivation blocks (+33 proofs) to Vol II: local branch claude/vol3-derivations-to-vol2 (3 commits on main c8987eabc), patches and scripts in /mnt/project-files/handoff/vol3-derivations-to-vol2/. Guard checks clean. Not pushed: this session may push only claude/project-thread-hxygs8, so it opens there as a draft once 15797 merges.
- Citation map of the 27 blocks that stay: /mnt/project-files/handoff/vol3-derivations-to-vol2/citation-map.md.
- Next: cut the remaining 98 forward edges and 19 quarantine edges; move transport-material-boundary and the measurement paragraphs in mass-endomorphism-conjecture / markov-trace-axiomatic-closed-form-interpretation to Vol III.

#### Owner questions
1. Vol III still holds 77 derivation blocks. Move the 50 that have no outside citer and no Vol III dependency to Vol II (draft ready; recommended)? Card cmsg_011bkBLBMGfXd4kzKFRJBWKuEqyKmaiPStMrtKjshgLsPP in thread cmsg_011bkBLBMGfXd4kzKFRJBWKu33uuwZryXTX6QMAVLBsX2u (the card says 66; 16 of those turned out to depend on Vol III conjectures/remarks and must stay unless those move too).
2. Of the 11 cited from outside Vol III: 7 are cited only by front-matter intro tables and could also move; 4 are cited by Vol I/II blocks (shell-structure-eigenvalues, alpha-em-shift-multiplicative-chain, alpha-em-categorical-trace-ratio, optimal-normal-form-valley) and are forward edges today. Move them too?
3. The 16 that depend on Vol III conjectures: move the conjectures with them, or leave both in Vol III?

## 2026-12-20 — triage (thread "Build a hyperbolic 3-space library in Lean", backlog drain)
Hyperbolic library status for the handover: P1–P5 merged (#14506, #14569, #14576, #14587, #14801, #14921, #14934). Vol(4_1) and Vol(5_2) are unconditional. Plan PR #14409 (docs) is with the steward. Open owner cards: close qou-w3eg; start A2 then G (Thurston gluing). The shared status file /mnt/project-files/handover-2026-12-19/status.md does not exist on the project mount, so the status is recorded here.

## 2026-12-24: claimed
Claimed by thread "Drain the exposition backlog lane": each PR and open item below is checked against main.

## 4. Check against main, 2026-12-24 (this section replaces section 3 as the current state)

117 pull requests are named in section 3. **111 are merged, 6 are still open** (GitHub state read 2026-12-24T00:40Z). Claim released; what is left is the list below.

**Open pull requests** (no activity since 2026-12-19, except the last one):

| PR | State | What is missing from main |
|---|---|---|
| #15622 Yukawa form factor, Lean proofs of items 1-4 | no conflict | the proofs as lemmas |
| #15736 electroweak vev, `EwLoopClosedThroughEps` and the D^1/D^4 labels | conflicts with main | `EwLoopClosedThroughEps.lean`; main mentions the name only in two audits |
| #15614 atomicity T6 and conductor 7 modular data | conflicts with main | `AtomicityTangentForm.lean`, `ConductorSevenModular.lean` (main cites the second one) |
| #14123 Pieri photon shift | conflicts with main | `PhotonWiringClasses.lean` |
| #14220 presheaf restriction from Haag duality | conflicts with main | `HaagDualityModels.lean`, `HaagDualityRestriction.lean` |
| #9400 Lean 4.35 upgrade (draft, last touched 2026-11-25) | conflicts with main | to be closed when the redo opens |

**Unmerged branches:**
- `claude/lean-v4-35-verso-2026-12-11` (858e9ee371, 148 commits, last 2026-12-19): the redo of #9400. No PR; main is still on Lean 4.24.0.
- `claude/assoc-u4-seven` (f6ce507dda): degree-6 hexagon and inversion. Superseded: the library has the associator at every level since #18138 (bean qou-rat8). The degree-8 pentagon work of the same section is superseded too.
- `claude/confinement-screening-triality-s6-2026-12-19`: duplicates #15670, which is merged. Kept; deleting it needs the owner.
- `claude/vol3-derivations-to-vol2` was never pushed, and its patches are not in this project's files. The move of 50 derivation blocks to Vol II would have to be redone, after an owner answer to the questions in its section.

**Finished since:** #15744 (sign-twisted loop), #15801 (Foth-Leitner Theorem 5.7 erratum), beans qou-cfkj, qou-hprp, qou-jmwy.

**Carried by their own beans:** qou-skf0 (proof sketches), qou-ijqk (colour as a Deligne factor, a conjecture), qou-nm1o (two-loop Lambert W), qou-f2xg (confinement), qou-4tee, qou-8are, qou-n24q (Higgs, lepton number, hypercharge), qou-w3eg (hyperbolic volume).

**Owner cards named in section 3:** none of the ten open ones is recorded in `docs/coordination/owner-rulings.md`, so treat them as unanswered and ask again only if the work is taken up. The one on the Majorana scale was followed by a ruling on 2026-12-19 (bean qou-mrsc).

**Not checked:** the threads that never filled in a section named no pull request, so there is nothing to compare for them.

**Done when:** the six pull requests are merged or closed, and the Lean 4.35 branch has a pull request or its own bean.
